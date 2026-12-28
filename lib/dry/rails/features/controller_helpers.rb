# frozen_string_literal: true

module Dry
  module Rails
    module Features
      # Controller helpers
      #
      # @api public
      module ControllerHelpers
        # Return a component from the application container
        #
        # @example
        #   def index
        #     users = resolve("users.index").(safe_params[:query])
        #     render json: users
        #   end
        #
        # @param key [Symbol, String] The component key
        #
        # @return [Object]
        #
        # @raise Dry::Container::Error
        #
        # @api public
        def resolve(key)
          container[key]
        end

        # Return the application container
        #
        # @return [Dry::Rails::Container]
        #
        # @api public
        def container
          Railtie.container
        end

        if ::Rails.gem_version >= Gem::Version.new("7.1")
          # Rails 7.1 added arguments to ActionController::Base#initialize, which
          # dry-auto_inject cannot recognize as a pass-through. It then defines an
          # initialize that forwards arguments to ActionView::Rendering#initialize,
          # which takes none and raises ArgumentError. A zero-argument initialize
          # here makes dry-auto_inject use its keyword variant instead.
          #
          # @api private
          # rubocop:disable Lint/UselessMethodDefinition
          def initialize
            super
          end
          # rubocop:enable Lint/UselessMethodDefinition
        end
      end
    end
  end
end
