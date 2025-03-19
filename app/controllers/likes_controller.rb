class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    @article = Article.find(params[:article_id])
    unless @article.likes.exists?(user: current_user)
      @article.likes.create(user: current_user)
    end
    redirect_to @article
  end

  def destroy
    @article = Article.find(params[:article_id])
    like = @article.likes.find_by(user: current_user)
    like.destroy if like
    redirect_to @article
  end
end
