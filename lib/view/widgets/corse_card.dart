import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  final String category;
  final String title;
  final String price;
  final String imageUrl;
  final double rating;
  final int students;

  const CourseCard({
    super.key,
    required this.category,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.rating = 4.2,
    this.students = 7830,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      // Note: If the parent forces h=235, we must fit inside it.
      margin: const EdgeInsets.only(right: 15, bottom: 10, top: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- IMAGE HEADER ---
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              imageUrl,
              height: 120, // Reduced from 200 to fit the 235px constraint
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Use Expanded here if you want the padding/text area
          // to fill the remaining 115px exactly.
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween, // Distributes space
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category,
                        style: const TextStyle(
                          color: Colors.orange,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14, // Slightly smaller font
                        ),
                        maxLines:
                            2, // Allows wrapping but prevents infinite growth
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),

                  // --- BOTTOM ROW ---
                  Row(
                    children: [
                      Text(
                        price,
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.star, color: Colors.orange, size: 14),
                      Text(
                        " $rating",
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
