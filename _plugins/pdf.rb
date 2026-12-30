# After each build (including every rebuild under `jekyll serve`), print the
# rendered resume to PDF with headless Chrome. The print styles live in
# assets/css/style.css under @media print.
require 'ferrum'

Jekyll::Hooks.register :site, :post_write do |site|
  html = File.join(site.dest, 'index.html')
  pdf = File.join(site.dest, site.config.fetch('pdf'))

  browser = Ferrum::Browser.new(headless: true, browser_options: { 'no-sandbox' => nil })
  begin
    browser.go_to("file://#{html}")
    browser.pdf(path: pdf, prefer_css_page_size: true)
  ensure
    browser.quit
  end
  Jekyll.logger.info 'PDF:', pdf
end
