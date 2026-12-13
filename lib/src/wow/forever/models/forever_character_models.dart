import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

// ---------------------------------------------------------------------------
// ForeverCharacterProfileResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterProfile`.
@immutable
class ForeverCharacterProfileResponse {
  /// The character's numeric ID.
  final int? id;

  /// The character's unique slug (`name-surname`).
  final String slug;

  /// The character's display name.
  final String name;

  /// The character's surname.
  final String? surname;

  /// The character's level.
  final int level;

  /// The character's current experience toward the next level.
  final int? experience;

  /// The character's achievement points.
  final int? achievementPoints;

  /// The character's gender ID (`0` = male, `1` = female).
  final int? gender;

  /// The character's race ID.
  final int? raceId;

  /// The character's localized race name.
  final String? raceName;

  /// The character's class ID.
  final int? classId;

  /// The character's localized class name.
  final String? className;

  /// The character's faction type (e.g. `ALLIANCE`, `HORDE`).
  final String? factionType;

  /// The character's localized faction name.
  final String? factionName;

  /// The character's guild, if any.
  final ForeverCharacterGuild? guild;

  /// Last login timestamp in milliseconds since Unix epoch.
  final int? lastLoginTimestamp;

  /// The character's ruleset ID, if returned.
  final int? rulesetId;

  /// The character's ruleset name, if returned.
  final String? rulesetName;

  /// The character's ruleset slug, if returned.
  final String? rulesetSlug;

  /// Average item level of items in the character's inventory/equipped gear.
  final int? averageItemLevel;

  /// Average item level of currently equipped items.
  final int? equippedItemLevel;

  /// Active title ID, if a title is active.
  final int? activeTitleId;

  /// Active title name, if a title is active.
  final String? activeTitleName;

  /// Active title formatted display string (e.g. `{name} the Explorer`).
  final String? activeTitleDisplayString;

  /// Active specialization ID, if returned.
  final int? activeSpecId;

  /// Active specialization name, if returned.
  final String? activeSpecName;

  const ForeverCharacterProfileResponse({
    this.id,
    required this.slug,
    required this.name,
    this.surname,
    required this.level,
    this.experience,
    this.achievementPoints,
    this.gender,
    this.raceId,
    this.raceName,
    this.classId,
    this.className,
    this.factionType,
    this.factionName,
    this.guild,
    this.lastLoginTimestamp,
    this.rulesetId,
    this.rulesetName,
    this.rulesetSlug,
    this.averageItemLevel,
    this.equippedItemLevel,
    this.activeTitleId,
    this.activeTitleName,
    this.activeTitleDisplayString,
    this.activeSpecId,
    this.activeSpecName,
  });

  factory ForeverCharacterProfileResponse.fromRawJson(String str) =>
      ForeverCharacterProfileResponse.fromJson(json.decode(str));

  factory ForeverCharacterProfileResponse.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterProfileResponse(
        id: (j['id'] as num?)?.toInt(),
        slug: j['slug'] as String? ?? '',
        name: j['name'] as String? ?? '',
        surname: j['surname'] as String?,
        level: (j['level'] as num?)?.toInt() ?? 0,
        experience: (j['experience'] as num?)?.toInt(),
        achievementPoints: (j['achievement_points'] as num?)?.toInt(),
        gender: (j['gender']?['type'] != null)
            ? (j['gender']['type'] == 'MALE' ? 0 : 1)
            : null,
        raceId: (j['race']?['id'] as num?)?.toInt(),
        raceName: j['race']?['name'] as String?,
        classId: (j['character_class']?['id'] as num?)?.toInt(),
        className: j['character_class']?['name'] as String?,
        factionType: j['faction']?['type'] as String?,
        factionName: j['faction']?['name'] as String?,
        guild: j['guild'] is Map<String, dynamic>
            ? ForeverCharacterGuild.fromJson(j['guild'] as Map<String, dynamic>)
            : null,
        lastLoginTimestamp: (j['last_login_timestamp'] as num?)?.toInt(),
        rulesetId: (j['ruleset']?['id'] as num?)?.toInt(),
        rulesetName: j['ruleset']?['name'] as String?,
        rulesetSlug: j['ruleset']?['slug'] as String?,
        averageItemLevel: (j['average_item_level'] as num?)?.toInt(),
        equippedItemLevel: (j['equipped_item_level'] as num?)?.toInt(),
        activeTitleId: (j['active_title']?['id'] as num?)?.toInt(),
        activeTitleName: j['active_title']?['name'] as String?,
        activeTitleDisplayString:
            j['active_title']?['display_string'] as String?,
        activeSpecId: (j['active_spec']?['id'] as num?)?.toInt(),
        activeSpecName: j['active_spec']?['name'] as String?,
      );

  @override
  String toString() =>
      'ForeverCharacterProfileResponse{slug: $slug, name: $name, level: $level}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterProfileResponse &&
          runtimeType == other.runtimeType &&
          slug == other.slug &&
          level == other.level;

  @override
  int get hashCode => Object.hash(slug, level);
}

/// Guild summary embedded in a Forever character profile.
@immutable
class ForeverCharacterGuild {
  final int id;
  final String? name;
  final String? factionType;
  final String? factionName;

  const ForeverCharacterGuild({
    required this.id,
    this.name,
    this.factionType,
    this.factionName,
  });

  factory ForeverCharacterGuild.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterGuild(
        id: (j['id'] as num?)?.toInt() ?? 0,
        name: j['name'] as String?,
        factionType: j['faction']?['type'] as String?,
        factionName: j['faction']?['name'] as String?,
      );

  @override
  String toString() => 'ForeverCharacterGuild{id: $id, name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterGuild &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterEquipmentResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterEquipment`.
@immutable
class ForeverCharacterEquipmentResponse {
  /// The character slug.
  final String? characterSlug;

  /// The list of equipped items. Nullable — may be absent during EU propagation.
  final List<ForeverEquippedItem>? equippedItems;

  const ForeverCharacterEquipmentResponse({
    this.characterSlug,
    this.equippedItems,
  });

  factory ForeverCharacterEquipmentResponse.fromRawJson(String str) =>
      ForeverCharacterEquipmentResponse.fromJson(json.decode(str));

  factory ForeverCharacterEquipmentResponse.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterEquipmentResponse(
        characterSlug: j['character']?['slug'] as String?,
        equippedItems: (j['equipped_items'] as List<dynamic>?)
            ?.map(
              (dynamic e) =>
                  ForeverEquippedItem.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  @override
  String toString() =>
      'ForeverCharacterEquipmentResponse{items: ${equippedItems?.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterEquipmentResponse &&
          runtimeType == other.runtimeType &&
          characterSlug == other.characterSlug;

  @override
  int get hashCode => characterSlug.hashCode;
}

/// A single item equipped by a Forever character.
@immutable
class ForeverEquippedItem {
  final int itemId;
  final String? slot;
  final String? slotName;
  final String? name;
  final int? itemLevel;
  final String? qualityType;
  final String? qualityName;
  final List<ForeverItemEnchantment>? enchantments;
  final ForeverItemSet? itemSet;
  final List<ForeverItemSocket>? sockets;
  final List<ForeverItemStat>? stats;

  const ForeverEquippedItem({
    required this.itemId,
    this.slot,
    this.slotName,
    this.name,
    this.itemLevel,
    this.qualityType,
    this.qualityName,
    this.enchantments,
    this.itemSet,
    this.sockets,
    this.stats,
  });

  factory ForeverEquippedItem.fromJson(Map<String, dynamic> j) {
    final Map<String, dynamic>? setJson =
        (j['set'] ?? j['item_set']) as Map<String, dynamic>?;
    return ForeverEquippedItem(
      itemId: (j['item']?['id'] as num?)?.toInt() ?? 0,
      slot: j['slot']?['type'] as String?,
      slotName: j['slot']?['name'] as String?,
      name: j['name'] as String?,
      itemLevel:
          (j['level']?['value'] as num?)?.toInt() ??
          (j['item_level'] as num?)?.toInt(),
      qualityType: j['quality']?['type'] as String?,
      qualityName: j['quality']?['name'] as String?,
      enchantments: (j['enchantments'] as List<dynamic>?)
          ?.map(
            (dynamic e) =>
                ForeverItemEnchantment.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      itemSet: setJson != null ? ForeverItemSet.fromJson(setJson) : null,
      sockets: (j['sockets'] as List<dynamic>?)
          ?.map(
            (dynamic e) =>
                ForeverItemSocket.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      stats: (j['stats'] as List<dynamic>?)
          ?.map(
            (dynamic e) => ForeverItemStat.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  @override
  String toString() =>
      'ForeverEquippedItem{itemId: $itemId, slot: $slot, itemLevel: $itemLevel}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverEquippedItem &&
          runtimeType == other.runtimeType &&
          itemId == other.itemId &&
          slot == other.slot;

  @override
  int get hashCode => Object.hash(itemId, slot);
}

/// An enchantment applied to an equipped item.
@immutable
class ForeverItemEnchantment {
  final int? enchantmentId;
  final String? displayString;
  final int? slotId;
  final String? slotType;
  final int? sourceItemId;
  final String? sourceItemName;

  const ForeverItemEnchantment({
    this.enchantmentId,
    this.displayString,
    this.slotId,
    this.slotType,
    this.sourceItemId,
    this.sourceItemName,
  });

  factory ForeverItemEnchantment.fromJson(Map<String, dynamic> j) =>
      ForeverItemEnchantment(
        enchantmentId: (j['enchantment_id'] as num?)?.toInt(),
        displayString: j['display_string'] as String?,
        slotId: (j['enchantment_slot']?['id'] as num?)?.toInt(),
        slotType: j['enchantment_slot']?['type'] as String?,
        sourceItemId: (j['source_item']?['id'] as num?)?.toInt(),
        sourceItemName: j['source_item']?['name'] as String?,
      );

  @override
  String toString() =>
      'ForeverItemEnchantment{id: $enchantmentId, display: $displayString}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverItemEnchantment &&
          runtimeType == other.runtimeType &&
          enchantmentId == other.enchantmentId &&
          displayString == other.displayString;

  @override
  int get hashCode => Object.hash(enchantmentId, displayString);
}

/// An armor/weapon set membership on an equipped item.
@immutable
class ForeverItemSet {
  final int? id;
  final String? name;
  final String? displayString;
  final int? equippedCount;
  final int? totalCount;
  final List<ForeverItemSetEffect>? effects;

  const ForeverItemSet({
    this.id,
    this.name,
    this.displayString,
    this.equippedCount,
    this.totalCount,
    this.effects,
  });

  factory ForeverItemSet.fromJson(Map<String, dynamic> j) {
    final List<dynamic>? items = j['items'] as List<dynamic>?;
    final int? equipped = items
        ?.where(
          (dynamic e) => e is Map<String, dynamic> && e['is_equipped'] == true,
        )
        .length;
    return ForeverItemSet(
      id: (j['item_set']?['id'] as num?)?.toInt(),
      name: j['item_set']?['name'] as String?,
      displayString: j['display_string'] as String?,
      equippedCount: equipped,
      totalCount: items?.length,
      effects: (j['effects'] as List<dynamic>?)
          ?.map(
            (dynamic e) =>
                ForeverItemSetEffect.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  @override
  String toString() =>
      'ForeverItemSet{id: $id, name: $name, equipped: $equippedCount/$totalCount}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverItemSet &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

/// A set bonus effect on a [ForeverItemSet].
@immutable
class ForeverItemSetEffect {
  final String? displayString;
  final int? requiredCount;
  final bool? isActive;

  const ForeverItemSetEffect({
    this.displayString,
    this.requiredCount,
    this.isActive,
  });

  factory ForeverItemSetEffect.fromJson(Map<String, dynamic> j) =>
      ForeverItemSetEffect(
        displayString: j['display_string'] as String?,
        requiredCount: (j['required_count'] as num?)?.toInt(),
        isActive: j['is_active'] as bool?,
      );

  @override
  String toString() =>
      'ForeverItemSetEffect{required: $requiredCount, active: $isActive}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverItemSetEffect &&
          runtimeType == other.runtimeType &&
          requiredCount == other.requiredCount &&
          displayString == other.displayString;

  @override
  int get hashCode => Object.hash(requiredCount, displayString);
}

/// A gem socket on an equipped item.
@immutable
class ForeverItemSocket {
  final String? socketType;
  final String? socketTypeName;
  final int? itemId;
  final String? itemName;
  final String? displayString;

  const ForeverItemSocket({
    this.socketType,
    this.socketTypeName,
    this.itemId,
    this.itemName,
    this.displayString,
  });

  factory ForeverItemSocket.fromJson(Map<String, dynamic> j) =>
      ForeverItemSocket(
        socketType: j['socket_type']?['type'] as String?,
        socketTypeName: j['socket_type']?['name'] as String?,
        itemId: (j['item']?['id'] as num?)?.toInt(),
        itemName: j['item']?['name'] as String?,
        displayString: j['display_string'] as String?,
      );

  @override
  String toString() => 'ForeverItemSocket{type: $socketType, itemId: $itemId}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverItemSocket &&
          runtimeType == other.runtimeType &&
          socketType == other.socketType &&
          itemId == other.itemId;

  @override
  int get hashCode => Object.hash(socketType, itemId);
}

/// A single stat line on an equipped item.
@immutable
class ForeverItemStat {
  final String? type;
  final String? name;
  final int? value;
  final String? displayString;
  final bool? isNegated;
  final bool? isEquipBonus;

  const ForeverItemStat({
    this.type,
    this.name,
    this.value,
    this.displayString,
    this.isNegated,
    this.isEquipBonus,
  });

  factory ForeverItemStat.fromJson(Map<String, dynamic> j) => ForeverItemStat(
    type: j['type']?['type'] as String?,
    name: j['type']?['name'] as String?,
    value: (j['value'] as num?)?.toInt(),
    displayString: j['display']?['display_string'] as String?,
    isNegated: j['is_negated'] as bool?,
    isEquipBonus: j['is_equip_bonus'] as bool?,
  );

  @override
  String toString() => 'ForeverItemStat{type: $type, value: $value}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverItemStat &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          value == other.value;

  @override
  int get hashCode => Object.hash(type, value);
}

// ---------------------------------------------------------------------------
// ForeverCharacterMediaResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterMedia`.
@immutable
class ForeverCharacterMediaResponse {
  /// The character slug.
  final String? characterSlug;

  /// Asset URLs. Nullable — may be absent during EU propagation.
  final List<ForeverMediaAsset>? assets;

  const ForeverCharacterMediaResponse({this.characterSlug, this.assets});

  factory ForeverCharacterMediaResponse.fromRawJson(String str) =>
      ForeverCharacterMediaResponse.fromJson(json.decode(str));

  factory ForeverCharacterMediaResponse.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterMediaResponse(
        characterSlug: j['character']?['slug'] as String?,
        assets: (j['assets'] as List<dynamic>?)
            ?.map(
              (dynamic e) =>
                  ForeverMediaAsset.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  @override
  String toString() =>
      'ForeverCharacterMediaResponse{assets: ${assets?.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterMediaResponse &&
          runtimeType == other.runtimeType &&
          characterSlug == other.characterSlug;

  @override
  int get hashCode => characterSlug.hashCode;
}

/// A single media asset (e.g. avatar, inset, main-raw render URLs).
@immutable
class ForeverMediaAsset {
  final String key;
  final String value;
  final int? fileDataId;

  const ForeverMediaAsset({
    required this.key,
    required this.value,
    this.fileDataId,
  });

  factory ForeverMediaAsset.fromJson(Map<String, dynamic> j) =>
      ForeverMediaAsset(
        key: j['key'] as String? ?? '',
        value: j['value'] as String? ?? '',
        fileDataId: (j['file_data_id'] as num?)?.toInt(),
      );

  @override
  String toString() => 'ForeverMediaAsset{key: $key, value: $value}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverMediaAsset &&
          runtimeType == other.runtimeType &&
          key == other.key &&
          value == other.value;

  @override
  int get hashCode => Object.hash(key, value);
}

// ---------------------------------------------------------------------------
// ForeverCharacterAchievementsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterAchievements`.
@immutable
class ForeverCharacterAchievementsResponse {
  final int? totalPoints;
  final List<ForeverAchievementEntry> achievements;

  const ForeverCharacterAchievementsResponse({
    this.totalPoints,
    required this.achievements,
  });

  factory ForeverCharacterAchievementsResponse.fromRawJson(String str) =>
      ForeverCharacterAchievementsResponse.fromJson(json.decode(str));

  factory ForeverCharacterAchievementsResponse.fromJson(
    Map<String, dynamic> j,
  ) => ForeverCharacterAchievementsResponse(
    totalPoints: (j['total_points'] as num?)?.toInt(),
    achievements: (j['achievements'] as List<dynamic>? ?? <dynamic>[])
        .map(
          (dynamic e) =>
              ForeverAchievementEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
  );

  @override
  String toString() =>
      'ForeverCharacterAchievementsResponse{totalPoints: $totalPoints, count: ${achievements.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterAchievementsResponse &&
          runtimeType == other.runtimeType &&
          totalPoints == other.totalPoints;

  @override
  int get hashCode => totalPoints.hashCode;
}

/// A single achievement entry.
@immutable
class ForeverAchievementEntry {
  final int id;
  final int? timestamp;

  const ForeverAchievementEntry({required this.id, this.timestamp});

  factory ForeverAchievementEntry.fromJson(Map<String, dynamic> j) =>
      ForeverAchievementEntry(
        id: (j['id'] as num?)?.toInt() ?? 0,
        timestamp: (j['completed_timestamp'] as num?)?.toInt(),
      );

  @override
  String toString() =>
      'ForeverAchievementEntry{id: $id, timestamp: $timestamp}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverAchievementEntry &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterStatisticsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterStatistics`.
@immutable
class ForeverCharacterStatisticsResponse {
  /// Optional top-level total quantity (legacy payloads).
  final int? totalQuantity;

  /// Flattened list of all statistics across legacy top-level `statistics` and
  /// nested [categories] (recursively including `sub_categories`).
  final List<ForeverStatistic> statistics;

  /// Top-level statistic categories returned by Battle.net.
  final List<ForeverStatisticCategory> categories;

  /// The character's unique slug (`name-surname`), if present in the payload.
  final String? characterSlug;

  /// The character's numeric ID, if present in the payload.
  final int? characterId;

  const ForeverCharacterStatisticsResponse({
    this.totalQuantity,
    this.statistics = const <ForeverStatistic>[],
    this.categories = const <ForeverStatisticCategory>[],
    this.characterSlug,
    this.characterId,
  });

  factory ForeverCharacterStatisticsResponse.fromRawJson(String str) =>
      ForeverCharacterStatisticsResponse.fromJson(json.decode(str));

  factory ForeverCharacterStatisticsResponse.fromJson(Map<String, dynamic> j) {
    final Map<String, dynamic>? character =
        j['character'] is Map<String, dynamic>
        ? j['character'] as Map<String, dynamic>
        : null;
    final List<ForeverStatisticCategory> categories =
        (j['categories'] as List<dynamic>? ?? const <dynamic>[])
            .whereType<Map<String, dynamic>>()
            .map(ForeverStatisticCategory.fromJson)
            .toList();
    final List<ForeverStatistic> topLevelStatistics =
        (j['statistics'] as List<dynamic>? ?? const <dynamic>[])
            .whereType<Map<String, dynamic>>()
            .map(ForeverStatistic.fromJson)
            .toList();
    final List<ForeverStatistic> flattenedStatistics = <ForeverStatistic>[
      ...topLevelStatistics,
      for (final ForeverStatisticCategory category in categories)
        ...category.allStatistics,
    ];
    return ForeverCharacterStatisticsResponse(
      totalQuantity: (j['total_quantity'] as num?)?.toInt(),
      statistics: flattenedStatistics,
      categories: categories,
      characterSlug: character?['slug'] as String?,
      characterId: (character?['id'] as num?)?.toInt(),
    );
  }

  /// Finds a statistic category matching [categoryId] by searching [categories]
  /// and all nested subcategories recursively.
  ForeverStatisticCategory? findCategoryById(int categoryId) {
    for (final ForeverStatisticCategory category in categories) {
      final ForeverStatisticCategory? match = category.findCategoryById(
        categoryId,
      );
      if (match != null) {
        return match;
      }
    }
    return null;
  }

  /// Finds the first statistic matching [statisticId] across [statistics].
  ForeverStatistic? findStatisticById(int statisticId) {
    for (final ForeverStatistic stat in statistics) {
      if (stat.id == statisticId) {
        return stat;
      }
    }
    return null;
  }

  @override
  String toString() =>
      'ForeverCharacterStatisticsResponse{characterSlug: $characterSlug, '
      'categories: ${categories.length}, count: ${statistics.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterStatisticsResponse &&
          runtimeType == other.runtimeType &&
          totalQuantity == other.totalQuantity &&
          characterSlug == other.characterSlug &&
          characterId == other.characterId &&
          const ListEquality<ForeverStatistic>().equals(
            statistics,
            other.statistics,
          ) &&
          const ListEquality<ForeverStatisticCategory>().equals(
            categories,
            other.categories,
          );

  @override
  int get hashCode => Object.hash(
    totalQuantity,
    characterSlug,
    characterId,
    const ListEquality<ForeverStatistic>().hash(statistics),
    const ListEquality<ForeverStatisticCategory>().hash(categories),
  );
}

/// A category of character achievement statistics (may contain recursive
/// [subCategories] and direct [statistics]).
@immutable
class ForeverStatisticCategory {
  final int id;
  final String? name;
  final List<ForeverStatistic> statistics;
  final List<ForeverStatisticCategory> subCategories;

  const ForeverStatisticCategory({
    required this.id,
    this.name,
    this.statistics = const <ForeverStatistic>[],
    this.subCategories = const <ForeverStatisticCategory>[],
  });

  factory ForeverStatisticCategory.fromJson(Map<String, dynamic> j) =>
      ForeverStatisticCategory(
        id: (j['id'] as num?)?.toInt() ?? 0,
        name: j['name'] as String?,
        statistics: (j['statistics'] as List<dynamic>? ?? const <dynamic>[])
            .whereType<Map<String, dynamic>>()
            .map(ForeverStatistic.fromJson)
            .toList(),
        subCategories:
            (j['sub_categories'] as List<dynamic>? ?? const <dynamic>[])
                .whereType<Map<String, dynamic>>()
                .map(ForeverStatisticCategory.fromJson)
                .toList(),
      );

  /// Recursively flattens this category's [statistics] and all entries from
  /// nested [subCategories].
  List<ForeverStatistic> get allStatistics => <ForeverStatistic>[
    ...statistics,
    for (final ForeverStatisticCategory sub in subCategories)
      ...sub.allStatistics,
  ];

  /// Finds a category matching [categoryId] by searching this category and all
  /// nested [subCategories] recursively.
  ForeverStatisticCategory? findCategoryById(int categoryId) {
    if (id == categoryId) {
      return this;
    }
    for (final ForeverStatisticCategory sub in subCategories) {
      final ForeverStatisticCategory? match = sub.findCategoryById(categoryId);
      if (match != null) {
        return match;
      }
    }
    return null;
  }

  @override
  String toString() =>
      'ForeverStatisticCategory{id: $id, name: $name, '
      'statistics: ${statistics.length}, '
      'subCategories: ${subCategories.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverStatisticCategory &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          const ListEquality<ForeverStatistic>().equals(
            statistics,
            other.statistics,
          ) &&
          const ListEquality<ForeverStatisticCategory>().equals(
            subCategories,
            other.subCategories,
          );

  @override
  int get hashCode => Object.hash(
    id,
    name,
    const ListEquality<ForeverStatistic>().hash(statistics),
    const ListEquality<ForeverStatisticCategory>().hash(subCategories),
  );
}

/// A single statistic entry.
@immutable
class ForeverStatistic {
  final int id;
  final String? name;
  final String? quantity;

  /// Numeric value of [quantity], parsed from JSON `num` or numeric `String`.
  final double? quantityValue;

  /// Optional descriptive text (for example `"Portal to Orgrimmar"` or
  /// `"Triage Bandage"`).
  final String? description;

  /// Last updated timestamp in milliseconds since Unix epoch.
  final int? lastUpdatedTimestamp;

  const ForeverStatistic({
    required this.id,
    this.name,
    this.quantity,
    this.quantityValue,
    this.description,
    this.lastUpdatedTimestamp,
  });

  factory ForeverStatistic.fromJson(Map<String, dynamic> j) {
    final Object? rawQuantity = j['quantity'];
    final double? quantityValue = rawQuantity is num
        ? rawQuantity.toDouble()
        : rawQuantity is String
        ? double.tryParse(rawQuantity)
        : null;
    return ForeverStatistic(
      id: (j['id'] as num?)?.toInt() ?? 0,
      name: j['name'] as String?,
      quantity: rawQuantity?.toString(),
      quantityValue: quantityValue,
      description: j['description'] as String?,
      lastUpdatedTimestamp: (j['last_updated_timestamp'] as num?)?.toInt(),
    );
  }

  /// Rounded integer representation of [quantityValue] (e.g. `191.0` -> `191`).
  int? get quantityInt => quantityValue?.round();

  @override
  String toString() =>
      'ForeverStatistic{id: $id, name: $name, quantity: $quantity}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverStatistic &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          quantity == other.quantity &&
          quantityValue == other.quantityValue &&
          description == other.description &&
          lastUpdatedTimestamp == other.lastUpdatedTimestamp;

  @override
  int get hashCode => Object.hash(
    id,
    name,
    quantity,
    quantityValue,
    description,
    lastUpdatedTimestamp,
  );
}

// ---------------------------------------------------------------------------
// ForeverCharacterEncountersResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterDungeonEncounters` and
/// `getForeverCharacterRaidEncounters`.
@immutable
class ForeverCharacterEncountersResponse {
  final List<ForeverEncounterMode> expansions;

  const ForeverCharacterEncountersResponse({required this.expansions});

  factory ForeverCharacterEncountersResponse.fromRawJson(String str) =>
      ForeverCharacterEncountersResponse.fromJson(json.decode(str));

  factory ForeverCharacterEncountersResponse.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterEncountersResponse(
        expansions: (j['expansions'] as List<dynamic>? ?? <dynamic>[])
            .map(
              (dynamic e) =>
                  ForeverEncounterMode.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  @override
  String toString() =>
      'ForeverCharacterEncountersResponse{expansions: ${expansions.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterEncountersResponse &&
          runtimeType == other.runtimeType &&
          expansions.length == other.expansions.length;

  @override
  int get hashCode => expansions.length.hashCode;
}

/// An expansion's encounter modes.
@immutable
class ForeverEncounterMode {
  final int? expansionId;
  final String? expansionName;
  final List<ForeverDungeonEncounter> instances;

  const ForeverEncounterMode({
    this.expansionId,
    this.expansionName,
    required this.instances,
  });

  factory ForeverEncounterMode.fromJson(Map<String, dynamic> j) =>
      ForeverEncounterMode(
        expansionId: (j['expansion']?['id'] as num?)?.toInt(),
        expansionName: j['expansion']?['name'] as String?,
        instances: (j['instances'] as List<dynamic>? ?? <dynamic>[])
            .map(
              (dynamic e) =>
                  ForeverDungeonEncounter.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  @override
  String toString() =>
      'ForeverEncounterMode{expansion: $expansionName, instances: ${instances.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverEncounterMode &&
          runtimeType == other.runtimeType &&
          expansionId == other.expansionId;

  @override
  int get hashCode => expansionId.hashCode;
}

/// A dungeon with encounter completion info.
@immutable
class ForeverDungeonEncounter {
  final int? instanceId;
  final String? instanceName;
  final List<ForeverEncounterEntry> encounters;

  const ForeverDungeonEncounter({
    this.instanceId,
    this.instanceName,
    required this.encounters,
  });

  factory ForeverDungeonEncounter.fromJson(Map<String, dynamic> j) =>
      ForeverDungeonEncounter(
        instanceId: (j['instance']?['id'] as num?)?.toInt(),
        instanceName: j['instance']?['name'] as String?,
        encounters: (j['modes'] as List<dynamic>? ?? <dynamic>[]).expand((
          dynamic m,
        ) {
          final List<dynamic> progressList =
              m['progress']?['encounters'] as List<dynamic>? ?? <dynamic>[];
          return progressList.map(
            (dynamic e) =>
                ForeverEncounterEntry.fromJson(e as Map<String, dynamic>),
          );
        }).toList(),
      );

  @override
  String toString() =>
      'ForeverDungeonEncounter{instance: $instanceName, encounters: ${encounters.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverDungeonEncounter &&
          runtimeType == other.runtimeType &&
          instanceId == other.instanceId;

  @override
  int get hashCode => instanceId.hashCode;
}

/// A single encounter completion entry.
@immutable
class ForeverEncounterEntry {
  final int? encounterId;
  final String? encounterName;
  final int? completedCount;
  final int? lastKillTimestamp;

  const ForeverEncounterEntry({
    this.encounterId,
    this.encounterName,
    this.completedCount,
    this.lastKillTimestamp,
  });

  factory ForeverEncounterEntry.fromJson(Map<String, dynamic> j) =>
      ForeverEncounterEntry(
        encounterId: (j['encounter']?['id'] as num?)?.toInt(),
        encounterName: j['encounter']?['name'] as String?,
        completedCount: (j['completed_count'] as num?)?.toInt(),
        lastKillTimestamp: (j['last_kill_timestamp'] as num?)?.toInt(),
      );

  @override
  String toString() =>
      'ForeverEncounterEntry{encounter: $encounterName, completed: $completedCount}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverEncounterEntry &&
          runtimeType == other.runtimeType &&
          encounterId == other.encounterId;

  @override
  int get hashCode => encounterId.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterPvpSummaryResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterPvpSummary`.
@immutable
class ForeverCharacterPvpSummaryResponse {
  final int? honorLevel;
  final int? honorableKills;
  final int? dishonorableKills;
  final int? pvpRank;
  final int? weeklyHonor;
  final int? standing;
  final List<ForeverPvpMapStatistic>? pvpMapStatistics;
  final List<ForeverPvpBracketRef>? brackets;

  const ForeverCharacterPvpSummaryResponse({
    this.honorLevel,
    this.honorableKills,
    this.dishonorableKills,
    this.pvpRank,
    this.weeklyHonor,
    this.standing,
    this.pvpMapStatistics,
    this.brackets,
  });

  factory ForeverCharacterPvpSummaryResponse.fromRawJson(String str) =>
      ForeverCharacterPvpSummaryResponse.fromJson(json.decode(str));

  factory ForeverCharacterPvpSummaryResponse.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterPvpSummaryResponse(
        honorLevel: (j['honor_level'] as num?)?.toInt(),
        honorableKills: (j['honorable_kills'] as num?)?.toInt(),
        dishonorableKills: (j['dishonorable_kills'] as num?)?.toInt(),
        pvpRank:
            (j['pvp_rank'] as num?)?.toInt() ?? (j['rank'] as num?)?.toInt(),
        weeklyHonor: (j['weekly_honor'] as num?)?.toInt(),
        standing: (j['standing'] as num?)?.toInt(),
        pvpMapStatistics: (j['pvp_map_statistics'] as List<dynamic>?)
            ?.map(
              (dynamic e) =>
                  ForeverPvpMapStatistic.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
        brackets: (j['brackets'] as List<dynamic>?)
            ?.map(
              (dynamic e) =>
                  ForeverPvpBracketRef.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  @override
  String toString() =>
      'ForeverCharacterPvpSummaryResponse{honorLevel: $honorLevel, kills: $honorableKills}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterPvpSummaryResponse &&
          runtimeType == other.runtimeType &&
          honorLevel == other.honorLevel &&
          honorableKills == other.honorableKills;

  @override
  int get hashCode => Object.hash(honorLevel, honorableKills);
}

/// Per-battleground map statistics inside [ForeverCharacterPvpSummaryResponse].
@immutable
class ForeverPvpMapStatistic {
  final int? worldMapId;
  final String? worldMapName;
  final int? matchesPlayed;
  final int? matchesWon;
  final int? matchesLost;

  const ForeverPvpMapStatistic({
    this.worldMapId,
    this.worldMapName,
    this.matchesPlayed,
    this.matchesWon,
    this.matchesLost,
  });

  factory ForeverPvpMapStatistic.fromJson(Map<String, dynamic> j) {
    final Map<String, dynamic>? matchStats =
        j['match_statistics'] as Map<String, dynamic>?;
    return ForeverPvpMapStatistic(
      worldMapId: (j['world_map']?['id'] as num?)?.toInt(),
      worldMapName: j['world_map']?['name'] as String?,
      matchesPlayed:
          (matchStats?['played'] as num?)?.toInt() ??
          (j['played'] as num?)?.toInt() ??
          (j['matches_played'] as num?)?.toInt(),
      matchesWon:
          (matchStats?['won'] as num?)?.toInt() ??
          (j['won'] as num?)?.toInt() ??
          (j['matches_won'] as num?)?.toInt(),
      matchesLost:
          (matchStats?['lost'] as num?)?.toInt() ??
          (j['lost'] as num?)?.toInt() ??
          (j['matches_lost'] as num?)?.toInt(),
    );
  }

  @override
  String toString() =>
      'ForeverPvpMapStatistic{map: $worldMapName, won: $matchesWon/$matchesPlayed}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverPvpMapStatistic &&
          runtimeType == other.runtimeType &&
          worldMapId == other.worldMapId;

  @override
  int get hashCode => worldMapId.hashCode;
}

/// Reference to a PvP bracket endpoint inside [ForeverCharacterPvpSummaryResponse].
@immutable
class ForeverPvpBracketRef {
  final String href;

  /// Bracket identifier (e.g. `2v2`, `3v3`, `rbg`), parsed from [href] when
  /// not explicitly provided in JSON.
  final String? bracketId;

  const ForeverPvpBracketRef({required this.href, this.bracketId});

  factory ForeverPvpBracketRef.fromJson(Map<String, dynamic> j) {
    final String href = j['href'] as String? ?? '';
    String? bracketId = j['id']?.toString() ?? j['type'] as String?;
    if (bracketId == null && href.isNotEmpty) {
      final Uri? uri = Uri.tryParse(href);
      final List<String> segments = uri?.pathSegments ?? const <String>[];
      final int idx = segments.indexOf('pvp-bracket');
      if (idx != -1 && idx + 1 < segments.length) {
        bracketId = segments[idx + 1];
      }
    }
    return ForeverPvpBracketRef(href: href, bracketId: bracketId);
  }

  @override
  String toString() =>
      'ForeverPvpBracketRef{bracketId: $bracketId, href: $href}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverPvpBracketRef &&
          runtimeType == other.runtimeType &&
          href == other.href;

  @override
  int get hashCode => href.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterPvpBracketResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterPvpBracketStatistics`.
@immutable
class ForeverCharacterPvpBracketResponse {
  final String? characterSlug;
  final int? bracketId;
  final String? bracketType;
  final String? factionType;
  final int? rating;
  final int? seasonId;
  final int? tierId;
  final ForeverPvpMatchStatistics? seasonMatchStatistics;
  final ForeverPvpMatchStatistics? weeklyMatchStatistics;

  const ForeverCharacterPvpBracketResponse({
    this.characterSlug,
    this.bracketId,
    this.bracketType,
    this.factionType,
    this.rating,
    this.seasonId,
    this.tierId,
    this.seasonMatchStatistics,
    this.weeklyMatchStatistics,
  });

  factory ForeverCharacterPvpBracketResponse.fromRawJson(String str) =>
      ForeverCharacterPvpBracketResponse.fromJson(json.decode(str));

  factory ForeverCharacterPvpBracketResponse.fromJson(
    Map<String, dynamic> j,
  ) => ForeverCharacterPvpBracketResponse(
    characterSlug: j['character']?['slug'] as String?,
    bracketId: (j['bracket']?['id'] as num?)?.toInt(),
    bracketType: j['bracket']?['type'] as String?,
    factionType: j['faction']?['type'] as String?,
    rating: (j['rating'] as num?)?.toInt(),
    seasonId: (j['season']?['id'] as num?)?.toInt(),
    tierId: (j['tier']?['id'] as num?)?.toInt(),
    seasonMatchStatistics: j['season_match_statistics'] is Map<String, dynamic>
        ? ForeverPvpMatchStatistics.fromJson(
            j['season_match_statistics'] as Map<String, dynamic>,
          )
        : null,
    weeklyMatchStatistics: j['weekly_match_statistics'] is Map<String, dynamic>
        ? ForeverPvpMatchStatistics.fromJson(
            j['weekly_match_statistics'] as Map<String, dynamic>,
          )
        : null,
  );

  @override
  String toString() =>
      'ForeverCharacterPvpBracketResponse{bracket: $bracketType, rating: $rating}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterPvpBracketResponse &&
          runtimeType == other.runtimeType &&
          characterSlug == other.characterSlug &&
          bracketType == other.bracketType &&
          rating == other.rating;

  @override
  int get hashCode => Object.hash(characterSlug, bracketType, rating);
}

/// Match win/loss/played counts for a PvP bracket period.
@immutable
class ForeverPvpMatchStatistics {
  final int? played;
  final int? won;
  final int? lost;

  const ForeverPvpMatchStatistics({this.played, this.won, this.lost});

  factory ForeverPvpMatchStatistics.fromJson(Map<String, dynamic> j) =>
      ForeverPvpMatchStatistics(
        played: (j['played'] as num?)?.toInt(),
        won: (j['won'] as num?)?.toInt(),
        lost: (j['lost'] as num?)?.toInt(),
      );

  @override
  String toString() =>
      'ForeverPvpMatchStatistics{played: $played, won: $won, lost: $lost}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverPvpMatchStatistics &&
          runtimeType == other.runtimeType &&
          played == other.played &&
          won == other.won &&
          lost == other.lost;

  @override
  int get hashCode => Object.hash(played, won, lost);
}

// ---------------------------------------------------------------------------
// ForeverCharacterQuestsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterCompletedQuests`.
@immutable
class ForeverCharacterQuestsResponse {
  final List<ForeverQuestEntry> quests;

  const ForeverCharacterQuestsResponse({required this.quests});

  factory ForeverCharacterQuestsResponse.fromRawJson(String str) =>
      ForeverCharacterQuestsResponse.fromJson(json.decode(str));

  factory ForeverCharacterQuestsResponse.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterQuestsResponse(
        quests: (j['quests'] as List<dynamic>? ?? <dynamic>[])
            .map(
              (dynamic e) =>
                  ForeverQuestEntry.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  @override
  String toString() =>
      'ForeverCharacterQuestsResponse{quests: ${quests.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterQuestsResponse &&
          runtimeType == other.runtimeType &&
          quests.length == other.quests.length;

  @override
  int get hashCode => quests.length.hashCode;
}

/// A single quest entry.
@immutable
class ForeverQuestEntry {
  final int id;
  final String? title;

  const ForeverQuestEntry({required this.id, this.title});

  factory ForeverQuestEntry.fromJson(Map<String, dynamic> j) =>
      ForeverQuestEntry(
        id: (j['id'] as num?)?.toInt() ?? 0,
        title: j['title'] as String?,
      );

  @override
  String toString() => 'ForeverQuestEntry{id: $id, title: $title}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverQuestEntry &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterReputationsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterReputations`.
@immutable
class ForeverCharacterReputationsResponse {
  final List<ForeverReputationEntry> reputations;

  const ForeverCharacterReputationsResponse({required this.reputations});

  factory ForeverCharacterReputationsResponse.fromRawJson(String str) =>
      ForeverCharacterReputationsResponse.fromJson(json.decode(str));

  factory ForeverCharacterReputationsResponse.fromJson(
    Map<String, dynamic> j,
  ) => ForeverCharacterReputationsResponse(
    reputations: (j['reputations'] as List<dynamic>? ?? <dynamic>[])
        .map(
          (dynamic e) =>
              ForeverReputationEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
  );

  @override
  String toString() =>
      'ForeverCharacterReputationsResponse{count: ${reputations.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterReputationsResponse &&
          runtimeType == other.runtimeType &&
          reputations.length == other.reputations.length;

  @override
  int get hashCode => reputations.length.hashCode;
}

/// A single reputation entry.
@immutable
class ForeverReputationEntry {
  final int factionId;
  final String? factionName;

  /// Current progress value within the standing tier (backward-compatible alias
  /// for `standingDetails?.value ?? 0`).
  final int standing;

  /// Full standing breakdown (`raw`, `value`, `max`, `tier`, `name`).
  final ForeverReputationStanding? standingDetails;

  /// Raw cumulative reputation points across all tiers.
  int? get standingRaw => standingDetails?.raw;

  /// Maximum progress points for the current standing tier.
  int? get standingMax => standingDetails?.max;

  /// Numeric standing tier index (e.g. `4` = Neutral, `7` = Exalted).
  int? get standingTier => standingDetails?.tier;

  /// Localized standing tier name (e.g. `Exalted`, `Revered`).
  String? get standingName => standingDetails?.name;

  const ForeverReputationEntry({
    required this.factionId,
    this.factionName,
    required this.standing,
    this.standingDetails,
  });

  factory ForeverReputationEntry.fromJson(Map<String, dynamic> j) {
    final Map<String, dynamic>? standingJson =
        j['standing'] as Map<String, dynamic>?;
    final ForeverReputationStanding? details = standingJson != null
        ? ForeverReputationStanding.fromJson(standingJson)
        : null;
    return ForeverReputationEntry(
      factionId: (j['faction']?['id'] as num?)?.toInt() ?? 0,
      factionName: j['faction']?['name'] as String?,
      standing: details?.value ?? 0,
      standingDetails: details,
    );
  }

  @override
  String toString() =>
      'ForeverReputationEntry{faction: $factionName, standing: $standing}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverReputationEntry &&
          runtimeType == other.runtimeType &&
          factionId == other.factionId;

  @override
  int get hashCode => factionId.hashCode;
}

/// Detailed reputation standing breakdown for rendering progress bars.
@immutable
class ForeverReputationStanding {
  final int? raw;
  final int? value;
  final int? max;
  final int? tier;
  final String? name;

  const ForeverReputationStanding({
    this.raw,
    this.value,
    this.max,
    this.tier,
    this.name,
  });

  factory ForeverReputationStanding.fromJson(Map<String, dynamic> j) =>
      ForeverReputationStanding(
        raw: (j['raw'] as num?)?.toInt(),
        value: (j['value'] as num?)?.toInt(),
        max: (j['max'] as num?)?.toInt(),
        tier: (j['tier'] as num?)?.toInt(),
        name: j['name'] as String?,
      );

  @override
  String toString() =>
      'ForeverReputationStanding{name: $name, value: $value/$max, tier: $tier}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverReputationStanding &&
          runtimeType == other.runtimeType &&
          raw == other.raw &&
          value == other.value &&
          max == other.max &&
          tier == other.tier &&
          name == other.name;

  @override
  int get hashCode => Object.hash(raw, value, max, tier, name);
}

// ---------------------------------------------------------------------------
// ForeverCharacterProfessionsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterProfessions`.
@immutable
class ForeverCharacterProfessionsResponse {
  final List<ForeverProfessionEntry> primaries;
  final List<ForeverProfessionEntry> secondaries;

  const ForeverCharacterProfessionsResponse({
    required this.primaries,
    required this.secondaries,
  });

  factory ForeverCharacterProfessionsResponse.fromRawJson(String str) =>
      ForeverCharacterProfessionsResponse.fromJson(json.decode(str));

  factory ForeverCharacterProfessionsResponse.fromJson(
    Map<String, dynamic> j,
  ) => ForeverCharacterProfessionsResponse(
    primaries: (j['primaries'] as List<dynamic>? ?? <dynamic>[])
        .map(
          (dynamic e) =>
              ForeverProfessionEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
    secondaries: (j['secondaries'] as List<dynamic>? ?? <dynamic>[])
        .map(
          (dynamic e) =>
              ForeverProfessionEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
  );

  @override
  String toString() =>
      'ForeverCharacterProfessionsResponse{primaries: ${primaries.length}, secondaries: ${secondaries.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterProfessionsResponse &&
          runtimeType == other.runtimeType &&
          primaries.length == other.primaries.length &&
          secondaries.length == other.secondaries.length;

  @override
  int get hashCode => Object.hash(primaries.length, secondaries.length);
}

/// A single profession entry.
@immutable
class ForeverProfessionEntry {
  final int professionId;
  final String? professionName;
  final int skillPoints;
  final int maxSkillPoints;

  /// ID of the highest (last) skill tier, if returned.
  final int? tierId;

  /// Localized name of the highest (last) skill tier (e.g. `Artisan Alchemy`).
  final String? tierName;

  /// Known recipes for the highest (last) skill tier, if returned.
  final List<ForeverRecipeRef>? knownRecipes;

  /// All skill tiers returned for this profession, if present.
  final List<ForeverProfessionTier>? tiers;

  const ForeverProfessionEntry({
    required this.professionId,
    this.professionName,
    required this.skillPoints,
    required this.maxSkillPoints,
    this.tierId,
    this.tierName,
    this.knownRecipes,
    this.tiers,
  });

  factory ForeverProfessionEntry.fromJson(Map<String, dynamic> j) {
    final Map<String, dynamic>? profJson =
        j['profession'] as Map<String, dynamic>?;
    final List<ForeverProfessionTier>? parsedTiers =
        (j['tiers'] as List<dynamic>?)
            ?.map(
              (dynamic e) =>
                  ForeverProfessionTier.fromJson(e as Map<String, dynamic>),
            )
            .toList();
    final ForeverProfessionTier? lastTier = parsedTiers?.lastOrNull;
    return ForeverProfessionEntry(
      professionId: (profJson?['id'] as num?)?.toInt() ?? 0,
      professionName: profJson?['name'] as String?,
      skillPoints:
          lastTier?.skillPoints ?? (j['skill_points'] as num?)?.toInt() ?? 0,
      maxSkillPoints:
          lastTier?.maxSkillPoints ??
          (j['max_skill_points'] as num?)?.toInt() ??
          0,
      tierId: lastTier?.tierId,
      tierName: lastTier?.tierName,
      knownRecipes: lastTier?.knownRecipes,
      tiers: parsedTiers,
    );
  }

  @override
  String toString() =>
      'ForeverProfessionEntry{profession: $professionName, skill: $skillPoints/$maxSkillPoints}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverProfessionEntry &&
          runtimeType == other.runtimeType &&
          professionId == other.professionId;

  @override
  int get hashCode => professionId.hashCode;
}

/// A single skill tier within a [ForeverProfessionEntry].
@immutable
class ForeverProfessionTier {
  final int? tierId;
  final String? tierName;
  final int skillPoints;
  final int maxSkillPoints;
  final List<ForeverRecipeRef>? knownRecipes;

  const ForeverProfessionTier({
    this.tierId,
    this.tierName,
    required this.skillPoints,
    required this.maxSkillPoints,
    this.knownRecipes,
  });

  factory ForeverProfessionTier.fromJson(Map<String, dynamic> j) =>
      ForeverProfessionTier(
        tierId: (j['tier']?['id'] as num?)?.toInt(),
        tierName: j['tier']?['name'] as String?,
        skillPoints: (j['skill_points'] as num?)?.toInt() ?? 0,
        maxSkillPoints: (j['max_skill_points'] as num?)?.toInt() ?? 0,
        knownRecipes: (j['known_recipes'] as List<dynamic>?)
            ?.map(
              (dynamic e) =>
                  ForeverRecipeRef.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  @override
  String toString() =>
      'ForeverProfessionTier{tier: $tierName, skill: $skillPoints/$maxSkillPoints}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverProfessionTier &&
          runtimeType == other.runtimeType &&
          tierId == other.tierId &&
          skillPoints == other.skillPoints &&
          maxSkillPoints == other.maxSkillPoints;

  @override
  int get hashCode => Object.hash(tierId, skillPoints, maxSkillPoints);
}

/// A known recipe reference inside a [ForeverProfessionTier].
@immutable
class ForeverRecipeRef {
  final int id;
  final String? name;

  const ForeverRecipeRef({required this.id, this.name});

  factory ForeverRecipeRef.fromJson(Map<String, dynamic> j) => ForeverRecipeRef(
    id: (j['id'] as num?)?.toInt() ?? 0,
    name: j['name'] as String?,
  );

  @override
  String toString() => 'ForeverRecipeRef{id: $id, name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverRecipeRef &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterSpecializationsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterSpecializations`.
@immutable
class ForeverCharacterSpecializationsResponse {
  final int? activeSpecId;
  final String? activeSpecName;
  final List<ForeverSpecEntry> specializations;

  /// Classic/Forever talent tree groups (e.g. dual-spec groups with
  /// `is_active`, per-tree `spent_points`, and selected `talents`).
  final List<ForeverSpecGroup>? specializationGroups;

  const ForeverCharacterSpecializationsResponse({
    this.activeSpecId,
    this.activeSpecName,
    required this.specializations,
    this.specializationGroups,
  });

  factory ForeverCharacterSpecializationsResponse.fromRawJson(String str) =>
      ForeverCharacterSpecializationsResponse.fromJson(json.decode(str));

  factory ForeverCharacterSpecializationsResponse.fromJson(
    Map<String, dynamic> j,
  ) => ForeverCharacterSpecializationsResponse(
    activeSpecId: (j['active_specialization']?['id'] as num?)?.toInt(),
    activeSpecName: j['active_specialization']?['name'] as String?,
    specializations: (j['specializations'] as List<dynamic>? ?? <dynamic>[])
        .map(
          (dynamic e) => ForeverSpecEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
    specializationGroups: (j['specialization_groups'] as List<dynamic>?)
        ?.map(
          (dynamic e) => ForeverSpecGroup.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
  );

  @override
  String toString() =>
      'ForeverCharacterSpecializationsResponse{activeSpec: $activeSpecName}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterSpecializationsResponse &&
          runtimeType == other.runtimeType &&
          activeSpecId == other.activeSpecId;

  @override
  int get hashCode => activeSpecId.hashCode;
}

/// A specialization / dual-spec group containing talent trees.
@immutable
class ForeverSpecGroup {
  final bool isActive;
  final List<ForeverSpecEntry> specializations;

  const ForeverSpecGroup({
    required this.isActive,
    required this.specializations,
  });

  factory ForeverSpecGroup.fromJson(Map<String, dynamic> j) => ForeverSpecGroup(
    isActive: j['is_active'] as bool? ?? false,
    specializations: (j['specializations'] as List<dynamic>? ?? <dynamic>[])
        .map(
          (dynamic e) => ForeverSpecEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
  );

  @override
  String toString() =>
      'ForeverSpecGroup{isActive: $isActive, trees: ${specializations.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverSpecGroup &&
          runtimeType == other.runtimeType &&
          isActive == other.isActive &&
          specializations.length == other.specializations.length;

  @override
  int get hashCode => Object.hash(isActive, specializations.length);
}

/// A single specialization / talent tree entry.
@immutable
class ForeverSpecEntry {
  final int specId;
  final String? specName;

  /// Number of talent points spent in this tree (for example `31` in a `31/20/0` build).
  final int? spentPoints;

  /// Selected talents in this specialization or talent tree.
  final List<ForeverTalentEntry>? talents;

  const ForeverSpecEntry({
    required this.specId,
    this.specName,
    this.spentPoints,
    this.talents,
  });

  factory ForeverSpecEntry.fromJson(Map<String, dynamic> j) => ForeverSpecEntry(
    specId: (j['specialization']?['id'] as num?)?.toInt() ?? 0,
    specName:
        j['specialization']?['name'] as String? ??
        j['specialization_name'] as String?,
    spentPoints: (j['spent_points'] as num?)?.toInt(),
    talents: (j['talents'] as List<dynamic>?)
        ?.map(
          (dynamic e) => ForeverTalentEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
  );

  @override
  String toString() =>
      'ForeverSpecEntry{specId: $specId, specName: $specName, spentPoints: $spentPoints}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverSpecEntry &&
          runtimeType == other.runtimeType &&
          specId == other.specId &&
          specName == other.specName &&
          spentPoints == other.spentPoints;

  @override
  int get hashCode => Object.hash(specId, specName, spentPoints);
}

/// A single selected talent within a [ForeverSpecEntry].
@immutable
class ForeverTalentEntry {
  final int? talentId;
  final String? talentName;
  final int? spellId;
  final String? description;
  final int? rank;
  final int? tierIndex;
  final int? columnIndex;

  const ForeverTalentEntry({
    this.talentId,
    this.talentName,
    this.spellId,
    this.description,
    this.rank,
    this.tierIndex,
    this.columnIndex,
  });

  factory ForeverTalentEntry.fromJson(Map<String, dynamic> j) =>
      ForeverTalentEntry(
        talentId: (j['talent']?['id'] as num?)?.toInt(),
        talentName:
            j['talent']?['name'] as String? ??
            j['spell_tooltip']?['spell']?['name'] as String?,
        spellId: (j['spell_tooltip']?['spell']?['id'] as num?)?.toInt(),
        description: j['spell_tooltip']?['description'] as String?,
        rank:
            (j['talent_rank'] as num?)?.toInt() ?? (j['rank'] as num?)?.toInt(),
        tierIndex: (j['tier_index'] as num?)?.toInt(),
        columnIndex: (j['column_index'] as num?)?.toInt(),
      );

  @override
  String toString() =>
      'ForeverTalentEntry{id: $talentId, name: $talentName, rank: $rank}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverTalentEntry &&
          runtimeType == other.runtimeType &&
          talentId == other.talentId &&
          rank == other.rank;

  @override
  int get hashCode => Object.hash(talentId, rank);
}

// ---------------------------------------------------------------------------
// ForeverCharacterTitlesResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterTitles`.
@immutable
class ForeverCharacterTitlesResponse {
  final List<ForeverTitleEntry> titles;
  final int? activeTitleId;

  const ForeverCharacterTitlesResponse({
    required this.titles,
    this.activeTitleId,
  });

  factory ForeverCharacterTitlesResponse.fromRawJson(String str) =>
      ForeverCharacterTitlesResponse.fromJson(json.decode(str));

  factory ForeverCharacterTitlesResponse.fromJson(Map<String, dynamic> j) =>
      ForeverCharacterTitlesResponse(
        titles: (j['titles'] as List<dynamic>? ?? <dynamic>[])
            .map(
              (dynamic e) =>
                  ForeverTitleEntry.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
        activeTitleId: (j['active_title']?['id'] as num?)?.toInt(),
      );

  @override
  String toString() =>
      'ForeverCharacterTitlesResponse{titles: ${titles.length}, activeTitle: $activeTitleId}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterTitlesResponse &&
          runtimeType == other.runtimeType &&
          titles.length == other.titles.length &&
          activeTitleId == other.activeTitleId;

  @override
  int get hashCode => Object.hash(titles.length, activeTitleId);
}

/// A single title entry.
@immutable
class ForeverTitleEntry {
  final int id;
  final String? name;

  const ForeverTitleEntry({required this.id, this.name});

  factory ForeverTitleEntry.fromJson(Map<String, dynamic> j) =>
      ForeverTitleEntry(
        id: (j['id'] as num?)?.toInt() ?? 0,
        name: j['name'] as String?,
      );

  @override
  String toString() => 'ForeverTitleEntry{id: $id, name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverTitleEntry &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterCollectionsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterCollections`.
@immutable
class ForeverCharacterCollectionsResponse {
  /// Nullable — may be absent during EU propagation.
  final List<ForeverCollectionEntry>? mounts;

  /// Nullable — may be absent during EU propagation.
  final List<ForeverCollectionEntry>? pets;

  const ForeverCharacterCollectionsResponse({this.mounts, this.pets});

  factory ForeverCharacterCollectionsResponse.fromRawJson(String str) =>
      ForeverCharacterCollectionsResponse.fromJson(json.decode(str));

  factory ForeverCharacterCollectionsResponse.fromJson(
    Map<String, dynamic> j,
  ) => ForeverCharacterCollectionsResponse(
    mounts: (j['mounts'] as List<dynamic>?)
        ?.map(
          (dynamic e) =>
              ForeverCollectionEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
    pets: (j['pets'] as List<dynamic>?)
        ?.map(
          (dynamic e) =>
              ForeverCollectionEntry.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
  );

  @override
  String toString() =>
      'ForeverCharacterCollectionsResponse{mounts: ${mounts?.length}, pets: ${pets?.length}}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterCollectionsResponse &&
          runtimeType == other.runtimeType &&
          mounts?.length == other.mounts?.length &&
          pets?.length == other.pets?.length;

  @override
  int get hashCode => Object.hash(mounts?.length, pets?.length);
}

/// A single collection entry (mount or pet).
@immutable
class ForeverCollectionEntry {
  final int id;
  final String? name;

  const ForeverCollectionEntry({required this.id, this.name});

  factory ForeverCollectionEntry.fromJson(Map<String, dynamic> j) =>
      ForeverCollectionEntry(
        id:
            (j['id'] as num?)?.toInt() ??
            (j['mount']?['id'] as num?)?.toInt() ??
            (j['species']?['id'] as num?)?.toInt() ??
            0,
        name:
            j['name'] as String? ??
            j['mount']?['name'] as String? ??
            j['species']?['name'] as String?,
      );

  @override
  String toString() => 'ForeverCollectionEntry{id: $id, name: $name}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCollectionEntry &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

// ---------------------------------------------------------------------------
// ForeverCharacterCombatStatisticsResponse
// ---------------------------------------------------------------------------

/// Response for `getForeverCharacterCombatStatistics`
/// (`GET /profile/wow/character/{slug}/statistics`).
///
/// Contains character sheet attributes and combat stats (health, power,
/// primary attributes, crit/hit/haste, spell power, attack power, armor,
/// dodge/parry/block). All fields are nullable for EU propagation resilience.
@immutable
class ForeverCharacterCombatStatisticsResponse {
  final String? characterSlug;
  final int? health;
  final int? power;
  final int? powerTypeId;
  final String? powerTypeName;

  final ForeverStatValue? strength;
  final ForeverStatValue? agility;
  final ForeverStatValue? intellect;
  final ForeverStatValue? stamina;
  final ForeverStatValue? spirit;

  final ForeverRatingStat? meleeCrit;
  final ForeverRatingStat? meleeHaste;
  final ForeverRatingStat? meleeHit;
  final ForeverRatingStat? rangedCrit;
  final ForeverRatingStat? rangedHaste;
  final ForeverRatingStat? rangedHit;
  final ForeverRatingStat? spellCrit;
  final ForeverRatingStat? spellHaste;
  final ForeverRatingStat? spellHit;

  final int? spellPower;
  final int? spellPenetration;
  final int? attackPower;
  final int? rangedAttackPower;

  final double? mainHandDamageMin;
  final double? mainHandDamageMax;
  final double? mainHandSpeed;
  final double? mainHandDps;
  final double? offHandDamageMin;
  final double? offHandDamageMax;
  final double? offHandSpeed;
  final double? offHandDps;

  final double? manaRegen;
  final double? manaRegenCombat;

  final ForeverStatValue? armor;
  final ForeverStatValue? defense;
  final ForeverRatingStat? dodge;
  final ForeverRatingStat? parry;
  final ForeverRatingStat? block;
  final int? blockValue;

  final ForeverRatingStat? mastery;
  final double? versatility;
  final double? versatilityDamageDoneBonus;
  final double? versatilityHealingDoneBonus;
  final double? versatilityDamageTakenBonus;

  const ForeverCharacterCombatStatisticsResponse({
    this.characterSlug,
    this.health,
    this.power,
    this.powerTypeId,
    this.powerTypeName,
    this.strength,
    this.agility,
    this.intellect,
    this.stamina,
    this.spirit,
    this.meleeCrit,
    this.meleeHaste,
    this.meleeHit,
    this.rangedCrit,
    this.rangedHaste,
    this.rangedHit,
    this.spellCrit,
    this.spellHaste,
    this.spellHit,
    this.spellPower,
    this.spellPenetration,
    this.attackPower,
    this.rangedAttackPower,
    this.mainHandDamageMin,
    this.mainHandDamageMax,
    this.mainHandSpeed,
    this.mainHandDps,
    this.offHandDamageMin,
    this.offHandDamageMax,
    this.offHandSpeed,
    this.offHandDps,
    this.manaRegen,
    this.manaRegenCombat,
    this.armor,
    this.defense,
    this.dodge,
    this.parry,
    this.block,
    this.blockValue,
    this.mastery,
    this.versatility,
    this.versatilityDamageDoneBonus,
    this.versatilityHealingDoneBonus,
    this.versatilityDamageTakenBonus,
  });

  factory ForeverCharacterCombatStatisticsResponse.fromRawJson(String str) =>
      ForeverCharacterCombatStatisticsResponse.fromJson(json.decode(str));

  factory ForeverCharacterCombatStatisticsResponse.fromJson(
    Map<String, dynamic> j,
  ) => ForeverCharacterCombatStatisticsResponse(
    characterSlug: j['character']?['slug'] as String?,
    health: (j['health'] as num?)?.toInt(),
    power: (j['power'] as num?)?.toInt(),
    powerTypeId: (j['power_type']?['id'] as num?)?.toInt(),
    powerTypeName: j['power_type']?['name'] as String?,
    strength: ForeverStatValue.tryParse(j['strength']),
    agility: ForeverStatValue.tryParse(j['agility']),
    intellect: ForeverStatValue.tryParse(j['intellect']),
    stamina: ForeverStatValue.tryParse(j['stamina']),
    spirit: ForeverStatValue.tryParse(j['spirit']),
    meleeCrit: ForeverRatingStat.tryParse(j['melee_crit']),
    meleeHaste: ForeverRatingStat.tryParse(j['melee_haste']),
    meleeHit: ForeverRatingStat.tryParse(j['melee_hit']),
    rangedCrit: ForeverRatingStat.tryParse(j['ranged_crit']),
    rangedHaste: ForeverRatingStat.tryParse(j['ranged_haste']),
    rangedHit: ForeverRatingStat.tryParse(j['ranged_hit']),
    spellCrit: ForeverRatingStat.tryParse(j['spell_crit']),
    spellHaste: ForeverRatingStat.tryParse(j['spell_haste']),
    spellHit: ForeverRatingStat.tryParse(j['spell_hit']),
    spellPower: (j['spell_power'] as num?)?.toInt(),
    spellPenetration: (j['spell_penetration'] as num?)?.toInt(),
    attackPower: (j['attack_power'] as num?)?.toInt(),
    rangedAttackPower: (j['ranged_attack_power'] as num?)?.toInt(),
    mainHandDamageMin: (j['main_hand_damage_min'] as num?)?.toDouble(),
    mainHandDamageMax: (j['main_hand_damage_max'] as num?)?.toDouble(),
    mainHandSpeed: (j['main_hand_speed'] as num?)?.toDouble(),
    mainHandDps: (j['main_hand_dps'] as num?)?.toDouble(),
    offHandDamageMin: (j['off_hand_damage_min'] as num?)?.toDouble(),
    offHandDamageMax: (j['off_hand_damage_max'] as num?)?.toDouble(),
    offHandSpeed: (j['off_hand_speed'] as num?)?.toDouble(),
    offHandDps: (j['off_hand_dps'] as num?)?.toDouble(),
    manaRegen: (j['mana_regen'] as num?)?.toDouble(),
    manaRegenCombat: (j['mana_regen_combat'] as num?)?.toDouble(),
    armor: ForeverStatValue.tryParse(j['armor']),
    defense: ForeverStatValue.tryParse(j['defense']),
    dodge: ForeverRatingStat.tryParse(j['dodge']),
    parry: ForeverRatingStat.tryParse(j['parry']),
    block: ForeverRatingStat.tryParse(j['block']),
    blockValue: (j['block_value'] as num?)?.toInt(),
    mastery: ForeverRatingStat.tryParse(j['mastery']),
    versatility: (j['versatility'] as num?)?.toDouble(),
    versatilityDamageDoneBonus: (j['versatility_damage_done_bonus'] as num?)
        ?.toDouble(),
    versatilityHealingDoneBonus: (j['versatility_healing_done_bonus'] as num?)
        ?.toDouble(),
    versatilityDamageTakenBonus: (j['versatility_damage_taken_bonus'] as num?)
        ?.toDouble(),
  );

  @override
  String toString() =>
      'ForeverCharacterCombatStatisticsResponse{health: $health, power: $power, powerType: $powerTypeName}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverCharacterCombatStatisticsResponse &&
          runtimeType == other.runtimeType &&
          characterSlug == other.characterSlug &&
          health == other.health &&
          power == other.power;

  @override
  int get hashCode => Object.hash(characterSlug, health, power);
}

/// Base and effective value for a primary or defensive character attribute.
@immutable
class ForeverStatValue {
  final int? base;
  final int? effective;

  const ForeverStatValue({this.base, this.effective});

  /// Parses either a `{ "base": ..., "effective": ... }` object or a plain
  /// number into a [ForeverStatValue]. Returns `null` when [raw] is `null`.
  static ForeverStatValue? tryParse(Object? raw) {
    if (raw is Map<String, dynamic>) {
      return ForeverStatValue(
        base: (raw['base'] as num?)?.toInt(),
        effective: (raw['effective'] as num?)?.toInt(),
      );
    }
    if (raw is num) {
      final int v = raw.toInt();
      return ForeverStatValue(base: v, effective: v);
    }
    return null;
  }

  @override
  String toString() => 'ForeverStatValue{base: $base, effective: $effective}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverStatValue &&
          runtimeType == other.runtimeType &&
          base == other.base &&
          effective == other.effective;

  @override
  int get hashCode => Object.hash(base, effective);
}

/// Rating, rating bonus, and percentage value for a combat statistic
/// (e.g. crit, haste, hit, dodge, parry, block).
@immutable
class ForeverRatingStat {
  final int? rating;
  final double? ratingBonus;
  final double? value;

  const ForeverRatingStat({this.rating, this.ratingBonus, this.value});

  /// Parses either a `{ "rating": ..., "rating_bonus": ..., "value": ... }`
  /// object or a plain number into a [ForeverRatingStat].
  static ForeverRatingStat? tryParse(Object? raw) {
    if (raw is Map<String, dynamic>) {
      return ForeverRatingStat(
        rating: (raw['rating'] as num?)?.toInt(),
        ratingBonus: (raw['rating_bonus'] as num?)?.toDouble(),
        value: (raw['value'] as num?)?.toDouble(),
      );
    }
    if (raw is num) {
      return ForeverRatingStat(value: raw.toDouble());
    }
    return null;
  }

  @override
  String toString() => 'ForeverRatingStat{rating: $rating, value: $value}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForeverRatingStat &&
          runtimeType == other.runtimeType &&
          rating == other.rating &&
          ratingBonus == other.ratingBonus &&
          value == other.value;

  @override
  int get hashCode => Object.hash(rating, ratingBonus, value);
}
