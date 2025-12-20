# Google reCAPTCHA v3 configuration
# Set environment variables RECAPTCHA_SITE_KEY and RECAPTCHA_SECRET_KEY

Recaptcha.configure do |config|
  config.site_key = ENV.fetch("RECAPTCHA_SITE_KEY", nil)
  config.secret_key = ENV.fetch("RECAPTCHA_SECRET_KEY", nil)

  # Uncomment the following line if you are using a proxy server
  # config.proxy = 'http://someproxy.com'

  # Skip verification in test environment
  config.skip_verify_env << "test"
  config.skip_verify_env << "development" unless ENV["RECAPTCHA_SITE_KEY"].present?
end