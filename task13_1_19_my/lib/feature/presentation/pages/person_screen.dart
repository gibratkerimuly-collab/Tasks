import 'package:flutter/material.dart';
import 'package:task13_1_19_my/common/app_colors.dart';
import 'package:task13_1_19_my/feature/presentation/widgets/custom_search_delegate.dart';
import 'package:task13_1_19_my/feature/presentation/widgets/persons_list_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CHARACTER FILES'),
        actions: [
          IconButton(
            tooltip: 'Search characters',
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              showSearch(context: context, delegate: CustomSearchDelegate());
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'RICK & MORTY',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Explore the\nmultiverse.',
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontSize: 34,
                    height: 1.05,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.2,
                  ),
                ),
                const SizedBox(height: 9),
                const Text(
                  'A little directory of unusual characters.',
                  style: TextStyle(
                    color: AppColors.greyColor,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: PersonsList()),
        ],
      ),
    );
  }
}
