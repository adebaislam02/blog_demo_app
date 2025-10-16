class Article < ApplicationRecord
  validates :title, presence: { message: "must be provided" },
            length: { minimum: 3, maximum: 100,
                      too_short: "needs at least 3 characters",
                      too_long: "can't be more than 100 characters" }
  validates :body, presence: true, length: { minimum: 10 }
  validates :author, presence: true


  has_many :comments, dependent: :destroy

  scope :published, -> { where(published: true) }
  scope :draft, -> { where(published: false) }


  after_initialize :set_defaults

  def set_defaults
    self.published ||= false
  end

  # Helper method
  def status
    published ? "Published" : "Draft"
  end
end
