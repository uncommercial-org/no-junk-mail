# Rack::Attack configuration for rate limiting
# Protects against abuse by limiting requests per IP

class Rack::Attack
  ### Configure Cache ###
  # Use Rails cache for storing throttle data
  Rack::Attack.cache.store = Rails.cache

  ### Throttle Spammy Clients ###
  # Limit form submissions to 10 per minute per IP
  throttle("sticker_requests/ip", limit: 10, period: 60.seconds) do |req|
    req.ip if req.path == "/sticker_requests" && req.post?
  end

  # Limit API requests to 60 per minute per IP
  throttle("api/ip", limit: 60, period: 60.seconds) do |req|
    req.ip if req.path.start_with?("/api/")
  end

  ### Custom Throttle Response ###
  self.throttled_responder = lambda do |request|
    match_data = request.env["rack.attack.match_data"]
    now = match_data[:epoch_time]
    retry_after = match_data[:period] - (now % match_data[:period])

    [
      429,
      {
        "Content-Type" => "application/json",
        "Retry-After" => retry_after.to_s
      },
      [{ error: "Too many requests. Please try again in #{retry_after} seconds." }.to_json]
    ]
  end

  ### Blocklist ###
  # Block requests from known bad IPs (configure as needed)
  # blocklist("block bad IPs") do |req|
  #   BadIp.exists?(req.ip)
  # end

  ### Safelist ###
  # Always allow requests from localhost
  safelist("allow from localhost") do |req|
    req.ip == "127.0.0.1" || req.ip == "::1"
  end
end

# Log throttled requests in production
ActiveSupport::Notifications.subscribe("throttle.rack_attack") do |name, start, finish, request_id, payload|
  request = payload[:request]
  Rails.logger.warn "[Rack::Attack] Throttled #{request.ip} on #{request.path}"
end