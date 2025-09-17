class Post < ApplicationRecord
  belongs_to :user

  has_many :comments, dependent: :destroy
  has_many :post_tags
  has_many :tags, through: :post_tags

  accepts_nested_attributes_for :tags

  scope :search, ->(keyword) {
  if keyword.present?
    where(
      "LOWER(title) LIKE :q OR LOWER(content) LIKE :q OR LOWER(excerpt) LIKE :q OR LOWER(author) LIKE :q",
      q: "%#{keyword.downcase}%"
    )
  end
}

  scope :by_author, ->(author) { where(author: author) if author.present? }

  scope :by_tag, ->(tag) {
    joins(:tags).where(tags: { name: tag }).distinct if tag.present?
  }

  scope :sorted, ->(sort) {
    order(created_at: sort == "asc" ? :asc : :desc)
  }
end
