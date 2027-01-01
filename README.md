# Lily hop

A small one-button browser game. You are a frog crossing a pond at sunset, hopping from lily pad to lily pad.

## How to play

- Hold the screen, the mouse button or Space (or the up arrow) to charge a jump.
- Let go to leap. If you hold too long, the power bar drops back down.
- Each pad forward is 1 point. Landing on the flower gives a bonus that grows with every flower in a row.
- Pads get smaller and further apart, and some start to drift.

Your best score is saved in your browser.

## Run it locally

Download the project and open `index.html` in a browser. There is nothing to install or build.

## How it is made

Everything is in `index.html`: plain HTML, CSS and JavaScript, drawn on a canvas. The only outside resource is the Baloo 2 font from Google Fonts, and the game falls back to a system font without it.

Good places to start changing things:

- `addPad()` sets pad size, spacing and drift, which controls the difficulty.
- `reach()` sets how far a jump goes for a given charge.
- `land()` handles scoring.
- `scene()` and `drawFrog()` draw the background and the frog.

## Contributing

Issues and pull requests are welcome.

## Licence

MIT. See [LICENSE](LICENSE).
