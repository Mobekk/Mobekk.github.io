# Mobekk.blog

A personal security blog built with Jekyll and GitHub Pages.

## Local preview

Use Ruby 3.4 and Bundler. Run these commands from the repository root.

```sh
gem install bundler -v 2.7.2
bundle config set --local path vendor/bundle
bundle install
bundle exec jekyll serve
```

Open http://localhost:4000/. Edit the source files, since Jekyll regenerates _site on each build.

## Writing

Add a Markdown file under `_posts/YYYY-MM-DD-slug.md` with
`layout: post` and a title in YAML front matter. Optional fields include
`excerpt`, `tags`, `image`, `image_alt`, and `read_time` in minutes.
Reading time defaults to 220 words per minute. Changing a published
post’s date, filename or categories can change its URL.

## Maintenance

Run `bundle update` to refresh dependencies and review the changes to
`Gemfile.lock`. Keep installed gems and local Bundler settings out of Git.
Run the same checks as CI before publishing.

```sh
JEKYLL_ENV=production bundle exec jekyll build --safe --strict_front_matter
python3 scripts/check_site.py _site
python3 scripts/test_templates.py
```
