class Speaker < ApplicationRecord
  has_many :event_speakers
  has_many :events, through: :event_speakers
end
