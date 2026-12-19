# Jersey City Cup

Live scoreboard for an EA FC night: a 1v1 league with rotating-partner 2v2s, finals, and awards.

Two formats, switched in Setup (shared by everyone; switching wipes results):

- **4 players (default), "Home & Away":** 6 rounds. Every round has two 1v1s, so you play each friend home and away; rounds 2, 4 and 6 end with a 2v2 for all four, so each friend is your teammate once. 15 group games, 9 each. 2v2 win = 3 pts. Finals: Semi (2nd v 3rd), Wooden Spoon (4th v Semi loser), Grand Final (1st v Semi winner).
- **5 players:** 5 rounds of two 1v1s and a 2v2 (one player sits out). 15 group games, 8 each. 2v2 win = 2 pts. Finals: Wooden Spoon (4th v 5th), Semi (2nd v 3rd), Grand Final (1st v Semi winner).

- Page: `index.html` (single file, no build step), served by GitHub Pages.
- Data: Supabase table `docs`, set up with `supabase-setup.sql`. Anyone with the link can view and enter scores.
