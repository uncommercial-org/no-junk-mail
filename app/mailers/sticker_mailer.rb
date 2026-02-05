class StickerMailer < ApplicationMailer
  def printed_sticker(sticker_request)
    @sticker_request = sticker_request
    mail(to: @sticker_request.email, subject: "Your No Junk Mail Sticker is on its way!")
  end
end