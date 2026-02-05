# frozen_string_literal: true

class StickerFulfillmentService
  def self.fulfill(sticker_request)
    new(sticker_request).call
  end

  def initialize(sticker_request)
    @sticker_request = sticker_request
  end

  def call
    case @sticker_request.request_type
    when "pdf"
      # PDF requests are automatically fulfilled
      true
    when "printed_sticker"
      # Printed sticker requests are left pending for manual fulfillment
      true
    else
      false
    end
  end

  private

  attr_reader :sticker_request
end