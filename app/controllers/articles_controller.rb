class ArticlesController < ApplicationController
  before_action :set_articles, only: [:index, :create, :new, :edit]
  before_action :set_article, only: [:show, :destroy]

  def index
    @articles = Article.all
  end

  def show
  end

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(article_params)
    if @article.save
      redirect_to @article, notice: "Article créé avec succès."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @article = Article.find(params[:id])
  end

  def destroy
    @article.destroy
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove(@article) }
      format.html { redirect_to articles_path, notice: "Article supprimé." }
    end
  end

  private

  def set_articles
    @articles = Article.all
  end

  def set_article
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :content)
  end
end






# class ArticlesController < ApplicationController
#   before_action :set_articles, only: [:index, :new, :edit]
#   def index
#     @articles = Article.all
#   end

#   def show
#     @article = Article.find(params[:id])
#   end

#   def new
#     @article = Article.new
#     @articles = Article.all
#   end

#   def create
#     @article = Article.new(article_params)
#     if @article.save
#       redirect_to @article
#     else
#       render :new
#     end
#   end

#   def destroy
#     @article = Article.find(params[:id])
#     @article.destroy
#     respond_to do |format|
#       format.turbo_stream { render turbo_stream: turbo_stream.remove(@article) }
#       format.html { redirect_to articles_path, notice: "Article supprimé." }
#     end
#   end

#   private
#   def set_articles
#     @articles = Article.all
#   end
# end



# def article_params
#   params.require(:article).permit(:title, :content)
# end
