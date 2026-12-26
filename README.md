# Portal Rasmi Federation of Mahawangsa V1.8.2

## Deployment percuma
1. Extract ZIP. Dalam folder yang mengandungi index.html, jalankan `python -m http.server 8000` dan buka http://localhost:8000 untuk preview. Jangan double-click index.html.
2. Cloudflare Pages > Direct Upload: upload folder yang mengandungi index.html. Tiada build command. Untuk projek lama, deploy versi baru pada projek sama. Halaman awam berfungsi tanpa database.
3. Supabase baru: jalankan schema.sql sekali dalam SQL Editor, kemudian media-migration.sql. Supabase sedia ada: rujuk langkah naik taraf di bawah.
4. Discord Developer Portal: cipta application dan tambah OAuth2 redirect `https://YOUR_PROJECT.supabase.co/auth/v1/callback`. Masukkan client ID dan secret dalam Supabase Authentication > Providers > Discord. Jangan letak secret dalam kod.
5. Supabase Authentication URL Configuration: Site URL dan allowed redirect URLs = URL website anda (dan localhost jika menguji).
6. Isi config.js dengan project URL dan public anon/publishable key sahaja, bukan service role. Deploy semula. Login Discord. Salin UUID pengguna dari Authentication > Users dan jalankan SQL: `insert into public.roles(user_id,role) values ('YOUR-UUID','super');`.
7. Refresh dan buka Dashboard. Akaun baru tiada akses edit. Roles: super, cabinet, home, regions, law, parliament, army, mnbc, news, judiciary. Tambah role melalui SQL Editor.

## Upload gambar dan PDF
- Dashboard > Media Library (super): pilih crest (jata), flag, map, logo:halaman, atau person:nama. Pilih fail dari telefon/komputer. Tekan Simpan selepas upload. Gambar profil dipadankan dengan nama tepat; jika nama berubah, pilih slot baru.
- Dashboard > news / announcements: tambah rekod, isi tajuk, tarikh, teks BM/EN, pilih gambar pada image, tekan Simpan.
- Dashboard > hansard / constitution / acts: tambah rekod, upload PDF pada url, isi transkrip pada text/text_en, Simpan.
- JPG/PNG/WebP ditukar kepada WebP, maksimum sisi 1600px, quality .82. PDF tidak diubah. Had input 20 MB. HEIC/GIF tidak disokong; tukar format dahulu.
- Ganti: upload fail baru pada medan sama dan Simpan. Padam: kosongkan pautan, Simpan, kemudian pilih Padam fail dalam Media Library bahagian berkenaan. Fail lama tidak dipadam automatik. Semakan rujukan di browser membantu tetapi bukan jaminan terhadap perubahan serentak.
- Library memaparkan sehingga 100 fail terbaru bagi bahagian dipilih. Salin URL untuk guna semula. Semua media dan rekod adalah AWAM, termasuk PDF. Jangan upload dokumen sulit atau maklumat peribadi.

## Batasan
Static HTML/CSS/JS, bukan React. Carian mengikut halaman, BM/EN (terjemahan rekod baru perlu diisi sendiri), tema gelap, data awal, audit kandungan dan OAuth dikekalkan. Dashboard menggunakan borang berstruktur. RLS mengawal akses per bahagian sahaja; role news boleh mengedit semua berita, role regions semua wilayah. Media profil/logo hanya super. Tiada ruang dokumen sulit, borang permohonan tentera, integrasi game automatik atau pengesahan skema penuh di server. Penyuntingan serentak boleh menimpa perubahan. Buat backup sebelum kemas kini. Statistik dan aset rasmi yang belum diberi kekal kosong. Titiwangsa digunakan sebagai pembetulan ejaan sementara. Susunan pangkat TDM mengikut senarai V1.3. Pelan percuma tertakluk had platform. Kod disemak sintaks; integrasi sebenar Supabase/Discord dan ujian pelayar belum dilakukan.

## V1.2 — Kabinet
- Existing V1.1 database: run cabinet-migration.sql in SQL Editor, then deploy V1.2 using your existing config.js settings. Fresh installation: schema.sql already includes this change.
- Dashboard > Ketua Negara: edit President and Vice President. Dashboard > Perdana Menteri: enter name and Save. Dashboard > Kementerian: edit ministers. Default PM is YAB Tok Mat. Media Library (super): after saving PM name, select person:name to upload portrait.

## V1.2.2 — Perdana Menteri
- YAB Tok Mat is the default Prime Minister. Existing Supabase content overrides defaults; run pm-update.sql if you want to set the existing database to YAB Tok Mat, or save the name via Dashboard.
- Preserve your configured config.js when upgrading.

## V1.3 — TDM
- Existing database: back up content rows `ranks` and `army`, then run `tdm-update.sql` to replace those two rows only. Other content and media remain unchanged. Fresh installation uses defaults in data.js.
- Dashboard: edit ranks and army (name/rank pairs). Public page groups personnel by rank, including empty ranks. Mizzda appears twice pending confirmation. General of the Army removed.
- Media Library uses exact names; existing images with different spelling may need to be linked again.

## V1.3.1 — Standardisasi nama
- Ejaan rasmi: Elrich K. Eisenhartd.
- Existing Supabase: back up public.content, run elrich-update.sql, preserve config.js and redeploy. Migration updates existing content and portrait keys without changing storage paths; historical audit records are retained.


## V1.4 — Arkib Hansard
- Lima DOCX asal disertakan tanpa perubahan kandungan, dengan nama fail seragam. Tiada pautan Google Drive.
- Untuk Supabase sedia ada, jalankan hansard-update.sql untuk menambah rekod tanpa memadam rekod lain.
- Dashboard Hansard mempunyai medan penggal dan kod usul. Upload baharu melalui dashboard masih PDF; DOCX asal dibundel dalam projek.

## Naik taraf daripada versi terdahulu
- Sandarkan public.content dan simpan config.js sedia ada.
- Jika belum dibuat, jalankan media-migration.sql dan cabinet-migration.sql mengikut versi asal.
- Untuk menerapkan semua data terkini, jalankan pm-update.sql, tdm-update.sql, elrich-update.sql, kemudian hansard-update.sql. TDM menggantikan senarai pangkat dan anggota; Hansard menambah rekod berdasarkan URL. Jangan ulang kemas kini data jika sudah disunting selepas migrasi.
- Deploy keseluruhan folder termasuk hansard/. Untuk pemasangan baharu, hanya schema.sql dan media-migration.sql diperlukan.

## V1.5 — Piagam Perlembagaan
PDF asal V2.0 (11 Disember 2026) disertakan tanpa perubahan, berstatus draf. Halaman Perlembagaan menyediakan pratonton PDF, buka tab baharu dan muat turun. Jika pangkalan data sedia ada mempunyai rekod constitution, jalankan constitution-update.sql untuk menambah dokumen tanpa menggantikan rekod lain. Deploy keseluruhan folder termasuk constitution/. Pratonton bergantung pada sokongan PDF pelayar.

## V1.6 — Badan Kehakiman
Halaman bebas daripada kementerian, dengan Ketua Hakim dan lima Hakim, semuanya kosong menunggu kelulusan Parlimen. Dashboard menyediakan enam medan nama; isi hanya selepas kelulusan. Untuk Supabase sedia ada jalankan judiciary-migration.sql selepas migrasi kabinet lama jika diperlukan. Role judiciary boleh mengedit daftar kehakiman; super kekal mempunyai akses. Pemasangan baharu menggunakan schema.sql yang telah dikemas kini. Tiada penguatkuasaan automatik kelulusan Parlimen.

## V1.7
29 aset WebP tempatan dalam assets/. Muat naik seluruh folder. Qai Ruca menggantikan Katsuri Ruka; jalankan qai-ruca-update.sql jika menggunakan DB lama. Media DB sedia ada mengatasi gambar lalai. Carta MNBC asal dikekalkan termasuk tanda silang.

## V1.8 — Pembaca Hansard
Lima dokumen DOCX asal dikekalkan bersama salinan PDF. Halaman Parlimen memaparkan pembaca PDF dalam portal, pautan buka PDF dan muat turun PDF/Word. Tiada migrasi SQL baharu diperlukan; URL DOCX sedia ada dipadankan dengan PDF setempat. Untuk Hansard baharu, muat naik PDF melalui dashboard dan simpan URL PDF. Pratonton PDF bergantung pada pelayar; gunakan Buka PDF jika iframe tidak disokong. Deploy seluruh folder termasuk semua PDF dan DOCX.

## V1.8.1
Jata negara menggunakan WebP telus pada laluan asal. Jika media crest dalam Supabase menunjuk ke fail lain, kemas kini melalui dashboard.

## V1.8.2
Keahlian Asian Pasific Federation (APF) dipaparkan dalam Hubungan Antarabangsa di halaman utama. Logo dipotong daripada imej asal. Untuk database sedia ada, jalankan foreign-update.sql jika rekod foreign telah disimpan dalam Supabase.
