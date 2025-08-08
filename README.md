# Sağlık Takip Uygulaması

Modern ve kullanıcı dostu bir Flutter uygulaması ile günlük su tüketiminizi ve aktivitelerinizi takip edin.

## Özellikler

### 🚰 Su Takibi
- Günlük su tüketimi takibi
- Kolay su ekleme (200ml, 250ml, 300ml, 350ml)
- Günlük hedef takibi ve progress gösterimi
- Haftalık su tüketimi grafikleri

### 🏃‍♂️ Aktivite Takibi
- Farklı aktivite türleri (Yürüyüş, Koşu, Bisiklet, Yüzme, Spor Salonu, Yoga)
- Aktivite süresi ve kalori hesaplama
- Günlük aktivite hedefi takibi
- Haftalık aktivite istatistikleri

### 📊 İstatistikler
- Haftalık su tüketimi grafikleri
- Haftalık aktivite süresi grafikleri
- Ortalama ve en yüksek değerler
- Görsel raporlar

### 🎨 Modern UI/UX
- Material Design 3
- Gradient renkler ve modern kartlar
- Responsive tasarım
- Smooth animasyonlar

## Teknolojiler

- **Flutter** - UI Framework
- **Provider** - State Management
- **fl_chart** - Grafik kütüphanesi
- **intl** - Tarih formatlama
- **Mock Data** - Test verileri

## Kurulum

1. Flutter SDK'yı yükleyin
2. Projeyi klonlayın
3. Bağımlılıkları yükleyin:
```bash
flutter pub get
```
4. Uygulamayı çalıştırın:
```bash
flutter run
```

## Proje Yapısı

```
lib/
├── models/           # Veri modelleri
├── providers/        # State management
├── screens/          # Ekranlar
├── services/         # Servisler
├── theme/           # Tema ve renkler
├── widgets/         # Yeniden kullanılabilir widget'lar
└── main.dart        # Ana uygulama dosyası
```

## Ekranlar

### Ana Sayfa (Dashboard)
- Günlük su ve aktivite progress kartları
- İstatistik kartları (Kalori, BMI)
- Hızlı eylemler
- Son girişler listesi
- Su ekleme butonu

### İstatistikler
- Su tüketimi grafikleri
- Aktivite süresi grafikleri
- Haftalık veriler
- Ortalama ve en yüksek değerler

### Aktivite Ekleme
- Aktivite türü seçimi
- Süre belirleme
- Not ekleme
- Önizleme kartı

## Mock Veriler

Uygulama şu anda mock veriler kullanmaktadır:
- Örnek kullanıcı profili
- Son 7 günün su girişleri
- Son 7 günün aktivite girişleri
- Rastgele veriler ile gerçekçi deneyim

## Gelecek Özellikler

- [ ] Veritabanı entegrasyonu (SQLite/Hive)
- [ ] Bildirimler ve hatırlatıcılar
- [ ] Profil düzenleme
- [ ] Hedef ayarlama
- [ ] Sosyal özellikler
- [ ] Dark mode
- [ ] Çoklu dil desteği

## Katkıda Bulunma

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/AmazingFeature`)
3. Commit yapın (`git commit -m 'Add some AmazingFeature'`)
4. Push yapın (`git push origin feature/AmazingFeature`)
5. Pull Request oluşturun

## Lisans

Bu proje MIT lisansı altında lisanslanmıştır.

## İletişim

Proje hakkında sorularınız için issue açabilirsiniz.
