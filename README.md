# Compact Tractor Fit Guide: starter repo

Static Hugo site. Pages are Markdown, tables come from CSV files in `assets/data/`. No database, no CMS, no plugins.

## Run it locally (free)

1. Install Hugo (extended not required): https://gohugo.io/installation/
   - macOS: `brew install hugo` Windows: `winget install Hugo.Hugo.Extended` Linux: download from GitHub releases
2. In this folder run `hugo server` and open http://localhost:1313
3. Edit a CSV or Markdown file and the page refreshes.

## Put it on GitHub (private)

```
git init
git add .
git commit -m "Initial site"
git branch -M main
git remote add origin git@github.com:YOURNAME/tractor-ref.git   # create an empty PRIVATE repo first
git push -u origin main
```

## Deploy on Cloudflare Pages (free)

Workers & Pages > Create > Pages > Connect to Git, pick the repo, then:

- Framework preset: Hugo (or None)
- Build command: `hugo --gc --minify`
- Build output directory: `public`
- Environment variable: `HUGO_VERSION` = the version printed by `hugo version` (for example `0.139.0`)

Then add your custom domain and set `baseURL` in `hugo.toml` to it. Netlify works the same way (same build command and `public`, and `HUGO_VERSION` as an environment variable).

## How the data works

- `assets/data/implements.csv` and `assets/data/loader-fit.csv` feed the tables via `{{< csvtable file="data/implements.csv" >}}`.
- **Private columns never render:** `id`, `source`, `affiliate_url` (the last becomes a "Check price" link).
- `payload_at_24in_lb` is calculated at build time, so leave it blank in the CSV.
- **The build fails** if a number column holds text, or `last_checked` is not `YYYY-MM-DD`.
- While any row's `source` starts with `VERIFY`, the page shows a red "Sample data" warning. Replace the source with a real one (for example `Kubota B2650 spec sheet, 2026`) to clear it.
- The "Last verified" line on each table is the newest `last_checked` in that CSV. Only update a row's date when you actually re-checked it.

## Adding a table

1. Put `something.csv` in `assets/data/` with a `last_checked` column.
2. Add friendly headings under `[params.labels]` in `hugo.toml` if you want them.
3. Use the shortcode in a Markdown page.

## Going live checklist for a draft page

Remove `noindex: true` and the `sitemap: disable` block from its front matter.

## Routine

- Monthly: `scripts/backup.sh`, then copy the zip off this computer.
- Quarterly: run a link checker (`lychee https://yourdomain.com` after installing lychee) and spot-check 10 rows against manuals.
- Use `LATER.md` for ideas outside scope.
