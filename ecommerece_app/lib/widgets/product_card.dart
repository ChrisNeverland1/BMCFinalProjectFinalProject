import 'package:ecommerce_app/main.dart';
import 'package:flutter/material.dart';

// 1. This is a simple StatelessWidget
class ProductCard extends StatelessWidget {
  // 2. We'll require the data we need to display
  final String productName;
  final String description;
  final double price;
  final String imageUrl;
  final VoidCallback onTap;

  // 3. The constructor takes this data
  const ProductCard({
    super.key,
    required this.productName,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // The UI will go here next
    return InkWell(
      onTap: onTap, // 2. Call the function we passed in
      child: Card(
        elevation: 3,
        clipBehavior: Clip.antiAlias, // keeps rounded corners for image
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 2. This is for the Image
            Expanded(
              flex: 3, // Give the image 3 "parts" of the space
              child: Image.network(
                imageUrl, // 3. This loads the image from the URL!
                fit: BoxFit.cover, // 4. This makes the image fill its box
                // 5. Show a loading spinner while the image downloads
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },

                // 6. Show an error icon if the URL is bad
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),

            // 7. A container for the text, with padding
            Expanded(
              flex: 2, // Give the text 2 "parts" of the space
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 8. The Product Name
                    Text(
                      productName,
                      style: const TextStyle(
                        color: kOffWhite,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2, // 9. Allow up to two lines
                      overflow:
                          TextOverflow.ellipsis, // 10. Show "..." if too long
                    ),
                    Text(
                      description,
                      style: const TextStyle(
                        color: kOffWhite,
                        // fontWeight: FontWeight.w200,
                        fontSize: 12,
                      ),
                      maxLines: 2, // 9. Allow up to two lines
                      overflow:
                          TextOverflow.ellipsis, // 10. Show "..." if too long
                    ),
                    const Spacer(), // Push the price to the bottom
                    // 11. The Price
                    Text(
                      // 12. Format the number to 2 decimal places
                      // '₱${price.toStringAsFixed(2)}',
                      '₱${price.toDouble().toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 15,
                        color: kAccentGold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
