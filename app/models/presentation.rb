class Presentation < ApplicationRecord
  belongs_to :user
  has_many :slides, dependent: :destroy
  
  validates :title, presence: true
  
  # Default theme if not specified
  after_initialize :set_defaults
  
  private
  
  def set_defaults
    self.theme ||= 'default'
  end
end
