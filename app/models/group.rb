class Group < ApplicationRecord
  has_many :users
  belongs_to :creator, class_name: 'User'
  validates :name, presence: true

  def creator_name
    self.creator.first_name + " " + self.creator.last_name
  end

  def members
   users.count   
  end
  
  
end
