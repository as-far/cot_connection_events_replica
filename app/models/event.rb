class Event < ApplicationRecord
  has_many :event_speakers
  has_many :speakers, through: :event_speakers

  validates :event_type, inclusion: { in: %w[online in_person] }
end
