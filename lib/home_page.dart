import 'package:material_ui/material_ui.dart';

import 'details_page.dart';
import 'product.dart';
import 'product_visual.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(
          Icons.bolt_rounded,
          color: Color(0xff214bce),
          size: 32,
        ),
        titleSpacing: 0,
        title: const Text(
          'Sélection',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              children: [
                const Text(
                  'Catalogue de produits',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.1,
                    color: Color(0xff152448),
                  ),
                ),
                const SizedBox(height: 6),
                Text('${products.length} références  ·  Prix en dirhams'),
                const SizedBox(height: 26),
                for (final product in products)
                  Card(
                    elevation: 0,
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    margin: const EdgeInsets.only(bottom: 14),
                    child: InkWell(
                      // La route reçoit l’objet sélectionné, sans état global.
                      onTap: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsPage(product: product),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            ProductVisual(product),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.category,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xff566077),
                                    ),
                                  ),
                                  Text(
                                    product.name,
                                    style: const TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    product.formattedPrice,
                                    style: const TextStyle(
                                      color: Color(0xff214bce),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: Color(0xff566077),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
