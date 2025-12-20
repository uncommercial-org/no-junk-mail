class Statistic < ApplicationRecord
  # Standard statistics keys
  KEYS = %w[total_requests pdf_downloads printed_stickers].freeze

  validates :key, presence: true, uniqueness: true
  validates :value, presence: true, numericality: { greater_than_or_equal_to: 0 }

  class << self
    def get(key)
      find_by(key: key)&.value || 0
    end

    def set(key, value)
      stat = find_or_initialize_by(key: key)
      stat.value = value
      stat.save!
      value
    end

    def increment!(key, amount = 1)
      stat = find_or_initialize_by!(key: key)
      stat.value ||= 0
      stat.with_lock do
        stat.value += amount
        stat.save!
      end
      stat.value
    end

    def decrement!(key, amount = 1)
      stat = find_or_initialize_by!(key: key)
      stat.value ||= 0
      stat.with_lock do
        new_value = [stat.value - amount, 0].max
        stat.value = new_value
        stat.save!
      end
      stat.value
    end

    def all_stats
      {
        total_requests: get(:total_requests),
        pdf_downloads: get(:pdf_downloads),
        printed_stickers: get(:printed_stickers),
        trees_saved: calculate_trees_saved,
        updated_at: maximum(:updated_at)
      }
    end

    def calculate_trees_saved
      (get(:total_requests) * 0.5).round(1)
    end
  end
end