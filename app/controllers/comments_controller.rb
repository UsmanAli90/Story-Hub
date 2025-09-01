class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    news = News.find(params[:news_id])
    comment = news.comments.build(comment_params.merge(user: current_user))
    if comment.save
      redirect_to news
    else
      redirect_to news, alert: "Comment can't be blank"
    end
  end

  def edit
    @comment = current_user.comments.find(params[:id])
  end

  def update
    @comment = current_user.comments.find(params[:id])
    if @comment.update(comment_params)
      redirect_to @comment.news
    else
      render :edit
    end
  end

  def destroy
    comment = current_user.comments.find(params[:id])
    news = comment.news
    comment.destroy
    redirect_to news
  end

  private

  def comment_params
    params.require(:comment).permit(:body, :parent_id)
  end
end
