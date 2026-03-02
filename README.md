
# 📍 GPS Marker App

A geolocation-based web application designed to help users mark, save, and manage specific geographic coordinates. This app simplifies the process of tracking locations with a clean and interactive map interface.

## 🚀 Key Features

- **Real-time Geolocation:** Automatically detects the user's current position using the browser's Geolocation API.
- **Interactive Mapping:** Integrated map interface to visualize locations (powered by Leaflet.js / Google Maps API).
- **Custom Markers:** Add markers to any location with custom labels or descriptions.
- **Save & Manage:** Store coordinates (Latitude & Longitude) for future reference.
- **Search Location:** Search for specific addresses and pin them instantly.

## 🛠️ Tech Stack

- **Frontend:** HTML5, CSS3, JavaScript (ES6+)
- **Map Library:** [Leaflet.js](https://leafletjs.com/) / [Google Maps Platform](https://mapsplatform.google.com/)
- **Storage:** LocalStorage / Firebase (Sesuaikan dengan yang kamu pakai)
- **Styling:** Bootstrap or Tailwind CSS

## 📂 Project Structure

```text
├── assets/          # Icons, images, and static files
├── css/             # Custom styling
├── js/              # Map logic and coordinate handling
├── index.html       # Main application interface
└── README.md        # Documentation

```

## ⚙️ How to Setup

1. **Clone this repository:**
```bash
git clone [https://github.com/asboyy/GPS-Marker-App.git](https://github.com/asboyy/GPS-Marker-App.git)

```


2. **API Key Setup (If applicable):**
* If using Google Maps, add your API Key in the `index.html` file.
* For Leaflet, no API key is required for basic usage.


3. **Run the App:**
* Simply open `index.html` in your favorite web browser or use a **Live Server** extension in VS Code.



## 💡 Learning Insights

Proyek ini dikembangkan untuk mengeksplorasi penggunaan **Web APIs** dan integrasi layanan pihak ketiga dalam ekosistem *Web Development*. Fokus utama pembelajaran meliputi:

* Menangani data koordinat (Latitude & Longitude).
* Memahami cara kerja *asynchronous* saat memanggil data peta.
* Implementasi UI yang responsif untuk penggunaan di perangkat mobile saat berada di lapangan.

