# Mini Katalog

Flutter ile geliştirilmiş, ürünleri keşfetme ve basit bir alışveriş akışını deneme amacı taşıyan mobil katalog uygulaması. Ana sayfadaki öne çıkan ürünlerden ürün listesine geçebilir, ürün ayrıntılarını inceleyebilir ve ürünleri uygulama içi sepete ekleyebilirsiniz.

> **Eğitim ve demo projesidir.** Gerçek bir mağaza, ödeme sistemi veya canlı ürün API'si içermez. Ürün verileri uygulama içindeki JSON dosyasından okunur; ödeme adımı yalnızca arayüz simülasyonudur.

## Özellikler

- **Ana sayfa:** Banner, ürün listesine geçiş düğmesi ve JSON verisinden gösterilen ilk altı öne çıkan ürün.
- **Ürün kataloğu:** İki sütunlu ürün kartları ve ürün adı veya kısa açıklama metninde arama.
- **Ürün detayları:** Ürün görseli, adı, kısa tanıtımı, açıklaması, fiyatı ve teknik özellikleri.
- **Sepet:** Ürün ekleme ve çıkarma, sepet rozeti, toplam tutar ve ödeme simülasyonu.
- **Görseller:** Uygulama içi banner ve JSON'da belirtilen ürün görselleri. Görsel yüklenemezse yer tutucu gösterilir.
- **Ekran yönlendirmeleri:** Ana sayfa, ürün listesi, ürün detayı ve sepet arasında named route kullanımı.
- **Arayüz:** Material 3 bileşenleri ve `ChangeNotifier` ile sepet güncellemeleri.

## Teknolojiler

- Flutter **3.50.2**
- Dart **3.14.2** (projenin SDK aralığı: `>=3.0.0 <4.0.0`)
- Yalnızca Flutter SDK'sı; uygulama kodunda ek runtime paketi kullanılmıyor.

## Gereksinimler

- Flutter SDK ve Dart SDK
- Android için Android Studio/Android SDK ve bir emulator ya da bağlı Android cihaz
- iOS için macOS, Xcode ve iOS Simulator ya da bağlı iPhone
- Web için Chrome

Kurulumun durumunu görmek için:

```bash
flutter doctor -v
```

## Kurulum ve çalıştırma

Depoyu klonladıktan sonra proje klasöründe bağımlılıkları çözümleyin ve uygulamayı başlatın:

```bash
flutter pub get
flutter run
```

Birden fazla cihaz bağlıysa önce cihazları listeleyin:

```bash
flutter devices
```

Ardından hedef cihazın kimliğiyle çalıştırın:

```bash
flutter run -d <cihaz-kimliği>
```

Örnek hedefler:

```bash
flutter run -d chrome
flutter run -d <ios-simulator-id>
flutter run -d <android-device-id>
```

Android emulator oluşturmak veya iOS Simulator başlatmak için ilgili Android Studio ya da Xcode araçlarını kullanın. Flutter'ın kullanılabilir hedefleri görmediği durumlarda `flutter doctor -v` ve `flutter devices` çıktısını kontrol edin.

## Test ve statik analiz

Widget testlerini ve Dart analizini çalıştırın:

```bash
flutter test
flutter analyze
```

Mevcut widget testi ana sayfada uygulama başlığının ve ürün listesine geçiş düğmesinin gösterildiğini kontrol eder.

## Uygulama akışı

1. Uygulama açıldığında ana sayfa ve katalog banner'ı gösterilir.
2. **Ürün listesine git** düğmesi kataloğu açar. Arama alanı ürün adında ve kısa tanıtımında eşleşme arar.
3. Bir ürün kartına dokunulduğunda ürün detay ekranı açılır.
4. **Sepete Ekle** düğmesi ürünü sepete ekler; üst çubuktaki sepet rozeti ürün sayısını gösterir.
5. Sepette ürünleri tek tek çıkarabilir veya **Ödeme (simülasyon)** düğmesiyle simülasyonu tamamlayabilirsiniz. Bu işlem sepeti temizler; gerçek sipariş ya da ödeme oluşturmaz.

## Veri ve görseller

Ürünler `assets/data/products.json` dosyasındaki `data` listesinden yüklenir. Bu dosya uygulama tarafından **asset olarak** okunur; çalışma anında `wantapi.com` adresine API isteği gönderilmez. İçindeki ürün görsel adresleri HTTP(S) URL'leridir; görsellerin görüntülenmesi için internet bağlantısı gerekir.

Her ürün kaydı şu alanları kullanır:

| Alan | Açıklama |
| --- | --- |
| `id` | Ürünün sayısal kimliği |
| `name` | Ürün adı |
| `tagline` | Kısa tanıtım metni |
| `description` | Ürün açıklaması |
| `price` | Ekranda gösterilen fiyat metni |
| `currency` | Para birimi kodu |
| `image` | Asset yolu veya ağ görseli URL'si |
| `specs` | Ürün özelliklerini içeren anahtar-değer eşlemesi |

`ProductRepository` yüklenen ürünleri uygulama belleğinde önbelleğe alır. Sepet de `CartModel` singleton'ı üzerinden uygulama çalıştığı sürece bellekte tutulur; uygulama kapatılıp açıldığında sepet saklanmaz. Sepet toplamı fiyat metnindeki sayısal değerden hesaplanır; demo verisi ABD doları biçimindedir.

Banner dosyası `assets/images/banner.png` konumundadır. Bu asset'ler `pubspec.yaml` içinde tanımlanmıştır. Yeni yerel görsel eklediğinizde asset tanımının bu kapsama girdiğini kontrol edin.

## Proje yapısı

```text
lib/
  main.dart                       Uygulama teması ve named route tanımları
  models/
    product.dart                  Ürün modeli ve JSON dönüştürme
  data/
    product_repository.dart       Ürün JSON dosyasını okuma ve önbellekleme
  state/
    cart_model.dart               Sepet verisi ve toplam hesaplama
  screens/
    home_page.dart                Ana sayfa ve öne çıkanlar
    product_list_page.dart        Ürün arama ve katalog ızgarası
    detail_page.dart              Ürün ayrıntıları ve sepete ekleme
    cart_page.dart                Sepet ve ödeme simülasyonu
  widgets/
    cart_icon_button.dart         Sepet düğmesi ve ürün sayısı rozeti
    product_card.dart             Katalog ürün kartı
    product_image.dart            Asset/ağ görseli ve hata yer tutucusu
assets/
  data/products.json              Demo katalog verisi
  images/banner.png               Ana sayfa banner'ı
test/
  widget_test.dart                Ana sayfa widget testi
```

## Ekran görüntüleri

Proje kökündeki `screenshots/` klasörüne ekran görüntüleri ekleyebilirsiniz. Teslim veya dokümantasyon için ana sayfa, ürün listesi, ürün detayı ve sepet ekranlarını ayrı görseller olarak kaydetmeniz önerilir.
