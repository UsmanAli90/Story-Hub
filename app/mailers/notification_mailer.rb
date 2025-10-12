class NotificationMailer < ApplicationMailer
  def article_approval(news)
    @news = news
    mail(to: news.user.email, subject: 'Your article has been reviewed')
  end

  def article_liked(news, liker)
    @news = news
    @liker = liker
    mail(to: @news.user.email, subject: 'Your article was liked!')
  end

  def article_commented(news, commenter, comment)
    @news = news
    @commenter = commenter
    @comment = comment
    mail(to: @news.user.email, subject: 'New comment on your article')
  end
end
