# Professional Portfolio

Personal portfolio site for Lawrence Arciniegas — Software Developer, Kristianstad, Sweden.

## Stack

Vanilla HTML, CSS and JavaScript. No build step, no dependencies, no framework runtime.
Deploys as static files to Vercel, Netlify or GitHub Pages as-is.

## Structure

```
index.html      Single-page site: hero, projects, experience, skills,
                certifications, about, contact
styles.css      Design tokens + all component styles
main.js         Scroll reveal, sticky-nav state, active-section highlighting
favicon.svg     Monogram favicon
cv/             Compiled CV PDF served by the download buttons
sync-cv.sh      Copies the built PDF from the CV repo into cv/
design-system/  Generated design system reference (ui-ux-pro-max)
```

## Updating the CV

The general CV is built separately. The public website serves
only the reviewed PDF, on the same origin. Copy only the approved general CV, never private application materials.

After rebuilding and reviewing the general CV:

```bash
CV_PDF=/path/to/main.pdf ./sync-cv.sh
```

Commit the synced PDF with the corresponding website change.

## Run locally

```bash
npx serve .
```

## Design

Minimalism / Swiss style. Monochrome: a single neutral scale on a white background,
no chroma anywhere — black is the only accent. Structure is carried by hairline rules,
whitespace and type weight rather than colour or fills.
Type: IBM Plex Sans with JetBrains Mono for metadata and labels.
The live token set is the `:root` block at the top of `styles.css` — that is the source
of truth. `design-system/lawrence-arciniegas-portfolio/MASTER.md` is the generated
starting point from the ui-ux-pro-max skill; its pattern, typography and effects still
apply, but its palette was a dark scheme and has been deliberately overridden with the
monochrome light one.

## Accessibility

- Skip link, visible focus rings, semantic landmarks and heading order
- All 267 text elements verified at or above WCAG AA contrast (4.5:1 body, 3:1 large)
- 44px minimum touch targets
- `prefers-reduced-motion` respected
- Fully functional without JavaScript

## Author

Lawrence Arciniegas — [GitHub](https://github.com/larrymijo) · [LinkedIn](https://www.linkedin.com/in/lawrence-arciniegas-245a7b19a)
