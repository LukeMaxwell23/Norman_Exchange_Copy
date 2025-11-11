class User < ApplicationRecord
  has_many :posts, dependent: :destroy
  has_many :listings, dependent: :destroy

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
end
