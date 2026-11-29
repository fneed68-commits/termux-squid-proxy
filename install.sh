#!/data/data/com.termux/files/usr/bin/bash

echo "🚀 بدء تثبيت Squid Proxy على Termux..."

# 1. تحديث وتثبيت الحزم
pkg update -y && pkg install squid git -y

# 2. إنشاء مجلدات الكاش والسجلات
mkdir -p $PREFIX/var/cache/squid
mkdir -p $PREFIX/var/log/squid
chmod 755 $PREFIX/var/cache/squid

# 3. نسخ ملف الإعدادات
cp squid.conf $PREFIX/etc/squid/squid.conf

# 4. تهيئة الكاش
echo "⚙️ تهيئة الكاش..."
squid -z

echo "✅ تم التثبيت بنجاح!"
echo "لتشغيل الخادم، استخدم الأمر: squid"
echo "لإيقافه: squid -k kill"
