import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SkeletalLoader extends StatelessWidget {
  const SkeletalLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Skeletonizer(
        enabled: true,
        enableSwitchAnimation: true,
        child: Stack(
          children: [
            // Map placeholder
            Container(
              color: Colors.grey[200],
              child: const Center(
                child: Bone.square(size: 50),
              ),
            ),
            // Top search card placeholder
            Positioned(
              top: 50,
              left: 20,
              right: 20,
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:0.1),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const Bone.icon(size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Bone.text(words: 3),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Bottom sheet placeholder
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone.text(words: 2, fontSize: 20),
                      const SizedBox(height: 12),
                      Bone.text(words: 8),
                      const SizedBox(height: 8),
                      Bone.text(words: 6),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: Bone.button(
                              height: 40,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Bone.button(
                              height: 40,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}