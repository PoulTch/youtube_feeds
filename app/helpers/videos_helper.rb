module VideosHelper
  def video_progress_bar(video)
    db_percent = if video.duration_seconds.to_i > 0 && video.watched_seconds.to_i > 0
                   [(video.watched_seconds.to_f / video.duration_seconds * 100).round, 100].min
                 else
                   0
                 end

    tag.div(
      "",
      data: { local_progress: video.youtube_video_id },
      style: "width: #{db_percent}%; height: 4px; background: #ff0000; position: relative; margin-top: -4px; z-index: 10; display: block; transition: width 0.3s;"
    )
  end
end