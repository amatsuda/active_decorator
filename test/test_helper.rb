# frozen_string_literal: true

$LOAD_PATH.unshift(File.join(File.dirname(__FILE__), '..', 'lib'))
$LOAD_PATH.unshift(File.dirname(__FILE__))
# require logger before rails or Rails 6 fails to boot
require 'logger'
# load Rails first
require 'rails'

# load the plugin
require 'active_decorator'

Bundler.require
begin
  require 'rackup/handler'
  # Work around "uninitialized constant Rack::Handler" on Capybara here: https://github.com/teamcapybara/capybara/blob/0480f90168a40780d1398c75031a255c1819dce8/lib/capybara/registrations/servers.rb#L31
  ::Rack::Handler = ::Rackup::Handler unless defined?(::Rack::Handler)
rescue LoadError
  require 'rack/handler'
end
require 'capybara'
require 'byebug'

# needs to load the app next
require 'rails_app/app'

require 'test/unit/rails/test_help'

# test-unit-rails loads ActionDispatch::SystemTestCase, and test-unit instantiates it while collecting tests.
# Its constructor switches Capybara.current_driver to its driver (:selenium by default), which made all
# integration tests run in headless Chrome. None of the tests need a browser, so stay on rack_test.
ActionDispatch::SystemTestCase.driven_by :rack_test if defined?(ActionDispatch::SystemTestCase)

module DatabaseDeleter
  def setup
    Book.delete_all
    Author.delete_all
    Movie.delete_all
    super
  end
end

Test::Unit::TestCase.send :prepend, DatabaseDeleter

CreateAllTables.up unless ActiveRecord::Base.connection.table_exists? 'authors'
