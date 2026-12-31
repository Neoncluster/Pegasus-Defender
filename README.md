# Defender

**Aamber Pegasus · 28 KB RAM · Motorola 6809**

Patrol the mountain range and defend the people below. Watch the radar for landers, intercept them before they carry a human off the top of the screen, and catch falling survivors. Later waves bring new types of alien into the fight.

![Pegasus Defender title screen](Screenshots/intro.png)

| Wave 1 · A rescue in progress | Wave 4 · Three alien types |
| :---: | :---: |
| ![Two landers and a captive above the ship](Screenshots/gameplay.png) | ![Three different alien shapes over the mountain range](Screenshots/aliens.png) |

## Controls

Press **Space** to start. Press **1** at the title screen to define your own controls. During play, **3** advances the wave.

## Play on an expanded Pegasus

Download [AP_Defender_V122.bin](AP_Defender_V122.bin?raw=true). Load the raw binary at **$5000** and execute at **$5000**. The 28,005-byte image ends at $BD64.

[Assembly source](AP_Defender_V122.asm) · Build with LWASM 4.26

```bat
lwasm --6809 --format=raw --output=AP_Defender_V122.bin AP_Defender_V122.asm
```

By Philip Lord. Screenshots were captured in the Pegasus FIRQ emulator with MON 3.0a. The wave-four view uses the game's wave-advance key.
