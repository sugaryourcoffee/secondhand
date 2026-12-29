source 'https://rubygems.org'

gem 'bigdecimal', '1.3.5' # <- due to Ruby 2.7.0
gem 'bootstrap-sass', '~> 2.3.1.0'
gem 'bootstrap-will_paginate', '~> 1.0.0'
gem 'faker', '~> 1.5.0'
gem 'net-ssh', '~> 6.1.0' # 2.9.2'
gem 'prawn', '~> 1.3.0'
gem 'prawn-table', '~> 0.2.2'
gem 'rails', '4.2.11.3'
gem 'syc-barcode', '~> 0.0.3'
gem 'turbolinks'
gem 'will_paginate', '~> 3.3.0'
# SYC extension in order to make JavaScript links active after page load
gem 'jquery-turbolinks'

# [SYC] update to 2.8.1 as 2.8.0 calls an undefined method smtp.disable_starttls_auto
gem 'mail', '~> 2.8', '>= 2.8.1'

group :development, :test do
  gem 'rspec-rails', '~> 3.9'
  gem 'ruby-lsp', require: false
  gem 'sqlite3', '~> 1.3.6'
end

group :development do
  gem 'annotate', '~> 2.5.0'
  gem 'guard-rspec', '~> 4.6'
  gem 'neovim', require: false
  gem 'web-console', '~> 2.0'
end

group :test do
  gem 'capybara', '~> 3.33'
  gem 'cucumber-rails', '1.2.1', require: false
  gem 'database_cleaner', '1.5.0'
  gem 'factory_girl_rails', '1.4.0'
  gem 'ffi', '1.16.3' # Compatible with Ruby 2.7 and its RubyGems version
  gem 'guard-spork', '~> 2.1'
  gem 'libnotify', '~> 0.9.4'
  gem 'rb-inotify', '~> 0.9.0'
  gem 'selenium-webdriver'
  gem 'spork', '~> 0.9'
end

gem 'coffee-rails', '~> 4.0.0'
gem 'sass-rails',   '~> 4.0.2'
gem 'uglifier', '>= 1.3.0'

gem 'best_in_place'
gem 'gritter', '~> 1.2.0'
gem 'jquery-rails'

# To use ActiveModel has_secure_password
gem 'bcrypt', '~> 3.1.7'

# To use Jbuilder templates for JSON
# gem 'jbuilder'

# Use unicorn as the app server
# gem 'unicorn'

# Deploy with Capistrano
# gem 'rvm-capistrano', '~> 1.5.6'
gem 'capistrano'

# To use debugger
# gem 'debugger'

group :production do
  gem 'mysql2', '~> 0.5.3'
end
