# frozen_string_literal: true

FactoryBot.define do
  factory :site_setting do
    key { "default_country" }
    value { "CA" }

    factory :site_name_setting do
      key { "site_name" }
      value { "No Junk Mail" }
    end

    factory :contact_email_setting do
      key { "contact_email" }
      value { "hello@example.com" }
    end
  end
end