# Card Match

Cardmaker matching cards, done on the iPad, with data.

- Student tabs, each with their own card sets, reinforcement and progress.
- Matching-to-sample: the sample card at the top, an array of 1 to 5 choices below; the student taps the match.
- All the Cardmaker relationships (picture, word, letter case, number, quantity, number word, shape, color, non-identical pairs) and distractor rules.
- Pictures from ARASAAC or Global Symbols (enter your Global Symbols key in Settings; it is saved only on the iPad, never in these files).
- Data: first-try accuracy per session and per target, prompted sessions, errorless trials, mastery criterion per card set, copy to a spreadsheet.
- Reinforcement: sparkles, bubbles, draw, numbers, letters, on FR, VR, FI, VI or end-of-session schedules.
- Prompts: each card set can check prompts (on the correct card, on the wrong cards, position, pointing, model), each with a strength slider where it fits. They show immediately, after a 1-10 second delay, or only after a wrong answer. A trial is prompted when a prompt was showing at the student's first touch, so a correct tap before a delayed prompt appears counts as independent. Prompted trials don't count toward mastery and show as open dots on the graph. The prompts and timing are saved with each trial and included in Copy data. Moving prompts hold still when Reduce Motion is on.
- Hold the lock in the corner for 3 seconds to leave a session.

## Sync between devices

Card Match can keep home, school and the iPad in sync through a **second, private** GitHub repository (for example `CardMatch-data`) that only holds data. Setup is in the app under **⚙️ Settings, sync and backup → Sync between devices**, with step-by-step instructions for making the private repo and a fine-grained token limited to it (Contents: Read and write).

- The token is saved only on each device. It is never stored in this repo, the data repo, or backups.
- The app refuses to sync to a public repository.
- Sessions from every device are kept; for edits to the same card set, the newest one wins.
- Without internet, everything still works and syncs the next time it can.

Without sync, data stays on each device; **Export backup / Import backup** moves it by hand.

## Put it on GitHub Pages

1. Create a new public repository (for example `CardMatch`).
2. Upload every file in this folder to the top level.
3. **Settings → Pages**: *Deploy from a branch*, `main`, `/ (root)`, save.
4. It's live at `https://YOUR-USERNAME.github.io/CardMatch/` in a minute or two.

On the iPad: open it in Safari, **Share → Add to Home Screen**, and use Guided Access.

## Updating

Replace `index.html` and bump the version number in `sw.js` (for example `cardmatch-v11` to `cardmatch-v12`) so iPads clean out the old cache. The app files are fetched from the network first, so updates show up as soon as the iPad is online.

## Pictures from the photo library

`photos/index.json` lists which photos belong to each word. After adding or renaming photos, rebuild it:

```powershell
powershell -File build-photo-index.ps1
```

`apple.jpg`, `apple-2.jpg` and `apple-3.jpg` are all filed under "apple".

## The Parachute and Data Hub

Finished sessions are sent to The Parachute's Google Sheet automatically, with no setup on the iPad. The web-app link (`PC_ENDPOINT`) and key (`PC_KEY`) are near the bottom of `index.html`, and the key must match `KEY` in The Parachute's `Code.gs`. A session waits on the device if the internet is down and is sent when it's back.

ARASAAC pictograms: Sergio Palao, ARASAAC (arasaac.org), Government of Aragón, CC BY-NC-SA.
