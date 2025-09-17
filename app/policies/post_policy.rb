class PostPolicy < ApplicationPolicy
  def update?
    user_is_author_or_admin?
  end

  def edit?
    update?
  end

  def destroy?
    user_is_author_or_admin?
  end

  def show?
    true
  end

  def create?
    true
  end

  private

  def user_is_author_or_admin?
    return false unless user
    user.admin? || record.user_id == user.id
  end
end
