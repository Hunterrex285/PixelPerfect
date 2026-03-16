# PixelPerfect - Instagram Clone

A high-fidelity Instagram replication built with **Flutter**, focusing on pixel-perfect UI, smooth animations, and clean architectural patterns. This project was developed as a technical challenge to demonstrate proficiency in complex gestures, state management, and sliver-based layouts.

## 🚀 Key Features

### 1. Pixel-Perfect UI (The "Mirror Test")
* **Visual Fidelity:** Exact replication of Instagram’s Dark Mode, including typography, icon weights, and custom gradient borders for stories.
* **Story Borders:** Implemented using a custom layered approach to ensure zero padding gaps between the gradient ring and the profile picture.

### 2. Advanced Image Interactions
* **Pinch-to-Zoom:** A "highly polished" interaction using a custom **Overlay** and `InteractiveViewer`. This allows images to scale over the entire UI (including the AppBar and BottomNavBar) without being clipped by list boundaries.
* **Carousel Scrolling:** Smooth horizontal `PageView` for multi-image posts with synchronized dot indicators that update in real-time.

### 3. Smooth Infinite Feed
* **Sliver Architecture:** Built using `CustomScrollView` and `SliverList` for a unified scrolling surface where the story tray and post feed scroll together seamlessly.

### 4. State Management & Logic
* **Cubit (BLoC Pattern):** Utilizes `flutter_bloc` to maintain a strict separation of concerns between UI and business logic.
* **Optimistic UI:** Like and Save toggles update the UI instantly for zero-latency user feedback, while the repository handles data persistence in the background.
* **Latency Simulation:** A forced **1.5-second delay** on initial load to demonstrate professional **Shimmer Effect** placeholders and loading states.

---

## 🏗️ Architecture & Tech Stack

* **Framework:** Flutter (Material 3)
* **State Management:** `flutter_bloc` (Cubit)
* **Image Handling:** `cached_network_image` for memory-efficient caching and performance.
* **Folder Structure:**
    * `lib/logic/`: Cubit and state logic definitions.
    * `lib/repositories/`: Mock data layer and latency simulation.
    * `lib/widgets/`: Modular UI components (Post, Story, Shimmer, Zoom).
    * `lib/models/`: Immutable data classes with `copyWith` support.

---

## 🛠️ How to Build & Run

1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/yourusername/pixelperfect.git](https://github.com/yourusername/pixelperfect.git)
    ```
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the application:**
    ```bash
    flutter run
    ```
    *Note: Ensure an active internet connection for the initial build and to fetch network-based mock images.*

---

## 📝 Technical Decisions

* **Why Cubit?** Chosen over standard BLoC to reduce boilerplate while maintaining a predictable state machine, which is ideal for a single-feature feed like this.
* **Overlay for Zoom:** Standard widgets in a scrollable list are clipped by their parent's constraints. By using the `Overlay` stack, the zoomed image bypasses these bounds and occupies the topmost Z-index of the `MaterialApp`.
* **Sliver vs. Box:** Using Slivers allows the app to manage memory efficiently for long lists (lazy loading) while providing cohesive scroll physics across the entire screen.
