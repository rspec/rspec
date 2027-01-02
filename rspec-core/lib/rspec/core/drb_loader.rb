module RSpec
  module Core
    # @private
    class DRbLoadError < StandardError; end

    # @private
    # Loads DRb on demand, raising a dedicated error when it is unavailable.
    class DRbLoader
      def self.load!(feature)
        require 'drb/drb'
        require 'drb/acl'
        true
      rescue LoadError
        raise DRbLoadError,
              "The `drb` gem is required to #{feature}, but it could not be loaded. " \
              "Add the following to your Gemfile next to RSpec dependency: " \
              "`gem 'drb', require: false`"
      end
    end
  end
end
