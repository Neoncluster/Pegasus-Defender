"""Encode original Pegasus short/long pulse cassette format; verify independently."""
from pathlib import Path
import numpy as np, wave, hashlib, json
from pegasus_cassette_decode import read,decode
P=Path(__file__).resolve().parent; payload=(P/'defender_v022j_x_test.bin').read_bytes(); start=0x5000
blocks=[(1,0xbd88,b'DEFENDER\0\x01\0')]+[(2,start+i,payload[i:i+256]) for i in range(0,len(payload),256)]
# Match V0.20n's verified leader, 0.75ms/1.75ms intervals and 15-sample high pulses.
bits=[1]*999+[0]*50+[1]
for n,(typ,addr,data) in enumerate(blocks):
 frame=bytes([0,typ,addr>>8,addr&255,len(data)&255])+data+bytes([sum(data)&255,4 if n==len(blocks)-1 else 3])
 for v in frame:bits.extend([0,*((v>>k)&1 for k in range(7,-1,-1))])
 if n!=len(blocks)-1:bits.extend([0]*50+[1])
intervals=np.where(np.array(bits),77.175,33.075); starts=np.r_[0,np.rint(np.cumsum(intervals)).astype(np.int64)]; lead=220500;tail=44100
signal=np.zeros(lead+starts[-1]+15+tail,dtype='<i2'); signal[lead:lead+starts[-1]+15]=-32768
for x in starts:signal[lead+x:lead+x+15]=32767
out=P.parent/'DEFENDER_V022j_X_TEST_28K.wav'
with wave.open(str(out),'wb') as w:w.setparams((1,2,44100,0,'NONE','not compressed'));w.writeframes(signal.tobytes())
results,used=decode(read(out,1000)[0]);assert results==[(t,a,d,sum(d)&255,4 if i==len(blocks)-1 else 3) for i,(t,a,d) in enumerate(blocks)]; assert b''.join(b[2] for b in results[1:])==payload;assert np.array_equal(read(out,1000)[0],read(out,3000)[0]);print(f'{len(results)} blocks, all checksums correct; {len(payload)} bytes at ${start:04X}-${start+len(payload)-1:04X}; {len(signal)/44100:.2f}s; SHA256 {hashlib.sha256(payload).hexdigest()}')
