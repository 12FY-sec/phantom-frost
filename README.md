<div align="center" dir="rtl">

# ❖ PHANTOM FROST

### واجهة سطح مكتب عربية (RTL) لفحص شبكات الوايفاي وإدارة أدوات Kali Linux

<br>

![Windows](https://img.shields.io/badge/Windows-Supported-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Kali Linux](https://img.shields.io/badge/Kali_Linux-Supported-557C94?style=for-the-badge&logo=kali-linux&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Tkinter](https://img.shields.io/badge/UI-Tkinter-CBFE61?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-2ea44f?style=for-the-badge)

<br>

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=700&size=24&duration=2800&pause=800&color=CBFE61&center=true&vCenter=true&width=600&lines=PHANTOM+FROST;Wi-Fi+Arsenal+%2F%2F+Kali+Linux;Scan+%E2%80%A2+Analyze+%E2%80%A2+Execute" alt="Typing SVG" />

</div>

---

<div dir="rtl">

## ✦ نظرة عامة

**PHANTOM FROST** أداة سطح مكتب متكاملة لفحص شبكات الوايفاي القريبة، عرض قوة الإشارة (RSSI) حسب القناة، وربط مباشر بأدوات الأمن الهجومية على **Kali Linux** بنقرة زر — بدون كتابة أوامر في الطرفية.

مبنية بـ **Python + Tkinter** (بدون مكتبات خارجية)، وتعمل على **Windows** (فحص وعرض) و **Kali Linux** (فحص + أدوات حقيقية).

---

## ⚡ المميزات

<table>
<tr>
<td width="50%" valign="top">

### 📡 الفحص الحقيقي
- **Windows:** عبر `netsh wlan show networks mode=bssid`
- **Kali/Linux:** عبر `nmcli` ثم `iw scan` ثم `iwlist`
- يدعم نطاق **2.4 GHz** و **5 GHz**
- يلتقط الشبكات **المخفية** عبر BSSID

</td>
<td width="50%" valign="top">

### 📊 التحليل البصري
- رسم بياني تفاعلي لقوة الإشارة (RSSI) لكل قناة
- تبديل فوري بين عرض الإشارة وعدد الشبكات
- بحث فوري بالاسم أو BSSID
- فلترة بالنطاق + ترتيب بالنقر على أي عمود

</td>
</tr>
<tr>
<td width="50%" valign="top">

### 🛠 أدوات Kali الحقيقية
- `aircrack-ng` / `airodump-ng` / `aireplay-ng`
- `hashcat` / `hcxdumptool` / `hcxpcapngtool`
- `reaver` / `bully` / `pixiewps`
- `hydra` (لوحة تحكم الراوتر)
- `crunch` (هجوم القناع)

</td>
<td width="50%" valign="top">

### 🎨 الواجهة
- تصميم زجاجي بارد (FROST) بثيمين: ليلي / نهاري
- خطوط عربية مريحة + أرقام Mono
- شريط تقدم حي وسجل عمليات لحظي
- صندوق كلمة السر المكتشفة مع زر نسخ فوري

</td>
</tr>
</table>

---

## 🚀 التثبيت على Kali Linux

```bash
git clone https://github.com/12FY-sec/phantom-frost.git
cd phantom-frost
chmod +x install.sh
./install.sh
```

## ▶️ التشغيل على Kali

```bash
# 1) تفعيل وضع المراقبة للالتقاط والكسر
sudo airmon-ng start wlan0

# 2) تشغيل الأداة
sudo python3 ~/.local/share/phantom/phantom.py
```

> بعد التثبيت يظهر اختصار **PHANTOM FROST** على سطح المكتب وفي قائمة التطبيقات.

## 🖥 التشغيل على Windows

```powershell
python phantom.py
```

> على ويندوز يعمل **الفحص والعرض الحقيقي**. أزرار الهجوم تعرض تنبيهاً أنها تحتاج Kali.

---

## 🧭 شرح الأزرار

| الزر | ما يفعله |
|---|---|
| **فحص الشبكات** | يفحص الشبكات الحقيقية حسب النظام (netsh / nmcli / iw) |
| **فحص WPS** | نفس الفحص مع وضع WPS |
| **التقط handshake** | `airodump-ng` + `aireplay-ng --deauth` |
| **التقط PMKID** | `hcxdumptool` + `hcxpcapngtool` |
| **aircrack (rockyou)** | كسر handshake بقائمة `rockyou.txt` |
| **hashcat (GPU)** | تحويل إلى 22000 ثم الكسر بـ hashcat |
| **هجوم القناع** | توليد 8 أرقام بـ `crunch` ثم الكسر |
| **reaver / bully / pixiewps** | كسر WPS بثلاث طرق |
| **لوحة تحكم الراوتر** | تخمين دخول الراوتر عبر `hydra` |
| **اكسر بالقائمة** | كسر بقائمة كلمات مخصصة |
| **إيقاف** | إنهاء العملية الجارية فوراً |

---

## 📁 بنية المشروع

```text
phantom-frost/
├── phantom.py       # التطبيق الكامل (واجهة + فحص + ربط الأدوات)
├── install.sh       # تثبيت الأدوات والاختصار على Kali
└── README.md        # هذا الملف
```

---

## ⚠️ ملاحظات تشغيلية

- كرت الوايفاي يجب أن يدعم **Monitor Mode** لالتقاط الـ handshake و PMKID.
- كلمة السر تظهر في صندوق النسخ وبالسجل بالأخضر عند `KEY FOUND`.
- النتائج تعتمد على البيئة: قوة الإشارة، وجود جهاز متصل، نوع التشفير، وهل الكلمة في القائمة.
- على Kali Live: احفظ مشاريعك على USB أو GitHub لأن النظام لا يحفظ بعد إعادة التشغيل.

---

<div align="center">

### ❖ PHANTOM FROST ❖
`Scan • Analyze • Execute`

</div>

</div>
