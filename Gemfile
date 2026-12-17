source "https://rubygems.org"

gem "rails", "=7.1.6"
gem "sprockets", "~> 3.4" # sprockets 4.x needs more changes: https://stackoverflow.com/questions/58339607
gem "bootstrap", "=5.3.8"
gem "logger"
gem "mysql2", ">= 0.5.6"
gem "icu_tournament", ">= 1.12.0"
gem "icu_utils", ">= 1.3.2"
gem "icu_ratings"
gem "icu_name", ">= 1.2.5"
gem "whenever", :require => false
gem "redcarpet"
gem "nokogiri"
gem "cancancan"
gem "jquery-rails"
gem "jquery-ui-rails"
gem "turbo-rails", "~> 1.5"
gem "stimulus-rails", "~> 1.3"
gem "rack-mini-profiler"
gem "haml-rails"
gem "sassc-rails"
gem "coffee-rails"
gem "terser", "~> 1.2.6"
gem "mini_racer"
gem "jbuilder"
gem "mime-types"
gem "public_suffix"
gem "parallel"

gem "nio4r"
# caxlsx 4.2.0: the newest release that accepts rubyzip 1.x (4.3.0+ requires rubyzip >= 2.4, which icu_tournament's rubyzip ~> 1.1 rules out).
# axlsx 1.3.6 uses Regexp.new(pattern, 'n'), which Ruby 3.2 rejects.
gem "caxlsx", "~> 4.2.0"
# Legacy gem for axlsx which requires rubyzip <= 0.9.9. No longer needed by caxlsx; candidate for removal in Stage 8.
gem "zip-zip"

group :development do
  gem "capistrano-rails", "~> 1.1"
  gem "ed25519"
  gem "bcrypt_pbkdf"
  # Include capistrano-ssh-doctor to check for ssh errors running capistrano
  # gem 'capistrano-ssh-doctor', '~> 1.0'
  gem "wirble"
  gem "rufo", "0.17.1"
end

group :test, :development do
  gem "rspec-rails"
  gem "capybara", "~> 3.36.0"
  gem "selenium-webdriver", "~> 4.4.0"
  gem "webdrivers"
  gem "launchy"
  gem "factory_bot_rails"
  gem "faker"
  gem "database_cleaner"
  gem "rubocop-rspec"
  gem "rubocop"
  gem "simplecov", require: false
  gem "bundler-audit", require: false
  gem "rails-controller-testing"
end
