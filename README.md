# مواقيت الصلاة والقبلة | Mawaqeet & Qibla (AnubisLand)

تطبيق ويب تقدمي (**PWA**) احترافي لتحديد **مواقيت الصلاة** بدقة فلكية عالية في أي مكان في العالم، وتحديد **اتجاه القبلة** بالبوصلة التفاعلية الذكية، من تطوير شركة **AnubisLand**.

🌐 **الرابط المباشر:** https://mawaqeet.elwazir.org/

## المميزات الرئيسية
- **حساب فلكي دقيق دون الحاجة للإنترنت:** يدعم 10 هيئات حساب عالمية (الهيئة المصرية، أم القرى، رابطة العالم الإسلامي، ISNA، كراتشي، دبي، الكويت، قطر، سنغافورة، ديانت تركيا) مع دعم المذهب الحنفي والجمهور وتعديل خطوط العرض العليا.
- **تحديد الموقع عالمياً:** قاعدة بيانات مدمجة لأشهر مدن العالم + تحديد الموقع عبر GPS + بحث عالمي (OpenStreetMap) + إدخال إحداثيات مخصصة + حفظ المدن المفضلة.
- **بطاقات ملونة جذابة:** تصميم أنيق ببطاقات ملونة لكل صلاة مع عداد تنازلي حي للصلاة القادمة ومواقيت منتصف الليل والثلث الأخير.
- **بوصلة القبلة التفاعلية والذكية:** تدعم مستشعر الهاتف، محاكي اتجاه للحاسوب، خريطة المسار الدائري الأعظم إلى الكعبة المشرفة، وتحديد القبلة بالشمس.
- **الجدول الشهري والتصدير:** عرض الشهر كاملاً مع الطباعة/PDF وتصدير ملف تقويم `.ics`.
- **متابعة الصلوات والسنن + التنبيهات:** قائمة متابعة يومية للفروض والسنن الرواتب + إشعارات المتصفح ونغمة تنبيه لطيفة.
- **ثنائي اللغة (عربي / إنجليزي) + الوضع الفاتح والداكن + التحكم في الخط وحجمه + قابل للتثبيت كـ PWA.**

## Run locally

Plain static site, no build step and no dependencies. Serve the repo root over HTTP (needed for the service worker and geolocation):

```bash
python3 -m http.server 8000   # then open http://localhost:8000/
```

## Hosting & deploy

Served at https://mawaqeet.elwazir.org (self-hosted Caddy behind Cloudflare). Deploy from an up-to-date `main` with `scripts/deploy_elwazir.sh` (needs SSH access to the host). GitHub Pages continues to work, because all paths are relative.

When you change any cached file, bump `CACHE_NAME` in `sw.js` so installed copies update.
