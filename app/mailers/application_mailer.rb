class ApplicationMailer < ActionMailer::Base
  default from: ENV["SMTP_USERNAME"] || Rails.application.credentials.dig(:smtp, :username)
  layout "mailer"
end
