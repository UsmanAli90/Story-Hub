class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_comment, only: %i[edit update destroy]
  before_action :build_comment, only: :create

  def create
    news = News.find(params[:news_id])
    comment = news.comments.build(comment_params.merge(user: current_user))
    if comment.save
      if news.user.email_notifications_enabled?
        NotificationMailer.article_commented(news, current_user, comment).deliver_later
      end
      redirect_to news
    else
      redirect_to news, alert: "Comment can't be blank"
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
