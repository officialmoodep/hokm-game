# ساخت اپ اندروید «حکم» (رایگان) — پروژه‌ی کاملاً جدا از ربات تلگرام

## مرحله‌ی ۰: سرور بازی (یک‌بار)
1. تو supabase.com یک پروژه‌ی رایگان بساز (یا از پروژه‌ی دیگه‌ات استفاده کن؛ فقط دو جدول `hokm_rooms` و `hokm_seen` اضافه می‌شه).
2. Edge Functions → Create function، اسمش دقیقاً `hokm`، «Verify JWT» رو **خاموش** کن، محتوای فایل `hokm-server/index.ts` رو توش بذار و Deploy بزن. (جدول‌ها خودکار ساخته می‌شن.)
3. آدرس تابع: `https://<شناسه‌ی پروژه>.supabase.co/functions/v1/hokm`. (این آدرس از قبل تو `www/index.html` گذاشته شده؛ فقط اگه پروژه‌ی Supabase دیگه‌ای ساختی، خط `FUNCTION_URL` رو عوض کن.)
4. تست سریع: آدرس رو تو مرورگر باز کن؛ باید `ok` ببینی.

## راه ۱ (پیشنهادی): ساخت APK با GitHub، بدون نصب هیچ برنامه‌ای
1. تو github.com حساب رایگان بساز و یک مخزن (Repository) جدید بساز (مثلاً hokm-app).
2. **Add file → Upload files** رو بزن و *همه‌ی محتویات همین پوشه* رو بکش داخلش (پوشه‌های `www`، `assets` و `.github`، و فایل‌های `package.json` و `capacitor.config.json`). اگه `.github` آپلود نشد، فایل `android.yml.txt` رو با اسم و مسیر `.github/workflows/android.yml` بساز (New file).
3. تب **Actions** → **Build Android APK** → **Run workflow**. حدود ۶ تا ۱۰ دقیقه طول می‌کشه.
4. آخرِ اجرا، پایین صفحه تو بخش **Artifacts** فایل `hokm-debug-apk` رو دانلود کن (zip رو باز کن)؛ همون APK رو روی گوشی نصب کن.

## امضا برای کافه‌بازار / مایکت
1. روی کامپیوتر (با جاوا) `make-keystore.sh` رو اجرا کن. فایل `hokm.keystore` رو **جای امن نگه دار** (برای همیشه لازمه).
2. تو GitHub: Settings → Secrets and variables → Actions، چهار Secret بساز:
   `KEYSTORE_B64` (خروجی اسکریپت)، `KEYSTORE_PASSWORD`، `KEY_ALIAS` (= hokm)، `KEY_PASSWORD`.
3. دوباره Run workflow بزن؛ این‌بار `hokm-release-apk` هم ساخته می‌شه. همون رو تو بازار/مایکت آپلود کن.

## راه ۲: روی کامپیوتر خودت
با Node 20+ و Android Studio: `npm install` ← `npx cap add android` ← `npx capacitor-assets generate --android` ← `npx cap sync android` ← `npx cap open android`.

## نکته‌ها
- آپدیت صفحه‌ی بازی (`www/index.html`) داخل APK پک می‌شه؛ برای هر تغییر تو HTML باید APK جدید بسازی و آپدیت کنی. سرور (Supabase) مستقل از اپ آپدیت می‌شه.
- `appId` (com.hokm.game) رو قبل از اولین انتشار اگه خواستی تو `capacitor.config.json` عوض کن؛ بعد از انتشار ثابت می‌مونه.
- نسخه‌ی iOS رایگان نیست؛ برای آیفون همون PWA یا خود تلگرام.
