from writer import write

readme_content = """# NEXORA: AI-Powered Digital Commerce & Virtual Business Manager for Traditional Artisans

> **Smart India Hackathon Prototype**  
> An accessible, multilingual, voice-first digital commerce platform and AI business assistant built for traditional weavers, potters, craftsmen, and micro-entrepreneurs.

---

## 🌟 Core USP: AI ARTISAN COPILOT ("Your Virtual Business Manager")
Unlike conventional chatbots, NEXORA's **AI Artisan Copilot** acts as a virtual business manager specifically tailored for low-digital-literacy artisans. It handles:
- 💰 **Smart Dynamic Pricing**: Calculates optimal selling prices based on raw material, labour, packaging, and market competitors.
- 🔍 **Market Product Comparison**: Vector similarity analysis comparing artisan handcrafts against mass-produced commercial items.
- 📊 **Sales Performance Analytics**: Automatic tracking of monthly revenue, profits, and top/bottom selling items.
- 📈 **Festive Demand Forecasting**: Season & festival demand spikes (Diwali, Navratri, Wedding Season) using ML forecasting.
- 📢 **1-Tap Marketing Generator**: Instant WhatsApp broadcasts, Instagram captions with hashtags, and regional Marathi/Hindi promotional copy.
- 📝 **Product Catalogue Assistant**: Automatic translation and professional SEO description generation.

---

## 📸 AI Image Studio (OpenCV + rembg)
- **Automatic Background Removal**: Powered by deep learning `rembg` U2-Net model.
- **Studio Lighting Enhancement**: OpenCV CLAHE adaptive contrast, bilateral smoothing, and studio contact shadow generation.
- **Smart Aspect Ratio Crop**: 1:1 Square (E-Commerce standard), 4:5 (Instagram portrait), 16:9 (Storefront banner).
- **Interactive Split Slider**: Real-time before/after comparison slider.

---

## 🎙️ Voice-First Regional Catalogue (Whisper + IndicTrans2)
- Speak naturally in **Marathi (मराठी), Hindi (हिन्दी), or English**.
- Automatic speech recognition transcription via Whisper.
- Neural translation and structured product field extraction via IndicTrans2.

---

## 📂 Project Architecture

```
nexora/
 ├── lib/
 │    ├── main.dart
 │    ├── app/
 │    │    ├── app.dart
 │    │    ├── routes.dart
 │    │    └── theme.dart
 │    ├── core/
 │    │    ├── constants/       # AppColors (Terracotta & Indigo theme), AppStrings (en, hi, mr), AppAssets
 │    │    ├── models/          # 11 Domain models (Product, User, Order, Copilot, Pricing, Demand, Analytics, Marketing, etc.)
 │    │    ├── services/        # Clean service abstractions (ImageAIService, SpeechService, PricingService, CopilotService, etc.)
 │    │    ├── utils/           # Formatters (INR ₹, Dates), IntentDetector (Regex + NLP intent classification)
 │    │    └── widgets/         # Accessible UI components (CustomButton, VoiceMicButton, StatCard, ProductCard, AiBadge)
 │    ├── features/
 │    │    ├── splash/
 │    │    ├── language/        # Large language selector cards (English, हिन्दी, मराठी)
 │    │    ├── onboarding/      # 3 Visual slides (Digitize, Sell Smarter, AI Copilot)
 │    │    ├── role_selection/  # 👩‍🎨 Artisan / Seller, 🛒 Customer, 🏢 B2B Buyer
 │    │    ├── authentication/  # Mobile OTP login & registration
 │    │    ├── navigation/      # 5-Tab Bottom Navigation Bar
 │    │    ├── artisan_dashboard/ # Metrics, 8 AI Action Cards, Best Seller, AI Recommendation
 │    │    ├── products/        # Add Product, Catalogue, Product Detail
 │    │    ├── image_ai/        # AI Image Studio (Before/After split slider, Rembg, Studio lighting, Crop)
 │    │    ├── voice_catalogue/ # Voice description & translation
 │    │    ├── ai_copilot/      # Flagship Virtual Business Manager chat
 │    │    ├── pricing/         # Smart Pricing Calculator
 │    │    ├── comparison/      # Market Product Matrix
 │    │    ├── analytics/       # Sales & Profit Charts
 │    │    ├── demand_prediction/ # Festive & Seasonal Forecast
 │    │    ├── marketing/       # WhatsApp & Social Copy Generator
 │    │    ├── marketplace/     # Direct Customer Storefront
 │    │    ├── b2b/             # Bulk Wholesale & RFQ Portal
 │    │    ├── orders/          # Order state lifecycle management
 │    │    ├── profile/         # Artisan profile & Vishwakarma portal links
 │    │    └── notifications/   # Real-time business alerts
 │    └── shared/
 │         └── app_state.dart   # Central reactive state manager
 ├── backend/                   # Node.js + Express REST API Gateway
 └── ai-server/                 # Python + FastAPI (OpenCV + rembg image processing)
```

---

## 🚀 How to Run the Prototype

### 1. Flutter Frontend
```bash
cd nexora
flutter pub get
flutter run
# Or run for Chrome:
flutter run -d chrome
```

### 2. Node.js Backend Gateway
```bash
cd nexora/backend
npm install
npm start
# Runs on http://localhost:5000
```

### 3. Python AI Server (OpenCV + rembg)
```bash
cd nexora/ai-server
pip install -r requirements.txt
python main.py
# Runs on http://localhost:8000
```

---

## 👥 Authentic Indian Demo Data Included
- **Artisans**: Paithani Silk Weavers (Yeola), Terracotta Potters (Gorakhpur), Channapatna Toy Crafters (Karnataka), Kantha Embroiderers (Bengal), Banarasi Zari Weavers (Varanasi).
- **Products**: 15 Realistic Indian Handicrafts with INR ₹ pricing, cost breakdowns, and high-res imagery.
- **Orders**: 20 Multi-stage order histories with customer locations across India.
"""
write("README.md", readme_content)
print("README.md created successfully.")
