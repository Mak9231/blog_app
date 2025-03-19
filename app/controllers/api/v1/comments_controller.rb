module Api
  module V1
    class CommentsController < ApplicationController
      before_action :authenticate_user!, only: [:create]

      def index
        article = Article.find(params[:article_id])
        render json: article.comments
      end

      def create
        article = Article.find(params[:article_id])
        comment = article.comments.build(comment_params)
        comment.user = current_user

        if comment.save
          render json: comment, status: :created
        else
          render json: { errors: comment.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def comment_params
        params.require(:comment).permit(:content)
      end
    end
  end
end
