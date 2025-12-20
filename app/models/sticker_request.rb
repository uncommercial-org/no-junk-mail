class StickerRequest < ApplicationRecord
  # Request types
  REQUEST_TYPES = %w[pdf printed_sticker].freeze
  STATUSES = %w[pending sent fulfilled].freeze

  # Validations
  validates :request_type, presence: true, inclusion: { in: REQUEST_TYPES }
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :quantity, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 10 }

  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }, if: :printed_sticker?
  validates :name, presence: true, if: :printed_sticker?
  validates :address_line1, presence: true, if: :printed_sticker?
  validates :city, presence: true
  validates :postal_code, presence: true, if: :printed_sticker?
  validates :province, presence: true

  # Scopes
  scope :pending, -> { where(status: "pending") }
  scope :sent, -> { where(status: "sent") }
  scope :fulfilled, -> { where(status: "fulfilled") }
  scope :pdf_requests, -> { where(request_type: "pdf") }
  scope :printed_sticker_requests, -> { where(request_type: "printed_sticker") }
  scope :with_pii, -> { where(pii_deleted: false) }
  scope :recent, -> { order(created_at: :desc) }

  # Callbacks
  after_create :increment_statistics

  # Instance methods
  def pdf?
    request_type == "pdf"
  end

  def printed_sticker?
    request_type == "printed_sticker"
  end

  def mark_as_sent!
    update!(status: "sent")
    clear_pii! if pdf?
  end

  def mark_as_fulfilled!
    update!(status: "fulfilled")
    clear_pii!
  end

  # Clear PII but retain city and IP address for statistics
  def clear_pii!
    return if pii_deleted?

    update!(
      email: nil,
      name: nil,
      address_line1: nil,
      address_line2: nil,
      postal_code: nil,
      province: nil,
      pii_deleted: true
    )
  end

  private

  def increment_statistics
    Statistic.increment!(:total_requests)
    if pdf?
      Statistic.increment!(:pdf_downloads)
    else
      Statistic.increment!(:printed_stickers)
    end
  end
end