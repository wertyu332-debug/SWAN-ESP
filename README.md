# SWAN ESP iOS demo

This repository builds the SwiftUI demonstration panel as an unsigned IPA using GitHub Actions. It does not read Standoff 2 memory, identify opponents, or draw over another app. iOS does not let an ordinary app freely overlay another game's screen.

## Build from an iPhone

1. Create a GitHub repository named `SWAN-ESP`.
2. Upload the contents of this project, preserving `.github/workflows/build.yml` at that exact path.
3. Open the repository's Actions tab.
4. Select **Build unsigned iOS IPA** and tap **Run workflow**.
5. When the run finishes, open it and download `SWAN-ESP-unsigned-IPA` under Artifacts.
6. Extract the artifact if needed, import the IPA into eSign, sign it with your certificate, then install it.

The IPA is unsigned; eSign is expected to sign it. This is a UI demo only, not a functioning in-game ESP.
