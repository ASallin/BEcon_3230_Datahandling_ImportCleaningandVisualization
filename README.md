
# About

Lecture and exercise materials for the SEPS-HSG (University of St. Gallen) course *Data Handling: Import, Cleaning and Visualisation* (BA, Major in Economics).

**Course website:** https://aureliensallin.ch/BEcon_3230_Datahandling_ImportCleaningandVisualization/
(schedule, objectives, and how to use the slides — built from [`index.qmd`](index.qmd), published with `quarto publish gh-pages`)

## Repository structure

### `materialsLecture/`

 - `slides/`: current lecture slide decks (Quarto `.qmd`, rendered locally to `html/`; `pdf/` is filled by a GitHub Action, see [Slide PDFs](#slide-pdfs)). Settings shared by all decks (title, author, theme, size, title-slide template, ...) live in `slides/_quarto.yml`; this includes chunk caching (`cache: true` with `autodep`), so re-renders reuse results from `<deck>_cache/`. Each deck's YAML only keeps its subtitle, date and `echo` options, and can override any shared setting.
 - `code_examples/`: R/Quarto code shown or referenced during lectures
 - `handouts/`: standalone Quarto handouts/notebooks for specific lectures
 - `homework/`: take-home exercises and tutorials tied to specific lectures
 - `lecture_summaries/`: older-format (R Markdown) lecture recap notes
 - `scripts/`: plain R scripts used live during lectures
 - `app_firstlecture/`: the day-one class-survey Shiny apps (form + live dashboard) and the flexdashboard that visualises the results; see [`app_firstlecture/new_app/README.md`](materialsLecture/app_firstlecture/new_app/README.md) for setup

### `materialsExercises/`

Weekly exercise materials, numbered `01_*` through `06_*`, plus `advanced/`. See [`materialsExercises/README.md`](materialsExercises/README.md) for the folder structure within each topic.


## How to get the latest updates?

Open the terminal, type
`git pull`
and hit enter.


## Slide PDFs

The PDFs in `materialsLecture/slides/pdf/` are made by a GitHub Action ([`.github/workflows/slides-pdf.yml`](.github/workflows/slides-pdf.yml)). Do not edit them by hand: they are overwritten.

**What triggers it.** A push to `main` that changes something in `materialsLecture/slides/html/`. So the usual routine is enough: render the deck locally, commit the HTML, push. The Action converts the committed HTML with decktape (one page per slide, all bullets shown) and commits the PDF back to `main` as `github-actions[bot]` ("Update slide PDFs"). Run `git pull` afterwards, or your next push is rejected.

**Which decks.** Only the decks listed under `resources:` in the root `_quarto.yml`, i.e. the ones the website links to. Drafts and old files in `html/` are ignored. A new deck gets a PDF once it is added there. On a push, only the decks whose HTML changed are re-exported.

**Where they go.** `materialsLecture/slides/pdf/<deck>.pdf`, same name as the HTML (e.g. `html/09_EDA_visualization.html` gives `pdf/09_EDA_visualization.pdf`). Students get them with `git pull`, or on GitHub.

**Run it manually** (re-exports every published deck, e.g. after a decktape problem):

- GitHub: repo page > Actions > Slide PDFs > Run workflow (branch `main`).
- Terminal, with the GitHub CLI: `gh workflow run slides-pdf.yml`, then `gh run watch`.

**Troubleshooting.**

- *Nothing happened after a push:* check that the push changed a file in `materialsLecture/slides/html/` and went to `main`. Changing only the `.qmd` does not trigger it: render first.
- *Run failed:* Actions > Slide PDFs > the red run > "Export to PDF" step. Each deck has its own collapsible log; the failing one is marked with an error. The other decks are still exported, but nothing is committed until the run succeeds, so fix and re-run (or run manually).
- *Warning "is in `_quarto.yml` but not in the repo":* the path under `resources:` is wrong or the HTML was not committed.
- *Content cut off at the bottom of a slide:* decktape prints what fits in 1280x720, like the projector. Shorten the slide, or split it.
- *Interactive widgets* (plotly, leaflet, Shiny) print as a static snapshot or as an empty box.
- *Push from the Action rejected:* someone pushed at the same time and the rebase failed. Re-run the workflow.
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
3. **Archive the website.** Run `quarto render`, zip the `_site/` folder (e.g. `site_hs2026.zip`).
4. **Create a GitHub Release** from the tag (repo page > Releases > Draft a new release > choose `hs2026`) and attach `site_hs2026.zip`. Retake students can then download the website as it was.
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
