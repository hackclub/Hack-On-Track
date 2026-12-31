module DevlogsHelper
  def render_devlog_description(devlog)
    Commonmarker.to_html(
      devlog.description.to_s,
      options: {
        render: { hardbreaks: true },
        extension: { autolink: true, strikethrough: true, table: true }
      }
    ).html_safe
  end
end
