json.extract! device, :id, :first_name, :last_name, :email, :created_at, :updated_at
json.url device_url(device, format: :json)
