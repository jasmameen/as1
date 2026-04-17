# نظام تسجيل الحضور (Flask)

تطبيق ويب مبني بـ Flask لإدارة الطلبة وتسجيل الحضور وتصدير التقارير.

## ملاحظة مهمة عن GitHub

رفع المشروع إلى GitHub **لا يعني تشغيله**.  
GitHub يحفظ الكود فقط، ولا يشغّل تطبيقات Flask على GitHub Pages.

لتشغيل التطبيق أونلاين استخدم:
- Render
- Railway

## التشغيل محليًا

1. إنشاء بيئة افتراضية:

```powershell
python -m venv .venv
.venv\Scripts\activate
```

2. تثبيت المتطلبات:

```powershell
pip install -r requirements.txt
```

3. تشغيل التطبيق:

```powershell
python run.py
```

4. افتح المتصفح:

`http://127.0.0.1:5000`

## النشر على Render

هذا المشروع يحتوي `render.yaml` جاهز.

1. ارفع الكود إلى GitHub.
2. من Render اختر **New +** ثم **Blueprint**.
3. اربط المستودع.
4. Render سيقرأ `render.yaml` تلقائيًا ويشغّل:
   - Build: `pip install -r requirements.txt`
   - Start: `gunicorn run:app`

## النشر على Railway

المشروع يحتوي `Dockerfile` و `railway.json` و `Procfile` جاهزين.

### خطأ شائع: `Railpack could not determine how to build` ومجلد `lab2/`

إذا كان مستودع GitHub منظمًا هكذا (الجذر ليس مجلد التطبيق):

```
المستودع/
└── lab2/
    ├── run.py
    ├── webapp/
    └── ...
```

فـ Railway يبني من **جذر المستودع** ولا يجد `requirements.txt` ولا `Dockerfile` ولا يعرف أنه مشروع Python، فيظهر خطأ مثل:

- `Railpack could not determine how to build the app`
- أو يظهر تحليل المحتوى: `./` ثم `lab2/` فقط

**الحل (الأفضل):** في Railway افتح الخدمة ثم:

1. **Settings** → **Root Directory** → اكتب: `lab2`
2. احفظ ثم **Redeploy**

بعدها سيبني من داخل `lab2` حيث يوجد `Dockerfile` و `requirements.txt`.

### بعد النشر

- إذا ظهرت الخدمة كـ **Unexposed service**، من **Settings** أنشئ **Public Domain** (أو **Generate Domain**) حتى يصبح لك رابط يفتح في المتصفح.

### التشغيل

- البناء عبر **Dockerfile** (محدد في `railway.json`).
- التشغيل: `gunicorn run:app` مع ربط المنفذ بـ `$PORT`.

## ملاحظات قاعدة البيانات

- التطبيق يستخدم SQLite محليًا (`attendance.db`).
- ملف قاعدة البيانات غير مرفوع إلى GitHub (موجود في `.gitignore`).
- بعد أول تشغيل على الاستضافة، سيتم إنشاء قاعدة جديدة تلقائيًا.

## متغيرات البيئة

- `SECRET_KEY`: يُفضل ضبطها بقيمة قوية في الاستضافة.
- `PORT`: تُدار تلقائيًا من Render/Railway.

