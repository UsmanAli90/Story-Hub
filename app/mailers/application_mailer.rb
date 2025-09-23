class ApplicationMailer < ActionMailer::Base
  default from: Rails.application.credentials.dig(:smtp, :username)
  layout 'mailer'
end
