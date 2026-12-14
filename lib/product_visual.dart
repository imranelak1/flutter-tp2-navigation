import 'package:material_ui/material_ui.dart';

import 'product.dart';

/// Le même visuel reste identifiable pendant la transition entre les pages.
class ProductVisual extends StatelessWidget {
  final Product product;
  final double size;

  const ProductVisual(this.product, {super.key, this.size = 84});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: product,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: product.color,
        ),
        child: Transform.rotate(
          angle: -0.13,
          child: Icon(
            product.icon,
            size: size * 0.57,
            color: const Color(0xff152448),
          ),
        ),
      ),
    );
  }
}
