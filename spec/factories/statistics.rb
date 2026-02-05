# frozen_string_literal: true

FactoryBot.define do
  factory :statistic do
    key { "total_requests" }
    value { 100 }

    factory :total_requests_statistic do
      key { "total_requests" }
      value { 1000 }
    end

    factory :pdf_downloads_statistic do
      key { "pdf_downloads" }
      value { 600 }
    end

    factory :printed_stickers_statistic do
      key { "printed_stickers" }
      value { 400 }
    end
  end
end