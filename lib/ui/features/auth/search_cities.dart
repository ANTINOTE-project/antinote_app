import 'dart:async';
import 'dart:math';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/src/accounts/place.dart';
import 'package:antinote_app/data/src/session/wrapper.dart';
import 'package:antinote_app/ui/features/auth/search_schools.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/bottom_padding.dart';
import 'package:antinote_app/ui/widgets/field.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/loading.dart';
import 'package:flutter_location_button/flutter_location_button.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

import 'account_type.dart';

class SearchCitiesScreen extends StatefulWidget {
  final AccountType accountType;

  const SearchCitiesScreen({super.key, required this.accountType});

  @override
  State<SearchCitiesScreen> createState() => _SearchCitiesScreenState();
}

class _SearchCitiesScreenState extends State<SearchCitiesScreen> {
  final List<City> _mockCities = List.generate(15, (i) {
    final r = Random(i);

    return City(
      name: String.fromCharCodes(
        List.generate(r.nextInt(10) + 12, (_) => r.nextInt(26) + 97),
      ),

      address: String.fromCharCodes(
        List.generate(r.nextInt(15) + 20, (_) => r.nextInt(26) + 97),
      ),

      latitude: 0,
      longitude: 0,

      region: '',
    );
  });

  final _controller = TextEditingController();
  bool _isLocating = false;

  Future<List<City>>? _cities;
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();

    super.dispose();
  }

  void _onQueryChanged() {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (_controller.text.trim().length >= 3) {
        _searchCities(_controller.text.trim());
      } else {
        setState(() => _cities = null);
      }
    });
  }

  Future<void> _searchCities(String query) async {
    if (query.length < 3) return;

    setState(() {
      _cities = City.fetchCitiesAroundPlace(query);
    });
  }

  static bool _isCitiesLoading(AsyncSnapshot snapshot) {
    return snapshot.connectionState == .waiting ||
        snapshot.connectionState == .active ||
        !snapshot.hasData;
  }

  Future<void> _openSchools(double latitude, double longitude) async {
    final result = await Navigator.push<RegisterableAccount>(
      context,
      MaterialPageRoute(
        builder: (context) => SearchSchoolsScreen(
          lat: latitude,
          long: longitude,
          accountType: widget.accountType,
        ),
      ),
    );

    if (result != null && mounted) {
      Navigator.pop(context, result);
    }
  }

  Future<void> _locate() async {
    if (_isLocating) return;
    setState(() => _isLocating = true);

    Position? position;

    try {
      position = await Geolocator.getCurrentPosition(
        locationSettings: const .new(timeLimit: .new(seconds: 15)),
      );
    } catch (e, st) {
      logger.warning('Localisation impossible', e, st);
    } finally {
      if (mounted) setState(() => _isLocating = false);
    }

    if (position == null || !mounted) return;
    await _openSchools(position.latitude, position.longitude);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.loginLocate),
        titleTextStyle: context.tt.titleLargeEmphasized,
        titleSpacing: 0,

        bottom: PreferredSize(
          preferredSize: const .fromHeight(64),
          child: Padding(
            padding: const .only(left: 8, right: 4, bottom: 8),
            child: Row(
              spacing: 4,
              children: [
                Expanded(
                  child: FieldWidget(
                    controller: _controller,
                    hintText: context.l10n.loginLocateHint,
                    onChanged: (_) => _onQueryChanged(),
                    leading: const Icon(HugeIconsSolid.globalSearch),
                    autofocus: true,
                  ),
                ),

                if (_isLocating)
                  const SizedBox.square(
                    dimension: 59,
                    child: LoadingWidget(size: 40),
                  )
                else
                  LocationButton(
                    style: .new(
                      height: 59,
                      width: 59,
                      textType: .none,
                      backgroundColor: context.c.surfaceContainer,
                      textColor: context.c.onSurface,
                      iconTintColor: context.c.onSurface,
                      cornerRadius: 17,
                      pressedCornerRadius: 17,
                    ),

                    askForBroaderPermission: () async {
                      return !<LocationPermission>[
                        .denied,
                        .deniedForever,
                        .unableToDetermine,
                      ].contains(await Geolocator.requestPermission());
                    },

                    onPermissionGranted: (onlyGrantedForSession) {
                      unawaited(_locate());
                    },
                  ),
              ],
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const .symmetric(horizontal: 12),

        child: Column(
          crossAxisAlignment: .start,

          children: [
            Expanded(
              child: FutureBuilder(
                future: _cities,

                builder: (context, snapshot) {
                  if (snapshot.connectionState == .none) {
                    return _EmptyState(
                      icon: HugeIconsSolid.globalSearch,
                      message: context.l10n.loginLocateSubtitle,
                    );
                  }

                  if (snapshot.connectionState == .done && snapshot.hasError) {
                    return Center(
                      child: Icon(
                        HugeIconsSolid.cancel02,
                        size: 40,
                        color: context.c.error,
                      ),
                    );
                  }

                  final cities = _isCitiesLoading(snapshot)
                      ? _mockCities
                      : snapshot.requireData;

                  if (!_isCitiesLoading(snapshot) && cities.isEmpty) {
                    return _EmptyState(
                      icon: HugeIconsSolid.location01,
                      message: context.l10n.loginLocateEmpty,
                    );
                  }

                  return CustomScrollView(
                    slivers: [
                      ListWidget(
                        isLoading: _isCitiesLoading(snapshot),
                        items: cities,

                        itemBuilder: (context, city, borderRadius) {
                          return TileWidget(
                            borderRadius: borderRadius,

                            onPressed: () =>
                                _openSchools(city.latitude, city.longitude),

                            leading: Icon(switch (city.placeType) {
                              .city => HugeIconsSolid.building01,
                              .town ||
                              .municipality => HugeIconsSolid.building02,
                              .village || .hamlet => HugeIconsSolid.home01,
                              .suburb ||
                              .neighbourhood => HugeIconsSolid.house04,
                              .region || .locality => HugeIconsSolid.globe02,
                              .other => HugeIconsSolid.location01,
                            }),

                            trailing: Icon(
                              HugeIconsSolid.arrowRight01,
                              color: context.c.outline,
                            ),

                            title: Text(city.name),
                            subtitle: Text(city.address),
                          );
                        },
                      ),

                      const BottomPadding(padding: 10),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        spacing: 6,

        children: [
          Icon(icon, color: context.c.outline, size: 44),

          Text(
            message,
            textAlign: .center,
            style: TextStyle(color: context.c.outline, fontWeight: .bold),
          ),
        ],
      ),
    );
  }
}
