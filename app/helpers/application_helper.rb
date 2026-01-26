module ApplicationHelper
  def job_status_badge_classes(status)
    case status.to_s
    when "published"
      "bg-emerald-100 text-emerald-700"
    when "closed"
      "bg-rose-100 text-rose-700"
    else
      "bg-slate-100 text-slate-600"
    end
  end
end
