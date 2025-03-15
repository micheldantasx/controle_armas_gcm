module ApplicationHelper
  def format_date(date)
    date.strftime("%d/%m/%Y") if date.present?
  end

  def format_time(time)
    time.strftime("%H:%M") if time.present?
  end
end
