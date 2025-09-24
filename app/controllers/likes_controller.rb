class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    current_user.likes.create(news_id: params[:news_id])
    redirect_to news_path(params[:news_id])
  end

  def destroy
    current_user.likes.find_by(news_id: params[:news_id])&.destroy
    redirect_to news_path(params[:news_id])
  end
end
