# frozen_string_literal: true

source "https://gem.coop"

%w[rspec rspec-core rspec-expectations rspec-mocks rspec-support].each do |lib|
  gem lib, :path => File.expand_path("../#{lib}", __FILE__)
end

group :coverage do
  gem 'simplecov'
end

gem "diff-lcs", ENV.fetch("DIFF_LCS_VERSION", RUBY_VERSION.to_f > 3.2 ? "> 2.0.0" : "~> 1.6.0")

### deps for rdoc.info
group :documentation do
  gem 'github-markup', :platform => :mri
  gem 'redcarpet', :platform => :mri
  # Webrick extracted from Ruby 3.0.0, required by Yard
  gem 'webrick', '~> 1.9.1', :require => false
  gem 'yard', '~> 0.9.24', :require => false
end

#
# Support for gems extracted in Ruby versions
#

gem 'bigdecimal', :require => false if RUBY_VERSION.to_f >= 3.3
gem 'drb', :require => false if RUBY_VERSION.to_f >= 3.3
gem 'tsort', '0.1.0' if RUBY_VERSION.to_f < 3.1

#
# Tooling / our testing
#

gem 'aruba', '>= 2.3.3', '< 4.0.0'
gem 'coderay' # syntax highlighting
gem 'cucumber', '>= 9.2.1'
gem 'prism' # to check snippet extraction et al
gem 'rake', '>= 13.0.0'
gem "thread_order", "~> 1.1.0"

# No need to run rubocop on earlier versions
gem "rubocop", "~> 1.80" if RUBY_VERSION >= '3.3' && RUBY_ENGINE == 'ruby'

#
# Other test tools for integration tests
#

gem 'flexmock', '~> 0.9.0'
gem 'minitest', '~> 5.15'
gem 'mocha', '~> 0.13.0'
gem 'rr', '~> 3.0'
gem 'test-unit', '~> 3.0'

eval File.read('Gemfile-custom') if File.exist?('Gemfile-custom')
