# Lily hop

A small one-button browser game. You are a frog crossing a pond at sunset, hopping from lily pad to lily pad.

## How to play

- Enter a username and press Play.
- Hold the screen, the mouse button or Space (or the up arrow) to charge a jump.
- Let go to leap. If you hold too long, the power bar drops back down.
- Each pad forward is 1 point. Landing on the flower gives a bonus that grows with every flower in a row.
- Pads get smaller and further apart, and some start to drift.

Your best score is saved in your browser.

## Run it locally

Download the project and open `index.html` in a browser. There is nothing to install or build.

## Leaderboard

Scores are kept in a free [Supabase](https://supabase.com) project. To set up your own:

1. Create a Supabase project.
2. Run `leaderboard.sql` in its SQL editor.
3. Put the project URL and the publishable key in `config.js`. Never use a secret key.

With `config.js` left empty, the game works without a leaderboard. Scores are sent by the browser, so the database rejects impossible ones but cannot stop every fake score.

## How it is made

The game is in `index.html`: plain HTML, CSS and JavaScript, drawn on a canvas. The Baloo 2 font comes from Google Fonts, with a system font as fallback, and the leaderboard uses Supabase.

Good places to start changing things:

- `addPad()` sets pad size, spacing and drift, which controls the difficulty.
- `reach()` sets how far a jump goes for a given charge.
- `land()` handles scoring.
- `scene()` and `drawFrog()` draw the background and the frog.

## Contributing

Issues and pull requests are welcome.

## Licence

MIT. See [LICENSE](LICENSE).
