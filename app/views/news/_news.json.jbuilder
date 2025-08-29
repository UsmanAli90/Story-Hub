json.extract! news, :id, :title, :body, :status, :category, :user_id, :created_at, :updated_at
json.url news_url(news, format: :json)
