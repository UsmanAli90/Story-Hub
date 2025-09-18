class UserMailer < ApplicationMailer
  def new_user_email
    @greeting = 'Hi'

    mail to: 'to@example.org'
  end
end
