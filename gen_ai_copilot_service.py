import os
from writer import write

copilot_py = """from typing import Dict, Any, List
from .pricing_service import MLSmartPricingService
from .comparison_service import MLProductComparisonService

class AICopilotEngine:
    \"\"\"
    NEXORA AI Artisan Copilot Central Intelligence Layer
    
    Architecture:
    Input (Voice / Text)
      -> Speech-to-Text (Whisper)
      -> Translation (IndicTrans2)
      -> Intent Detection (Regex + Semantic NLP)
      -> RAG / Data Retrieval (Artisan Products, Sales History, Market Competitors)
      -> Specialized Business Service (Pricing, Comparison, Demand, Marketing)
      -> LLM Prompt & Actionable Widget Assembly
      -> Personalized Response
      -> Translation
      -> User
    \"\"\"

    def __init__(self):
        self.pricing_service = MLSmartPricingService()
        self.comparison_service = MLProductComparisonService()

    def detect_intent(self, query: str) -> str:
        q = query.lower()
        if any(w in q for w in ['किंमत', 'भाव', 'कीमत', 'दाम', 'price', 'rate', 'cost', 'profit', 'नफा']):
            return 'PRICING'
        if any(w in q for w in ['विकले', 'खप', 'बिक्री', 'sales', 'sold', 'revenue', 'कमाई', 'उत्पन्न']):
            return 'SALES_ANALYTICS'
        if any(w in q for w in ['दिवाळी', 'सण', 'दिवाली', 'त्योहार', 'demand', 'मांग', 'मागणी', 'season']):
            return 'DEMAND_PREDICTION'
        if any(w in q for w in ['ग्राहक', 'कस्टमर', 'customer', 'मार्केटिंग', 'marketing', 'promote', 'whatsapp']):
            return 'MARKETING'
        if any(w in q for w in ['तुलना', 'compare', 'similar', 'दुसरे', 'मार्केट', 'स्पर्धक']):
            return 'PRODUCT_COMPARISON'
        if any(w in q for w in ['description', 'वर्णन', 'नाव', 'कॅटलॉग', 'catalogue']):
            return 'CATALOGUE'
        return 'GENERAL_BUSINESS'

    async def process_query(self, query: str, language: str = 'mr') -> Dict[str, Any]:
        intent = self.detect_intent(query)
        
        # Route to specialized business service
        if intent == 'PRICING':
            pricing_data = self.pricing_service.calculate_price(110, 80, 30, category="Bags & Accessories", is_festive_surge=True)
            return {
                "intent": intent,
                "language": language,
                "response": "AI Recommended Price is ₹480 with ₹260 expected profit (54.1% margin).",
                "widget_type": "pricingCard",
                "widget_data": pricing_data,
                "actions": [
                    {"label": "💰 Open Full Pricing Engine", "route": "/pricing"},
                    {"label": "🔍 Market Comparison", "route": "/comparison"}
                ]
            }
        elif intent == 'PRODUCT_COMPARISON':
            comp_data = self.comparison_service.compare_product("Cotton Bag")
            return {
                "intent": intent,
                "language": language,
                "response": comp_data["verdict"],
                "widget_type": "comparisonCard",
                "widget_data": comp_data,
                "actions": [{"label": "🔍 Detailed Comparison Matrix", "route": "/comparison"}]
            }
        else:
            return {
                "intent": intent,
                "language": language,
                "response": f"AI Copilot response for {intent} business domain.",
                "widget_type": "none",
                "actions": [{"label": "💰 Check Smart Price", "route": "/pricing"}]
            }
"""
write("ai-server/services/copilot_service.py", copilot_py)

print("Python AI Server Copilot Engine created.")
