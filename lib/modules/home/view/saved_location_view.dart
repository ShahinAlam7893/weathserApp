import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garibook_test_app/core/data/saved_location.dart';
import 'package:garibook_test_app/core/utils/app_theme.dart';
import 'package:garibook_test_app/l10n/app_localizations.dart';
import 'package:garibook_test_app/modules/home/providers/location_provider.dart';
import 'package:garibook_test_app/modules/home/providers/saved_location_provider.dart';
import 'package:garibook_test_app/modules/home/widgets/no_internet_banner.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SavedLocationsView extends ConsumerStatefulWidget {
  const SavedLocationsView({super.key});

  @override
  ConsumerState<SavedLocationsView> createState() => _SavedLocationsViewState();
}

class _SavedLocationsViewState extends ConsumerState<SavedLocationsView> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

void _open(SavedLocation? location) {
  final notifier = ref.read(selectedLocationProvider.notifier);

  if (location == null) {
    notifier.clear();
  } else {
    notifier.select(LatLng(location.latitude, location.longitude));
  }
  context.pop();
}

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      // appBar: AppBar(title: Text(l10n.location),backgroundColor: Colors.transparent,),
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient
        ),
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: SizedBox(
                height: kToolbarHeight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(onPressed: context.pop, icon: Icon(Icons.arrow_back_ios)),
                    SizedBox(width: 10,),
                    // Title(color: Colors.transparent, child: Text(l10n.location))
                    Text(l10n.location, style: TextStyle(fontSize: 24),)
                  ],
                ),
              ),
            ),
            const NoInternetBanner(),
            Padding(
              padding: EdgeInsets.all(16),
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.searchCity,
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      setState(() => _query = '');
                    },
                  ),
                ),
                onSubmitted: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: _query.isEmpty ? _savedList() : _searchResults(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _savedList() {
    final saved = ref.watch(savedLocationsProvider);

    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.my_location),
          title: const Text('Current location'),
          onTap: () => _open(null),
        ),
        for (final location in saved)
          ListTile(
            leading: const Icon(Icons.location_city),
            title: Text(location.name),
            subtitle: Text(location.subtitle),
            onTap: () => _open(location),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => ref
                  .read(savedLocationsProvider.notifier)
                  .remove(location.id),
            ),
          ),
      ],
    );
  }

  Widget _searchResults() {
    final results = ref.watch(locationSearchProvider(_query));
    final saved = ref.watch(savedLocationsProvider);

    return results.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(e.toString())),
      data: (locations) {
        if (locations.isEmpty) {
          return const Center(child: Text('No location found'));
        }

        return ListView.builder(
          itemCount: locations.length,
          itemBuilder: (context, index) {
            final location = locations[index];
            final isSaved = saved.any((e) => e.id == location.id);

            return ListTile(
              title: Text(location.name),
              subtitle: Text(location.subtitle),
              onTap: () => _open(location), 
              trailing: IconButton(
                icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () {
                  final notifier = ref.read(savedLocationsProvider.notifier);
                  isSaved
                      ? notifier.remove(location.id)
                      : notifier.add(location);
                },
              ),
            );
          },
        );
      },
    );
  }
}