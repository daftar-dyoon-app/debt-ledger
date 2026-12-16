# دفتر الديون · Debt Ledger

An Android app that replaces the paper notebook small shops use to track customer debts. Arabic-first (RTL) with an English mode, built for one shop owner and one phone: no accounts, no server, no analytics. The shop owner records debts and payments, follows up on who owes what, and keeps everything on the device.

This repository is the real source of the app: the web UI that makes up every screen, and the Android shell around it.

- **Package:** `com.grocerydebts.app`
- **Version in this snapshot:** 1.6.1 (build 31), minSdk 29 (Android 10), targetSdk 36
- **Language of the UI:** Arabic and English
- **License:** MIT

---

## What it does

**Customers and debts**
- Per-customer ledger with debts, payments, partial payments, write-offs (with a required reason) and returns.
- Two currencies, Syrian pound and US dollar, each with its own balance and no automatic conversion. An optional exchange-rate log records the rate used on a transaction for reference only.
- Debt cap per customer (warns, never blocks), customer rating, per-customer notes, optional "who received the goods" field, optional customer signature captured on screen.
- Debt aging, due dates, promises to pay, installments, and a "start with these" list of the five customers to follow up first.
- Immutable-style ledger: entries are reversed by a compensating entry, customers are archived, nothing is deleted from inside the app. A period lock stops edits to transactions dated before a chosen day, with a logged reason.

**Everyday work**
- Daily summary and a home pie chart of outstanding debt.
- Payment reminders as ready-to-send WhatsApp messages in three tones, all editable. Every phone number in the app is a button that opens that customer's chat.
- A separate notification per due date, with the customer name and the remaining amount, sent at 9 AM on the due day.
- Voice entry: speak the amount instead of typing it, using an offline speech engine downloaded once on first use.
- Handwriting and invoice reading: photograph a page and have it read. This is opt-in and off by default; it uses the owner's own OCR key and sends the photo to that service only after confirmation. Parsed items are always shown for review before they touch a balance.
- Products and inventory with low-stock alerts and a stock forecast, supplier ledger, cash box and expenses, receipts, printed statements.
- Statements as images or PDF for WhatsApp, and an XLSX export of the ledger.
- Multiple independent branches, each with its own book.
- Customer live link (optional, per customer): a read-only, encrypted snapshot page the customer can open, hosted at an address the owner configures. Off until the owner enables it for a specific customer.

**Access and backups**
- App lock by PIN, fingerprint or the phone's own lock; blocks screenshots and the recent-apps preview. The lock protects opening the app; it is not encryption of the stored data, and the app says so.
- Manual backup and restore, plain or encrypted with a passphrase the owner chooses (PBKDF2-SHA256, 600k iterations, AES-256-GCM).
- Daily automatic backup at midnight, encrypted with a passphrase, written to the Downloads folder.
- Optional update check that reads a single version number from a public file and sends nothing.

---

## Architecture

This is a **hybrid app**, and it is worth saying plainly what that means here.

- `assets/index.html` is the whole application: every screen, the data model, calculations, reports, and the encrypted backup code. It is plain JavaScript and CSS in one file, no framework and no build step, loaded in a WebView.
- The Android side is a small Java shell: WebView host, the JS bridge (`AndroidBridge`), the nightly backup worker, due-date and reminder alarms, printing, sharing, the customer-link network calls, and the activation check. It is included here as **smali**, the disassembled form, because the shell was built from a third-party APK shell and there is no Gradle project for it. That is the honest state of the code: the web layer is authored source, the shell is decompiled source that is edited and re-signed.
- `res/` and `AndroidManifest.xml` are the shell's resources and manifest. `apktool.yml` is the apktool project descriptor.

```
assets/index.html      the app: all screens and logic
smali/                 shell classes (Java, decompiled)
smali_classes2/        shell classes, second dex
res/                   shell resources
AndroidManifest.xml    shell manifest
original/              manifest as it was before decoding (kept by apktool)
PATCH.md               change notes for the 1.6.0 and 1.6.1 builds
```

---

## Build

You need `apktool`, a JDK, and Android build-tools (`zipalign`, `apksigner`).

```bash
# 1. assemble the APK from this folder
apktool b -o out.apk .

# 2. align it
zipalign -f 4 out.apk aligned.apk

# 3. sign it with YOUR OWN key (see below)
apksigner sign --ks my-release-key.p12 --ks-pass file:pass.txt --out debt-ledger.apk aligned.apk
```

Notes:

- The build outputs (`build/`, `*.apk`) are ignored by git; apktool recreates them.
- The app's own release keystore is **not** in this repository and never will be. Sign with your own key. Android treats a different key as a different app, so an APK signed with your key will not install over a copy signed with another.
- `smali_classes2/com/grocerydebts/ShortLic.smali` holds the HMAC key used for short activation codes. In this repository those 32 bytes are **placeholders**, not the real key. Put your own key there if you build a release you intend to license.
- The activation check (`LicenseCore`, `License`) verifies a signed license with an embedded public key, so a build from this tree still runs the 24-hour trial and license screen.

---

## Data and privacy

- All shop data lives in the app's private storage on the phone. Nothing is uploaded, and the app has no account and no analytics.
- Optional, off by default, and only when the owner turns them on: photo reading sends one photo to the OCR service the owner configured with their own key, and the customer live link publishes an encrypted snapshot of one customer's statement to an address the owner sets.
- The daily automatic backup is encrypted with a passphrase the owner chooses. Exported plain backups and the XLSX export are readable files; the app warns about this where it matters.
- The app's lock is a screen lock, not encryption of stored data. That limit is stated inside the app too.

---

## Status

A working personal project, used daily by its author and developed in the open. Not on Google Play. Feedback and issues are welcome; expect the code to keep moving.

---

# دفتر الديون

تطبيق أندرويد يستبدل دفتر الورق الذي تستخدمه البقاليات والمحلات الصغيرة لمتابعة ديون الزبائن. عربي أولاً (من اليمين إلى اليسار) مع وضع إنجليزي، مبني لصاحب محل واحد وهاتف واحد: بلا حسابات ولا خادم ولا تتبّع. صاحب المحل يسجّل الديون والتسديدات، ويتابع من عليه كم، وكل شيء يبقى على الجهاز.

هذا المستودع هو المصدر الحقيقي للتطبيق: طبقة الويب التي تتكوّن منها كل الشاشات، وشلّ أندرويد حولها.

- **اسم الحزمة:** `com.grocerydebts.app`
- **الإصدار في هذه النسخة:** 1.6.1 (بناء 31)، minSdk 29 (أندرويد 10)، targetSdk 36
- **لغة الواجهة:** العربية والإنجليزية
- **الترخيص:** MIT

## ما يفعله

**الزبائن والديون**
- دفتر لكل زبون: ديون وتسديدات ودفعات جزئية وإعفاءات (بسبب إلزامي) ومرتجعات.
- عملتان، الليرة السورية والدولار، لكل واحدة رصيد منفصل بلا تحويل تلقائي. سجل سعر صرف اختياري يوثّق السعر المستخدم مع الحركة للعلم فقط.
- سقف دين لكل زبون (ينبّه ولا يمنع)، تقييم للزبون، ملاحظات، حقل اختياري لمن استلم البضاعة، وتوقيع اختياري على الشاشة.
- أعمار الديون، مواعيد السداد، الوعود بالسداد، الأقساط، وقائمة «ابدأ بهؤلاء» بأول خمسة زبائن يجب متابعتهم.
- السجل لا يُمسح من داخل التطبيق: الحركة تُلغى بحركة عكسية والزبون يُؤرشف. قفل فترة يمنع تعديل ما قبل تاريخ محدد، مع تسجيل السبب.

**العمل اليومي**
- ملخّص يومي ورسم دائري للديون القائمة في الصفحة الرئيسية.
- رسائل تذكير جاهزة للإرسال على واتساب بثلاث نبرات، كلها قابلة للتعديل. كل رقم هاتف في التطبيق زر يفتح محادثة صاحبه.
- إشعار منفصل لكل موعد سداد، فيه اسم الزبون والمبلغ المتبقي، يصل صباح يوم الموعد.
- إدخال بالصوت: تنطق المبلغ بدل كتابته، بمحرّك صوتي يعمل دون إنترنت ويُنزَّل مرة واحدة عند أول استخدام.
- قراءة الخط اليدوي والفواتير: تصوّر الصفحة وتُقرأ. اختيارية ومغلقة افتراضياً، تستخدم مفتاح خدمة القراءة الخاص بصاحب المحل، وترسل الصورة بعد تأكيده فقط. النتائج تُعرض للمراجعة قبل أن تمسّ أي رصيد.
- المنتجات والمخزون مع تنبيه نقص وتوقّع للنفاد، دفتر الموردين، الصندوق والمصاريف، الوصولات، وكشوف مطبوعة.
- كشف الحساب صوراً أو PDF لواتساب، وتصدير الجدول XLSX.
- فروع مستقلة، لكل فرع دفتره.
- رابط مباشر للزبون (اختياري ولكل زبون على حدة): صفحة للقراءة فقط، مشفّرة، يفتحها الزبون على عنوان يحدده صاحب المحل. متوقف حتى يفعّله لزبون معيّن.

**القفل والنسخ الاحتياطي**
- قفل التطبيق برمز أو بصمة أو قفل الهاتف، ويمنع لقطات الشاشة وصورة التطبيقات الأخيرة. القفل يحمي الفتح وليس تشفيراً للبيانات المخزنة، والتطبيق يقول ذلك.
- نسخ يدوي واستعادة، عادي أو مشفّر بعبارة مرور يختارها صاحب المحل (PBKDF2-SHA256 بستّمائة ألف دورة، AES-256-GCM).
- نسخة تلقائية يومية عند منتصف الليل، مشفّرة بعبارة مرور، تُكتب في مجلد التنزيلات.
- فحص تحديث اختياري يقرأ رقم إصدار واحداً من ملف عام ولا يرسل شيئاً.

## البنية

التطبيق **هجين**، ومن المفيد قول ما يعنيه ذلك هنا بوضوح.

- `assets/index.html` هو التطبيق كله: كل الشاشات، نموذج البيانات، الحسابات، التقارير، وشيفرة النسخ المشفّر. جافاسكربت وCSS عاديان في ملف واحد، بلا إطار عمل وبلا خطوة بناء، يُحمَّل داخل WebView.
- طبقة أندرويد شلّ صغير بجافا: مضيف الـWebView، جسر `AndroidBridge`، عامل النسخ الليلي، منبّهات المواعيد والتذكير، الطباعة، المشاركة، اتصالات رابط الزبون، وفحص التفعيل. وهي هنا بصيغة **smali**، أي الصيغة المفكوكة، لأن الشلّ بُني من APK شلّ جاهز ولا يوجد له مشروع Gradle. هذه هي الحقيقة كما هي: طبقة الويب مصدر مكتوب، والشلّ مصدر مفكوك يُعدَّل ويُوقَّع من جديد.
- `res/` و`AndroidManifest.xml` موارد الشلّ ومانيفسته، و`apktool.yml` وصف مشروع apktool.

```
assets/index.html      التطبيق: كل الشاشات والمنطق
smali/                 أصناف الشلّ (جافا مفكوكة)
smali_classes2/        أصناف الشلّ، الديكس الثاني
res/                   موارد الشلّ
AndroidManifest.xml    مانيفست الشلّ
original/              المانيفست قبل التفكيك (يحفظه apktool)
PATCH.md               ملاحظات تغييرات 1.6.0 و1.6.1
```

## البناء

تحتاج `apktool` وJDK وأدوات بناء أندرويد (`zipalign`، `apksigner`).

```bash
# 1. تجميع الـAPK من هذا المجلد
apktool b -o out.apk .

# 2. المحاذاة
zipalign -f 4 out.apk aligned.apk

# 3. التوقيع بمفتاحك أنت (انظر أدناه)
apksigner sign --ks my-release-key.p12 --ks-pass file:pass.txt --out debt-ledger.apk aligned.apk
```

ملاحظات:

- مخرجات البناء (`build/`، `*.apk`) مستثناة في git، ويعيد apktool إنشاءها.
- مفتاح توقيع التطبيق الأصلي **غير** موجود في هذا المستودع ولن يكون. وقّع بمفتاحك. أندرويد يعتبر المفتاح المختلف تطبيقاً مختلفاً، فلن يُثبَّت APK موقّع بمفتاحك فوق نسخة موقّعة بغيره.
- `smali_classes2/com/grocerydebts/ShortLic.smali` يحمل مفتاح HMAC لأكواد التفعيل القصيرة. في هذا المستودع تلك البايتات الاثنان والثلاثون **بدائل** لا المفتاح الحقيقي. ضع مفتاحك هناك إن بنيت نسخة تنوي ترخيصها.
- فحص التفعيل (`LicenseCore` و`License`) يتحقق من رخصة موقّعة بمفتاح عام مضمّن، فنسخة مبنية من هذه الشجرة تعمل عليها التجربة ٢٤ ساعة وشاشة الترخيص.

## البيانات والخصوصية

- كل بيانات المحل في مساحة التطبيق الخاصة على الهاتف. لا شيء يُرفع، ولا حساب ولا تتبّع.
- اختياري ومغلق افتراضياً، ولا يعمل إلا إن فعّله صاحب المحل: قراءة الصور ترسل صورة واحدة إلى خدمة القراءة التي ضبطها بمفتاحه، ورابط الزبون ينشر نسخة مشفّرة من كشف زبون واحد على عنوان يحدده صاحب المحل.
- النسخة التلقائية اليومية مشفّرة بعبارة مرور يختارها صاحب المحل. النسخ العادية المصدَّرة وتصدير XLSX ملفات مقروءة، والتطبيق ينبّه لذلك في مواضعه.
- قفل التطبيق قفل شاشة وليس تشفيراً للبيانات المخزنة، وهذا الحد مذكور داخل التطبيق أيضاً.

## الحالة

مشروع شخصي يعمل، يستخدمه صاحبه يومياً، ويُطوَّر علناً. ليس على Google Play. الملاحظات والبلاغات مرحّب بها، والكود سيستمر في التغيّر.
