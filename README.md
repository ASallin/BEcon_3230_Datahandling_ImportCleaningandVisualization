
# About

Lecture and exercise materials for the SEPS-HSG (University of St. Gallen) course *Data Handling: Import, Cleaning and Visualisation* (BA, Major in Economics).

**Course website:** https://aureliensallin.ch/BEcon_3230_Datahandling_ImportCleaningandVisualization/
(schedule, objectives, and how to use the slides — built from [`index.qmd`](index.qmd), published with `quarto publish gh-pages`)

## Repository structure

### `materialsLecture/`

 - `slides/`: current lecture slide decks (Quarto `.qmd`, rendered locally to `html/`; PDFs are made by a GitHub Action on the `pdf` branch, see [Slide PDFs](#slide-pdfs)). Settings shared by all decks (title, author, theme, size, title-slide template, ...) live in `slides/_quarto.yml`; this includes chunk caching (`cache: true` with `autodep`), so re-renders reuse results from `<deck>_cache/`. Each deck's YAML only keeps its subtitle, date and `echo` options, and can override any shared setting.
 - `code_examples/`: R/Quarto code shown or referenced during lectures
 - `handouts/`: standalone Quarto handouts/notebooks for specific lectures
 - `homework/`: take-home exercises and tutorials tied to specific lectures
 - `lecture_summaries/`: older-format (R Markdown) lecture recap notes
 - `scripts/`: plain R scripts used live during lectures
 - `app_firstlecture/`: the day-one class-survey Shiny apps (form + live dashboard) and the flexdashboard that visualises the results; see [`app_firstlecture/new_app/README.md`](materialsLecture/app_firstlecture/new_app/README.md) for setup

### `materialsExercises/`

Weekly exercise materials, numbered `01_*` through `06_*`, plus `advanced/`. See [`materialsExercises/README.md`](materialsExercises/README.md) for the folder structure within each topic.


## How to get the latest updates?

Open the terminal, type `git pull` and hit enter.


## Slide PDFs

A GitHub Action ([`.github/workflows/slides-pdf.yml`](.github/workflows/slides-pdf.yml)) turns the committed slide HTML into PDFs (one page per slide, all bullets shown) with decktape. The PDFs are **not** on `main`: they live on a separate branch, `pdf`, which only ever holds the latest version of each PDF. Every run overwrites that branch, so old versions are not kept and the repository does not grow.

**What triggers it.** A push to `main` that changes something in `materialsLecture/slides/html/`. The usual routine is enough: render the deck locally, commit the HTML, push. Only the decks whose HTML changed are re-exported; the other PDFs on `pdf` stay as they are. Nothing is pushed to `main`, so no `git pull` is needed afterwards.

**Which decks.** Only the decks listed under `resources:` in the root `_quarto.yml`, i.e. the ones the website links to. Drafts and old files in `html/` are ignored, and a PDF disappears from `pdf` when its deck is removed from that list.

**Where they go.** Branch `pdf`, file `<deck>.pdf` (same name as the HTML). Link to it with
`https://github.com/ASallin/BEcon_3230_Datahandling_ImportCleaningandVisualization/raw/pdf/<deck>.pdf`,
e.g. `.../raw/pdf/11_wrapup.pdf`. To see all of them: repo page > branch menu > `pdf`.

**Run it manually.**

- GitHub: repo page > Actions > Slide PDFs > Run workflow (branch `main`). Type a deck name (e.g. `11_wrapup`) to export only that one, or leave it empty to re-export every published deck.
- Terminal, with the GitHub CLI: `gh workflow run slides-pdf.yml -f deck=11_wrapup` (or without `-f ...` for all), then `gh run watch`.

**Troubleshooting.**

- *Nothing happened after a push:* check that the push changed a file in `materialsLecture/slides/html/` and went to `main`. Changing only the `.qmd` does not trigger it: render first.
- *Run failed:* Actions > Slide PDFs > the red run. In "Export to PDF" each deck has its own collapsible log; the failing one is marked with an error. If one deck fails, nothing is published (the `pdf` branch keeps the previous PDFs): fix and run it again.
- *"is not a published deck":* the deck name typed in a manual run is not under `resources:` in `_quarto.yml`. Use the file name without `.html`.
- *Warning "is in `_quarto.yml` but not in the repo":* the path under `resources:` is wrong or the HTML was not committed.
- *Content cut off at the bottom of a slide:* decktape prints what fits in 1280x720, like the projector. Shorten the slide, or split it. Folded code ("Show code") stays folded in the PDF.
- *Interactive widgets* (plotly, leaflet, Shiny) print as a static snapshot or as an empty box.
- *Do not* commit to the `pdf` branch or protect it with a rule: the Action force-pushes it.
- *Test locally* (needs Node.js): `npx decktape reveal --size 1280x720 materialsLecture/slides/html/11_wrapup.html test.pdf`

Students can still print a deck themselves with `?print-pdf` (see the website).


## Previous editions

`main` always holds the current edition. Each past edition is frozen as a Git tag named after the semester (`hs2026` = autumn semester 2026), with a matching GitHub Release.

To look at the materials of a past edition:

```bash
git fetch --tags
git switch --detach hs2026
```

Go back to the current materials with `git switch main`.


## Archiving an edition (maintainer checklist)

Do this once per year, after the exam and its grading, when `main` is final.

1. **Make sure everything is committed and pushed.** Slides rendered to `materialsLecture/slides/html/`, scripts, exercises, `index.qmd`. Work branches merged into `main`.
2. **Tag the edition:**
   ```bash
   git switch main
   git pull
   git tag -a hs2026 -m "Data Handling, autumn semester 2026, as taught"
   git push origin hs2026
   ```
3. **Archive the website and the PDFs.** Zip the published website (branch `gh-pages`) and the slide PDFs (branch `pdf`). Both branches are overwritten next year, and the website only links to the PDFs, so they need their own zip. If the website is not up to date, run `quarto publish gh-pages` first.
   ```bash
   git fetch origin
   git archive --format=zip -o ../site_hs2026.zip origin/gh-pages
   git archive --format=zip -o ../pdfs_hs2026.zip origin/pdf
   ```
   Open `site_hs2026.zip` and check that the slides are in it (about 150 MB in 2026). Do not zip `_site/`: if `quarto render` stops partway, the folder is incomplete.
4. **Create a GitHub Release** from the tag and attach both zips. Retake students can then download the website as it was.
   ```bash
   gh release create hs2026 ../site_hs2026.zip ../pdfs_hs2026.zip --verify-tag --title "Data Handling HS 2026" --notes "Course materials as taught in autumn semester 2026. Unzip site_hs2026.zip and open index.html."
   ```
   To replace a file later: `gh release upload hs2026 ../site_hs2026.zip --clobber`.
5. **Start the next edition on `main`** (update dates in `index.qmd`, `_quarto.yml` resources, slide YAML dates).

**Fixing an old edition** (e.g. a slide error before a retake exam): branch from the tag, fix, then tag again with a suffix.

```bash
git switch -c fix-hs2026 hs2026
# ...fix, commit...
git tag -a hs2026.1 -m "HS 2026, corrected for retake"
git push origin fix-hs2026 hs2026.1
```

Never move or delete an existing tag: it is the record of what was taught.

**Earlier editions (2023–2025)** live in the previous repository `ASallin/datahandling-lecture2023` (branches `2024`, `2025`).


# How to contribute

- Open issues:
  - report bugs and typos
  - suggest enhancements
