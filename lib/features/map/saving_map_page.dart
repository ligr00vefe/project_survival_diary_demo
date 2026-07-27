import 'package:flutter/material.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_housing.dart';
import '../../data/mock/mock_map.dart';
import '../../data/models.dart';
import '../../shared/widgets/empty_state_view.dart';
import '../../shared/widgets/pill_chip.dart';
import '../root/root_shell.dart';
import 'widgets/map_bottom_cards.dart';
import 'widgets/map_canvas.dart';

/// 5번 화면 — 절약 지도 (하단 네비 "지도" 탭).
/// 흐름도 [3. 절약 지도 흐름] + [4. 주거 실거래 흐름] 진입점.
class SavingMapPage extends StatefulWidget {
  const SavingMapPage({super.key});

  @override
  State<SavingMapPage> createState() => _SavingMapPageState();
}

class _SavingMapPageState extends State<SavingMapPage> {
  /// null 이면 "전체"
  PlaceType? _typeFilter;
  int _sortIndex = 0;
  SavingPlace? _selectedPlace;

  List<SavingPlace> get _filteredPlaces {
    final List<SavingPlace> list = MockMap.places
        .where((SavingPlace p) => _typeFilter == null || p.type == _typeFilter)
        .toList();

    list.sort((SavingPlace a, SavingPlace b) => _sortIndex == 0
        ? a.distanceKm.compareTo(b.distanceKm)
        : a.basePrice.compareTo(b.basePrice));

    return list;
  }

  void _selectType(PlaceType? type) {
    setState(() {
      _typeFilter = type;
      _selectedPlace = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<SavingPlace> places = _filteredPlaces;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => RootShell.goToTab(context, 0),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
        title: const Text('절약 지도'),
      ),
      body: Column(
        children: <Widget>[
          _TypeFilterBar(
            selected: _typeFilter,
            onSelected: _selectType,
            onHousingTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.housingRegion),
          ),
          _SortBar(
            sortIndex: _sortIndex,
            onSortChanged: (int index) => setState(() => _sortIndex = index),
          ),
          Expanded(
            child: places.isEmpty
                ? const EmptyStateView(
                    message: '조건에 맞는 장소가 없어요',
                    icon: Icons.location_off_outlined,
                    description: '다른 장소 유형을 선택해보세요.',
                  )
                : Stack(
                    children: <Widget>[
                      Positioned.fill(
                        child: MapCanvas(
                          places: places,
                          selectedId: _selectedPlace?.id,
                          onPlaceTap: (SavingPlace place) =>
                              setState(() => _selectedPlace = place),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 16,
                        child: _selectedPlace == null
                            ? HousingPreviewCard(
                                deal: MockHousing.featuredDeal,
                                onDetailTap: () => Navigator.of(context)
                                    .pushNamed(AppRoutes.housingRegion),
                              )
                            : PlaceSummaryCard(
                                place: _selectedPlace!,
                                onClose: () =>
                                    setState(() => _selectedPlace = null),
                                onDetailTap: () =>
                                    Navigator.of(context).pushNamed(
                                  AppRoutes.placeDetail,
                                  arguments: _selectedPlace,
                                ),
                              ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _TypeFilterBar extends StatelessWidget {
  const _TypeFilterBar({
    required this.selected,
    required this.onSelected,
    required this.onHousingTap,
  });

  final PlaceType? selected;
  final ValueChanged<PlaceType?> onSelected;
  final VoidCallback onHousingTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            PillChip(
              label: '전체',
              selected: selected == null,
              onTap: () => onSelected(null),
            ),
            ...PlaceType.values.map((PlaceType type) {
              return Padding(
                padding: const EdgeInsets.only(left: 8),
                child: PillChip(
                  label: type.label,
                  selected: selected == type,
                  onTap: () => onSelected(type),
                ),
              );
            }),
            // 흐름도 [4. 주거 실거래 흐름]의 "주거지 선택" 진입점
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: PillChip(
                label: '주거지',
                selected: false,
                onTap: onHousingTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SortBar extends StatelessWidget {
  const _SortBar({required this.sortIndex, required this.onSortChanged});

  final int sortIndex;
  final ValueChanged<int> onSortChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: <Widget>[
          SortToggle(
            options: MockMap.placeSortOptions,
            selectedIndex: sortIndex,
            onChanged: onSortChanged,
          ),
          const Spacer(),
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.my_location,
                  size: 14,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 4),
                Text(
                  '내 주변',
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 15,
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
