class Article < ApplicationRecord
  validates :title, presence: true, length: { minimum: 5 }
  validates :content, presence: true
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
end

class ArticlePolicy
  attr_reader :user, :article

  def initialize(user, article)
    @user = user
    @article = article
  end

  def update?
    user.admin? || article.user == user
  end

  def destroy?
    user.admin? || article.user == user
  end

  # autres méthodes d'autorisation
end