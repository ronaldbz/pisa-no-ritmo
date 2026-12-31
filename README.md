# Pisa no Ritmo

A pixel-art rhythm game played with two feet: pink blocks for the left foot, cyan blocks for the right, on the beat, until midnight. The game itself is in Brazilian Portuguese.

- **Play in a browser:** open `Pisa no Ritmo.html`. One file, no install.
- **Play on Android:** install `PisaNoRitmo.apk` from the latest release (Android 7 or newer).
- **Your own songs:** add audio files from the device. The game finds the beat and places the steps on the sounds it hears (kick on the left foot, snare and claps on the right) for four difficulty levels. Audio delay, such as Bluetooth headphones, is corrected automatically while playing. Songs stay on the device; the Android app has no internet permission.

## Building the APK

Push a tag such as `v1.1` and GitHub Actions builds, signs and publishes the APK. `android/build.sh` does the work with the plain Android SDK tools.

`android/signing.p12` signs every version so updates install over the previous one. Keep this repository private.
