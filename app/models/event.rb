class Event < ApplicationRecord
    has_and_belongs_to_many :categories
    has_many :attendances
    has_many :users, through: :attendances
end
