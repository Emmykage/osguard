class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :invitable, :database_authenticatable,
         :recoverable,
         :rememberable,
         :validatable,
         :trackable

    enum :role, { employee: 0, admin: 1 }
    enum :status, { Unknown: 0, Active: 1, Exited: 2 }
    enum :employment_type, { full_time: 0, contractor: 1 }

    validates :email, :first_name, :last_name, presence: true
    validates :email, uniqueness: true, format: { with: /\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,})+\z/i, message: ":Please enter a valid email address."}

    belongs_to :group, optional: true

    has_many :documents
    has_many :authored_policies, class_name: 'Policy', foreign_key: 'author_id'
    has_many :created_groups, class_name: 'Group', foreign_key: 'creator_id'
    has_many :devices
    has_many :vendors, foreign_key: 'account_owner_id'
    has_many :accepted_policies
    has_many :signed_policies, through: :accepted_policies, source: :document



    
    
    def self.ransackable_attributes(auth_object = nil)
        ["first_name", "last_name", "email"]
    end

    def self.ransackable_associations(auth_object = nil)
        ["group"]
    end

    def group_name
       self.group ? self.group.name : "Unassigned"
    end

    def full_name
        first_name + " " + last_name
    end

    def list_signed_policies
        published_documents = Document.includes(:policy).where(status: :published)
        signatures = self.accepted_policies.where(document: published_documents)
    
        signed_documents = published_documents.map do |document|
        signature = signatures.find { |ua| ua.document_id == document.id }
          {
            id: document.id,
            policy_name: document.policy.name,
            version: document.version,
            status: signature.present? ? "Accepted" : "Pending",
            accepted_at: signature&.created_at
        }
        end
        signed_documents.map { |data| OpenStruct.new(data) }
     
      end

    def self.upload_from_google(users)
        users.each do |user_data|
            email = user_data['primary_email']
            first_name = user_data['name']['given_name']
            last_name = user_data['name']['family_name']

            # Create a new user record in the database
            user = User.create(email: email, first_name: first_name, last_name: last_name)
        end
    end

end
