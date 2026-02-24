class Message < ApplicationRecord
  belongs_to :user
  belongs_to :ui_component
end
