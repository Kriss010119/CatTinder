import 'package:cat_tinder/models/breed.dart';
import 'package:cat_tinder/theme/app_colors.dart';
import 'package:cat_tinder/widgets/info_sheet.dart';
import 'package:flutter/material.dart';

Future<void> showBreedSheet(BuildContext context, Breed breed) =>
    showInfoSheet(context, child: BreedDetails(breed: breed));

class BreedDetails extends StatelessWidget {
  const BreedDetails({super.key, required this.breed});

  final Breed breed;

  @override
  Widget build(BuildContext context) {
    final b = breed;
    final tags = b.temperamentList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          b.name,
          key: const Key('detail_breed_name'),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: AppColors.headerColor,
          ),
        ),
        if (b.origin.isNotEmpty) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 18,
                color: AppColors.hintColor,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  b.origin,
                  style: const TextStyle(color: AppColors.hintColor),
                ),
              ),
            ],
          ),
        ],
        if (tags.isNotEmpty) ...[
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final t in tags) _TagChip(t)],
          ),
        ],
        const _SectionTitle('About the breed'),
        Text(
          b.description.isEmpty ? 'No description available.' : b.description,
          key: const Key('detail_description'),
          style: const TextStyle(height: 1.4, color: AppColors.bodyTextColor),
        ),
        const _SectionTitle('Info'),
        if (b.lifeSpan.isNotEmpty) _InfoRow('Life span', '${b.lifeSpan} years'),
        if (b.weightMetric.isNotEmpty)
          _InfoRow('Weight', '${b.weightMetric} kg'),
        if (b.altNames.isNotEmpty) _InfoRow('Other names', b.altNames),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 22, bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.headerColor,
      ),
    ),
  );
}

class _TagChip extends StatelessWidget {
  const _TagChip(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
    decoration: BoxDecoration(
      color: AppColors.chipColor,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.pets, size: 14, color: AppColors.primaryColor),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.headerColor,
          ),
        ),
      ],
    ),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.hintColor)),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.headerColor,
            ),
          ),
        ),
      ],
    ),
  );
}
