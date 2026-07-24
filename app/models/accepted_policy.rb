class AcceptedPolicy < ApplicationRecord
    belongs_to :user
    belongs_to :document

    validates :user_id, uniqueness: { scope: :document_id, message: "Policy already signed" }

end
