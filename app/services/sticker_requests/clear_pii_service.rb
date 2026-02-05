# frozen_string_literal: true

class StickerRequests::ClearPiiService
  def initialize(sticker_request)
    @sticker_request = sticker_request
  end

  def call!
    return true if @sticker_request.pii_deleted?

    # keep city and province for statistical purposes
    @sticker_request.update!(
      email: nil,
      name: nil,
      address_line1: nil,
      address_line2: nil,
      postal_code: nil,
      pii_deleted: true
    )
    true
  end
end