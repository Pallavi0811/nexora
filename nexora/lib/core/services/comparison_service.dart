import '../models/comparison_model.dart';

class ComparisonService {
  static Future<ProductComparisonModel> getComparisonForProduct(String productName) async {
    await Future.delayed(const Duration(milliseconds: 600));

    if (productName.toLowerCase().contains('saree') || productName.toLowerCase().contains('पैठणी')) {
      return const ProductComparisonModel(
        artisanProductName: 'Handwoven Pure Silk Paithani Saree',
        artisanPrice: 11500.0,
        artisanMaterial: '100% Pure Mulberry Silk & Gold Zari',
        artisanRating: 5.0,
        artisanCraftType: 'Handloom Pit Loom Weave (180+ hrs)',
        artisanProfit: 5000.0,
        competitors: [
          CompetitorProduct(
            id: 'c1',
            title: 'Powerloom Art Silk Paithani',
            seller: 'Commercial Fast Fashion Brand',
            price: 4999.0,
            rating: 3.9,
            material: 'Synthetic Polyester Silk Blend',
            craftType: 'Machine Powerloom',
            deliveryTime: '2-4 Days',
            image: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=400&q=80',
            highlights: ['Synthetic fiber', 'Lower longevity', 'Printed zari imitation'],
          ),
          CompetitorProduct(
            id: 'c2',
            title: 'Designer Boutique Pure Paithani',
            seller: 'Luxury Retail Fashion Store',
            price: 18500.0,
            rating: 4.6,
            material: 'Pure Silk & Zari',
            craftType: 'Handcrafted',
            deliveryTime: '5-7 Days',
            image: 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=400&q=80',
            highlights: ['Heavy retail store markup', 'Same weaver source', 'High brand premium'],
          ),
        ],
        aiVerdict: 'Your handloom pure silk saree offers genuine master artisan authenticity at ₹11,500, avoiding retail markups (₹18,500) while offering 100% pure natural silk over cheap synthetic polyester copies (₹4,999).',
        pricingAdvice: 'Highlight the Silk Mark certification and the 180+ hours of handloom craftsmanship to justify the artisan value.',
      );
    }

    // Default: Cotton Bag Comparison
    return const ProductComparisonModel(
      artisanProductName: 'Handcrafted Organic Cotton Bag',
      artisanPrice: 480.0,
      artisanMaterial: '100% Organic Cotton Canvas (300 GSM)',
      artisanRating: 4.9,
      artisanCraftType: 'Hand-block Printed with Natural Dyes',
      artisanProfit: 260.0,
      competitors: [
        CompetitorProduct(
          id: 'c1',
          title: 'Commercial Canvas Shopping Tote',
          seller: 'Retail E-Commerce Brand A',
          price: 650.0,
          rating: 4.2,
          material: 'Polyester-Cotton Blend (180 GSM)',
          craftType: 'Screen Machine Printed',
          deliveryTime: '2-3 Days',
          image: 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=400&q=80',
          highlights: ['Machine printed', 'Synthetic blend', 'Higher retail price'],
        ),
        CompetitorProduct(
          id: 'c2',
          title: 'Non-Woven Promotional Plastic Bag',
          seller: 'Mass Wholesale Supplier',
          price: 180.0,
          rating: 3.5,
          material: 'Synthetic Polypropylene',
          craftType: 'Factory Molded',
          deliveryTime: '1-2 Days',
          image: 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=400&q=80',
          highlights: ['Cheap plastic', 'Non-biodegradable', 'Zero artisanal charm'],
        ),
      ],
      aiVerdict: 'Your bag offers superior artisanal authenticity (100% natural organic cotton vs polyester blend) at 26% lower price than commercial brands (₹480 vs ₹650). High conversion advantage!',
      pricingAdvice: 'Maintain ₹480 for retail customers and offer ₹380 for bulk B2B gifting batches.',
    );
  }
}
