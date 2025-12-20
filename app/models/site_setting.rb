class SiteSetting < ApplicationRecord
  validates :key, presence: true, uniqueness: true

  class << self
    def get(key)
      find_by(key: key)&.value
    end

    def set(key, value)
      setting = find_or_create_by!(key: key)
      setting.update!(value: value)
      setting.value
    end

    # Convenience methods for common settings
    def default_country
      get("default_country") || ENV.fetch("DEFAULT_COUNTRY", "CA")
    end

    def site_name
      get("site_name") || ENV.fetch("SITE_NAME", "No Junk Mail")
    end

    def contact_email
      get("contact_email") || ENV.fetch("CONTACT_EMAIL", "hello@example.com")
    end

    def pdf_file_path
      get("pdf_file_path") || ENV.fetch("PDF_FILE_PATH", "public/stickers/no-junk-mail.pdf")
    end
  end
end