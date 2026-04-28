json.extract! service_entry, :id, :name, :url, :description, :image, :created_at, :updated_at
json.url service_entry_url(service_entry, format: :json)
