module Api
  module V1
    class ArticlesController < ApplicationController
      def index
        articles = Article.all
        render json: articles, include: :likes
      end

      def show
        article = Article.find(params[:id])
        render json: article, include: [:likes, :comments]
      end
    end
  end
end
