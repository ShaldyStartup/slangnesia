# Slangnesia UI Design Guide MVP

## Visual Target Reference

UI Slangnesia harus mengikuti arah visual dari mockup referensi:

1. Homepage
- Navbar putih, sticky/top, logo besar di kiri.
- Active menu menggunakan underline biru.
- Hero section berbentuk rounded rectangle besar.
- Background hero menggunakan soft lavender gradient.
- Search bar besar di tengah.
- Primary CTA berwarna biru tua.
- Secondary CTA outline dengan icon plus.
- Slang terbaru ditampilkan dalam 3 card horizontal.
- Category cards menggunakan icon besar, soft background, dan arrow.
- Bottom info section menggunakan ilustrasi dan 3 value points.

2. Slang Detail Page
- Layout dua kolom pada desktop.
- Konten utama di card besar sebelah kiri.
- Related slang di card kanan.
- Breadcrumb di atas.
- Badge kategori/formalitas/sensitivitas/confidence di bawah judul.
- Padanan bahasa baku ditampilkan sebagai highlight box hijau.
- Contoh slang dan versi baku dalam dua mini card.
- Voting dan report berada di bagian bawah.
- Footer tetap clean.

3. Search/List Page
- Hero kecil dengan judul “Daftar Slang”.
- Filter bar terdiri dari search input, kategori, sort, dan tombol terapkan.
- Result list berbentuk card/table hybrid.
- Sidebar kanan untuk kategori populer dan tag populer.
- Pagination rapi di bawah.
- Badge kategori/sensitivitas/confidence tampil di setiap row.

4. Visual Style
- Primary color: deep blue.
- Secondary accent: lavender/purple.
- Success accent: mint green.
- Warning accent: soft orange.
- Border: light blue-gray.
- Card radius: 16–24px.
- Shadow: soft, subtle.
- Font: gunakan Google Font seperti Inter, Plus Jakarta Sans, atau Poppins.
- Background: putih dengan aksen lavender sangat lembut.


## 1. Purpose

This document defines the UI direction for the Slangnesia MVP.

Use this file together with `design.md`.

- `design.md` is the source of truth for product scope, database, features, roles, validation, security, and flow.
- `ui.md` is the source of truth for visual direction, layout, components, page structure, microcopy, and responsive behavior.

The goal is not to create a complex final brand system. The goal is to make the MVP look clean, consistent, usable, and recognizable while still being simple enough to build with PHP, MySQL, Bootstrap 5, and minimal custom CSS.

---

## 2. UI Goal

Slangnesia should feel like:

> A modern, friendly, playful, and trustworthy dictionary for Indonesian slang and internet language.

The interface should help users quickly answer:

- What does this slang mean?
- Is this slang safe to use?
- What is the standard Indonesian equivalent?
- How is it used in a sentence?
- Can I contribute a slang term?

The UI must support both casual users and admins without feeling overly complicated.

---

## 3. MVP UI Philosophy

### 3.1 Simple first

Use the minimum amount of UI needed to make the product useful.

Do not build:

- complex animation systems
- custom design framework
- frontend build tools
- React/Vue components
- dark mode
- advanced dashboard charts
- complex modal flows
- excessive hover effects

### 3.2 Bootstrap first

Use Bootstrap 5 CDN as the main UI foundation.

Custom CSS is allowed only for:

- brand colors
- spacing polish
- card refinement
- badge refinement
- hero section
- small responsive improvements

### 3.3 Mobile first

Most users will likely come from mobile search or social links. Every public page must be comfortable on small screens.

Mobile priorities:

- search bar must be prominent
- cards must be readable
- buttons must be large enough to tap
- forms must not feel cramped
- badges must wrap cleanly
- detail page content must be easy to scan

### 3.4 Fun outside, structured inside

The visual tone can be playful, but content presentation must remain structured.

Good:

- rounded cards
- friendly microcopy
- light color accents
- casual but clear Indonesian copy
- badges for context

Avoid:

- chaotic meme layout
- overly loud colors
- unreadable typography
- joke-first definitions
- distracting animations

---

## 4. Brand Personality

Slangnesia should feel:

- modern
- friendly
- useful
- community-driven
- internet-native
- educational without being stiff
- playful without being messy
- trustworthy without being boring

### 4.1 Voice and tone

Use Indonesian as the primary UI language.

Tone:

- relaxed
- clear
- warm
- slightly playful
- not too formal
- not too meme-heavy

Examples:

Good:

> Cari arti slang, asal-usul, contoh penggunaan, dan padanan bahasa bakunya.

Good:

> Slang ini belum ada. Kamu bisa bantu menambahkannya.

Avoid:

> Brooo kata ini belum ada wkwkwk gas tambahin dong!

Avoid:

> Data tidak ditemukan dalam sistem basis data.

---

## 5. Visual Identity MVP

### 5.1 Core visual direction

The MVP should use a clean white or near-white background, rounded cards, clear typography, and soft color accents.

Recommended style keywords:

- clean
- rounded
- airy
- card-based
- readable
- mobile-friendly
- playful accents

### 5.2 Suggested color palette

Use these as CSS variables in `assets/css/style.css`.

```css
:root {
    --slang-primary: #6c4df6;
    --slang-primary-dark: #5236d9;
    --slang-secondary: #14b8a6;
    --slang-accent: #ffb020;
    --slang-bg: #f8f7ff;
    --slang-surface: #ffffff;
    --slang-text: #1f2937;
    --slang-muted: #6b7280;
    --slang-border: #e5e7eb;
    --slang-danger: #dc3545;
    --slang-warning: #f59e0b;
    --slang-success: #198754;
}
```

Color usage:

- Primary purple: main CTA, logo accent, hero highlight
- Secondary teal: positive action or community accent
- Accent yellow/orange: warning/emerging/highlight
- White surface: cards and forms
- Light lavender background: homepage and page background
- Gray text: metadata, helper text, secondary information
- Red: danger, rejected, offensive, report-related actions

### 5.3 Background

Default page background:

```css
body {
    background: var(--slang-bg);
    color: var(--slang-text);
}
```

Most content should appear on white cards.

### 5.4 Border radius

Use rounded corners consistently.

Recommended:

```css
.card,
.form-control,
.form-select,
.btn,
.badge,
.alert {
    border-radius: 0.85rem;
}
```

Do not make everything pill-shaped. Use pill only for small badges/tags.

### 5.5 Shadows

Use subtle shadows only.

```css
.slang-card {
    box-shadow: 0 8px 24px rgba(31, 41, 55, 0.06);
}
```

Avoid heavy shadows.

---

## 6. Typography

### 6.1 Font stack

Use system fonts for speed and simplicity.

```css
body {
    font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}
```

Do not import Google Fonts for MVP unless explicitly requested later.

### 6.2 Type scale

Recommended approximate sizes:

- Hero title: 2.25rem desktop, 1.85rem mobile
- Page title: 2rem desktop, 1.6rem mobile
- Card title: 1.25rem
- Body text: 1rem
- Helper text: 0.9rem
- Metadata: 0.85rem
- Badge: 0.75rem to 0.85rem

### 6.3 Text rules

- Avoid long paragraphs in cards.
- Use short sections with headings.
- Use clear labels for fields.
- Make slang term visually dominant on detail pages.
- Use muted text for metadata and secondary explanations.

---

## 7. Layout Foundation

### 7.1 Global page structure

All public pages should follow this structure:

```text
header.php
navbar.php
main content
footer.php
```

Recommended HTML structure:

```html
<body>
    <?php include 'includes/navbar.php'; ?>
    <main class="py-4">
        <!-- page content -->
    </main>
    <?php include 'includes/footer.php'; ?>
</body>
```

### 7.2 Container width

Use Bootstrap containers.

Public pages:

```html
<div class="container">
```

Detail pages can use a narrower width:

```html
<div class="container" style="max-width: 960px;">
```

Admin pages can use full `.container-fluid` only when tables need more space.

### 7.3 Page spacing

Recommended:

- top page padding: `py-4` or `py-5`
- section spacing: `mb-4`, `mb-5`
- card padding: `p-4`
- form group spacing: `mb-3`

---

## 8. Navbar

### 8.1 Purpose

The navbar should help users quickly access:

- Homepage
- Search
- Submit slang
- Login/register
- Admin dashboard if admin
- Logout if logged in

### 8.2 Navbar style

Use Bootstrap navbar with white background.

Recommended classes:

```html
<nav class="navbar navbar-expand-lg bg-white border-bottom sticky-top">
```

Do not use a dark navbar for MVP.

### 8.3 Brand display

Brand name:

```text
Slangnesia
```

Optional small mark:

```text
S
```

or emoji-style accent only if subtle:

```text
Slangnesia
```

Avoid excessive emoji in the navbar.

### 8.4 Navbar links

Guest:

- Slangnesia brand
- Home
- Search
- Tambah Slang -> links to login or submit page that redirects to login
- Login
- Register

User:

- Slangnesia brand
- Home
- Search
- Tambah Slang
- Logout

Admin:

- Slangnesia brand
- Home
- Search
- Tambah Slang
- Dashboard
- Logout

### 8.5 Active state

Use Bootstrap active class if simple.

If active state adds complexity, skip for MVP.

---

## 9. Footer

### 9.1 Footer content

Footer should be simple.

Recommended content:

```text
Slangnesia
Kamus hidup bahasa gaul Indonesia.

© 2026 Slangnesia. Dibuat untuk mendokumentasikan bahasa gaul secara bertanggung jawab.
```

Links optional for MVP:

- About
- Submit Slang
- Login

### 9.2 Footer style

Use muted text and border top.

```html
<footer class="border-top py-4 mt-5 bg-white">
```

---

## 10. Common Components

## 10.1 Slang Card

Used on homepage, search results, category page, and trending page.

### Content

Each slang card should show:

- term
- short definition
- standard equivalent if available
- category badge
- sensitivity badge
- confidence badge
- link to detail page

### Example structure

```text
[Mager]        [Slang Sehari-hari] [Aman]
Malas gerak atau enggan melakukan aktivitas.
Padanan baku: Enggan beraktivitas / malas bergerak.
[Community Accepted]              Lihat detail ->
```

### Recommended card markup

```html
<div class="card slang-card h-100">
    <div class="card-body">
        <div class="d-flex justify-content-between gap-2 align-items-start mb-2">
            <h3 class="h5 mb-0">Mager</h3>
            <span class="badge text-bg-light">Slang Sehari-hari</span>
        </div>
        <p class="mb-2">Malas gerak atau enggan melakukan aktivitas.</p>
        <p class="small text-muted mb-3">Padanan baku: Enggan beraktivitas.</p>
        <div class="d-flex flex-wrap gap-2 mb-3">
            <span class="badge badge-sensitivity-aman">Aman</span>
            <span class="badge badge-confidence-community">Community Accepted</span>
        </div>
        <a href="slang_detail.php?slug=mager" class="stretched-link">Lihat detail</a>
    </div>
</div>
```

### Card rules

- Keep cards short.
- Do not show long definition in cards.
- Do not show origin in cards.
- Use detail page for full explanation.

---

## 10.2 Badges

Badges are essential to Slangnesia because they communicate context quickly.

Badge groups:

- category
- formality level
- sensitivity level
- confidence level
- status
- tag

### 10.2.1 Category badge

Use neutral or primary subtle badge.

Recommended:

```html
<span class="badge rounded-pill text-bg-light border">Internet Slang</span>
```

### 10.2.2 Formality badge mapping

| Value | Label | Suggested style |
|---|---|---|
| sangat_informal | Sangat informal | gray/dark subtle |
| informal | Informal | secondary |
| netral | Netral | primary subtle |
| semi_formal | Semi-formal | info/teal subtle |

### 10.2.3 Sensitivity badge mapping

| Value | Label | Suggested style |
|---|---|---|
| aman | Aman | success |
| kasar | Kasar | warning |
| vulgar | Vulgar | danger |
| ofensif | Ofensif | danger |
| sensitif | Sensitif | warning |

### 10.2.4 Confidence badge mapping

| Value | Label | Suggested style |
|---|---|---|
| verified | Verified | success |
| community_accepted | Community Accepted | primary |
| emerging | Emerging | warning |
| disputed | Disputed | danger |

### 10.2.5 Status badge mapping

| Value | Label | Suggested style |
|---|---|---|
| pending | Pending | warning |
| published | Published | success |
| rejected | Rejected | danger |
| archived | Archived | secondary |

### 10.2.6 Tag pill

Tags should be smaller and pill-shaped.

```html
<span class="badge rounded-pill text-bg-light border">#tiktok</span>
```

---

## 10.3 Buttons

### Primary button

Used for main actions:

- Search
- Submit slang
- Save
- Approve

Recommended:

```html
<button class="btn btn-primary">Cari</button>
```

Custom CSS may set Bootstrap primary to Slangnesia purple.

### Secondary button

Used for neutral actions:

- Back
- Cancel
- View detail

### Danger button

Used for destructive or negative actions:

- Reject
- Archive
- Block user

### Button rules

- Use clear labels.
- Avoid icon-only buttons.
- Destructive actions should be visually clear.
- On mobile, important form buttons should be full-width if needed.

---

## 10.4 Forms

Forms should be simple and readable.

### Form layout

Use Bootstrap form controls.

For public forms:

```html
<div class="card">
    <div class="card-body p-4">
        <!-- form -->
    </div>
</div>
```

### Field rules

- Every input must have a visible label.
- Required fields should be marked with `*`.
- Use helper text for fields that may confuse users.
- Use textarea for long definition, origin, and examples.

### Validation display

Show validation errors near the form, preferably as a Bootstrap alert or inline invalid feedback.

MVP can use a simple alert list:

```html
<div class="alert alert-danger">
    <ul class="mb-0">
        <li>Email wajib diisi.</li>
        <li>Password minimal 6 karakter.</li>
    </ul>
</div>
```

### Required field label style

```text
Kata slang *
```

---

## 10.5 Alerts

Use Bootstrap alerts.

Recommended cases:

- Success after register
- Success after submit slang
- Error after invalid login
- Warning for pending review
- Info for placeholder features

Example:

```html
<div class="alert alert-success">
    Akun berhasil dibuat. Silakan login.
</div>
```

---

## 10.6 Empty States

Empty states should feel helpful, not broken.

### Search no result

```text
Belum ada slang dengan kata tersebut.
Kamu bisa bantu menambahkannya ke Slangnesia.
[Tambah Slang]
```

### Pending slang empty

```text
Tidak ada slang yang menunggu review.
```

### Report empty

```text
Tidak ada laporan terbuka.
```

### Category empty

```text
Belum ada slang dalam kategori ini.
```

### User list empty

```text
Belum ada user yang terdaftar.
```

---

## 10.7 Tables

Admin pages may use tables.

### Table style

Use:

```html
<div class="table-responsive">
    <table class="table table-hover align-middle">
```

### Table rules

- Always wrap tables in `.table-responsive`.
- Keep columns practical.
- Avoid showing long text inside tables.
- Use badges for status.
- Use small action buttons.

---

## 11. Public Page UI Specifications

## 11.1 Homepage — `index.php`

### Goal

Make users understand Slangnesia immediately and search quickly.

### Layout

```text
Navbar
Hero section
    Headline
    Subheadline
    Large search bar
    Primary CTA: Cari
    Secondary CTA: Tambah Slang
Latest slang section
Category section
Short explanation section
Footer
```

### Hero content

Headline:

```text
Kamus hidup bahasa gaul Indonesia.
```

Subheadline:

```text
Cari arti slang, asal-usul, contoh penggunaan, dan padanan bahasa bakunya.
```

Search placeholder:

```text
Cari slang, kata gaul, singkatan, atau padanan bakunya...
```

Primary CTA:

```text
Cari
```

Secondary CTA:

```text
Tambah Slang
```

### Hero visual

Use a large card or soft gradient background.

Recommended:

```html
<section class="hero-section rounded-4 p-4 p-md-5 mb-5">
```

Hero should be clean, not too decorative.

### Homepage sections

#### Latest slang

Title:

```text
Slang terbaru
```

Description:

```text
Istilah terbaru yang sudah masuk dan direview di Slangnesia.
```

Display as card grid.

Desktop: 3 columns  
Tablet: 2 columns  
Mobile: 1 column

#### Categories

Title:

```text
Jelajahi berdasarkan kategori
```

Display category pills or cards.

#### Explanation section

Title:

```text
Bukan cuma arti, tapi juga konteks.
```

Body:

```text
Slangnesia membantu kamu memahami bagaimana sebuah slang digunakan, seberapa formal kata tersebut, apakah aman dipakai, dan apa padanan bahasa Indonesianya.
```

---

## 11.2 Search Page — `search.php`

### Goal

Show relevant slang results clearly.

### Layout

```text
Navbar
Page title
Search form with current query
Result count
Result cards
Empty state if no result
Footer
```

### Page title

If query exists:

```text
Hasil pencarian untuk "mager"
```

If query empty:

```text
Cari slang di Slangnesia
```

### Result count

```text
Ditemukan 5 slang yang cocok.
```

### Search form

Keep search form available at the top so users can refine query.

### Result display

Use slang cards.

### Empty state

```text
Belum ada hasil untuk "[query]".
Mungkin slang ini belum masuk ke Slangnesia.
```

CTA:

```text
Tambah Slang Ini
```

---

## 11.3 Slang Detail Page — `slang_detail.php`

### Goal

Give a complete but scannable explanation of one slang.

### Layout

```text
Navbar
Main detail card
    Term
    Badge row
    Short definition
    Standard equivalent section
    Example section
    Long definition section
    Origin section
    Tags
    Vote section
    Report link
Related/metadata card optional
Footer
```

### Top detail card

The slang term should be the visual focus.

Example:

```text
Mager
Malas gerak atau enggan melakukan aktivitas.
[Slang Sehari-hari] [Informal] [Aman] [Verified]
```

### Section order

Recommended order:

1. Arti singkat
2. Padanan bahasa baku
3. Contoh penggunaan
4. Penjelasan lengkap
5. Asal-usul
6. Tag
7. Voting
8. Report

### Standard equivalent block

This is a core differentiator. Make it visually noticeable.

Title:

```text
Padanan bahasa baku
```

Example display:

```text
Enggan beraktivitas / malas bergerak.
```

Use a light highlighted box.

### Example block

Show slang and formal example side by side on desktop, stacked on mobile.

```text
Contoh slang:
"Aku mager keluar rumah hari ini."

Versi baku:
"Saya sedang enggan keluar rumah hari ini."
```

### Origin block

If origin exists:

```text
Asal-usul
Berasal dari singkatan "malas gerak".
```

If origin missing:

```text
Asal-usul slang ini belum tersedia.
```

Do not leave blank sections.

### Voting block

Title:

```text
Apakah definisi ini akurat?
```

Buttons:

```text
Akurat
Kurang akurat
```

If guest:

```text
Login untuk memberi penilaian.
```

### Report link

Report should be visible but not visually dominant.

```text
Laporkan konten bermasalah
```

Use small danger-outline button or muted link.

---

## 11.4 Submit Slang Page — `submit_slang.php`

### Goal

Let users contribute slang without feeling overwhelmed.

### Layout

```text
Navbar
Page title
Short guidance card
Form card
Submit button
Footer
```

### Page title

```text
Tambah Slang Baru
```

### Guidance copy

```text
Bantu Slangnesia mendokumentasikan bahasa gaul Indonesia. Isi data sejelas mungkin. Slang yang kamu kirim akan direview admin sebelum tampil publik.
```

### Form sections

Use section headings inside the form to reduce complexity.

#### Section 1: Informasi utama

- Kata slang
- Arti singkat
- Arti lengkap
- Kategori

#### Section 2: Bahasa baku dan contoh

- Padanan bahasa baku
- Contoh kalimat slang
- Contoh versi baku

#### Section 3: Konteks tambahan

- Asal-usul
- Tag
- Formality level
- Sensitivity level

### Submit button

```text
Kirim untuk Review
```

### Success message

```text
Terima kasih! Slang yang kamu kirim sedang menunggu review admin.
```

---

## 11.5 Category Page — `category.php`

### Goal

Let users browse slang by category.

### Layout

```text
Navbar
Category title
Category description
Slang card grid
Empty state if none
Footer
```

### Title example

```text
Internet Slang
```

### Description example

```text
Slang yang populer di internet, media sosial, forum, dan platform digital.
```

---

## 11.6 Trending Page — `trending.php`

### Goal

Show popular slang in a simple list or grid.

### Layout

```text
Navbar
Page title
Short description
Trending card/list
Footer
```

### Title

```text
Trending di Slangnesia
```

### Description

```text
Slang yang paling banyak mendapat perhatian dari komunitas.
```

### MVP note

If trending is still based on vote count only, do not claim it represents the entire internet.

Use:

```text
Berdasarkan aktivitas di Slangnesia.
```

Do not use:

```text
Slang paling viral di Indonesia.
```

---

## 11.7 Login Page — `login.php`

### Goal

Simple and fast login.

### Layout

```text
Navbar
Centered auth card
Email field
Password field
Login button
Register link
Footer
```

### Title

```text
Masuk ke Slangnesia
```

### Helper text

```text
Login untuk menambahkan slang, memberi vote, atau melaporkan konten.
```

### Button

```text
Login
```

### Register link

```text
Belum punya akun? Daftar di sini.
```

---

## 11.8 Register Page — `register.php`

### Goal

Create account with minimum friction.

### Layout

Same as login card.

### Title

```text
Buat akun Slangnesia
```

### Helper text

```text
Dengan akun, kamu bisa ikut menambahkan dan menjaga kualitas slang di Slangnesia.
```

### Button

```text
Daftar
```

### Login link

```text
Sudah punya akun? Login di sini.
```

---

## 11.9 Report Page — `report.php`

### Goal

Allow logged-in users to report problematic content.

### Layout

```text
Navbar
Report card
Slang summary
Reason select
Description textarea
Submit button
Footer
```

### Title

```text
Laporkan Konten
```

### Helper text

```text
Laporan kamu membantu menjaga Slangnesia tetap akurat dan aman.
```

### Button

```text
Kirim Laporan
```

---

## 12. Admin UI Specifications

Admin UI should prioritize clarity and speed over beauty.

Use Bootstrap cards, tables, badges, and forms.

Do not create a separate complex admin theme for MVP.

---

## 12.1 Admin Dashboard — `/admin/dashboard.php`

### Goal

Give admin a quick overview.

### Layout

```text
Navbar
Admin title
Stats cards
Pending slang preview
Open reports preview
```

### Stats cards

Show:

- Total slang published
- Total slang pending
- Total users
- Total report open

Use 4 cards in desktop grid, 2 on tablet, 1 on mobile.

### Card label examples

```text
Published Slang
Pending Review
User Terdaftar
Report Terbuka
```

---

## 12.2 Pending Slang — `/admin/slang_pending.php`

### Goal

Let admin review pending slang efficiently.

### Layout

```text
Page title
Table of pending slang
Actions
```

### Table columns

- Kata
- Kategori
- Pengirim
- Tanggal submit
- Sensitivitas
- Aksi

### Actions

- Review
- Reject quick action only if already implemented cleanly

For MVP, prefer one clear Review action.

---

## 12.3 Review Slang — `/admin/slang_review.php`

### Goal

Allow admin to edit and approve/reject submission.

### Layout

```text
Page title
Submission metadata
Edit form
Review note
Approve button
Reject button
```

### Button placement

At bottom of form:

```text
[Approve & Publish] [Reject]
```

Approve should be primary/success. Reject should be danger/outline-danger.

### Warning

Show a small note:

```text
Pastikan definisi, padanan baku, sensitivitas, dan confidence level sudah sesuai sebelum publish.
```

---

## 12.4 Edit Slang — `/admin/slang_edit.php`

Similar to review page, but for existing entries.

Use same form layout to avoid duplicate UI patterns.

---

## 12.5 Category List — `/admin/category_list.php`

### Table columns

- Nama kategori
- Slug
- Deskripsi
- Jumlah slang
- Aksi

Use table-responsive.

---

## 12.6 Category Form — `/admin/category_form.php`

Fields:

- Name
- Slug
- Description

Keep form narrow, maximum 720px.

---

## 12.7 Report List — `/admin/report_list.php`

### Table columns

- Slang
- Pelapor
- Alasan
- Status
- Tanggal
- Aksi

### Actions

- View slang
- Mark reviewed
- Close

Use badges for report status.

---

## 12.8 User List — `/admin/user_list.php`

### Table columns

- Nama
- Email
- Role
- Status
- Tanggal daftar
- Aksi

### Actions

- Block
- Activate

Avoid role-changing complexity unless required.

---

## 13. Responsive Behavior

Use Bootstrap breakpoints.

### Mobile under 576px

- Navbar collapses.
- Hero title smaller.
- Search input and button stack vertically if needed.
- Slang cards are one column.
- Detail example blocks stack.
- Admin tables scroll horizontally.
- Form buttons can be full-width.

### Tablet 576px to 991px

- Cards can use two columns.
- Dashboard stats can use two columns.
- Forms remain centered and readable.

### Desktop 992px and above

- Homepage cards can use three columns.
- Detail page can use two-column sub-sections if useful.
- Admin dashboard can show four stat cards in a row.

---

## 14. Accessibility Requirements

Even for MVP, basic accessibility is required.

### 14.1 Labels

Every form field must have a visible label.

Do not rely only on placeholder text.

### 14.2 Contrast

Text must be readable on background.

Avoid:

- light gray text on white
- yellow text on white
- low contrast badge combinations

### 14.3 Keyboard navigation

All links and buttons must be reachable by keyboard.

Do not create custom clickable divs.

### 14.4 Button text

Buttons must have clear text.

Good:

```text
Kirim untuk Review
```

Bad:

```text
OK
```

### 14.5 Semantic headings

Use headings in order.

Example detail page:

- H1: Term
- H2: Padanan bahasa baku
- H2: Contoh penggunaan
- H2: Penjelasan lengkap
- H2: Asal-usul

### 14.6 Error messages

Form errors should be visible and understandable.

Example:

```text
Email wajib diisi.
```

Not:

```text
Invalid input.
```

---

## 15. Content Display Rules

### 15.1 Missing data

Do not show empty labels.

Bad:

```text
Asal-usul:
```

Good:

```text
Asal-usul slang ini belum tersedia.
```

### 15.2 Long text

Long definition and origin should use paragraph spacing.

Do not put all content in one dense paragraph.

### 15.3 Sensitive slang

If `sensitivity_level` is not `aman`, show a visible warning block on the detail page.

Example:

```text
Catatan sensitivitas
Slang ini bisa terdengar kasar atau menyinggung dalam konteks tertentu. Gunakan dengan hati-hati.
```

### 15.4 Disputed slang

If `confidence_level` is `disputed`, show a small info/warning block.

Example:

```text
Makna slang ini masih diperdebatkan oleh komunitas atau bisa berbeda berdasarkan konteks.
```

### 15.5 Emerging slang

If `confidence_level` is `emerging`, show:

```text
Slang ini masih baru atau maknanya belum sepenuhnya stabil.
```

---

## 16. Microcopy Library

Use these UI texts consistently.

### Search

- Placeholder: `Cari slang, kata gaul, singkatan, atau padanan bakunya...`
- Button: `Cari`
- Empty: `Belum ada slang dengan kata tersebut.`
- Empty CTA: `Tambah Slang Ini`

### Submit

- Page title: `Tambah Slang Baru`
- Button: `Kirim untuk Review`
- Success: `Terima kasih! Slang yang kamu kirim sedang menunggu review admin.`

### Voting

- Title: `Apakah definisi ini akurat?`
- Accurate: `Akurat`
- Inaccurate: `Kurang akurat`
- Guest: `Login untuk memberi penilaian.`

### Report

- Link: `Laporkan konten bermasalah`
- Page title: `Laporkan Konten`
- Button: `Kirim Laporan`
- Success: `Laporan kamu sudah dikirim. Terima kasih sudah membantu menjaga kualitas Slangnesia.`

### Auth

- Login title: `Masuk ke Slangnesia`
- Register title: `Buat akun Slangnesia`
- Logout: `Logout`
- Login button: `Login`
- Register button: `Daftar`

### Admin

- Dashboard: `Dashboard Admin`
- Pending: `Menunggu Review`
- Approve: `Approve & Publish`
- Reject: `Reject`
- Save: `Simpan Perubahan`
- Close report: `Tutup Laporan`

---

## 17. CSS File Guidance

Create or update:

```text
assets/css/style.css
```

Keep it small and readable.

Recommended structure:

```css
/* 1. CSS variables */
/* 2. Base */
/* 3. Navbar */
/* 4. Hero */
/* 5. Cards */
/* 6. Badges */
/* 7. Forms */
/* 8. Admin */
/* 9. Responsive tweaks */
```

### Suggested starter CSS

```css
:root {
    --slang-primary: #6c4df6;
    --slang-primary-dark: #5236d9;
    --slang-secondary: #14b8a6;
    --slang-accent: #ffb020;
    --slang-bg: #f8f7ff;
    --slang-surface: #ffffff;
    --slang-text: #1f2937;
    --slang-muted: #6b7280;
    --slang-border: #e5e7eb;
}

body {
    background: var(--slang-bg);
    color: var(--slang-text);
    font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

.navbar-brand {
    font-weight: 800;
    color: var(--slang-primary) !important;
}

.hero-section {
    background: linear-gradient(135deg, #ffffff 0%, #eeeaff 100%);
    border: 1px solid var(--slang-border);
}

.slang-card {
    border: 1px solid var(--slang-border);
    box-shadow: 0 8px 24px rgba(31, 41, 55, 0.06);
}

.slang-card:hover {
    transform: translateY(-2px);
    transition: 0.15s ease;
}

.btn-primary {
    background-color: var(--slang-primary);
    border-color: var(--slang-primary);
}

.btn-primary:hover {
    background-color: var(--slang-primary-dark);
    border-color: var(--slang-primary-dark);
}

.text-muted {
    color: var(--slang-muted) !important;
}

.badge-soft-primary {
    color: var(--slang-primary-dark);
    background: #eeeaff;
}

.badge-soft-success {
    color: #146c43;
    background: #d1e7dd;
}

.badge-soft-warning {
    color: #8a5a00;
    background: #fff3cd;
}

.badge-soft-danger {
    color: #842029;
    background: #f8d7da;
}
```

Keep custom CSS under control. If a Bootstrap class solves it, use Bootstrap.

---

## 18. Page-Level Wireframes

### 18.1 Homepage wireframe

```text
+--------------------------------------------------+
| Navbar: Slangnesia | Home | Search | Login       |
+--------------------------------------------------+
| Hero Card                                        |
| Kamus hidup bahasa gaul Indonesia.              |
| Cari arti slang, asal-usul, contoh, padanan...  |
| [ search input........................ ] [Cari]  |
| [Tambah Slang]                                  |
+--------------------------------------------------+
| Slang terbaru                                   |
| [Card] [Card] [Card]                            |
+--------------------------------------------------+
| Jelajahi kategori                               |
| [Internet] [Sehari-hari] [Game] [Meme]          |
+--------------------------------------------------+
| Bukan cuma arti, tapi juga konteks.             |
+--------------------------------------------------+
| Footer                                           |
+--------------------------------------------------+
```

### 18.2 Search result wireframe

```text
+--------------------------------------------------+
| Navbar                                           |
+--------------------------------------------------+
| Hasil pencarian untuk "mager"                   |
| [ search input........................ ] [Cari]  |
| Ditemukan 3 slang yang cocok.                   |
| [Result Card]                                   |
| [Result Card]                                   |
| [Result Card]                                   |
+--------------------------------------------------+
| Footer                                           |
+--------------------------------------------------+
```

### 18.3 Detail page wireframe

```text
+--------------------------------------------------+
| Navbar                                           |
+--------------------------------------------------+
| Card                                             |
| Mager                                           |
| Malas gerak atau enggan melakukan aktivitas.    |
| [Kategori] [Informal] [Aman] [Verified]         |
|                                                  |
| Padanan bahasa baku                             |
| Enggan beraktivitas / malas bergerak.           |
|                                                  |
| Contoh penggunaan                               |
| Slang: "Aku mager keluar rumah hari ini."       |
| Baku : "Saya sedang enggan keluar rumah..."     |
|                                                  |
| Penjelasan lengkap                              |
| ...                                             |
|                                                  |
| Asal-usul                                       |
| ...                                             |
|                                                  |
| #tag #tag                                       |
|                                                  |
| Apakah definisi ini akurat?                     |
| [Akurat] [Kurang akurat]                        |
| [Laporkan konten bermasalah]                    |
+--------------------------------------------------+
| Footer                                           |
+--------------------------------------------------+
```

### 18.4 Submit form wireframe

```text
+--------------------------------------------------+
| Navbar                                           |
+--------------------------------------------------+
| Tambah Slang Baru                               |
| Guidance card                                   |
|                                                  |
| Form card                                       |
| Informasi utama                                 |
| [Kata slang]                                    |
| [Arti singkat]                                  |
| [Arti lengkap]                                  |
| [Kategori]                                      |
|                                                  |
| Bahasa baku dan contoh                          |
| [Padanan baku]                                  |
| [Contoh slang]                                  |
| [Contoh versi baku]                             |
|                                                  |
| Konteks tambahan                                |
| [Asal-usul]                                     |
| [Tag]                                           |
| [Formality] [Sensitivity]                       |
|                                                  |
| [Kirim untuk Review]                            |
+--------------------------------------------------+
```

### 18.5 Admin dashboard wireframe

```text
+--------------------------------------------------+
| Navbar                                           |
+--------------------------------------------------+
| Dashboard Admin                                 |
| [Published] [Pending] [Users] [Reports]         |
|                                                  |
| Slang menunggu review                           |
| Table                                           |
|                                                  |
| Report terbuka                                  |
| Table                                           |
+--------------------------------------------------+
```

---

## 19. Icon and Emoji Policy

For MVP, do not rely on icon libraries.

Allowed:

- simple text labels
- Bootstrap badges
- occasional subtle emoji in empty states or marketing copy if not excessive

Avoid:

- Font Awesome dependency
- custom SVG icon system
- too many emojis in serious admin pages

If icons are needed later, choose one icon strategy consistently.

---

## 20. Animation Policy

MVP should have minimal animation.

Allowed:

- subtle card hover movement
- button hover from Bootstrap

Avoid:

- page transitions
- loading spinners everywhere
- animated background
- complex JavaScript effects

---

## 21. JavaScript Policy

MVP should work mostly without custom JavaScript.

Allowed JS:

- Bootstrap bundle for navbar collapse
- small helper in `assets/js/main.js` if needed

Avoid:

- frontend state management
- client-side rendering
- unnecessary AJAX
- complex autocomplete before search foundation is done

---

## 22. UI Acceptance Criteria

The UI MVP is acceptable if:

1. Homepage clearly explains what Slangnesia is.
2. Search bar is prominent on homepage.
3. Navbar works on desktop and mobile.
4. Slang cards are readable and consistent.
5. Detail page clearly shows term, definition, padanan baku, examples, origin, and badges.
6. Submit form is organized into understandable sections.
7. Login/register pages are simple and centered.
8. Admin dashboard is functional and easy to scan.
9. Admin tables are responsive.
10. Badges consistently communicate category, sensitivity, formality, confidence, and status.
11. Empty states are helpful.
12. Form errors are clear.
13. Mobile layout is usable without horizontal scrolling, except admin tables where `.table-responsive` is allowed.
14. Public UI does not expose pending/rejected/archived slang.
15. Custom CSS remains small and does not fight Bootstrap.

---

## 23. What Not to Do in MVP UI

Do not build:

- dark mode
- complex admin theme
- custom component framework
- advanced charts
- animated hero illustrations
- meme upload UI
- comment UI
- leaderboard UI
- AI input UI
- public API documentation UI
- profile page UI
- notification UI
- follow user UI
- regional map UI

These are future features and should not distract from the MVP.

---

## 24. Codex Implementation Notes

When Codex or another coding agent implements UI:

1. Read `design.md` first.
2. Read `ui.md` second.
3. Do not add features outside `design.md`.
4. Use `ui.md` only to guide visual implementation.
5. Use Bootstrap 5 CDN.
6. Keep custom CSS minimal.
7. Match existing PHP structure.
8. Touch only files needed for the current phase.
9. If existing code conflicts with this UI guide, preserve working functionality and mention the conflict.
10. Do not refactor backend code just to improve UI.

---

## 25. Relationship to Future `seed.md`

The UI should be designed to handle real seed data later.

This means cards and pages must handle:

- short slang terms: `mager`
- long phrase slang: `menyala abangku`
- English-derived slang: `cringe`, `delulu`
- sensitive slang with warning badges
- missing origin data
- multiple tags
- different confidence levels

Do not hardcode UI around only one sample slang.

---

## 26. Final Direction

Slangnesia MVP UI should be:

- clear enough for first-time visitors
- structured enough for a dictionary
- friendly enough for community contribution
- simple enough to build quickly in PHP and Bootstrap
- flexible enough to support later features without redesigning from zero

The best version of the MVP UI is not the most beautiful one. It is the one that makes the core product obvious:

> Search slang. Understand the meaning. Learn the standard Indonesian equivalent. Contribute responsibly.

