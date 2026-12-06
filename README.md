
# About

Lecture and exercise materials for the SEPS-HSG (University of St. Gallen) course *Data Handling: Import, Cleaning and Visualisation* (BA, Major in Economics).

**Course website:** https://aureliensallin.ch/BEcon_3230_Datahandling_ImportCleaningandVisualization/
(schedule, objectives, and how to use the slides — built from [`index.qmd`](index.qmd), published with `quarto publish gh-pages`)

## Repository structure

### `materialsLecture/`

 - `slides/`: current lecture slide decks (Quarto `.qmd`, rendered to `html/` and `pdf/`)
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
