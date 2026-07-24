class Policy < ApplicationRecord

    enum :review_period, { monthly: 0, quarterly: 1, biannually: 2, annually: 3}   
    enum :source, { system: 0, custom: 1 }
     
    belongs_to :owner, class_name: 'User', optional: true
    has_many :documents, dependent: :destroy
    has_many :framework_policies
    has_many :frameworks, through: :framework_policies
    accepts_nested_attributes_for :documents
    
    validates :owner, presence: { message: 'Owner must be assigned for custom policies' }, if: -> { source == 1 }
    validates :name, presence: true

    def current_version
      if self.documents.exists?(status: 'published')
        self.documents.where(status: 'published').order(created_at: :desc).first
      else
        self.documents.where(status: 'draft').order(created_at: :desc).first
      end
    end

    def status?
      if self.status == 'inactive'
        'Inactive'
      elsif self.documents.present?
        self.current_version.status
      end
    end

    def active?
      self.status == 'active'
    end

    def archived
      self.documents.where(status: 'archived').order(created_at: :desc)
    end

    def drafts
      self.documents.where(status: 'draft').order(created_at: :desc)
    end

    def pending_review
      self.documents.where(status: 'submitted').order(created_at: :desc)
    end


    
    
end
