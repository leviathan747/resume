# Resume

My resume, written in Markdown (`index.md`) and built with
[Jekyll](https://jekyllrb.com/) into an HTML page plus a PDF. The PDF is
printed from the built page by headless Chrome (`_plugins/pdf.rb`, using the
[Ferrum](https://github.com/rubycdp/ferrum) gem), using the `@media print`
styles in `assets/css/style.css`.

## Building locally

1. Install Ruby 3.3 (pinned in `.ruby-version`), for example with
   `rbenv install`, plus Bundler and Google Chrome.
1. Install the gems:

   ```sh
   bundle install
   ```

1. Build the site and serve it at <http://localhost:4000>, rebuilding the HTML
   and PDF on every change:

   ```sh
   bundle exec jekyll serve
   ```

   To build without serving, run `bundle exec jekyll build`. The output goes to
   `_site/`.

CI renders the PDF in DejaVu Sans. To get the same fonts locally, install them
with `brew install --cask font-dejavu`; otherwise Chrome falls back to
Helvetica.
