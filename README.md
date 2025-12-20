# No Junk Mail 📬

A Rails 8 application that helps people request "No Junk Mail" stickers for their mailboxes. Reduce paper waste, save the environment, one sticker at a time!

![Ruby](https://img.shields.io/badge/Ruby-3.3+-red.svg)
![Rails](https://img.shields.io/badge/Rails-8.0-red.svg)
![TailwindCSS](https://img.shields.io/badge/TailwindCSS-4.0-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## Features

- 🏠 **Landing Page** - Colorful, eco-themed interface with environmental impact statistics
- 📧 **PDF Sticker Request** - Get a PDF sticker via email instantly
- 📬 **Printed Sticker Request** - Request printed stickers delivered to your door
- 📊 **Interactive Counter** - Live statistics showing requests and CO₂ saved
- ♿ **Accessible** - WCAG 2.1 AA compliant with full keyboard navigation
- 🔒 **Secure** - Google reCAPTCHA v3 and rate limiting
- 🌍 **Open Source** - Self-hostable and configurable

## Quick Start

### Prerequisites

- Ruby 3.3+
- Rails 8.0+
- Node.js 18+ (for TailwindCSS)
- SQLite3

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/no-junk-mail.git
cd no-junk-mail

# Install dependencies
bundle install

# Setup database
rails db:setup

# Start the development server
bin/dev
```

Visit `http://localhost:3000` to see the application.

## Configuration

### Environment Variables

Create a `.env` file or set these environment variables:

```bash
# Required for production
RECAPTCHA_SITE_KEY=your_google_recaptcha_site_key
RECAPTCHA_SECRET_KEY=your_google_recaptcha_secret_key

# Mailgun (for sending emails)
MAILGUN_API_KEY=your_mailgun_api_key
MAILGUN_DOMAIN=your_mailgun_domain

# Optional customization
SITE_NAME="No Junk Mail"
CONTACT_EMAIL="hello@example.com"
DEFAULT_COUNTRY="CA"
PDF_FILE_PATH="public/stickers/no-junk-mail.pdf"

# Rails
RAILS_MASTER_KEY=your_master_key
SECRET_KEY_BASE=your_secret_key
```

### Sticker PDF

Replace the placeholder file at `public/stickers/no-junk-mail.pdf` with your actual sticker design.

### Google reCAPTCHA

1. Go to [Google reCAPTCHA Admin](https://www.google.com/recaptcha/admin)
2. Create a new site with reCAPTCHA v3
3. Copy the Site Key and Secret Key to your environment variables

## Development

### Running Tests

```bash
# Run all tests
rails test

# Run system tests
rails test:system
```

### Code Style

```bash
# Run RuboCop
bin/rubocop

# Auto-fix issues
bin/rubocop -a
```

### Database

The application uses SQLite for all environments, making it easy to deploy without external database servers.

```bash
# Reset database
rails db:reset

# View statistics
rails runner "puts Statistic.all_stats"
```

## Deployment

### Using Kamal (Recommended)

```bash
# Setup Kamal
kamal setup

# Deploy
kamal deploy
```

### Using Docker

```bash
# Build image
docker build -t no-junk-mail .

# Run container
docker run -p 3000:3000 -e RAILS_MASTER_KEY=your_key no-junk-mail
```

### Environment Checklist

- [ ] Set all required environment variables
- [ ] Configure Mailgun for email delivery
- [ ] Add your PDF sticker file
- [ ] Set up SSL certificate
- [ ] Configure domain name

## Privacy & Data Handling

This application follows strict privacy practices:

- **Email requests**: Email is deleted after sending the PDF
- **Print requests**: All personal data except city is deleted after shipping
- **Retained data**: Only city (for statistics) and IP address (for security)

See the full [Privacy Policy](/privacy) for details.

## API

### Statistics Endpoint

```bash
GET /api/v1/statistics
```

Response:
```json
{
  "total_requests": 1000,
  "pdf_downloads": 600,
  "printed_stickers": 400,
  "co2_saved_kg": 500.0,
  "updated_at": "2024-01-15T10:30:00Z"
}
```

## Architecture

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for detailed technical documentation.

### Tech Stack

- **Backend**: Ruby on Rails 8.0
- **Database**: SQLite (with Solid Queue/Cache)
- **Frontend**: TailwindCSS 4.0, Hotwire (Turbo + Stimulus)
- **Email**: Action Mailer with Mailgun
- **Security**: Google reCAPTCHA v3, Rack::Attack

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).

## Acknowledgments

- Inspired by eco-focused sites like [Ecosia](https://www.ecosia.org) and [One Tree Planted](https://onetreeplanted.org)
- Built with ❤️ for the environment

---

**Made with 💚 to help reduce paper waste and protect our planet.**
