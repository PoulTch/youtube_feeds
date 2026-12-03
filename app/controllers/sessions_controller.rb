class SessionsController < ApplicationController
  # Разрешаем открывать страницу входа без проверки авторизации (иначе будет бесконечный редирект)
  skip_before_action :check_login, only: [ :new, :create ]

  # Не выводим сайдбар на странице входа
  skip_before_action :load_sidebar_channels, only: [ :new, :create ]

  # 1. Показ формы входа
  def new
    render layout: false # Отключаем глобальный шаблон сайдбара, показываем только чистый экран входа
  end

  # 2. Обработка ввода логина и пароля
  def create
    user = User.find_by(username: params[:username].to_s.strip)

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      # ИСПРАВЛЕНО: Теперь сообщение "Добро пожаловать!" зависит от выбранного языка
      redirect_to root_path, status: :see_other, notice: t("flash.welcome")
    else
      # ИСПРАВЛЕНО: Ошибка валидации логина/пароля теперь полностью двуязычная
      flash.now[:alert] = t("flash.invalid_credentials")
      render :new, layout: false
    end
  end

  # 3. Выход из системы
  def destroy
    session[:user_id] = nil
    # ИСПРАВЛЕНО: Уведомление о выходе адаптировано под локали RU/EN
    redirect_to login_path, status: :see_other, notice: t("flash.logged_out")
  end
end
