import 'package:flutter/material.dart';
import 'package:task13_1_19_my/common/app_colors.dart';
import 'package:task13_1_19_my/feature/domain/entities/person_entity.dart';
import 'package:task13_1_19_my/feature/presentation/pages/person_detail_screen.dart';
import 'package:task13_1_19_my/feature/presentation/widgets/person_cache_image_widget.dart';

class SearchResult extends StatelessWidget {
  final PersonEntity personResult;

  const SearchResult({super.key, required this.personResult});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 4),
      child: Material(
        color: AppColors.cellBackground,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PersonDetailPage(person: personResult),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 250,
                width: double.infinity,
                child: PersonCacheImage(imageUrl: personResult.image),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 13, 15, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      personResult.name,
                      style: const TextStyle(
                        color: AppColors.textColor,
                        fontWeight: FontWeight.w800,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      personResult.location.name,
                      style: const TextStyle(
                        color: AppColors.greyColor,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
