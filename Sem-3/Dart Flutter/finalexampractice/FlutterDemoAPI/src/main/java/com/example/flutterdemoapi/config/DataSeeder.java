package com.example.flutterdemoapi.config;

import com.example.flutterdemoapi.entity.Product;
import com.example.flutterdemoapi.repository.ProductRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * Populates initial demo products on first startup when the products table is empty.
 */
@Component
public class DataSeeder implements CommandLineRunner {

    private final ProductRepository productRepository;

    public DataSeeder(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    @Override
    public void run(String... args) {
        if (productRepository.count() > 0) {
            return;
        }

        List<Product> demoProducts = List.of(
                // Electronics (5)
                new Product(
                        "Wireless Noise-Cancelling Headphones",
                        "Over-ear Bluetooth 5.3 headphones with active noise cancellation and 30-hour battery life.",
                        2999.00,
                        "Electronics",
                        "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80",
                        25
                ),
                new Product(
                        "AMOLED Fitness Smartwatch",
                        "Water-resistant smartwatch with heart rate tracking, SpO2 monitor, and custom watch faces.",
                        3499.00,
                        "Electronics",
                        "https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=600&q=80",
                        18
                ),
                new Product(
                        "Ultrabook 14-inch Laptop",
                        "Lightweight aluminum laptop powered by a modern multi-core processor, 16GB RAM, and 512GB SSD.",
                        54999.00,
                        "Electronics",
                        "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?auto=format&fit=crop&w=600&q=80",
                        10
                ),
                new Product(
                        "Portable Bluetooth Speaker",
                        "Compact 20W stereo speaker with deep bass, IPX7 waterproof body, and USB-C fast charging.",
                        1799.00,
                        "Electronics",
                        "https://images.unsplash.com/photo-1545454675-3531b543be5d?auto=format&fit=crop&w=600&q=80",
                        35
                ),
                new Product(
                        "Mirrorless Digital Camera",
                        "24MP mirrorless camera kit with 18-55mm lens, 4K video recording, and built-in Wi-Fi sharing.",
                        42999.00,
                        "Electronics",
                        "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=600&q=80",
                        8
                ),

                // Fashion (4)
                new Product(
                        "Classic Streetwear Sneakers",
                        "Breathable mesh and suede casual sneakers with cushioned EVA sole for everyday comfort.",
                        2499.00,
                        "Fashion",
                        "https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=600&q=80",
                        40
                ),
                new Product(
                        "Biker Leather Jacket",
                        "Tailored faux-leather jacket with metal zippers, quilted lining, and two inner pockets.",
                        3899.00,
                        "Fashion",
                        "https://images.unsplash.com/photo-1551028719-00167b16eac5?auto=format&fit=crop&w=600&q=80",
                        15
                ),
                new Product(
                        "Essential Cotton Crew T-Shirt",
                        "100% combed organic cotton t-shirt with relaxed regular fit and pre-shrunk fabric.",
                        599.00,
                        "Fashion",
                        "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=600&q=80",
                        80
                ),
                new Product(
                        "Structured Tote Handbag",
                        "Spacious vegan-leather tote bag with magnetic snap closure and detachable shoulder strap.",
                        1999.00,
                        "Fashion",
                        "https://images.unsplash.com/photo-1584917865442-de89df76afd3?auto=format&fit=crop&w=600&q=80",
                        22
                ),

                // Home Appliances (4)
                new Product(
                        "Automatic Drip Coffee Maker",
                        "1.5L programmable coffee brewer with reusable mesh filter and keep-warm carafe plate.",
                        3299.00,
                        "Home Appliances",
                        "https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?auto=format&fit=crop&w=600&q=80",
                        16
                ),
                new Product(
                        "Digital Air Fryer 4.5L",
                        "Oil-free rapid-air fryer with 8 preset cooking modes, non-stick basket, and LED touch panel.",
                        4499.00,
                        "Home Appliances",
                        "https://images.unsplash.com/photo-1585515320310-259814833e62?auto=format&fit=crop&w=600&q=80",
                        14
                ),
                new Product(
                        "High-Speed Smoothie Blender",
                        "800W stainless-steel blade countertop blender with 1.8L BPA-free jar and pulse control.",
                        2799.00,
                        "Home Appliances",
                        "https://images.unsplash.com/photo-1570222094114-d054a817e56b?auto=format&fit=crop&w=600&q=80",
                        20
                ),
                new Product(
                        "Cordless Stick Vacuum Cleaner",
                        "Lightweight rechargeable stick vacuum with HEPA filtration and detachable handheld unit.",
                        7999.00,
                        "Home Appliances",
                        "https://images.unsplash.com/photo-1558317374-067fb5f30001?auto=format&fit=crop&w=600&q=80",
                        12
                ),

                // Accessories (4)
                new Product(
                        "Urban Laptop Backpack",
                        "Water-repellent 24L backpack with padded 16-inch laptop sleeve and hidden anti-theft pocket.",
                        1599.00,
                        "Accessories",
                        "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80",
                        30
                ),
                new Product(
                        "Polarized Aviator Sunglasses",
                        "UV400 polarized lenses in a lightweight alloy frame for crisp glare-free outdoor vision.",
                        899.00,
                        "Accessories",
                        "https://images.unsplash.com/photo-1572635196237-14b3f281503f?auto=format&fit=crop&w=600&q=80",
                        45
                ),
                new Product(
                        "Minimalist Analog Wristwatch",
                        "Stainless steel case timepiece with genuine leather strap and Japanese quartz movement.",
                        2299.00,
                        "Accessories",
                        "https://images.unsplash.com/photo-1524592094714-0f0654e20314?auto=format&fit=crop&w=600&q=80",
                        19
                ),
                new Product(
                        "RFID-Blocking Leather Wallet",
                        "Slim bifold full-grain leather wallet with 8 card slots and dedicated cash compartment.",
                        799.00,
                        "Accessories",
                        "https://images.unsplash.com/photo-1627123424574-724758594e93?auto=format&fit=crop&w=600&q=80",
                        50
                ),

                // Sports (4)
                new Product(
                        "Non-Slip TPE Yoga Mat",
                        "6mm thick eco-friendly yoga and pilates mat with alignment markers and carrying strap.",
                        999.00,
                        "Sports",
                        "https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?auto=format&fit=crop&w=600&q=80",
                        35
                ),
                new Product(
                        "Hex Rubber Dumbbell Pair (5kg)",
                        "Cast-iron dumbbells encased in durable anti-roll rubber with knurled chrome handles.",
                        1899.00,
                        "Sports",
                        "https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?auto=format&fit=crop&w=600&q=80",
                        28
                ),
                new Product(
                        "Pro Grip Indoor Basketball",
                        "Official size-7 composite leather basketball engineered for deep channel grip and bounce.",
                        1199.00,
                        "Sports",
                        "https://images.unsplash.com/photo-1546519638-68e109498ffc?auto=format&fit=crop&w=600&q=80",
                        24
                ),
                new Product(
                        "Marathon Running Shoes",
                        "Responsive foam midsole running shoes with engineered knit upper for long-distance training.",
                        3299.00,
                        "Sports",
                        "https://images.unsplash.com/photo-1460353581641-37baddab0fa2?auto=format&fit=crop&w=600&q=80",
                        26
                ),

                // Furniture (4)
                new Product(
                        "Ergonomic Mesh Office Chair",
                        "High-back breathable mesh desk chair with adjustable lumbar support and tilt lock.",
                        8499.00,
                        "Furniture",
                        "https://images.unsplash.com/photo-1580480055273-228ff5388ef8?auto=format&fit=crop&w=600&q=80",
                        11
                ),
                new Product(
                        "Nordic Velvet 2-Seater Sofa",
                        "Modern compact living room sofa with solid wood legs and high-density foam cushions.",
                        21999.00,
                        "Furniture",
                        "https://images.unsplash.com/photo-1555041469-a586c61ea9bc?auto=format&fit=crop&w=600&q=80",
                        5
                ),
                new Product(
                        "Solid Oak Dining Table",
                        "4-seater natural finish solid oak dining table built for daily family meals and study.",
                        16499.00,
                        "Furniture",
                        "https://images.unsplash.com/photo-1617806118233-18e1de247200?auto=format&fit=crop&w=600&q=80",
                        7
                ),
                new Product(
                        "5-Tier Industrial Bookshelf",
                        "Open-frame steel and engineered wood display shelf for books, plants, and storage bins.",
                        4999.00,
                        "Furniture",
                        "https://images.unsplash.com/photo-1594620302200-9a762244a156?auto=format&fit=crop&w=600&q=80",
                        14
                )
        );

        productRepository.saveAll(demoProducts);
    }
}
