# ज्योतिष दर्पण · Jyotish Darpan

Hindi + English Vedic astrology Android app — Kundli (D1–D60), Vimshottari/Yogini dasha,
Rashifal, Kundli Milan (36 gun), Panchang, Choghadiya/Hora, Vrat-Tyohar calendar,
Numerology, Vaastu, Ratna, Tarot. Poori tarah offline chalta hai.

## APK kaise milega
Har push par GitHub Actions apne aap APK banata hai:
**Actions → Build APK → latest run → Artifacts → JyotishDarpan-apk** (zip ke andar `JyotishDarpan.apk`).

## Structure
- `web/app.b64.part*` — app ka HTML/JS (xz + base64), CI mein `scripts/build_html.sh` se banta hai
- `app/` — Android WebView shell (Java, minSdk 24)

Calculations: Lahiri ayanamsa, [astronomy-engine](https://github.com/cosinekitty/astronomy) (MIT).
