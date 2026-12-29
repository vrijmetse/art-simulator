# Android audio-bank emulator evidence (excerpt)

**Date:** 2026-12-29 (Asia/Jakarta) · **Build:** `build/art-simulator-debug.apk`, version 1.6.0 (versionCode 16), SHA-256 `6b7e0e28be83b1128cea8993d39c22bca112fad7cab1adedd25cc68c3508afba`, 134,390,909 bytes.

**Device:** Android 16 (API 36), arm64 AVD `art_r38`, 1280×720, SwiftShader renderer. **Harness:** macOS arm64, Godot 4.7.2, exported via `scripts/export_android.sh`.

**Audio path:** `ArtAudioBank` imported OGG backend; 138 imported OGG streams packed in the APK. This is an excerpt from our own emulator session, not an independent audit.

## Startup routing proof (adb logcat)

```text
12-29 10:08:10.303  4422  4446 I godot   : [ART audio] backend=imported_ogg imported_bank_assets=138
```

## Crash / missing-bank scan over the whole session

```text
adb logcat -d | grep -E 'Fatal signal|SIGSEGV|FATAL EXCEPTION|SCRIPT ERROR|ART audio bank asset missing'
Result: 0 matches
```

## Active audio track while in gameplay

```text
Command: adb shell dumpsys media.audio_flinger
  1 Tracks of which 1 are active
    Type     Id Active Client(pid/uid) Session Port Id S  Flags   Format Chn mask  SRate ST Usg CT  G db  L dB  R dB  VS dB  PortVol dB  PortMuted   Server FrmCnt  FrmRdy F Underruns  Flushed BitPerfect InternalMute   Latency
             59    yes    4422/  10213      97      19 A  0x000 00000001 00000003  44100  3   1  0   -33     0     0     0          -33      false 00BD935C   4012    4012 A         0        0      false        false  177.05 t
```

44.1 kHz stereo output with 4012 frames ready and 0 underruns while music, ambience and interaction cues played. This confirms a live output track; it is not human listening evidence.

## Session path completed on this APK

1. Title → Mulai Baru → character creation with Hijab and Koral selections → Mulai Kerja.
2. Home + mother phone call; guide dismissed.
3. Settings opened and body-swiped to the system section.
4. Neighborhood map → Warung Bu Tini → Buku Warung → body-swiped to the Buku Kasbon section.
5. Phone opened from the icon; app grid body-swiped to the lower apps; Buku Kasbon opened.
6. Keahlian → Latihan Harian → practice overlay opened; practice content fit at 1280×720.
7. Back closed the overlays and exited Godot cleanly:

```text
12-29 10:12:53.346  4422  4422 V GodotActivity: Force quitting Godot instance
```

## Limits

- Emulator audio was not captured or listened to by a human. AudioFlinger confirms a live output track with zero underruns and the app logs the imported OGG backend, but human listening and physical-Android audio validation remain Gate 15 / Gate 6 work.
- The APK is debug-signed with Godot's generic debug key and is not a store release.
- The emulator uses SwiftShader. No performance claim is derived from this session.
- Touch scrolling was verified separately on the same build; see [android-touch-scroll-evidence-2026-12-29.md](android-touch-scroll-evidence-2026-12-29.md).
