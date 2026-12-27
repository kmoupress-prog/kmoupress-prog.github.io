# Register selected Research archives before jekyll-archives runs, even with no posts.
Jekyll::Hooks.register :site, :post_read do |site|
  Array(site.data.dig('home', 'research')).each do |series|
    next unless series['show_empty']

    site.categories[series.fetch('category')] ||= []
  end
end
