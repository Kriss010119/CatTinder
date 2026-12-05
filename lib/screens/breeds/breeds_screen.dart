import 'package:cat_tinder/models/breed.dart';
import 'package:cat_tinder/services/cat_repository.dart';
import 'package:cat_tinder/theme/app_colors.dart';
import 'package:cat_tinder/widgets/breed_details.dart';
import 'package:cat_tinder/widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BreedsScreen extends StatefulWidget {
  const BreedsScreen({super.key});

  @override
  State<BreedsScreen> createState() => _BreedsScreenState();
}

class _BreedsScreenState extends State<BreedsScreen> {
  late Future<List<Breed>> _future = _load();

  Future<List<Breed>> _load() => context.read<CatRepository>().getBreeds();

  Future<void> _reload() async {
    final future = _load();
    setState(() => _future = future);
    try {
      await future;
    } catch (_) {
      // FutureBuilder shows
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Breed>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return ErrorView(message: '${snapshot.error}', onRetry: _reload);
        }
        final breeds = snapshot.data;
        if (breeds == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (breeds.isEmpty) {
          return const Center(child: Text('No breeds found'));
        }
        return RefreshIndicator(
          onRefresh: _reload,
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            itemCount: breeds.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (_, i) => _BreedTile(breed: breeds[i]),
          ),
        );
      },
    );
  }
}

class _BreedTile extends StatelessWidget {
  const _BreedTile({required this.breed});

  final Breed breed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderColor),
      ),
      child: InkWell(
        key: ValueKey('breed_${breed.id}'),
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        onTap: () => showBreedSheet(context, breed),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  breed.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.headerColor,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.hintColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
