module Api
  module V1
    class StatisticsController < ApplicationController
      skip_before_action :verify_authenticity_token

      def index
        stats = Statistic.all_stats

        render json: {
          total_requests: stats[:total_requests],
          pdf_downloads: stats[:pdf_downloads],
          printed_stickers: stats[:printed_stickers],
          co2_saved_kg: stats[:co2_saved_kg],
          updated_at: stats[:updated_at]&.iso8601
        }
      end
    end
  end
end