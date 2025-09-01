class ProfilesController < ApplicationController
  before_action :set_user

  def show
    @news = @user.news.order(created_at: :desc)
    @followers = @user.followers
    @following = @user.following
    @bookmarked_news = @user.saved_news
  end

  def follow
    current_user.following_relationships.find_or_create_by(followed: @user) if current_user != @user
    redirect_to profile_path(@user), notice: "You are now following #{@user.name}"
  end

  def unfollow
    relationship = current_user.following_relationships.find_by(followed: @user)
    relationship&.destroy
    redirect_to profile_path(@user), notice: "You unfollowed #{@user.name}"
  end

  private

  def set_user
    @user = User.find(params[:id])
  end
end
