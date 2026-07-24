class Document < ApplicationRecord
 
  before_create :check_draft_existence
  before_create :set_version_number

  enum status: { draft: 0, submitted: 1, published: 2, archived: 3 }
  enum document_type: { text: 0, document: 1 }
  
 
  belongs_to :policy
  belongs_to :publisher, class_name: 'User'
  belongs_to :approver, class_name: 'User'
  has_many :accepted_policies
  has_many :users, through: :accepted_policies
  
  has_rich_text :content
  has_one_attached :file

  scope :published, -> { where(status: :published) }
  scope :draft, -> { where(status: :draft) }
  scope :archived, -> { where(status: :archived) }

  def publish
    if self.status != "published"

      policy = self.policy
      policy.documents.where(status: :published).update_all(status: :archived)
      policy.published_at = Time.now
      self.update(status: :published, date_published: Time.now)
      set_next_review_date
      policy.save
    else
      raise ActiveRecord::RecordNotSaved, "Document already published"
    end
  end

  def set_next_review_date

    review_period = self.policy.review_period.to_sym
    case review_period
    when :monthly
      policy.next_review_date = policy.published_at + 1.month
    when :quarterly
      policy.next_review_date = policy.published_at + 3.months
    when :biannually
      policy.next_review_date = policy.published_at + 6.months
    when :annually
      policy.next_review_date = policy.published_at + 1.year
    end
  end

  def published?
    self.status == "published"
  end

  def draft?
    self.status == "draft"
  end


  def self.create_draft(document)
    policy = document.policy
    document = policy.documents.create( 
      approver: document.approver, 
      publisher: document.publisher, 
      document_type: document.document_type,
      content: document.content.body.to_html
     )
     document.file.attach(document.file.blob) if document.file.attached?
     return document
  end
  
private
  
  def check_draft_existence
    if self.policy.documents.exists?(status: :draft)
      raise ActiveRecord::RecordNotSaved, "Draft already exists"
    end
  end

def set_version_number
  last_document = self.policy.documents.order(version: :desc).first
  self.version = last_document.present? ? last_document.version + 1 : 1
end

end
