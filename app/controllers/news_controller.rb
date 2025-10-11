class NewsController < ApplicationController
  before_action :set_news, only: %i[show edit update destroy]

  def index
    @news = policy_scope(News)
  end

  def live
    nyt_service = NytService.new('world')
    @nyt_news = nyt_service.top_stories.first(5)
    return unless @nyt_news.blank?

    flash.now[:alert] = 'Sorry, we could not fetch the latest New York Times stories at this moment.'
  end

  def show
    authorize @news
  end

  def new
    @news = News.new
  end

  def edit; end

  def create
    @news = News.new(news_params)
    if @news.save
      redirect_to @news, notice: 'News was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @news.update(news_params)
      redirect_to @news, notice: 'News was successfully updated.', status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @news.destroy!
    redirect_to news_index_path, notice: 'News was successfully destroyed.', status: :see_other
  end

  private

  def set_news
    @news = News.find(params[:id])
  end

  def news_params
    if current_user.admin?
      params.require(:news).permit(:title, :body, :category_id, :status, :image)
    else
      params.require(:news).permit(:title, :body, :category_id, :image)
    end
  end
end
