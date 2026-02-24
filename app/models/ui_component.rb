class UiComponent < ApplicationRecord
  belongs_to :user
  has_many :messages, dependent: :destroy

  validates :html, presence: true
  validates :css, presence: true
end
