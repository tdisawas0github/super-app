class Document < ApplicationRecord
  belongs_to :user
  has_rich_text :content
  
  # Generate share token before creation
  before_create :generate_share_token
  
  validates :title, presence: true
  
  private
  
  def generate_share_token
    self.share_token = SecureRandom.urlsafe_base64(32) if shared?
  end
end
