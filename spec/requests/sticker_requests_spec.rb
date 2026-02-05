# frozen_string_literal: true

describe "StickerRequests", type: :request do
  describe "GET /sticker_requests/new" do
    subject { get new_sticker_request_path }

    it "returns success status" do
      subject
      expect(response).to have_http_status(:ok)
    end

    it "renders the new template" do
      subject
      expect(response).to render_template(:new)
    end

    it "assigns a new sticker request" do
      subject
      expect(assigns(:sticker_request)).to be_a_new(StickerRequest)
    end

    context "when type parameter is provided" do
      subject { get new_sticker_request_path(type: "pdf") }

      it "sets the request type on the sticker request" do
        subject
        expect(assigns(:sticker_request).request_type).to eq("pdf")
      end
    end
  end

  describe "POST /sticker_requests" do
    let(:valid_pdf_params) do
      {
        sticker_request: {
          request_type: "pdf",
          city: "Vancouver",
          province: "BC",
          quantity: 1
        }
      }
    end

    let(:valid_printed_params) do
      {
        sticker_request: {
          request_type: "printed_sticker",
          email: "test@example.com",
          name: "John Smith",
          address_line1: "123 Main St",
          city: "Vancouver",
          province: "BC",
          postal_code: "V6B 1A1",
          quantity: 2
        }
      }
    end

    let(:invalid_params) do
      {
        sticker_request: {
          request_type: "pdf",
          city: "",
          province: "",
          quantity: 0
        }
      }
    end

    describe "creating a PDF sticker request" do
      subject { post sticker_requests_path, params: valid_pdf_params }

      it "returns redirect status" do
        subject
        expect(response).to have_http_status(:redirect)
      end

      it "redirects to success page" do
        subject
        expect(response).to redirect_to(success_sticker_requests_path(type: "pdf"))
      end

      it "creates a sticker request" do
        expect { subject }.to change { StickerRequest.count }.by(1)
      end

      it "creates a PDF request with correct attributes" do
        subject
        request = StickerRequest.last
        expect(request.request_type).to eq("pdf")
        expect(request.city).to eq("Vancouver")
        expect(request.province).to eq("BC")
        expect(request.quantity).to eq(1)
        expect(request.email).to be_nil
      end

      it "sets IP address and reCAPTCHA score" do
        subject
        request = StickerRequest.last
        expect(request.ip_address).to be_present
        expect(request.recaptcha_score).to eq(1.0)
      end
    end

    describe "creating a printed sticker request" do
      subject { post sticker_requests_path, params: valid_printed_params }

      it "returns redirect status" do
        subject
        expect(response).to have_http_status(:redirect)
      end

      it "redirects to success page" do
        subject
        expect(response).to redirect_to(success_sticker_requests_path(type: "printed_sticker"))
      end

      it "creates a sticker request" do
        expect { subject }.to change { StickerRequest.count }.by(1)
      end

      it "creates a printed sticker request with correct attributes" do
        subject
        request = StickerRequest.last
        expect(request.request_type).to eq("printed_sticker")
        expect(request.email).to eq("test@example.com")
        expect(request.name).to eq("John Smith")
        expect(request.address_line1).to eq("123 Main St")
        expect(request.city).to eq("Vancouver")
        expect(request.province).to eq("BC")
        expect(request.postal_code).to eq("V6B 1A1")
        expect(request.quantity).to eq(2)
      end
    end

    describe "with invalid parameters" do
      subject { post sticker_requests_path, params: invalid_params }

      it "returns unprocessable entity status" do
        subject
        expect(response).to have_http_status(:unprocessable_content)
      end

      it "renders the new template" do
        subject
        expect(response).to render_template(:new)
      end

      it "does not create a sticker request" do
        expect { subject }.not_to change { StickerRequest.count }
      end

      it "does not call fulfillment service" do
        expect(::StickerFulfillmentService).not_to receive(:fulfill)
        subject
      end
    end
  end

  describe "GET /sticker_requests/success" do
    subject { get success_sticker_requests_path(type: "pdf") }

    it "returns success status" do
      subject
      expect(response).to have_http_status(:ok)
    end

    it "renders the success template" do
      subject
      expect(response).to render_template(:success)
    end

    it "assigns the request type" do
      subject
      expect(assigns(:request_type)).to eq("pdf")
    end

    context "when type is printed_sticker" do
      subject { get success_sticker_requests_path(type: "printed_sticker") }

      it "assigns the correct request type" do
        subject
        expect(assigns(:request_type)).to eq("printed_sticker")
      end
    end
  end
end