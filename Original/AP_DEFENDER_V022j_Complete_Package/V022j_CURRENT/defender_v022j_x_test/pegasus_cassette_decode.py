"""Decode original Pegasus PCM WAV recordings. Requires numpy. Usage: python pegasus_cassette_decode.py tape.wav [tape2.wav ...]."""
import wave, numpy as np, pathlib, hashlib, json, sys

def read(path,threshold):
    with wave.open(str(path)) as w:
        assert w.getnchannels() in (1,2) and w.getsampwidth()==2, 'Expected mono/stereo 16-bit PCM'
        sr=w.getframerate(); channels=w.getnchannels(); x=np.frombuffer(w.readframes(w.getnframes()),dtype='<i2').reshape(-1,channels)[:,0]
    edges=np.flatnonzero((x[:-1]<threshold)&(x[1:]>=threshold))
    dt=np.diff(edges)*1000/sr
    return (dt>=1.2).astype(np.uint8),dt,sr,len(x)/sr

def decode(bits):
    # Leader: at least 50 short intervals followed by sync long interval.
    # Every byte is a short start interval followed by eight MSB-first bits.
    p=next(i+1 for i in range(50,len(bits)) if bits[i] and not bits[i-50:i].any())
    blocks=[]
    while True:
        def byte(j):
            a=bits[p+9*j:p+9*(j+1)]
            assert len(a)==9 and a[0]==0, 'Invalid byte framing'
            return int(np.packbits(a[1:])[0])
        sync,t,hi,lo,count=[byte(j) for j in range(5)]
        assert sync==0 and t in (1,2,27)
        n=count or 256; data=bytes(byte(j) for j in range(5,5+n))
        ck,end=byte(5+n),byte(6+n)
        assert ck==sum(data)%256, 'Checksum mismatch'
        assert end in (3,4), 'Invalid trailer'
        blocks.append((t,hi*256+lo,data,ck,end))
        p+=9*(7+n)
        if end==4: break
        assert len(bits[p:p+51])==51 and not bits[p:p+50].any() and bits[p+50]==1, 'Missing block leader'
        p+=51
    assert blocks[0][0] in (1,27) and len(blocks[0][2])==11
    assert all(b[0]==2 for b in blocks[1:])
    assert all(a[1]+len(a[2])==b[1] for a,b in zip(blocks[1:],blocks[2:]))
    return blocks,p

def recover(path,out):
    with wave.open(str(path)) as w: channels=w.getnchannels()
    thresholds=(8000,20000,-15000) if channels==2 else (1000,3000)
    bits,dt,sr,dur=read(path,thresholds[0])
    for threshold in thresholds[1:]:
        other,_,_,_=read(path,threshold)
        assert np.array_equal(bits,other),'Threshold comparison mismatch'
    bits2=bits
    assert np.array_equal(bits,bits2),'Threshold comparison mismatch'
    blocks,consumed=decode(bits)
    header=blocks[0][2]; name=header[:8].split(b'\0')[0].decode('ascii').strip()
    payload=b''.join(b[2] for b in blocks[1:]); start=blocks[1][1]; end=start+len(payload)-1
    sha=lambda x:hashlib.sha256(x).hexdigest()
    report=dict(source=path.name,source_sha256=sha(path.read_bytes()),sample_rate=sr,duration_seconds=dur,internal_name=name,header_hex=header.hex(),start=f'{start:04X}',end=f'{end:04X}',bytes=len(payload),payload_sha256=sha(payload),pulse_intervals=len(bits),trailing_intervals=len(bits)-consumed,channels=channels,signal_channel=0,thresholds=list(thresholds),threshold_comparison='identical across listed PCM thresholds',median_short_ms=float(np.median(dt[bits==0])),median_long_ms=float(np.median(dt[bits==1])),blocks=[dict(type=t,address=f'{a:04X}',length=len(d),checksum=f'{c:02X}',calculated=f'{sum(d)%256:02X}',trailer=f'{e:02X}') for t,a,d,c,e in blocks])
    (out/f'{name}_{start:04X}_{end:04X}.bin').write_bytes(payload)
    (out/f'{name}_validation.json').write_text(json.dumps(report,indent=2)+'\n')
    return report
if __name__=='__main__':
    for f in sys.argv[1:]: print(json.dumps(recover(pathlib.Path(f),pathlib.Path.cwd()),indent=2))
