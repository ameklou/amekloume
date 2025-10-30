class Note < ApplicationRecord
  extend Mobility
  enum :status, { "published" => 0, "draft" => 1, "archived" => 2 }
  enum :type, { "tip"=> 0, "thought"=> 1, "update"=> 2 }

  scope :published, -> { where(status:  "published")}

  translates :content, type: :text
end
