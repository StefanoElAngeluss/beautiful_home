class Admin::ArticlesController < Admin::BaseController
  before_action :set_article, only: [:destroy]

  def index
    @articles = Article.includes(:user).order(created_at: :desc)
  end

  def destroy
    @article.destroy
    redirect_to admin_articles_path, notice: "Article supprimé"
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end
end