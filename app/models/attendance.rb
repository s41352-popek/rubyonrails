class Attendance < ApplicationRecord
  belongs_to :user
  belongs_to :event

  def status_icon
    case status
    when "Potwierdzony ✅" then "🟢"
    when "Oczekujący" then "🟡"
    else "⚪"
    end
  end

  before_validation :set_default_status

  private

  def set_default_status
    self.status = "Aktywny ✅" if status.blank?
  end
end