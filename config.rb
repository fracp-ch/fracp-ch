# Middleman Configuration
# https://middlemanapp.com/basics/configure/

# Activate and configure extensions
# On the HTTPS dev URL (mise.toml), browsers only allow a plain WebSocket to loopback.
if ENV['WEB_PORT']
  activate :livereload, host: '127.0.0.1', port: ENV['WEB_PORT'].to_i + 10_000
else
  activate :livereload
end

# Tilt 2.9+ registers ".html.erb" as its own extension, so pages no longer
# fall through to the ".erb" template Middleman installs. That template sets
# __in_erb_template, which block helpers need in order to emit their tags.
# Without this, `<% link_to ... do %>` on .html.erb pages drops the <a>.
after_configuration do
  Tilt.prefer(::Middleman::Renderers::ERb::Template, 'html.erb')
end

# Layouts
set :layout, :default

# Paths
set :css_dir, 'assets/css'
set :js_dir, 'assets/js'
set :images_dir, 'assets/images'

# Build-specific configuration
configure :build do
  # Minify CSS on build
  activate :minify_css

  # Minify Javascript on build
  activate :minify_javascript

  # Enable cache buster
  activate :asset_hash
end

# Site settings
set :site_title, 'FRACP - Fédération Romande d\'Agriculture Contractuelle de Proximité'
set :site_email, 'info@fracp.ch'
set :map_url, 'https://map.fracp.ch'

# Pretty URLs (directory indexes)
activate :directory_indexes

# Helpers
helpers do
  def site_title
    config[:site_title]
  end

  def site_email
    config[:site_email]
  end

  def map_url
    config[:map_url]
  end

  def current_year
    Time.now.year
  end

  def active_link_class(path)
    current_page.path == path ? 'active' : ''
  end
end
