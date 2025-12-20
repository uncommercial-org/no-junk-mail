class ApplicationMailer < ActionMailer::Base
  default from: "no-junk-mail@uncommercial.org"
  layout "mailer"
end
