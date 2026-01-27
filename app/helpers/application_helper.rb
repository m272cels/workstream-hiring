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

  def match_score_badge_classes(score)
    return "bg-slate-100 text-slate-600" if score.blank?

    case score
    when 80..100
      "bg-emerald-100 text-emerald-700"
    when 60..79
      "bg-amber-100 text-amber-700"
    else
      "bg-rose-100 text-rose-700"
    end
  end
end
