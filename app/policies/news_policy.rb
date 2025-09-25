class NewsPolicy < ApplicationPolicy
  def index?
    user.role.present?
  end

  def show?
    approved? || owns_record? || admin?
  end

  def create?
    journalist? || admin?
  end

  def new?
    create?
  end

  def update?
    return true if admin?
    return true if journalist? && owns_record? && (editable_state? || draft?)

    false
  end

  def edit?
    update?
  end

  def destroy?
    admin? || (journalist? && owns_record? && editable_state?)
  end

  def submit?
    journalist? && owns_record? && submitted?
  end

  def approve?
    admin?
  end

  def reject?
    admin?
  end

  def change_category?
    admin?
  end

  def drafts?
    journalist? || admin?
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.journalist?
        scope.where(user: user).or(scope.approved)
      elsif user.role.present?
        scope.approved
      else
        scope.none
      end
    end
  end

  private

  def owns_record?
    record.user_id == user.id
  end

  def approved?
    record.approved?
  end

  def draft?
    record.draft?
  end

  def submitted?
    record.submitted?
  end

  def editable_state?
    record.submitted? || record.rejected?
  end
end
