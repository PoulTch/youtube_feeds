# MyChannels — Personal YouTube Aggregator / Персональный YouTube-Агрегатор

<p align="center">
  <a href="#-english-version">🇬🇧 English Version</a> • 
  <a href="#-русская-версия">🇷🇺 Русская Версия</a>
</p>

---

## 🇬🇧 English Version

A lightweight, ultra-fast Self-Hosted Ruby on Rails 8 application designed to aggregate your favorite YouTube channels via the official API without ads, tracking, or algorithmic recommendations.

### 🚀 Key Features
- **Full Bilingual Interface:** Complete I18n translation toggles (English / Русский) for sidebar, video grids, settings modal, and overlay alerts [qc4DVv3rbzI].
- **Billion-Proof Deep Sync:** Imports full video archives of any depth using the official Google YouTube Data API v3.
- **Smart Tabs:** Automatically separates videos, shorts (under 180s), and live streams based on `liveStreamingDetails`.
- **Advanced Playlist UX:** Deep syncs playlists using `nextPageToken` with sequential numbers and dynamic status loader.
- **Two-Speed Quota Strategy:** Runs hourly updates for hot new videos while updating older archives safely once a day.
- **Integrated Mission Control:** Visual Web-UI dashboard at `/jobs` to monitor background workers, queues, and task schedules in real-time.
- **No-F5 Interactive UI:** Features a blurred full-screen synchronization overlay during CSV imports with native browser cache busting.

### 🔐 The Premiere Shield (Fixing Mutated Streams)
If a creator uploads a prerecorded premiere that bypasses API logic and litters your "Live Streams" tab, use the admin shield flag to force it back into regular "Videos". Run this in the production Rails console:
```ruby
# Access Rails Console on VPS: bin/rails c -e production
Video.find_by(youtube_video_id: "VIDEO_ID_HERE").update!(is_premiere: true)
```

### 🛠️ System Stack & Dependencies
- **Ruby:** 3.4+ / **Framework:** Rails 8.0+
- **Database:** PostgreSQL
- **Background Worker:** Solid Queue (built-in Rails 8 database-backed queue)
- **Scheduler:** Solid Queue Recurring Tasks (`config/recurring.yml`)

### 🔐 Environment Variables (`.env`)
```env
YOUTUBE_API_KEY=your_actual_google_api_key_here
SECRET_KEY_BASE=your_rails_secret_key_base_here
DATABASE_URL=postgres://user:password@localhost/youtube_feeds_production
```

### 📦 VPS Deployment Checklist
```bash
git pull origin main
bin/rails db:migrate RAILS_ENV=production
bin/rails assets:precompile RAILS_ENV=production
sudo systemctl restart rails-app.service
sudo systemctl restart rails-worker.service
```

---

## 🇷🇺 Русская Версия

Легковесный, мега-быстрый Self-Hosted медиа-комбайн на Rails 8 для комфортного отслеживания любимых YouTube-авторов без рекламы, алгоритмических рекомендаций и трекеров.

### 🚀 Ключевые возможности
- **Полноценный двуязычный интерфейс:** Полная локализация I18n (Русский / English) для сайдбара, сеток видео, модального окна настроек и оверлеев [qc4DVv3rbzI].
- **Бронебойный импорт архивов:** Потоковая синхронизация каналов любой глубины через официальный Google YouTube API v3.
- **Умное раскидывание по вкладкам:** Четкое разделение на Видео, Shorts (до 3 минут) и Трансляции на основе метаданных `liveStreamingDetails`.
- **Интерактивные плейлисты:** Выкачивание списков воспроизведения на всю глубину (через `nextPageToken`) с нумерацией и статусом прогресса загрузки.
- **Оптимизация квот (Стратегия двух скоростей):** Ежечасное обновление горячих новинок и бережное фоновое обновление старого архива порциями раз в сутки.
- **Центр управления полётами:** Графический веб-интерфейс `Mission Control` по адресу `/jobs` для контроля воркеров и recurring-расписания в реальном времени.
- **Элитный UX (Без ручного F5):** Полноэкранная завеса загрузки (блур + спиннер) при импорте подписок из CSV с автоматическим пробитием кэша браузера.

### 🔐 Щит от премьер-мутантов (Ручное исправление стримов)
Если автор публикует записанное заранее видео под видом «Премьеры», и она ошибочно прорывается во вкладку «Трансляции», её можно принудительно вернуть в обычные «Видео» с помощью админ-флага. Выполните в консоли Rails на сервере:
```ruby
# Вход в консоль на VPS: bin/rails c -e production
Video.find_by(youtube_video_id: "ТУТ_ID_РОЛИКА").update!(is_premiere: true)
```

### 🛠️ Технологический стек
- **Ruby:** 3.4+ / **Framework:** Rails 8.0+
- **База данных:** PostgreSQL
- **Фоновые задачи:** Solid Queue (встроенный в Rails 8 бэкенд воркеров)
- **Планировщик:** Solid Queue Recurring Tasks (`config/recurring.yml`)

### 🔐 Обязательные ENV-переменные
```env
YOUTUBE_API_KEY=ваш_реальный_ключ_api_сюда
SECRET_KEY_BASE=ваш_секретный_ключ_rails_сюда
DATABASE_URL=postgres://user:password@localhost/youtube_feeds_production
```

### 📦 Шпаргалка по деплою на боевой VPS
```bash
git pull origin main
bin/rails db:migrate RAILS_ENV=production
bin/rails assets:precompile RAILS_ENV=production
sudo systemctl restart rails-app.service
sudo systemctl restart rails-worker.service
```
