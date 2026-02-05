# frozen_string_literal: true

class StickerRequests::FulfillmentService
  def initialize(sticker_request)
    @sticker_request = sticker_request
  end

  def call
    {
      mark_as_fulfilled: marked_as_fulfilled,
      send_email: email_sent,
      clear_pii: pii_cleared
    }
  end

  private

  def marked_as_fulfilled
    MarkAsFulfilledService.new(@sticker_request).call!
    true
  rescue StandardError => e
    Rails.logger.error("Failed to mark sticker request ##{@sticker_request.id} as fulfilled: #{e.message}")
    false
  end

  def email_sent
    StickerMailer.printed_sticker(@sticker_request).deliver_now
    true
  rescue StandardError => e
    Rails.logger.error("Failed to sent email for sticker request ##{@sticker_request.id} with error: #{e.message}")
    false
  end

  def pii_cleared
    ClearPiiService.new(@sticker_request).call!
    true
  rescue StandardError => e
    Rails.logger.error("Failed to clear PII for sticker request ##{@sticker_request.id} with error: #{e.message}")
    false
  end
end