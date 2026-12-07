#!/bin/sh
# یک‌بار اجرا کن و فایل hokm.keystore رو جایی امن نگه دار؛ اگه گم بشه نمی‌تونی آپدیتِ همین اپ رو تو بازار/مایکت بذاری.
keytool -genkeypair -v -keystore hokm.keystore -alias hokm -keyalg RSA -keysize 2048 -validity 10000
echo "حالا این رو کپی کن و تو GitHub بذار (Secret به اسم KEYSTORE_B64):"
base64 -w0 hokm.keystore 2>/dev/null || base64 hokm.keystore | tr -d '\n'; echo
