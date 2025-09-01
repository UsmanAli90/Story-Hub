class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    news = News.find(params[:news_id])
    current_user.likes.create(news: news)
    redirect_to news
  end

  def destroy
    news = News.find(params[:news_id])
    current_user.likes.find_by(news: news)&.destroy
    redirect_to news
  end
end
