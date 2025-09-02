module Admin
  class DashboardController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!

    def index
      @pending_news = News.submitted.includes(:user).order(created_at: :desc)

      @recent_processed = News.where(status: %i[approved rejected])
                              .includes(:user)
                              .order(updated_at: :desc)
                              .limit(10)
    end

    def approve_news
      @news = News.find(params[:id])
      authorize @news, :approve?

      if @news.update(status: :approved)
        NotificationMailer.article_approval(@news).deliver_later if news.user.email_notifications_enabled?
        redirect_to admin_root_path, notice: "News '#{@news.title}' approved successfully."
      else
        redirect_to admin_root_path, alert: 'Failed to approve news.'
      end
    end

    def reject_news
      @news = News.find(params[:id])
      authorize @news, :reject?

      if @news.update(status: :rejected)
        redirect_to admin_root_path, notice: "News '#{@news.title}' rejected successfully."
      else
        redirect_to admin_root_path, alert: 'Failed to reject news.'
      end
    end

    private

    def require_admin!
      redirect_to root_path, alert: 'Access denied' unless current_user&.admin?
    end
  end
end
