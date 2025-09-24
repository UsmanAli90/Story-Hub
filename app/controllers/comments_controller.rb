class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_comment, only: %i[edit update destroy]
  before_action :build_comment, only: :create

  def create
    if @comment.save
      redirect_to news_path(params[:news_id])
    else
      redirect_to news_path(params[:news_id]), alert: @comment.errors.full_messages.to_sentence
    end
  end

  def edit
    @comment
  end

  def update
    if @comment.update(comment_params)
      redirect_to @comment.news
    else
      render :edit
    end
  end

  def destroy
    news = @comment.news
    @comment.destroy
    redirect_to news
  end

  private

  def comment_params
    params.require(:comment).permit(:body, :parent_id)
  end

  def set_comment
    @comment = current_user.comments.find(params[:id])
  end

  def build_comment
    @comment = current_user.comments.new(comment_params.merge(news_id: params[:news_id]))
  end
end
