require File.expand_path('../boot', __FILE__)

require 'rails/all'

Bundler.require(*Rails.groups)

module Lab2
  class Application < Rails::Application
    # Отключаем сессии — чтобы избежать ошибки с MessageEncryptor
    config.middleware.delete ActionDispatch::Session::CookieStore
    config.middleware.delete ActionDispatch::Cookies
    config.session_store :cookie_store, key: '_toy_app_session'
    config.active_record.raise_in_transactional_callbacks = true
  end
end
