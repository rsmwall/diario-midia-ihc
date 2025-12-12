class User < ApplicationRecord
      devise :database_authenticatable, :registerable,
             :recoverable, :rememberable, :validatable
      
      has_many :media_items, dependent: :destroy
end