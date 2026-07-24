class InviteUserJob < ApplicationJob
  queue_as :default

  def perform(user)
    user.invite!
  end
end
