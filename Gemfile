# frozen_string_literal: true

source 'https://rubygems.org'
gemspec

faraday_version = ENV.fetch('FARADAY_VERSION', '~> 2.12.2')

# Enable us to explicitly pick a Faraday version when running tests
gem 'faraday', faraday_version
gem 'faraday-typhoeus', '~> 1.1.0' unless faraday_version.start_with?("~> 1")
gem 'faye' unless RUBY_PLATFORM == 'java'
gem 'guard-rspec'
gem 'guard-rubocop'
gem 'jruby-openssl', platforms: :jruby
# Enable us to explicitly pick a json version when running tests
gem 'json', ENV.fetch('JSON_VERSION', '~> 2.3')
gem 'rake'
gem 'rspec', '~> 3.13.0'
gem 'rspec-collection_matchers', '~> 1.2.0'
gem 'rspec-its', '~> 2.0.0'
gem 'rspec_junit_formatter', '~> 0.6.0'
gem 'rubocop', '~> 1.93.0'
gem 'simplecov', '~> 0.22.0'
gem 'webmock', '~> 6.0.0'
