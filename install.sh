#!/data/data/com.termux/files/usr/bin/bash

echo "🚀 بدء تثبيت Squid Proxy المتقدم على Termux..."

# 1. تحديث وتثبيت الحزم
pkg update -y && pkg install squid curl apache2 -y

# 2. إنشاء مجلدات الكاش والسجلات
mkdir -p $PREFIX/var/cache/squid
mkdir -p $PREFIX/var/log/squid
chmod 755 $PREFIX/var/cache/squid

# 3. تحميل قائمة حظر الإعلانات
echo "🛡️ تحميل قائمة حظر الإعلانات..."
curl -s https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts | grep "^0.0.0.0" | awk '{print $2}' > $PREFIX/etc/squid/ad_block.txt

# 4. نسخ ملف الإعدادات
cp squid.conf $PREFIX/etc/squid/squid.conf

# 5. إعداد كلمة المرور الافتراضية (إذا لم تكن موجودة)
if [ ! -f $PREFIX/etc/squid/passwd ]; then
    echo "🔐 إنشاء كلمة مرور افتراضية (admin:admin)..."
    htpasswd -b -c $PREFIX/etc/squid/passwd admin admin
    echo "⚠️ يرجى تغيير كلمة المرور لاحقاً باستخدام الأمر: htpasswd $PREFIX/etc/squid/passwd admin"
fi

# 6. تهيئة الكاش
echo "⚙️ تهيئة الكاش..."
squid -z

echo "✅ تم التثبيت بنجاح!"
echo "لتشغيل الخادم: squid"
echo "لإيقافه: squid -k kill"
