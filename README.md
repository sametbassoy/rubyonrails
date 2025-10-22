# Hello App - Ruby on Rails

Bir Ruby on Rails uygulaması. User, Post ve Comment modellerini içerir.

## Başlangıç

### Gereksinimler
- Ruby 3.4.7
- Rails 7.1.5.2
- SQLite3

### Kurulum

```bash
# Bağımlılıkları yükle
bundle install

# Veritabanını hazırla
rails db:create
rails db:migrate

# Sunucuyu başlat
rails server
```

Tarayıcıda açın: http://127.0.0.1:3000

## Modeller

- **User**: Kullanıcı (birden fazla Post ve Comment yazabilir)
- **Post**: Yazı (bir User'a ait, birden fazla Comment alabilir)
- **Comment**: Yorum (bir Post'a ve bir User'a ait)

## İlişkiler

```
User (1) ──── (N) Post
  │              │
  └──────────────┴──── (N) Comment
```

## Kullanım

```ruby
# Rails Console'da
rails console

# Kullanıcı oluştur
user = User.create(name: "Ahmet", email: "ahmet@example.com")

# Yazı oluştur
post = user.posts.create(title: "İlk Yazı", content: "Merhaba!")

# Yorum oluştur
comment = post.comments.create(content: "Harika!", user_id: user.id)
```

## Komutlar

```bash
rails server          # Sunucuyu başlat
rails console         # Console'u aç
rails db:migrate      # Migrasyonları çalıştır
rails db:reset        # Veritabanını sıfırla
```

## Teknolojiler

- Ruby on Rails 7.1.5.2
- SQLite3
- Puma

---

**Durum**: ✅ Aktif ve Çalışıyor
```
</markdown>
```

Bu kadar basit ve yeterli olur mu? 😊
