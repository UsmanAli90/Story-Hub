class BookmarksController < ApplicationController
  before_action :authenticate_user!

  def create
    news = News.find(params[:news_id])
    current_user.bookmarks.create(news: news)
    redirect_to news
  end

  def destroy
    news = News.find(params[:news_id])
    current_user.bookmarks.find_by(news: news)&.destroy
    redirect_to news
  end

  def index
    @bookmarks = current_user.bookmarks.includes(:news)
    @bookmarked_news = current_user.saved_news
  end
end
