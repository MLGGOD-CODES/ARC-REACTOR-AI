# Intro and settings upgrade — test report

| Test | Expected result | Actual result | Status |
|---|---|---|---|
| Startup at 2.999 seconds | Intro remains visible; dashboard is not shown | Run in GitHub Actions | Pending |
| Startup at 3 seconds | Intro transitions to dashboard | Run in GitHub Actions | Pending |
| Settings replay | Intro can be replayed and returns to dashboard | Run in GitHub Actions | Pending |
| Theme setting | Dark/light theme can be switched | Run in GitHub Actions | Pending |
| Existing mode navigation | Chat mode still clearly reports that AI is unconfigured | Run in GitHub Actions | Pending |
| Native sound playback | Sound asset loads and plays on Android | Requires Android device/emulator audio test | Awaiting device |
| Intro mute | Muted intro does not request sound playback | Flutter method channel mock; native device check pending | Pending |

No Firebase, AI provider, OAuth, microphone, media import, or upload service was added in this stage. Their external credentials and safe test accounts are not configured.
