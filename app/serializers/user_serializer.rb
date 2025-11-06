# frozen_string_literal: true

class UserSerializer
  include JSONAPI::Serializer

  attributes :id, :name, :last_name, :email
end
