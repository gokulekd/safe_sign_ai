# SafeSign AI - Technical Project Documentation

## 1. Project Overview & Vision
**SafeSign AI** is a "Legal Risk Detective" designed for the everyday consumer. It uses Vision AI to scan physical or digital contracts (Leases, Gym Memberships, Employment Offers, NDAs) and identifies predatory clauses, hidden costs, and auto-renewal traps before the user signs. The goal is to provide **"Legal Clarity in Seconds."**

- **Target Audience:** High-priority on iOS users (professionals, freelancers, renters) followed by Android users.
- **Problem Solved:** "Memory Debt" (forgetting auto-renewals) and "Financial Traps" (unfair exit fees) hidden in dense legal jargon.

---

## 2. Architecture & Tech Stack

### Frameworks & Tools
- **Framework:** Flutter (Mobile - iOS/Android focus)
- **Architecture Pattern:** Clean Architecture (`core`, `domain`, `data`, `presentation` layers)
- **State Management:** Riverpod (`flutter_riverpod`)
- **Navigation Flow:** `go_router` for deep linking and static typing
- **Design Aesthetic:** "Apple Professional". 
  - *Primary:* Deep Navy (`#0A192F`)
  - *Accent:* Safety Orange (`#FF8C00`)
  - *Background:* Off-White (`#F5F5F7`)
  - *Typography:* `.SF Pro Display` (San Francisco font family emulation)

### Core Integrations
1. **Machine Learning / OCR:** `google_mlkit_text_recognition` (On-device localized text extraction to protect speed & privacy).
2. **Generative AI:** `google_generative_ai` (Gemini 1.5 Pro). Uses prompt engineering to return a strict JSON payload parsing raw text.
3. **Database & Storage:**
   - *Local:* `isar` / `isar_flutter_libs` (Encrypted history tracking).
   - *Remote:* Firebase Firestore / Auth (Sign in with Apple integration).
4. **IAP & Subscriptions:** `purchases_flutter` (RevenueCat cross-platform logic).
5. **Animations:** `flutter_animate` (Employed for the active "Scanning Laser" effect).

---

## 3. Core Logic Breakdown

### AI Integration Strategy Framework
- **PII Scrubbing:** Handled by Gemini instructing the AI to systematically ignore/redact Sensitive Personal Information (SSNs, Bank Account Numbers).
- **ScannerService (`lib/services/scanner_service.dart`):** Takes a `File` (image), passes it to Google ML Kit's `TextRecognizer`, and returns strings. Closes recognizer on dispose.
- **GeminiService (`lib/services/gemini_service.dart`):** Sends OCR strings via Prompt. Returns structured output:
  - `risk_score`: 1-10 Value
  - `red_flags`: String Array
  - `hidden_fees`: String Array
  - `negotiation_tips`: String Array

### Current Directory Structure Layout
```text
lib/
├── core/
│   ├── constants/
│   ├── routes/
│   └── theme/
│       └── app_colors.dart    # Centralized Color Palette
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── presentation/
│   ├── providers/
│   ├── screens/
│   │   └── home_screen.dart   # Main Scanning Dashboard & Radar Animations
│   └── widgets/
├── services/
│   ├── gemini_service.dart    # Cloud Response parser
│   └── scanner_service.dart   # Offline ML Kit framework 
└── main.dart                  # Riverpod ProviderScope Injection & App initialization
```

---

## 4. Setup, Configuration & Troubleshooting Logs

During initialization, we encountered multiple iOS build constraint violations. If you rebuild or switch environments, ensure the following constants remain untouched:

### A. Critical Package Versions
- **DO NOT** use the umbrella `google_ml_kit` package. It causes severe `MLKitXenoCommon` Cocoapod conflicts with beta flags across differing submodules (e.g. Pose Detection vs Selfie Segmentation). We exclusively use `google_mlkit_text_recognition: ^0.15.1`.
- **Use `google_mlkit_text_recognition` over version `0.15.0`:** Older versions (like `0.13.x`) request outdated forms of `GoogleUtilities/Environment (~> 7.7)`. This triggers a fatal Cocoapods cycle when paired with modern Firebase Core that demands `GoogleUtilities 8.1.0`.
- **Use `purchases_flutter` above `9.12.2`:** Older versions of RevenueCat crash modern Swift compilers by encountering an ambiguous type lookup involving Apple's native `StoreKit.SubscriptionPeriod`. Version 9+ fully namespaces these methods cleanly.

### B. iOS Podfile Configurations
To run the project on iOS seamlessly:
1. Ensure the generated baseline `platform :ios` rule in `ios/Podfile` is aggressively lifted to **`15.5`**. ML Kit Vision models and iOS Neural Engine implementations will severely crash `pod install` if left on the Flutter default of `13.0`.
2. Following dependency updates, clear native caches by running:
   ```bash
   cd ios && rm -rf Pods Podfile.lock && pod install --repo-update
   ```

### C. UI Legacy Deprecation Avoidance
- Do not use `Color.withOpacity()` in Flutter `>=3.28`. Use `Color.withValues(alpha: X)` to avoid precision loss flags.

---

## 5. Remaining Roadmap Goals & Minimum Requirements
- **Camera Integration Details:** Tie in the `camera` package with the `ScannerService` to allow live-feed image capturing logic prior to Text Recognition parsing.
- **Firebase Initialization:** Build out `FirebaseAuth` triggers (Focusing heavily on SIWA).
- **Backend Architecture:** Configure Firebase Cloud Functions as a passthrough for the Gemini API key to obfuscate it from malicious actors scraping the binary.
- **Subscription Gates:** Connect the RevenueCat Paywalls (1st scan free, everything else `$4.99/mo`).
- **Privacy Policy Page Layout:** Embed CCPA / "Delete All Data" routes directly natively inside user settings.
