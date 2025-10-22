class User < ApplicationRecord
  # User birden fazla Posta sahip olabilir
  has_many :posts, dependent: :destroy

  # User birden fazla Commenta sahip olabilir
  has_many :comments, dependent: :destroy
end
