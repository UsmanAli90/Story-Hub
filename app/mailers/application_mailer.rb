class ApplicationMailer < ActionMailer::Base
  default from: Rails.application.credentials.dig(:SMTP, :username)
  layout 'mailer'
end
