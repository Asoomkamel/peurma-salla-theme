# ثيم بيورما (Peurma Theme) - سلة

ثيم **بيورما (Peurma)** هو ثيم مخصص لمنصة **سلة (Salla)** مبني على معمارية **Twilight Themes Engine**. الثيم مستوحى من هيكل متجر **النقاوة الذهبية** ولكن بهوية العلامة التجارية الكاملة لبيورما.

<div align="center">
  <h1>🟢 Peurma | بيورما</h1>
  <p>ثيم سلة احترافي - متخصص في الأجهزة المنزلية والإلكترونيات</p>
</div>

---

## ✨ الأقسام الرئيسية للثيم

| القسم | الوصف |
|---|---|
| 🎬 **بانر رئيسي متحرك** | Enhanced Slider للصور الرئيسية |
| 💧 **فلاتر المياه المنزلية** | عرض منتجات الفلاتر المنزلية |
| ✅ **قسم الثقة** | موثقين بالمركز السعودي للأعمال |
| 🚰 **برادات المياه** | عرض منتجات البرادات |
| 🏭 **محطات التحلية المركزية** | عرض محطات التحلية |
| 💳 **دفع آمن ومتعدد** | طرق الدفع المتاحة |
| 💬 **قالوا عنا** | آراء العملاء المخصصة |
| 🏅 **مميزات المتجر** | إحصائيات المتجر |

---

## 🏗️ معمارية المشروع

```
Peurma/
├── twilight.json              # إعدادات الثيم (Twilight config)
├── package.json               # حزم npm
├── webpack.config.js          # إعدادات webpack
├── tailwind.config.js         # إعدادات Tailwind CSS
├── postcss.config.js          # إعدادات PostCSS
├── .vscode/                   # إعدادات VSCode
│   ├── settings.json
│   ├── extensions.json
│   ├── launch.json
│   └── tasks.json
├── public/                    # ملفات ناتجة من البناء (auto-generated)
│   ├── app.css
│   ├── app.js
│   ├── home.js
│   ├── product-card.js
│   └── main-menu.js
└── src/
    ├── locales/
    │   ├── ar.json            # الترجمات العربية
    │   └── en.json            # الترجمات الإنجليزية
    ├── assets/
    │   ├── images/            # صور المشروع
    │   ├── styles/            # ملفات SCSS
    │   │   ├── 01-settings/   # متغيرات (tailwind, fonts, global, breakpoints)
    │   │   ├── 02-generic/    # أنماط عامة (reset, common, ltr, rtl, animations)
    │   │   ├── 03-elements/   # عناصر (buttons, form, radio, radio-images)
    │   │   ├── 04-components/ # مكونات (header, footer, product, slider, ...)
    │   │   └── 05-utilities/  # أدوات مساعدة
    │   └── js/                # ملفات JavaScript
    │       ├── partials/      # وحدات JS مشتركة
    │       ├── home.js
    │       ├── product.js
    │       ├── cart.js
    │       └── ...
    └── views/                 # ملفات Twig
        ├── layouts/           # التخطيطات الرئيسية (master.twig, customer.twig)
        ├── pages/             # صفحات كاملة (index, product, cart, ...)
        │   ├── blog/
        │   ├── brands/
        │   ├── customer/
        │   ├── partials/
        │   └── product/
        └── components/        # مكونات قابلة لإعادة الاستخدام
            ├── header/
            ├── footer/
            └── home/          # مكونات الصفحة الرئيسية
```

---

## 🚀 البدء السريع (دليل التثبيت)

### 1) المتطلبات الأساسية

قبل البدء تأكد من توفر الأدوات التالية على جهازك:

| الأداة | الإصدار المطلوب | التحميل |
|---|---|---|
| **Node.js** | `v22.18.0` أو `>=24.11.0` | [nodejs.org](https://nodejs.org) |
| **pnpm** (مُوصى به) | `>= 8.0.0` | `npm install -g pnpm` |
| **VSCode** | الأحدث | [code.visualstudio.com](https://code.visualstudio.com) |
| **Salla CLI** | `>= 3.x` | `npm install -g @salla.sa/cli` |

> 💡 **ملاحظة لمستخدمي Windows:** لا تحتاج إلى WSL أو Git Bash. كل الأوامر تعمل من **PowerShell** العادي.

### 2) تثبيت Salla CLI

```powershell
# في PowerShell (يعمل على Windows / Mac / Linux)
npm install -g @salla.sa/cli

# التحقق من التثبيت
salla --version
```

### 3) فتح المشروع في VSCode

```powershell
# استنساخ المشروع (أو فك ضغط ملف zip)
cd Peurma

# فتح في VSCode مباشرة من سطر الأوامر
code .
```

> 💡 **نصيحة:** عند فتح VSCode لأول مرة، ستظهر لك رسالة `There are recommended extensions`، اضغط على **Install All** لتثبيت جميع الإضافات الموصى بها.

### 4) تثبيت الحزم (Dependencies) — الطريقة السريعة (Cross-platform)

**الطريقة 1 (الأسهل، موصى بها):** شغّل سكربت الإعداد التلقائي عبر Node.js — يعمل على Windows / Mac / Linux بدون الحاجة إلى bash:

```powershell
node setup.js
```

> هذا السكربت يفحص Node، pnpm، Salla CLI، يثبّت الحزم، ويبني الثيم تلقائياً.

أو ببساطة من VSCode: `Ctrl+Shift+P` → `Tasks: Run Task` → اختر **`Salla: Setup (Auto Install All)`**

**الطريقة 2 (يدوياً):** افتح الطرفية المدمجة في VSCode (`Ctrl+``) واكتب:

```powershell
pnpm install
```

> أو إذا كنت تفضل npm: `npm install`

### 5) تسجيل الدخول إلى سلة

```bash
salla login
```

> سيفتح المتصفح تلقائياً لربط حسابك بحساب المطور على سلة.

### 6) بناء الثيم (Build)

```bash
# للبيئة الإنتاجية (Production)
pnpm run production

# للتطوير (Development)
pnpm run development

# مع المراقبة التلقائية (Watch Mode)
pnpm run watch
```

### 7) معاينة الثيم (Preview)

```bash
# الأمر الكامل
salla theme preview

# الأمر المختصر
salla theme p
```

> يجب أن تكون داخل مجلد الثيم (`Peurma/`) عند تنفيذ هذا الأمر.

---

## ⌨️ اختصارات VSCode المفيدة

بعد تثبيت إضافة **Salla Theme Snippets** يمكنك استخدام اختصارات مخصصة لمكونات سلة.

| الاختصار | الوصف |
|---|---|
| `salla-header` | إنشاء هيكل الهيدر |
| `salla-footer` | إنشاء هيكل الفوتر |
| `salla-product-card` | بطاقة المنتج |
| `salla-slider` | سلايدر |
| `salla-component` | مكون الصفحة الرئيسية |
| `salla-payments` | بوابة الدفع |
| `salla-search` | مربع البحث |
| `salla-user-menu` | قائمة المستخدم |
| `salla-cart-summary` | ملخص السلة |

---

## 🛠️ المهام (Tasks) المعرّفة في VSCode

من قائمة `Terminal → Run Task...` أو `Ctrl+Shift+P` ثم `Tasks: Run Task`:

| المهمة | الوصف |
|---|---|
| `Salla: Setup (Auto Install All)` | فحص وتثبيت كل شيء تلقائياً (Node, pnpm, Salla CLI, deps, build) |
| `Salla: Install Dependencies` | تثبيت حزم المشروع فقط |
| `Salla: Build Production` | بناء نسخة الإنتاج |
| `Salla: Build Development` | بناء نسخة التطوير |
| `Salla: Watch (Auto Rebuild)` | وضع المراقبة التلقائية |
| `Salla: Preview Theme` | معاينة الثيم على متجر سلة |
| `Salla: Login` | تسجيل الدخول إلى حساب سلة |

---

## 📝 تخصيص الثيم

### تغيير الألوان الأساسية

اللون الأساسي يُدار من خلال لوحة تحكم المتجر في سلة (`theme.color.primary`)، ولا حاجة لتعديل الكود يدوياً. ولكن يمكنك تعديل الألوان الافتراضية في:

```js
// tailwind.config.js
colors: {
  'dark': '#1D1F1F',
  'darker': '#0E0F0F',
  'danger': '#AE0A0A',
  'primary-dark': 'var(--color-primary-dark)'
}
```

### إضافة قسم جديد في الصفحة الرئيسية

1. أنشئ ملف Twig جديد في `src/views/components/home/your-component.twig`
2. سجّل المكون في `twilight.json` ضمن قسم `components`
3. استدعِه في `src/views/pages/index.twig`:

```twig
{% component 'home.your-component' with {
    'position': 6,
    'title': 'عنوان القسم'
} %}
```

### تعديل البنر الرئيسي

افتح `src/views/pages/index.twig` وابحث عن قسم `home.enhanced-slider`:

```twig
{% component 'home.enhanced-slider' with {
    'position': 0,
    'component': {
        'slides': [
            {
                'image': 'رابط-الصورة',
                'title': 'العنوان',
                'description': 'الوصف'
            }
        ]
    }
} %}
```

---

## 🔧 أوامر Salla CLI المهمة

```powershell
# تسجيل الدخول
salla login

# إنشاء ثيم جديد
salla theme create

# رفع الثيم (Push)
salla theme push

# معاينة الثيم
salla theme preview
# أو
salla theme p

# التحقق من الثيم
salla theme validate

# نشر الثيم
salla theme publish
```

> 💡 **مستخدمو Windows:** جميع الأوامر تعمل من PowerShell. إذا واجهت خطأ `bash: command not found` أو `CreateProcessCommon:800` فاستخدم `node setup.js` بدلاً من `bash setup.sh`.

---

## ❓ حل المشاكل الشائعة (Troubleshooting)

### ❌ خطأ: `bash: command not found` أو `WSL ERROR: CreateProcessCommon:800`

هذا يعني أنك حاولت تشغيل `bash setup.sh` على Windows PowerShell. **لا تحتاج إلى bash على Windows!**

**الحل:**
```powershell
# استخدم Node.js بدلاً من bash
node setup.js

# أو عبر pnpm
pnpm run setup

# أو من VSCode: Ctrl+Shift+P → Tasks: Run Task → Salla: Setup (Auto Install All)
```

### ❌ خطأ: `pnpm: command not found`

```powershell
npm install -g pnpm
```

### ❌ خطأ: `salla: command not found`

```powershell
npm install -g @salla.sa/cli
```

### ❌ خطأ: `gyp ERR! find Python` أثناء `pnpm install`

هذا يعني أن بعض حزم Node تحتاج إلى Python للبناء. في Windows:

```powershell
npm install -g windows-build-tools
```

أو استخدم Node 20+ مع [windows-build-tools](https://github.com/felixrieseberg/windows-build-tools).

### ❌ بطء في البناء أو خطأ في `node-sass`

استخدم إصدار Node المحدد في `engines` من `package.json` (v22.18.0 أو >=24.11.0). إذا كنت تستخدم إصدار أقدم أو أحدث، قد تواجه مشاكل.

---

## 📋 قائمة التحقق قبل النشر

- [ ] تم تعديل جميع النصوص إلى هوية **بيورما**
- [ ] تم استبدال الشعار في `public/images/` أو رفعه من لوحة تحكم سلة
- [ ] تم تحديث الروابط في الفوتر (`/pages/terms`, `/pages/privacy`, إلخ)
- [ ] تم تحديث الرقم الضريبي في إعدادات المتجر
- [ ] تم اختبار المعاينة على الجوال والديسكتوب
- [ ] تم تشغيل `pnpm run production` لبناء النسخة النهائية

---

## 📚 مراجع مفيدة

- 📖 [وثائق سلة للمطورين](https://docs.salla.dev)
- 🛠️ [مستودع Salla CLI](https://github.com/sallaApp/Salla-CLI)
- 🎨 [معرض قوالب سلة](https://salla.sa/themes)
- 💬 [مجتمع سلة للمطورين على تيليجرام](https://t.me/salladev)

---

## 📄 الترخيص

MIT License - مرخص بموجب رخصة MIT.
