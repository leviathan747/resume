# Wrap each run of content between horizontal rules (`------` in index.md) in
# a <section class="keep-together"> so the print styles can keep a heading,
# its subheading and everything under it on one page in the PDF.
Jekyll::Hooks.register :pages, :post_convert do |page|
  next unless page.output_ext == '.html'

  parts = page.content.split(%r{^<hr\s*/?>\s*$})
  page.content = parts.map { |part|
    "<section class=\"keep-together\">\n#{part.strip}\n</section>\n"
  }.join("\n<hr />\n\n")
end
