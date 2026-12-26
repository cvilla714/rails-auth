require_relative 'boot'

require 'rails'
require 'active_support/core_ext/integer/time'
require 'active_record/railtie'
require 'action_controller/railtie'

Bundler.require(*Rails.groups)

module RailsAuth
  class Application < Rails::Application
    config.load_defaults 8.1
    config.api_only = true

    # The React app reaches this API through its own address, so the cookie stays on one site
    config.session_store :cookie_store, key: '_authentication_app', expire_after: 1.day,
                                        same_site: :lax, secure: Rails.env.production?
    config.middleware.use ActionDispatch::Cookies
    config.middleware.use config.session_store, config.session_options
  end
end
