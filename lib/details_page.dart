import 'package:material_ui/material_ui.dart';

import 'product.dart';
import 'product_visual.dart';

class DetailsPage extends StatelessWidget {
  final Product product;

  const DetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                ProductVisual(product, size: 226),
                const SizedBox(height: 32),
                Text(
                  product.category.toUpperCase(),
                  style: const TextStyle(
                    letterSpacing: 1.5,
                    color: Color(0xff566077),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: Color(0xff152448),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  product.description,
                  style: const TextStyle(fontSize: 18, height: 1.45),
                ),
                const SizedBox(height: 22),
                Text(
                  'Prix : ${product.formattedPrice}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff214bce),
                  ),
                ),
                const SizedBox(height: 30),
                FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Retour'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    backgroundColor: const Color(0xff214bce),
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
