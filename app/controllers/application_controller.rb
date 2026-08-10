class ApplicationController < ActionController::Base
  include Pagy::Method

  # 1. СТРОГО НА ПЕРВОМ МЕСТЕ: Сначала проверяем, вошел ли пользователь
  before_action :check_login

  # 2. НА ВТОРОМ МЕСТЕ: Загружаем сайдбар только для тех, кто успешно прошел проверку
  before_action :load_sidebar_channels

  # Включаем установку языка перед каждым действием на сайте
  before_action :set_locale

  private

  # Метод проверки авторизации
  def check_login
    unless current_user
      redirect_to login_path
    end
  end

  # Хелпер-метод для поиска текущего вошедшего пользователя
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  helper_method :current_user

  def load_sidebar_channels
    # ИСПРАВЛЕНО: Теперь ключ кэша строго привязан к массиву [current_user, "sidebar_channels"]!
    @sidebar_channels = Rails.cache.fetch([ current_user, "sidebar_channels" ], expires_in: 5.minutes) do
      Channel.select("channels.*, COALESCE((SELECT SUM(videos.watched_seconds) FROM videos WHERE videos.channel_id = channels.id), 0) AS total_watch_time")
            .order("total_watch_time DESC, channels.title ASC")
            .to_a
    end
  end

    def set_locale
    # Приоритет 1: Язык из ссылки (?locale=en)
    # Приоритет 2: Язык из сессии (чтобы не терялся при переходах)
    # Приоритет 3: Язык по умолчанию (:ru)
    if params[:locale].present?
      I18n.locale = params[:locale]
      session[:locale] = I18n.locale
    else
      I18n.locale = session[:locale] || I18n.default_locale
    end
  end

  # Автоматически добавляем текущую локаль во все ссылки приложения
  def default_url_options
    { locale: I18n.locale }
  end
end
