# off-on carom

A single-file carrom game by NOOBNOT. Download [index.html](https://github.com/noob-not/Off-On-Carom/raw/refs/heads/main/index.html) and open the downloaded file in a browser. Everything runs locally without an account or network connection.

## Modes

- **Vs Computer** — You play black. The computer plays ivory and looks for open paths to the pockets.
- **2 Players** — Share a phone, tablet or computer. Player 1 shoots from the bottom and Player 2 from the top. This version supports local multiplayer only.

## How to shoot

Tap or click along your baseline to position the blue striker. Pull back from the striker, check the dotted aim guide and release. Pull farther for more power. Move back to the center before releasing to cancel.

## House rules

Black opens. Pocket a disc of your color to keep shooting. Opponent discs count toward their score. Pocketing the striker ends your turn and returns one of your pocketed discs if available.

Cover the red queen by sinking a disc of your color on the same shot or the next shot. A missed cover returns the queen to the board. Once either side covers the queen, the first player to clear all nine of their discs wins. If the queen is still uncovered, the last disc returns.

## Development

Edit index.html directly. To serve it locally, run `python3 -m http.server 8000` from the repository and open http://localhost:8000. The board uses Canvas 2D and pointer events. There are no build steps or third-party dependencies.
