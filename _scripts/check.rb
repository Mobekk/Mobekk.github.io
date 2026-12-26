require "nokogiri"
require "uri"

Dir.chdir(ARGV.fetch(0, "_site")) do
  %w[index.html about/index.html 404.html CNAME].each do |file|
    abort "Missing #{file}" unless File.file?(file)
  end

  %w[feed.xml sitemap.xml].each do |file|
    Nokogiri::XML(File.read(file)) { |config| config.strict.nonet }
  end

  Dir.glob("**/*.html").each do |file|
    page = Nokogiri::HTML(File.read(file))
    abort "#{file} needs one h1" unless page.css("h1").size == 1
    page.css("a[href], img[src], link[href]").each do |node|
      url = node["href"] || node["src"]
      next if url.match?(%r{\A([a-z]+:|//|#)}i)

      path = URI.join("https://mobekk.blog/#{file}", url).path.delete_prefix("/")
      path = "index.html" if path.empty?
      path = File.join(path, "index.html") if File.directory?(path)
      abort "#{file} links to missing #{url}" unless File.file?(path)
    end
  end
end
puts "Site checks passed"
