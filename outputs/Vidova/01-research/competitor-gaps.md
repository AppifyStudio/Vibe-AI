# Vidova — Competitive Gaps ve Fırsatlar

## Önceliklendirilmiş gap'ler

### 1. `Photo to Video` metadata açıklığı — yüksek öncelik

Rakiplerin 3/10'u bu ifadeyi açıklamasında kullanıyor, fakat **0/10 title veya subtitle'da** kullanıyor. Vidova'nın temel işleviyle birebir eşleşir.

**Aksiyon:** `Photo to Video & AI Animator` subtitle'ını ilk varyant yap; ilk screenshot başlığı `Turn Photos Into AI Videos` olsun.

### 2. `Photo Animator` açıklığı — yüksek öncelik

Doğrudan 10 rakibin hiçbirinde title/subtitle eşleşmesi yok. `photo animator AI` araması 190 API sonucu döndürse de doğrudan AI-video rakipleri ilk 20'de görünmüyor; sorgu farklı bir rekabet kümesine açılıyor.

**Aksiyon:** Subtitle'da `AI Animator`; description ve keyword alanında `animate`/`animation`. “Old photo” yalnızca ürün deneyimi gerçekten destekliyorsa kullanılmalı.

### 3. 90+ şablon kanıtı — yüksek öncelik

`video templates` 10 rakibin yalnızca 1'inde belirgin metadata ifadesi. Vidova'nın 90+ template kapsamı ölçülebilir bir farklılaştırıcıdır.

**Aksiyon:** Screenshot 3'te `90+ AI Video Templates`; description'ın ilk 3 satırında şablon çeşitliliği.

### 4. Image + text çift giriş modu — orta-yüksek öncelik

`image to video` ve `text to video` açıklamalarda yaygın olsa da title/subtitle düzeyinde yalnızca 2/10'ar rakipte. Tek bir uygulamada iki modun açık biçimde anlatılması önemli.

**Aksiyon:** Title head term; subtitle photo dönüşümü; keyword field'da `text,image`; screenshot 1–2 art arda photo-to-video ve text-to-video akışını kanıtlasın.

### 5. Social output intent — orta öncelik

`reels` 7/10 ve `shorts` 4/10 açıklamada geçiyor, fakat 0/10 title/subtitle'da. Bu alan discovery'den çok conversion mesajıdır.

**Aksiyon:** Keyword field'da `reels,shorts,viral`; screenshot/caption'da “Ready for Reels & Shorts”. Subtitle alanını bu terimlere harcama.

### 6. Cinematic sonuç vaadi — orta öncelik

`cinematic video` yalnızca 2/10 rakip metadata'sında belirgin. Ancak jenerik “cinematic” iddiası görsel proof gerektirir.

**Aksiyon:** `cinematic` keyword field'a; screenshot'ta motion/effect örneği ve mümkünse before/after.

## Kaçınılması gereken rakip hataları

- Title ve subtitle'da aynı sözcükleri tekrar etmek: VideoMax ve OpenVideo değerli alanı `AI`/`video` tekrarlarıyla tüketiyor.
- Aşırı generik title: brand görünürlüğünü zayıflatır ve ayırt ediciliği düşürür.
- Dil/typo kalite sinyali: VideoGPT subtitle'ında `Aı`, Vidmor'da `Al` gözleniyor. Vidova EN-US metadata QA ile güven avantajı yaratmalı.
- Feature dump: `maker/editor/creator/generator` kelimelerini aynı yüzeyde üst üste bindirmek okunabilirliği düşürür.

## Vidova positioning matrisi

| Mesaj | Rakip doygunluğu | Vidova uyumu | Karar |
|---|---|---|---|
| AI video generator | Çok yüksek | Tam | Title'da savunma amaçlı kullan |
| Photo to video | Düşük metadata doygunluğu | Tam | Subtitle ve screenshot 1 |
| AI animator | Çok düşük | Tam | Subtitle / keyword field kombinasyonu |
| Text to video | Orta | Tam | Keyword field ve screenshot 2 |
| 90+ templates | Çok düşük | Güçlü kanıt | Screenshot 3 / description |
| Reels & Shorts | Description'da yüksek | Güçlü | Conversion copy, title değil |
| Cinematic effects | Düşük-orta | Güçlü | Keyword field ve visual proof |

## Önerilen testler

1. **Subtitle PPO:** `Photo to Video & AI Animator` vs `Image to Video AI Maker`.
2. **Title PPO:** `Vidova: AI Video Generator` vs `Vidova: AI Video Maker`.
3. **Screenshot 1:** “Turn Photos Into AI Videos” before/after vs tek sonuç videosu.
4. **Screenshot 3:** “90+ AI Video Templates” sayı kanıtı vs “Viral Effects for Reels”.

Başarı metriği: App Store Connect impression→product-page ve product-page→download dönüşümü; test başına tek ana değişken, en az bir tam haftalık döngü ve yeterli trafik.

