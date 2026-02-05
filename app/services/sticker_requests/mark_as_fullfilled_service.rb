# frozen_string_literal: true

class StickerRequests::MarkAsFulfilledService
  def initialize(sticker_request)
    @sticker_request = sticker_request
  end

  def call!
    @sticker_request.update!(status: "fulfilled")
    true
  end
end