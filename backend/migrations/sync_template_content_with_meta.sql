-- ============================================================================
-- Migration: Sync whatsapp_templates.content with approved Meta template body
-- Purpose: Baileys fallback text must match the Meta-approved template exactly
--          (emoji, spacing, wording) so customers always see the same format.
-- Buttons (URL) are appended as plain links for the Baileys fallback path.
-- Generated: 2026-12-11 from production whatsapp_templates (meta_status='approved')
-- ============================================================================

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Pendaftaran layanan internet Anda telah berhasil dengan rincian:

No. Layanan   : {{serviceNumber}}
Pelanggan     : {{customerName}}
Paket         : {{packageName}}
Tanggal Daftar: {{registrationDate}}

Tim kami akan segera menghubungi Anda untuk jadwal instalasi.

Untuk informasi lebih lanjut, kunjungi:
{{customerPortal}}

Hubungi kami di {{supportPhone}}.

Terima kasih telah memilih layanan kami.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'registration_submitted' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Registrasi Anda telah disetujui. Berikut jadwal instalasi:

Tanggal  : {{installationDate}}
Waktu    : {{installationTime}}
Teknisi  : {{technicianName}}
Kontak   : {{technicianPhone}}

Pastikan alamat dapat diakses pada waktu tersebut. Teknisi akan menghubungi Anda sebelum datang.

Cek jadwal dan status di: {{customerPortal}}

Hubungi kami di: {{supportPhone}}

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'registration_approved' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Instalasi internet Anda telah selesai. Berikut informasi layanan:

No.Layanan : {{serviceNumber}}
Pelanggan :  {{customerName}}
No Whatsapp :  {{customerPhone}}
Alamat pasang : {{customerAddress}}
Paket : *{{packageName}} ({{amount}})*
Jenis Tagihan : {{billingType}}
Tgl Aktif : {{activeDate}}
Tgl Isolir : {{dueDate}}


Kelola layanan Anda di: {{customerPortal}}

Jika ada kendala, hubungi: {{supportPhone}}

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'installation_completed_customer' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Berikut kami sampaikan tagihan internet Anda:

Invoice       : {{invoiceNumber}}
Pelanggan     : {{customerName}}
No. Layanan   : {{serviceNumber}}
Profil        : {{packageName}}

Total Tagihan : *Rp {{amount}}*
*Pembayaran paling lambat : {{dueDate}}*

Jika anda mengalami kesulitan dalam melakukan pembayaran silahkan hubungi kami kembali di :
{{supportPhone}}

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._

Bayar Sekarang: https://billing.kilusi.id/pay/{{invoiceNumber}}
Buka Portal: {{customerPortal}}$tpl$, updated_at = NOW()
WHERE template_id = 'invoice_created' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Tiket dukungan Anda telah dibuat:

Nomor    : {{ticketNumber}}
Subjek   : {{subject}}
Kategori : {{category}}
Status   : Dibuka

Tim kami akan segera memproses tiket Anda.

Lacak status di: {{customerPortal}}

Hubungi kami: {{supportPhone}}

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'ticket_created' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Tiket Anda telah diperbarui:

Nomor        : {{ticketNumber}}
Status Baru  : {{newStatus}}
Teknisi      : {{assignedAgent}}

{{updateMessage}}

Lacak status di: {{customerPortal}}

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'ticket_updated' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Kami menginformasikan terkait {{title}}:

*{{content}}*

{{info_tambahan}}

Jika ada pertanyaan, hubungi {{supportPhone}} atau kunjungi {{customerPortal}}.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'broadcast_notification' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Paket internet Anda telah berhasil diubah:

Pelanggan     : {{customerName}}
No. Layanan   : {{serviceNumber}}
Dari          : {{oldPackageName}} (Rp {{oldPackagePrice}}/bulan)
Ke            : {{newPackageName}} (Rp {{newPackagePrice}}/bulan)

Kelola layanan Anda di: {{customerPortal}}

Jika ada kendala, hubungi: {{supportPhone}}

Terima kasih atas kepercayaan Anda.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'package_change' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,
Kami informasikan bahwa layanan internet anda saat ini sedang di *ISOLIR* oleh sistem, kami mohon maaf atas ketidaknyamanannya.
Agar layanan internet dapat digunakan kembali dimohon untuk melakukan pembayaran tagihan sebagai berikut :

Pelanggan   : {{customerName}}
No. Layanan : {{serviceNumber}}
Invoice     : {{invoiceNumber}}
Profil      : {{packageName}}
Total       : Rp {{amount}}
Jatuh Tempo : {{dueDate}}

Jika anda mengalami kesulitan dalam melakukan pembayaran silahkan hubungi kami kembali di :
{{supportPhone}}

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._

Bayar Sekarang: https://billing.kilusi.id/pay/{{invoiceNumber}}
Buka Portal: {{customerPortal}}$tpl$, updated_at = NOW()
WHERE template_id = 'service_suspension' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Pembayaran Anda telah kami terima dengan rincian:

Invoice  : {{invoiceNumber}}
Pelanggan :  {{customerName}}
No Layanan : {{serviceNumber}}
Paket Langganan : {{packageName}}
Jumlah   : Rp {{amount}}
Metode   : {{paymentMethod}}
Tanggal  : {{paymentDate}}

✅ Layanan sudah aktif dan dapat digunakan sampai dengan {{isolirDate}}
✳️ Jika internet belum terhubung silahkan matikan dan hidupkan kembali Modem/ONT

Terima kasih telah melakukan pembayaran tepat waktu.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'payment_confirmation' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Kami ingatkan bahwa tagihan internet Anda akan jatuh tempo besok:

Invoice     : {{invoiceNumber}}
Pelanggan   : {{customerName}}
No. Layanan : {{serviceNumber}}
Profil      : {{packageName}}
Total       : *Rp {{amount}}*
Jatuh Tempo : {{dueDate}}

Jika anda mengalami kesulitan dalam melakukan pembayaran silahkan hubungi kami kembali di :
{{supportPhone}}

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._

Bayar Sekarang: https://billing.kilusi.id/pay/{{invoiceNumber}}
Buka Portal: {{customerPortal}}$tpl$, updated_at = NOW()
WHERE template_id = 'due_date_reminder' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Mohon maaf, registrasi Anda belum dapat kami proses karena:

{{reason}}

Jika membutuhkan klarifikasi lebih lanjut, silakan hubungi kami di {{supportPhone}}.

Terima kasih atas pengertiannya.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'registration_rejected' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Halo Rekan {{technicianName}},

Anda telah ditugaskan untuk menangani tiket dukungan:

No. Tiket   : {{ticketNumber}}
Pelanggan   : {{customerName}}
Telepon     : {{customerPhone}}
Alamat      : {{customerAddress}}
Kategori    : {{category}}
Deskripsi   : {{description}}

Mohon segera melakukan koordinasi dengan pelanggan terkait.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'ticket_assigned' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Halo Rekan {{technicianName}},

Berikut jadwal instalasi yang perlu dilaksanakan:

Pelanggan  : {{customerName}}
Telepon    : {{customerPhone}}
Alamat     : {{customerAddress}}
Paket      : {{packageName}} ({{packageSpeed}})
Tanggal    : {{installationDate}}
Waktu      : {{installationTime}}
Catatan    : {{notes}}

Mohon pastikan persiapan peralatan sudah sesuai.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'technician_new_installation' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pendaftaran pelanggan baru telah masuk:

Nama         : {{customerName}}
Telepon      : {{customerPhone}}
Alamat       : {{customerAddress}}
Paket        : {{packageName}}
Tanggal      : {{registrationDate}}
Catatan      : {{notes}}

Mohon segera melakukan verifikasi data melalui dashboard admin.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'admin_new_registration' AND meta_status = 'approved';

UPDATE whatsapp_templates SET content = $tpl$Pelanggan yang terhormat,

Tiket dukungan Anda telah diselesaikan:

No. Tiket     : {{ticketNumber}}
Subjek        : {{subject}}
Penyelesaian  : {{resolutionNotes}}

Jika masih mengalami kendala yang sama, silakan hubungi kami kembali di {{supportPhone}}.

Salam,
{{companyName}}.

_Pesan ini dikirim otomatis oleh sistem._$tpl$, updated_at = NOW()
WHERE template_id = 'ticket_resolved_customer' AND meta_status = 'approved';

