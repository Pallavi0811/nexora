import '../models/marketing_model.dart';
import '../models/product_model.dart';

class MarketingService {
  static Future<MarketingSuggestionModel> generateCampaign(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 900));

    return MarketingSuggestionModel(
      productId: product.id,
      productName: product.name,
      targetAudience: 'Eco-conscious shoppers, wedding buyers, and Indian handicraft lovers (Age 22-55)',
      whatsappMessage: '''
✨ *खास हस्तकला भेट! Exclusive Handcrafted Collection* ✨

नमस्कार! आम्ही घेऊन आलो आहोत अस्सल हस्तकलेची अप्रतिम कलाकृती:
🌟 *\${product.name}*

✔ १००% अस्सल आणि हाताने बनवलेले
✔ थेट स्थानिक कारागिराकडून (Yeola, Maharashtra)
✔ मर्यादित साठा उपलब्ध!

💰 विशेष किंमत: *₹\${product.sellingPrice.toStringAsFixed(0)}*
📦 मोफत होम डिलिव्हरी उपलब्ध!

📲 ऑर्डर करण्यासाठी किंवा अधिक माहितीसाठी आत्ताच उत्तर द्या किंवा कॉल करा: +91 98765 43210
#VocalForLocal #HandmadeInIndia
'''.trim(),
      instagramCaption: '''
The soul of Indian craftsmanship in every stitch & mold ✨

Bringing you our authentic \${product.name}, handwoven with passion and centuries of tradition in Maharashtra.

🌿 100% Eco-friendly & Authentic
🎨 Intricate traditional artisanal detailing
🛍️ Tap the link in bio to support our local weavers & buy direct!

Price: ₹\${product.sellingPrice.toStringAsFixed(0)}
.
#VocalForLocal #HandmadeWithLove #ArtisansOfIndia #IndianHandlooms #MakeInIndia #HandcraftedDecor
'''.trim(),
      hindiPromo: 'त्योहारों पर अपने घर लाएं पारंपरिक हस्तकला! \${product.name} अब मात्र ₹\${product.sellingPrice.toStringAsFixed(0)} में। सीधे कारीगर से खरीदें और भारतीय संस्कृति को बढ़ावा दें। ऑर्डर हेतु संपर्क करें।',
      marathiPromo: 'आपल्या सणासुदीला अस्सल भारतीय हस्तकलेची जोड द्या! \${product.name} थेट कारागिराकडून खरेदी करा फक्त ₹\${product.sellingPrice.toStringAsFixed(0)} मध्ये. घरपोच डिलिव्हरी उपलब्ध.',
      hashtags: ['#VocalForLocal', '#HandmadeInIndia', '#ArtisanCraft', '#IndianHandloom', '#ShopLocal'],
      festivalCampaignIdea: 'Diwali Festive Combo: Buy 1 \${product.name} and get a Free Set of Handcrafted Clay Diyas + Festive Gift Packaging.',
      b2bSalesPitch: 'Offer bulk corporate gifting sets with custom logo engraving/embroidery for batches of 50+ units at ₹\${product.bulkPrice > 0 ? product.bulkPrice.toStringAsFixed(0) : (product.sellingPrice * 0.8).toStringAsFixed(0)} / unit.',
    );
  }
}
