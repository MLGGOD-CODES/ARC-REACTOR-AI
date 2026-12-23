# Intro and settings upgrade — test report

| Test | Expected result | Actual result | Status |
|---|---|---|---|
| Startup at 2.999 seconds | Intro remains visible; dashboard is not shown | Intro remained visible | PASS |
| Startup at 3 seconds | Intro transitions to dashboard | Dashboard appeared with exactly three modes | PASS |
| Settings replay | Intro can be replayed and returns to dashboard | Replay replaced Settings; dashboard returned | PASS |
| Theme setting | Dark/light theme can be switched | Settings updated the app theme mode | PASS |
| Existing mode navigation | Chat mode still clearly reports that AI is unconfigured | Chat mode showed the unconfigured-service notice | PASS |
| Native sound playback | Sound asset loads and plays on Android | Requires Android device/emulator audio test | Awaiting device |
| Intro mute | Muted intro does not request sound playback | Method-channel mock confirmed mute and no playback request | PASS (mock); device check pending |

Analysis, all widget tests, release APK compilation, APK archive verification, and
artifact upload passed in [GitHub Actions run 51349734668](https://github.com/MLGGOD-CODES/ARC-REACTOR-AI/actions/runs/51349734668).
The APK is available there as a 30-day workflow artifact; this run did not publish a
new GitHub Release.

No Firebase, AI provider, OAuth, microphone, media import, or upload service was added in this stage. Their external credentials and safe test accounts are not configured.
