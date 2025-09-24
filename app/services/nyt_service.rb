class NytService
  include HTTParty

  base_uri 'https://api.nytimes.com/svc/topstories/v2'

  def initialize(section = 'world')
    @section = section
    @api_key = Rails.application.credentials.dig(:nyt, :api_key)
  end

  def top_stories
    response = fetch_top_stories
    return [] unless response.success?

    build_articles(response['results'])
  rescue StandardError => e
    Rails.logger.error("NYT API error: #{e.class} - #{e.message}")
    []
  end

  private

  def fetch_top_stories
    self.class.get("/#{@section}.json", query: { 'api-key' => @api_key })
  end

  def build_articles(results)
    results.map { |article| format_article(article) }
  end

  def format_article(article)
    {
      title: article['title'],
      url: article['url'],
      published_date: article['published_date'],
      byline: article['byline'],
      image: article['multimedia']&.first&.dig('url')
    }
  end
end
