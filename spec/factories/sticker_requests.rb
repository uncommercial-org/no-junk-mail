# frozen_string_literal: true

FactoryBot.define do
  factory :sticker_request do
    city { "Vancouver" }
    province { "BC" }
    quantity { 1 }
    status { "pending" }
    ip_address { "192.168.1.1" }
    recaptcha_score { 0.9 }
    pii_deleted { false }

    factory :pdf_sticker_request do
      request_type { "pdf" }
    end

    factory :printed_sticker_request do
      request_type { "printed_sticker" }
      email { "user@example.com" }
      name { "John Smith" }
      address_line1 { "123 Main Street" }
      address_line2 { "Apt 4B" }
      postal_code { "V6B 1A1" }
    end

    factory :fulfilled_sticker_request do
      status { "fulfilled" }
      pii_deleted { true }
    end

    factory :failed_sticker_request do
      status { "failed" }
    end
  end
end