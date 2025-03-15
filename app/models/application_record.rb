class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  include ActiveModel::Validations
  include ActiveModel::Callbacks

  before_validation :strip_whitespace

  private

  def strip_whitespace
    self.attributes.each do |key, value|
      if value.is_a?(String)
        self[key] = value.strip
      end
    end
  end
end
