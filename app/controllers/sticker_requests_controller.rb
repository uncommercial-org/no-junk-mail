class StickerRequestsController < ApplicationController
  before_action :verify_recaptcha, only: :create

  def new
    @sticker_request = StickerRequest.new
    @sticker_request.quantity = 1
  end

  def create
    @sticker_request = StickerRequest.new(sticker_request_params)
    @sticker_request.ip_address = request.remote_ip
    @sticker_request.recaptcha_score = @recaptcha_score

    if @sticker_request.save
      StickerFulfillmentService.fulfill(@sticker_request)
      if @sticker_request.request_type == "pdf"
        redirect_to pdf_success_sticker_requests_path
      else
        redirect_to mail_success_sticker_requests_path
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def pdf_success
  end

  def mail_success
  end

  private

  def sticker_request_params
    params.require(:sticker_request).permit(
      :request_type,
      :email,
      :name,
      :address_line1,
      :address_line2,
      :city,
      :postal_code,
      :province,
      :quantity
    )
  end

  def verify_recaptcha
    if Rails.env.production? || ENV["RECAPTCHA_SITE_KEY"].present?
      success = verify_recaptcha?(action: "sticker_request", minimum_score: 0.5)
      @recaptcha_score = recaptcha_reply&.dig("score")

      unless success
        @sticker_request = StickerRequest.new(sticker_request_params)
        flash.now[:alert] = "reCAPTCHA verification failed. Please try again or contact us at #{SiteSetting.contact_email}."
        render :new, status: :unprocessable_entity
      end
    else
      @recaptcha_score = 1.0 # Default score for development
    end
  end
end
