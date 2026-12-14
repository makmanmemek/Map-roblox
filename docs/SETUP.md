# Cara memasang FISHING WORLD di Roblox Studio

> Catatan: Roblox Studio diperlukan dan tidak tersedia untuk Android. Repository ini belum menjadi map 3D siap main.

## 1. Buat struktur di Explorer

Di Roblox Studio, buat susunan berikut:

```
ReplicatedStorage
└── Config (Folder)
    └── FishConfig (ModuleScript)

ServerScriptService
└── FishingService (Script)

StarterPlayer
└── StarterPlayerScripts
    └── FishingClient (LocalScript)
```

## 2. Salin kode dari repository

- Buka `src/Config/FishConfig.lua`, salin seluruh kode ke ModuleScript `FishConfig`.
- Buka `src/Server/FishingService.server.lua`, salin ke Script `FishingService`.
- Buka `src/Client/FishingClient.client.lua`, salin ke LocalScript `FishingClient`.

## 3. Uji awal

Jalankan **Play** di Roblox Studio. Tombol MEMANCING akan muncul di layar. Tekan tombol untuk mendapat ikan dan koin. Ini masih prototipe sederhana: belum ada animasi kail, alat pancing, batas area air, inventaris, penyimpanan data permanen, atau toko.

## 4. Tahap map berikutnya

Setelah prototipe berjalan, bangun pulau tropis, area spawn, dermaga, pantai, toko ikan, dan zona laut. Lalu tambahkan sistem inventaris, jual ikan, upgrade pancing, perahu, dan DataStore.

Jangan pernah menaruh password atau token akun Roblox/GitHub di file repository.
