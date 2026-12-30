# off-on carom

A single-file carrom game by NOOBNOT. Download [index.html](https://github.com/noob-not/Off-On-Carom/raw/refs/heads/main/index.html) and open the downloaded file in a browser. Everything runs locally without an account or network connection.

## Modes

- **Vs Computer** — You play black. The computer plays ivory and looks for open paths to the pockets.
- **2 Players** — Share a phone, tablet or computer. Player 1 shoots from the bottom and Player 2 from the top. This version supports local multiplayer only.

## How to shoot

Tap or click along your baseline to position the striker. Pull back from the striker, check the two-part aim guide and release. The teal line shows the striker path. The orange line projects the first coin’s direction until another coin, a rail or a pocket. The guide shows direction, not stopping distance. Pull farther for more power. Move back to the center before releasing to cancel.

## House rules

Black opens. Pocket a disc of your color to keep shooting. Opponent discs count toward their score. Pocketing the striker ends your turn and returns one of your pocketed discs. If none is available, the next coin of your color pays the penalty. A minus sign shows outstanding penalties.

Cover the red queen by sinking a disc of your color on the same shot or the next shot. A missed cover returns the queen to the board. Once either side covers the queen, the first player to clear all nine of their discs wins. If the queen is still uncovered, the last disc returns.

## Development

Edit index.html directly. To serve it locally, run `python3 -m http.server 8000` from the repository and open http://localhost:8000. The board uses Canvas 2D and pointer events. There are no build steps or third-party dependencies.

## Android

[Download off-on carom 1.2 for Android](https://github.com/noob-not/Off-On-Carom/raw/refs/heads/main/Off-On-Carom.apk). The app targets Android 8.0 or newer with an up-to-date Android System WebView. It works offline and supports portrait and landscape.

## Customize your pieces

Open **Striker & coins** to preview four striker designs, pick a striker color and choose a coin set. Tap **Apply** to keep the selection on this device. The designs are cosmetic and preserve the same shot physics. In local multiplayer, both players share the design.

## Building the APK

Use a JDK and Android SDK Build Tools 35 on your PATH. Set ANDROID_JAR to the Android 35 platform android.jar, KEYSTORE to your private signing keystore and PASSWORD_FILE to a private file containing its password. Run `bash android/build.sh`. Keep the signing files outside the repository.

## Full screen and sound

Choose **Full screen** for a larger board with compact controls. The Android app uses immersive mode. In browsers that restrict fullscreen, the board expands within the available window. Choose **Exit full screen** to change game modes, customize pieces or restart.

**Sound on** toggles the offline effects for strikes, coin collisions, rail rebounds, pockets, fouls and wins. The setting is saved locally when storage is available. **Rules & play** pauses play while you read the house rules.
