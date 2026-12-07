# Product App

DummyJSON API kullanılarak Flutter ile geliştirilen ürün listeleme uygulaması. Kullanıcılar ürünleri görüntüleyebilir, ürün arayabilir, ürün detaylarını inceleyebilir ve beğendikleri ürünleri favorilerine ekleyebilir.

## Özellikler

- DummyJSON API üzerinden ürünleri listeleme
- Sonsuz kaydırma (Infinite Scrolling) ve sayfalama
- Ürün detaylarını görüntüleme
- Ürünleri favorilere ekleme ve favorilerden çıkarma
- Favori ürünleri Hive kullanarak cihazda yerel olarak saklama

## Kullanılan Teknolojiler ve Paketler

| Paket | Sürüm | Kullanım Amacı |
|---|---|---|
| dio | 5.11.1 | HTTP istekleri ve API iletişimi |
| provider | 6.1.5+1 | Uygulama durumunun yönetimi (State Management) |
| go_router | 17.3.0 | Sayfa yönlendirmeleri ve navigasyon |
| hive_ce | 2.19.3 | Yerel veri saklama |
| hive_ce_flutter | 2.3.4 | Hive'ın Flutter entegrasyonu |
| infinite_scroll_pagination | 5.1.1 | Sonsuz kaydırma ve sayfalama işlemleri |
| async | 2.13.1 | İptal edilebilir asenkron işlemler |

### Paketlerin Tercih Edilme Nedenleri

- **Dio:** API isteklerini gerçekleştirmek ve HTTP işlemlerini yönetmek için kullanıldı.
- **Provider:** `ChangeNotifier` yapısı üzerinden uygulama durumunu yönetmek ve ilgili widget'ların değişikliklerden haberdar olmasını sağlamak için tercih edildi.
- **GoRouter:** Uygulama içindeki sayfa geçişlerini ve yönlendirmeleri merkezi bir yapı üzerinden yönetmek için kullanıldı.
- **Hive CE:** Favori ürünleri cihaz üzerinde kalıcı olarak saklamak için tercih edildi.
- **Infinite Scroll Pagination:** Ürün listesinde kullanıcı aşağı kaydırdıkça yeni ürünlerin yüklenmesini ve sayfalama sürecinin yönetilmesini sağlamak için kullanıldı.
- **Async:** `CancelableOperation` aracılığıyla ihtiyaç duyulmayan asenkron işlemleri iptal edebilmek için kullanıldı.

## Projeyi Çalıştırma

### Gereksinimler

- Flutter SDK
- Dart SDK
- Android Studio veya Visual Studio Code

### Versiyon
* Flutter 3.44.8
* Dart 3.12.2

### Kurulum Adımları

1. Repoyu bilgisayarınıza klonlayın:

```bash
git clone <REPOSITORY_URL>
```

2. Proje dizinine gidin:

```bash
cd <PROJECT_DIRECTORY>
```

3. Gerekli paketleri yükleyin:

```bash
flutter pub get
```

4. Uygulamayı çalıştırın:

```bash
flutter run
```

## Klasör Yapısı

```text
lib/
├── data/
│   ├── components/
│   │   ├── custom_search_bar.dart
│   │   └── detail_product_bottom_sheet.dart
│   │
│   ├── core/
│   │   ├── delegates/
│   │   │   └── draggable_container_delegate.dart
│   │   └── utils/
│   │       ├── cache.dart
│   │       ├── logger_mixin.dart
│   │       └── page_router.dart
│   │
│   ├── models/
│   │   ├── base/
│   │   │   ├── product_item_model.dart
│   │   │   └── product_item_model.g.dart
│   │   └── view/
│   │       ├── custom_search_bar_view_model.dart
│   │       ├── favourite_products_screen_view_model.dart
│   │       └── product_screen_view_model.dart
│   │
│   ├── providers/
│   │   └── favourite_provider.dart
│   │
│   ├── screens/
│   │   ├── favourite_products_screen.dart
│   │   ├── products_screen.dart
│   │   └── splash_screen.dart
│   │
│   └── service/
│       └── product_service.dart
│
├── hive_registrar.g.dart
└── main.dart
```

### Klasörlerin Görevleri

- **components:** Arama çubuğu ve ürün detay penceresi gibi tekrar kullanılabilir arayüz bileşenlerini içerir.
- **core/delegates:** Flutter arayüz bileşenlerinde kullanılan özel delegate sınıflarını içerir.
- **core/utils:** Cache yönetimi, loglama ve sayfa yönlendirme gibi ortak yardımcı yapıları içerir.
- **models/base:** Ürün gibi temel veri modellerini ve bu modellere ait oluşturulan kodları içerir.
- **models/view:** Ekran ve bileşenlerle ilişkili ViewModel sınıflarını içerir.
- **providers:** Uygulama durumunu yöneten Provider sınıflarını içerir.
- **screens:** Ürün listesi, favoriler ve açılış ekranı gibi uygulamanın ana ekranlarını içerir.
- **service:** API iletişimi ve ürün verileriyle ilgili servis işlemlerini içerir.
- **main.dart:** Uygulamanın başlangıç noktasıdır.
- **hive_registrar.g.dart:** Hive veri modellerinin kayıt işlemleri için oluşturulan kodları içerir.

## Yapay Zeka Kullanımı

Geliştirme sürecinde yapay zekadan Flutter widget yapıları konusunda destek alındı.

Ayrıca karşılaşılan hataların analiz edilmesi, kodun iyileştirilmesi ve alternatif çözüm yaklaşımlarının değerlendirilmesi için kullanıldı. Önerilen çözümler projenin ihtiyaçlarına göre değerlendirilerek uygulandı.
