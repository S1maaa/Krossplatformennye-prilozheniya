import '../models/feature_item.dart';

// стартовое заполнение drift, ui этот список больше не читает

const List<String> catalogPosters = [
  'assets/images/poster_1.png',
  'assets/images/poster_2.png',
  'assets/images/poster_3.png',
  'assets/images/poster_4.png',
  'assets/images/poster_5.png',
];

const List<FeatureItem> catalogItems = [
  FeatureItem(
    title: 'Открытая платформа',
    subtitle: 'Исходный код и свобода настройки',
    details:
        'Android основан на открытом исходном коде: производители и разработчики могут менять интерфейс, добавлять функции и собирать собственные сборки. Это учебный экран детализации пункта списка.',
    iconName: 'android',
    poster: 'assets/images/poster_1.png',
  ),
  FeatureItem(
    title: 'Магазин приложений',
    subtitle: 'Приложения, игры и обновления',
    details:
        'Магазин Google Play даёт доступ к приложениям, играм и обновлениям системы. В учебной версии это просто описание пункта и переход на экран детализации.',
    iconName: 'shop_outlined',
    poster: 'assets/images/poster_2.png',
  ),
  FeatureItem(
    title: 'Многозадачность',
    subtitle: 'Окна, разделение экрана и фоновые задачи',
    details:
        'Многозадачность позволяет работать с несколькими приложениями одновременно: делить экран, переключаться по недавним задачам и запускать фоновые процессы. Нажатие на карточку открывает этот экран через Navigator.pushNamed.',
    iconName: 'apps_outlined',
    poster: 'assets/images/poster_3.png',
  ),
  FeatureItem(
    title: 'Уведомления и виджеты',
    subtitle: 'Быстрый доступ к функциям',
    details:
        'Уведомления и виджеты показывают события и дают быстрый доступ к функциям прямо с главного экрана. Карточка открывается поверх главной, кнопка «Назад» вызывает Navigator.pop.',
    iconName: 'notifications_outlined',
    poster: 'assets/images/poster_4.png',
  ),
];
