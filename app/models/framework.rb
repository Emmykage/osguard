class Framework < ApplicationRecord
    has_many :framework_policies
    has_many :policies, through: :framework_policies
end
