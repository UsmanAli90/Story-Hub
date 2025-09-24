class BookmarksController < ApplicationController
  before_action :authenticate_user!

  def index
    @bookmarked_news = current_user.saved_news
  end

  def create
    current_user.bookmarks.create(news_id: params[:new_id])
    redirect_to news
  end

  def destroy
    current_user.bookmarks.find_by(news_id: params[:news_id])&.destroy
    redirect_to news
  end
end
