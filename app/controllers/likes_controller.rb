class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    news = News.find(params[:news_id])
    current_user.likes.create(news: news)
    NotificationMailer.article_liked(news, current_user).deliver_later if news.user.email_notifications_enabled?
    redirect_to news
  end

  def destroy
    current_user.likes.find_by(news_id: params[:news_id])&.destroy
    redirect_to news_path(params[:news_id])
  end
end
