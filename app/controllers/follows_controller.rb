class FollowsController < ApplicationController
  before_action :authenticate_user!

  def create
    user = User.find(params[:id])
    current_user.following_relationships.create(followed: user)
    redirect_back fallback_location: root_path
  end

  def destroy
    user = User.find(params[:id])
    current_user.following_relationships.find_by(followed: user)&.destroy
    redirect_back fallback_location: root_path
  end
end
