# swiftui-sme-configurator

![Swift](https://img.shields.io/badge/Swift-5.9-FA7343?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS%2017%2B-007AFF?logo=apple&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?logo=postgresql&logoColor=white)
![License](https://img.shields.io/badge/License-AGPL--3.0-blue)
![Architecture](https://img.shields.io/badge/Architecture-MVVM%20%2B%20SPL-brightgreen)

> 🎓 **Академический проект.** Данный репозиторий разработан в рамках Выпускной квалификационной работы
> студента НИУ ВШЭ, Высшая школа бизнеса, 2026 г.
> **Тема:** «Разработка конфигуратора мобильных приложений для iOS на SwiftUI:
> архитектурное решение и экономическая модель для сегмента СМБ».

---

## О проекте

**swiftui-sme-configurator** — MVP-прототип конфигуратора нативных iOS-приложений,
позволяющий предприятиям малого и среднего бизнеса (СМБ) получить брендированное
приложение в App Store **без единой строки кода** и без капитальных затрат на заказную разработку.

Три структурных барьера, которые преодолевает система:

| Барьер | Проблема | Решение конфигуратора |
|---|---|---|
| **Финансовый** | Заказная разработка: от 800 тыс. до 3,5 млн ₽ | Нулевая предельная стоимость генерации (SPL) |
| **Операционный** | Данные клиентов принадлежат агрегатору (YClients) | Собственный брендированный канал в App Store |
| **Технологический** | No-code → гибридный WebView, отклоняется модерацией | Истинно нативный SwiftUI (§ 4.2.6 App Store Review Guidelines) |

---

## Как работает конфигурация

Вся магия — в одной формуле:

```
View = f(Configuration)
```

SwiftUI — декларативный фреймворк. Привязав `AppConfiguration` как `@EnvironmentObject`,
мы получаем автоматическую перестройку всего интерфейса при смене JSON-файла.
**Исходный код ядра не меняется.** Меняется только конфигурация.

```json
{
  "id": "choco-market-001-demo",
  "business_type": "niche_market",
  "brand_name": "ChocoMarket",
  "brand_color": "#3E1C00",
  "accent_color": "#C9A84C",
  "active_modules": ["catalog", "cart", "loyalty_program", "push_notifications"],
  "api_base_url": "https://api.demo.swiftui-sme.ru/v1"
}
```

Подмените `brand_color` на `#1A1A1A` и `business_type` на `barber_service` —
тот же бинарник превратится в монохромный барбершоп с модулем записи.

---

## Бизнес-шаблоны (Business Templates)

В рамках парадигмы **Software Product Lines (SPL)** репозиторий содержит
три эталонных шаблона — все используют единое ядро `AppCore/`,
но кардинально отличаются интерфейсом и бизнес-логикой:

### ✂️ BarberService — сфера услуг

```
BusinessTemplates/BarberService/   business_type: barber_service
```

- Запись на услугу с карточками мастеров и временными слотами
- Цифровая программа лояльности (бонусная карта)
- Push-уведомления для стимулирования повторного визита
- **Палитра:** монохромный тёмный `#1A1A1A` + золото `#D4AF37`
- **Конфиг:** [`Configs/barber_config.json`](Configs/barber_config.json)

### 🛋️ AuraHome — e-commerce

```
BusinessTemplates/AuraHome/        business_type: ecommerce
```

- Горизонтальные коллекции (Новинки / Популярное / Для уюта)
- Карточки товаров, детальная страница, корзина с чекаутом
- История заказов и баланс лояльности
- **Палитра:** розово-золотой `#9B5B77` + пудровый `#D4A5B5`
- **Конфиг:** [`Configs/aura_home_config.json`](Configs/aura_home_config.json)

### 🍫 ChocoMarket — нишевый маркетплейс

```
BusinessTemplates/ChocoMarket/     business_type: niche_market
```

- Тёмная тема, плиточный каталог с фильтром по категориям (Горький / Молочный / Белый / Наборы)
- Бейджи NEW и процент какао на карточке товара
- Корзина с пошаговым стиплером, страница профиля с Choco Coins
- **Палитра:** тёмный шоколад `#3E1C00` + золото `#C9A84C`
- **Конфиг:** [`Configs/choco_market_config.json`](Configs/choco_market_config.json)

> **3 JSON-конфига × 1 бинарник = 3 уникальных брендированных iOS-приложения.**
> Это и есть практическое доказательство Software Product Lines.

---

## Архитектура

```
swiftui-sme-configurator/
├── AppCore/                    ← Domain Engineering (неизменяемое ядро)
│   ├── AppConfiguration.swift  # Единый источник конфигурации (Codable)
│   ├── ConfigurationManager.swift  # JSON → AppConfiguration, выбор шаблона
│   └── NetworkManager.swift    # REST-клиент (PostgREST / Supabase-compatible)
│
├── BusinessTemplates/          ← Application Engineering (вариативная часть)
│   ├── BarberService/          # Шаблон сферы услуг
│   ├── AuraHome/               # Шаблон e-commerce
│   └── ChocoMarket/            # Шаблон нишевого маркетплейса
│
├── Configs/                    ← Точки вариативности SPL (JSON)
│   ├── barber_config.json
│   ├── aura_home_config.json
│   └── choco_market_config.json
│
└── Docs/                       ← UML-диаграммы архитектуры
    └── architecture.md
```

Подробная документация с UML-диаграммами (контекстная, компонентов, классов, развёртывания):
➜ [Docs/architecture.md](Docs/architecture.md)

---

## Быстрый старт (Quick Start)

**Предварительные требования:** macOS 14+, Xcode 15+, iOS Simulator или физическое устройство iOS 17+.

```bash
# 1. Клонировать репозиторий
git clone https://github.com/gtrg55/swiftui-sme-configurator.git
cd swiftui-sme-configurator

# 2. Открыть нужный шаблон в Xcode
open BusinessTemplates/BarberService/BarberServiceApp.swift
# или
open BusinessTemplates/AuraHome/AuraHomeApp.swift
# или
open BusinessTemplates/ChocoMarket/ChocoMarketApp.swift
```

```bash
# 3. Выбрать симулятор и нажать ▶ Run (⌘R)
#    Приложение запустится с захардкоженными демо-данными.

# 4. Чтобы переключить конфигурацию — отредактируйте один из файлов в Configs/
#    и подключите его через ConfigurationManager.loadFromBundle(fileName:)
```

> Для запуска с подключением к бэкенду замените `api_base_url` в JSON на
> адрес вашего PostgREST-сервера и вызовите `ConfigurationManager.loadFromRemote(apiBaseUrl:businessId:)`.

---

## Технологический стек

| Слой | Технология | Роль |
|---|---|---|
| UI | **SwiftUI** (iOS 17+) | Декларативный нативный интерфейс |
| Архитектура | **MVVM** | Разделение представления и бизнес-логики |
| Конфигурация | **JSON + Codable** | Динамическая параметризация (FR1) |
| База данных | **PostgreSQL 16 + JSONB** | Хранение конфигов и транзакций |
| Изоляция данных | **Row-Level Security** | Мультитенантность (LR1, ФЗ-152) |
| Push | **APNs** | Триггерные уведомления (FR4) |
| Аналитика | **Materialized Views** | CRR, LTV, RFM без отдельного DWH |
| Монетизация | **COSS / AGPLv3** | Commercial Open-Source Software (§3.6) |

---

## Лицензия и коммерческое использование

Проект распространяется под лицензией **GNU Affero General Public License v3.0 (AGPLv3)** —
правовая основа модели **Commercial Open-Source Software (COSS)**, исследованной в Главе 3.6 ВКР.

| Сценарий | Условие |
|---|---|
| Изучение кода, академическое воспроизведение | ✅ Бесплатно, AGPLv3 |
| Форк и некоммерческое использование | ✅ Бесплатно, с сохранением лицензии |
| Коммерческая эксплуатация или публикация в App Store | ❗ Требуется коммерческая лицензия |
| SaaS-сервис на основе данного кода | ❗ AGPLv3 §13 обязывает открыть модификации |

> **Примечание о конфиденциальности.** Коммерческие внедрения системы (апробация на реальных
> предприятиях СМБ) исключены из данного публичного репозитория в целях соблюдения
> условий конфиденциальности с бизнес-клиентами. Описание кейсов внедрения содержится
> в Главе 3 ВКР.

---

<p align="center">
  Разработано в рамках ВКР · НИУ ВШЭ Высшая школа бизнеса · Бизнес-информатика · 2026
</p>
