class UserImportNotificationsChannel < ApplicationCable::Channel
  def subscribed
    stream_from "user_import_notifications"
  end

  def unsubscribed
    # Any cleanup needed when channel is unsubscribed
  end
end
