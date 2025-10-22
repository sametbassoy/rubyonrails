class Post < ApplicationRecord
  # Post bir Usera ait
  belongs_to :user

  # Post birden fazla Commenta sahip olabilir
  has_many :comments, dependent: :destroy
end
