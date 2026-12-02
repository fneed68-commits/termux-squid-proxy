#!/data/data/com.termux/files/usr/bin/bash

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}🔍 جاري فحص حالة Termux Squid Proxy...${NC}\n"

# 1. فحص PM2 باستخدام pm2 pid (طريقة مباشرة وموثوقة)
PM2_PID=$(pm2 pid squid-proxy 2>/dev/null | tail -n 1)

if [ -n "$PM2_PID" ] && [ "$PM2_PID" != "0" ]; then
    echo -e "1. حالة PM2: ${GREEN}✅ يعمل (Online) - PID: $PM2_PID${NC}"
else
    echo -e "1. حالة PM2: ${RED}❌ متوقف (Offline)${NC}"
    echo -e "   💡 للحل: قم بتشغيل الأمر ${YELLOW}pm2 start squid-proxy${NC}"
    exit 1
fi

# 2. فحص الاستجابة (اختبار الشبكة)
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" -x http://127.0.0.1:3128 http://example.com --max-time 5)

if [ "$HTTP_CODE" == "200" ]; then
    echo -e "2. اختبار الشبكة: ${GREEN}✅ يستجيب بنجاح (HTTP 200)${NC}"
else
    echo -e "2. اختبار الشبكة: ${RED}⚠️ لا يستجيب (كود: $HTTP_CODE)${NC}"
fi

# 3. فحص استهلاك الذاكرة
MEM_USAGE=$(pm2 jlist | grep -o '"name":"squid-proxy".*"memory":[0-9]*' | grep -o '[0-9]*$' | awk '{printf "%.2f MB\n", $1/1024/1024}')

if [ -n "$MEM_USAGE" ]; then
    echo -e "3. استهلاك الذاكرة: ${GREEN}$MEM_USAGE${NC}"
fi

echo -e "\n${GREEN}✨ الفحص اكتمل!${NC}"
