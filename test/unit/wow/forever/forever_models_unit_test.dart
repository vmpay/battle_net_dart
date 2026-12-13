import 'package:battle_net/battle_net.dart';
import 'package:test/test.dart';

/// Builds two equal instances and verifies value semantics.
void checkValue<T extends Object>(T Function() make) {
  final T a = make();
  final T b = make();
  expect(identical(a, b), isFalse);
  expect(a, equals(b));
  expect(a.hashCode, b.hashCode);
  expect(a.toString(), isNotEmpty);
  expect(a == Object(), isFalse);
  expect(a == a, isTrue);
}

void main() {
  group('Forever character models', () {
    test('ForeverCharacterProfileResponse', () {
      const String raw =
          '{"slug":"ada-brightwood","name":"Ada","surname":"Brightwood","level":60,'
          '"achievement_points":10,"gender":{"type":"MALE"},"race":{"id":1},'
          '"character_class":{"id":8}}';
      checkValue(() => ForeverCharacterProfileResponse.fromRawJson(raw));
      final ForeverCharacterProfileResponse p =
          ForeverCharacterProfileResponse.fromRawJson(raw);
      expect(p.gender, 0);
      expect(p.achievementPoints, 10);
      final ForeverCharacterProfileResponse empty =
          ForeverCharacterProfileResponse.fromRawJson('{}');
      expect(empty.slug, '');
      expect(empty.gender, isNull);
    });

    test('ForeverCharacterEquipmentResponse and ForeverEquippedItem', () {
      const String raw =
          '{"character":{"slug":"a-b"},"equipped_items":[{"item":{"id":1},'
          '"slot":{"type":"HEAD"},"name":"Helm","level":{"value":5}}]}';
      checkValue(() => ForeverCharacterEquipmentResponse.fromRawJson(raw));
      final ForeverCharacterEquipmentResponse r =
          ForeverCharacterEquipmentResponse.fromRawJson(raw);
      checkValue(
        () => ForeverEquippedItem.fromJson(const <String, dynamic>{
          'item': <String, dynamic>{'id': 1},
          'slot': <String, dynamic>{'type': 'HEAD'},
        }),
      );
      expect(r.equippedItems!.first.itemLevel, 5);
      expect(
        ForeverCharacterEquipmentResponse.fromRawJson('{}').equippedItems,
        isNull,
      );
    });

    test('ForeverCharacterMediaResponse and ForeverMediaAsset', () {
      const String raw =
          '{"character":{"slug":"a-b"},"assets":[{"key":"avatar","value":"u","file_data_id":1}]}';
      checkValue(() => ForeverCharacterMediaResponse.fromRawJson(raw));
      checkValue(
        () => ForeverMediaAsset.fromJson(const <String, dynamic>{
          'key': 'k',
          'value': 'v',
        }),
      );
      expect(ForeverCharacterMediaResponse.fromRawJson('{}').assets, isNull);
    });

    test('Achievements and statistics', () {
      checkValue(
        () => ForeverCharacterAchievementsResponse.fromRawJson(
          '{"total_points":5,"achievements":[{"id":1,"completed_timestamp":2}]}',
        ),
      );
      checkValue(
        () =>
            ForeverAchievementEntry.fromJson(const <String, dynamic>{'id': 1}),
      );
      checkValue(
        () => ForeverCharacterStatisticsResponse.fromRawJson(
          '{"total_quantity":1,"statistics":[{"id":1,"name":"n","quantity":3}]}',
        ),
      );
      checkValue(
        () => ForeverStatistic.fromJson(const <String, dynamic>{'id': 1}),
      );
      checkValue(
        () => ForeverStatisticCategory.fromJson(const <String, dynamic>{
          'id': 14807,
          'name': 'Dungeons & Raids',
        }),
      );
    });

    test(
      'ForeverCharacterStatisticsResponse nested categories, sub_categories, and helpers',
      () {
        const String raw =
            '{"character":{"name":"Trundle","id":14072460,"surname":"Blast","slug":"trundle-blast"},'
            '"categories":['
            '{"id":14807,"name":"Dungeons & Raids",'
            '"sub_categories":[{"id":14821,"name":"Boss Kills","statistics":['
            '{"id":1095,"name":"Emperor Dagran Thaurissan kills (Blackrock Depths)","last_updated_timestamp":1797161216000,"quantity":4.0},'
            '{"id":1098,"name":"Onyxia kills (Onyxia\'s Lair)","last_updated_timestamp":1796931446000,"quantity":1.0}'
            ']}],'
            '"statistics":[{"id":932,"name":"Total 5-player dungeons entered","last_updated_timestamp":1797165057000,"quantity":105.0}]},'
            '{"id":134,"name":"Travel","statistics":['
            '{"id":1339,"name":"Mage portal taken most","last_updated_timestamp":1797167073000,"description":"Portal to Orgrimmar","quantity":113.0}'
            ']},'
            '{"id":122,"name":"Deaths",'
            '"sub_categories":[{"id":126,"name":"World","statistics":['
            '{"id":114,"name":"Deaths from falling","last_updated_timestamp":1795110271000,"quantity":1.0}'
            ']}],'
            '"statistics":[{"id":60,"name":"Total deaths","last_updated_timestamp":1797163421000,"quantity":191.0}]}'
            ']}';

        checkValue(() => ForeverCharacterStatisticsResponse.fromRawJson(raw));

        final ForeverCharacterStatisticsResponse res =
            ForeverCharacterStatisticsResponse.fromRawJson(raw);

        expect(res.characterSlug, 'trundle-blast');
        expect(res.characterId, 14072460);
        expect(res.totalQuantity, isNull);
        expect(res.categories.length, 3);
        // Flattened statistics across all categories and nested sub_categories
        expect(res.statistics.length, 6);
        expect(res.statistics.map((ForeverStatistic s) => s.id).toList(), <int>[
          932,
          1095,
          1098,
          1339,
          60,
          114,
        ]);

        // findCategoryById (top-level and nested)
        final ForeverStatisticCategory? dungeons = res.findCategoryById(14807);
        expect(dungeons, isNotNull);
        expect(dungeons!.name, 'Dungeons & Raids');
        expect(dungeons.statistics.length, 1);
        expect(dungeons.subCategories.length, 1);
        expect(dungeons.allStatistics.length, 3);
        expect(dungeons.findCategoryById(14807), same(dungeons));

        final ForeverStatisticCategory? bossKills = res.findCategoryById(14821);
        expect(bossKills, isNotNull);
        expect(bossKills!.name, 'Boss Kills');
        expect(bossKills.statistics.length, 2);
        expect(dungeons.findCategoryById(14821), equals(bossKills));
        expect(dungeons.findCategoryById(999999), isNull);

        final ForeverStatisticCategory? deaths = res.findCategoryById(122);
        expect(deaths, isNotNull);
        expect(deaths!.name, 'Deaths');
        expect(deaths.allStatistics.length, 2);

        final ForeverStatisticCategory? worldDeaths = res.findCategoryById(126);
        expect(worldDeaths, isNotNull);
        expect(worldDeaths!.name, 'World');
        expect(res.findCategoryById(999999), isNull);

        // findStatisticById and fields (description, float quantity, timestamps)
        final ForeverStatistic? totalDeaths = res.findStatisticById(60);
        expect(totalDeaths, isNotNull);
        expect(totalDeaths!.name, 'Total deaths');
        expect(totalDeaths.quantity, '191.0');
        expect(totalDeaths.quantityValue, 191.0);
        expect(totalDeaths.quantityInt, 191);
        expect(totalDeaths.description, isNull);
        expect(totalDeaths.lastUpdatedTimestamp, 1797163421000);

        final ForeverStatistic? magePortal = res.findStatisticById(1339);
        expect(magePortal, isNotNull);
        expect(magePortal!.description, 'Portal to Orgrimmar');
        expect(magePortal.quantityValue, 113.0);
        expect(magePortal.quantityInt, 113);

        final ForeverStatistic? onyxia = res.findStatisticById(1098);
        expect(onyxia, isNotNull);
        expect(onyxia!.quantityInt, 1);
        expect(res.findStatisticById(999999), isNull);

        // Value semantics for ForeverStatisticCategory
        checkValue(
          () => ForeverStatisticCategory.fromJson(const <String, dynamic>{
            'id': 14807,
            'name': 'Dungeons & Raids',
            'statistics': <Map<String, dynamic>>[
              <String, dynamic>{
                'id': 932,
                'name': 'Dungeons',
                'quantity': 105.0,
              },
            ],
            'sub_categories': <Map<String, dynamic>>[
              <String, dynamic>{
                'id': 14821,
                'name': 'Boss Kills',
                'statistics': <Map<String, dynamic>>[
                  <String, dynamic>{'id': 1098, 'quantity': 1.0},
                ],
              },
            ],
          }),
        );
      },
    );

    test('ForeverStatistic quantityValue and quantityInt parsing variants', () {
      final ForeverStatistic fromDouble =
          ForeverStatistic.fromJson(const <String, dynamic>{
            'id': 1,
            'name': 'Deaths',
            'quantity': 191.0,
            'description': 'Humanoid',
            'last_updated_timestamp': 1700000000000,
          });
      expect(fromDouble.quantity, '191.0');
      expect(fromDouble.quantityValue, 191.0);
      expect(fromDouble.quantityInt, 191);
      expect(fromDouble.description, 'Humanoid');

      final ForeverStatistic fromInt = ForeverStatistic.fromJson(
        const <String, dynamic>{'id': 2, 'quantity': 14},
      );
      expect(fromInt.quantity, '14');
      expect(fromInt.quantityValue, 14.0);
      expect(fromInt.quantityInt, 14);

      final ForeverStatistic fromNumericString = ForeverStatistic.fromJson(
        const <String, dynamic>{'id': 3, 'quantity': '42.6'},
      );
      expect(fromNumericString.quantity, '42.6');
      expect(fromNumericString.quantityValue, 42.6);
      expect(fromNumericString.quantityInt, 43);

      final ForeverStatistic fromNonNumericString = ForeverStatistic.fromJson(
        const <String, dynamic>{'id': 4, 'quantity': 'N/A'},
      );
      expect(fromNonNumericString.quantity, 'N/A');
      expect(fromNonNumericString.quantityValue, isNull);
      expect(fromNonNumericString.quantityInt, isNull);

      final ForeverStatistic fromNull = ForeverStatistic.fromJson(
        const <String, dynamic>{'id': 5},
      );
      expect(fromNull.quantity, isNull);
      expect(fromNull.quantityValue, isNull);
      expect(fromNull.quantityInt, isNull);
      expect(fromNull.description, isNull);

      expect(fromDouble, isNot(equals(fromInt)));
    });

    test(
      'ForeverCharacterStatisticsResponse legacy flat fallback and empty payload',
      () {
        const String legacyRaw =
            '{"total_quantity":2,"statistics":['
            '{"id":10,"name":"Legacy Stat","quantity":7,"last_updated_timestamp":1700000000}'
            ']}';
        final ForeverCharacterStatisticsResponse legacy =
            ForeverCharacterStatisticsResponse.fromRawJson(legacyRaw);
        expect(legacy.totalQuantity, 2);
        expect(legacy.categories, isEmpty);
        expect(legacy.characterSlug, isNull);
        expect(legacy.characterId, isNull);
        expect(legacy.statistics.length, 1);
        expect(legacy.statistics.first.id, 10);
        expect(legacy.statistics.first.quantityValue, 7.0);
        expect(legacy.statistics.first.quantityInt, 7);
        expect(legacy.findStatisticById(10)?.name, 'Legacy Stat');
        expect(legacy.findCategoryById(10), isNull);

        final ForeverCharacterStatisticsResponse empty =
            ForeverCharacterStatisticsResponse.fromRawJson('{}');
        expect(empty.totalQuantity, isNull);
        expect(empty.characterSlug, isNull);
        expect(empty.characterId, isNull);
        expect(empty.categories, isEmpty);
        expect(empty.statistics, isEmpty);
        expect(empty.findCategoryById(1), isNull);
        expect(empty.findStatisticById(1), isNull);
        expect(empty, isNot(equals(legacy)));

        // Direct const constructor with defaults
        const ForeverCharacterStatisticsResponse defaultConstructed =
            ForeverCharacterStatisticsResponse();
        expect(defaultConstructed, equals(empty));
        expect(defaultConstructed.hashCode, equals(empty.hashCode));
        expect(defaultConstructed.toString(), isNotEmpty);
      },
    );

    test('Encounters', () {
      const String raw =
          '{"expansions":[{"expansion":{"id":1,"name":"Classic"},"instances":'
          '[{"instance":{"id":2,"name":"WC"},"modes":[{"progress":{"encounters":'
          '[{"encounter":{"id":3,"name":"Boss"},"completed_count":1,"last_kill_timestamp":9}]}}]}]}]}';
      checkValue(() => ForeverCharacterEncountersResponse.fromRawJson(raw));
      checkValue(
        () => ForeverEncounterMode.fromJson(const <String, dynamic>{
          'expansion': <String, dynamic>{'id': 1},
        }),
      );
      checkValue(
        () => ForeverDungeonEncounter.fromJson(const <String, dynamic>{
          'instance': <String, dynamic>{'id': 1},
        }),
      );
      checkValue(
        () => ForeverEncounterEntry.fromJson(const <String, dynamic>{
          'encounter': <String, dynamic>{'id': 1},
        }),
      );
    });

    test('PvP, quests, reputations', () {
      checkValue(
        () => ForeverCharacterPvpSummaryResponse.fromRawJson(
          '{"honor_level":1,"honorable_kills":2}',
        ),
      );
      checkValue(
        () => ForeverCharacterQuestsResponse.fromRawJson(
          '{"quests":[{"id":1,"title":"t"}]}',
        ),
      );
      checkValue(
        () => ForeverQuestEntry.fromJson(const <String, dynamic>{'id': 1}),
      );
      checkValue(
        () => ForeverCharacterReputationsResponse.fromRawJson(
          '{"reputations":[{"faction":{"id":1,"name":"f"},"standing":{"value":2}}]}',
        ),
      );
      checkValue(
        () => ForeverReputationEntry.fromJson(const <String, dynamic>{}),
      );
    });

    test('Professions', () {
      checkValue(
        () => ForeverCharacterProfessionsResponse.fromRawJson(
          '{"primaries":[{"profession":{"id":1,"name":"p"},"tiers":'
          '[{"skill_points":1,"max_skill_points":2}]}],"secondaries":[]}',
        ),
      );
      final ForeverProfessionEntry noTier = ForeverProfessionEntry.fromJson(
        const <String, dynamic>{},
      );
      expect(noTier.skillPoints, 0);
      checkValue(
        () => ForeverProfessionEntry.fromJson(const <String, dynamic>{}),
      );
    });

    test('Specializations, titles, collections', () {
      checkValue(
        () => ForeverCharacterSpecializationsResponse.fromRawJson(
          '{"active_specialization":{"id":1,"name":"s"},"specializations":'
          '[{"specialization":{"id":1,"name":"s"}}]}',
        ),
      );
      checkValue(() => ForeverSpecEntry.fromJson(const <String, dynamic>{}));
      checkValue(
        () => ForeverCharacterTitlesResponse.fromRawJson(
          '{"active_title":{"id":1},"titles":[{"id":1,"name":"n"}]}',
        ),
      );
      checkValue(
        () => ForeverTitleEntry.fromJson(const <String, dynamic>{'id': 1}),
      );
      checkValue(
        () => ForeverCharacterCollectionsResponse.fromRawJson(
          '{"mounts":[{"mount":{"id":1,"name":"m"}}],"pets":[{"species":{"id":2,"name":"p"}}]}',
        ),
      );
      checkValue(
        () => ForeverCollectionEntry.fromJson(const <String, dynamic>{
          'id': 1,
          'name': 'x',
        }),
      );
      expect(
        ForeverCharacterCollectionsResponse.fromRawJson('{}').pets,
        isNull,
      );
    });

    test('Expanded ForeverCharacterProfileResponse & ForeverCharacterGuild', () {
      const String raw =
          '{"id":999,"slug":"ada-brightwood","name":"Ada","surname":"Brightwood",'
          '"level":60,"experience":0,"achievement_points":1200,'
          '"gender":{"type":"FEMALE"},"race":{"id":1,"name":"Human"},'
          '"character_class":{"id":8,"name":"Mage"},'
          '"faction":{"type":"ALLIANCE","name":"Alliance"},'
          '"guild":{"id":42,"name":"Order of Elune","faction":{"type":"ALLIANCE","name":"Alliance"}},'
          '"last_login_timestamp":1700000000000,'
          '"ruleset":{"id":1,"name":"Normal","slug":"normal"},'
          '"average_item_level":68,"equipped_item_level":66,'
          '"active_title":{"id":1,"name":"Private","display_string":"Private {name}"},'
          '"active_spec":{"id":64,"name":"Frost"}}';
      checkValue(() => ForeverCharacterProfileResponse.fromRawJson(raw));
      final ForeverCharacterProfileResponse p =
          ForeverCharacterProfileResponse.fromRawJson(raw);
      expect(p.id, 999);
      expect(p.experience, 0);
      expect(p.raceName, 'Human');
      expect(p.className, 'Mage');
      expect(p.factionType, 'ALLIANCE');
      expect(p.factionName, 'Alliance');
      expect(p.guild?.id, 42);
      expect(p.guild?.name, 'Order of Elune');
      expect(p.guild?.factionType, 'ALLIANCE');
      expect(p.guild?.factionName, 'Alliance');
      expect(p.lastLoginTimestamp, 1700000000000);
      expect(p.rulesetId, 1);
      expect(p.rulesetName, 'Normal');
      expect(p.rulesetSlug, 'normal');
      expect(p.averageItemLevel, 68);
      expect(p.equippedItemLevel, 66);
      expect(p.activeTitleId, 1);
      expect(p.activeTitleName, 'Private');
      expect(p.activeTitleDisplayString, 'Private {name}');
      expect(p.activeSpecId, 64);
      expect(p.activeSpecName, 'Frost');
      checkValue(
        () => ForeverCharacterGuild.fromJson(const <String, dynamic>{
          'id': 42,
          'name': 'Order of Elune',
        }),
      );
    });

    test(
      'Expanded ForeverEquippedItem (quality, enchantments, set, sockets, stats)',
      () {
        const String raw =
            '{"character":{"slug":"ada-brightwood"},"equipped_items":['
            '{"item":{"id":16795},"slot":{"type":"HEAD","name":"Head"},'
            '"name":"Arcanist Crown","item_level":66,'
            '"quality":{"type":"EPIC","name":"Epic"},'
            '"enchantments":[{"enchantment_id":2544,"display_string":"Enchanted: +8 Spell Power",'
            '"enchantment_slot":{"id":0,"type":"PERMANENT"},'
            '"source_item":{"id":18330,"name":"Arcanum of Focus"}}],'
            '"set":{"item_set":{"id":201,"name":"Arcanist Regalia"},'
            '"display_string":"Arcanist Regalia (3/8)",'
            '"items":[{"item":{"id":16795},"is_equipped":true},'
            '{"item":{"id":16796},"is_equipped":true},'
            '{"item":{"id":16797},"is_equipped":false}],'
            '"effects":[{"display_string":"(3) Set: +18 Spell Power","required_count":3,"is_active":true}]},'
            '"sockets":[{"socket_type":{"type":"PRISMATIC","name":"Prismatic Socket"},'
            '"item":{"id":100,"name":"Ruby"},"display_string":"+10 Intellect"}],'
            '"stats":[{"type":{"type":"INTELLECT","name":"Intellect"},"value":27,'
            '"display":{"display_string":"+27 Intellect"},"is_negated":false,"is_equip_bonus":false}]}]}';
        final ForeverCharacterEquipmentResponse eq =
            ForeverCharacterEquipmentResponse.fromRawJson(raw);
        final ForeverEquippedItem item = eq.equippedItems!.first;
        expect(item.slotName, 'Head');
        expect(item.itemLevel, 66);
        expect(item.qualityType, 'EPIC');
        expect(item.qualityName, 'Epic');
        expect(item.enchantments?.first.enchantmentId, 2544);
        expect(
          item.enchantments?.first.displayString,
          'Enchanted: +8 Spell Power',
        );
        expect(item.enchantments?.first.slotId, 0);
        expect(item.enchantments?.first.slotType, 'PERMANENT');
        expect(item.enchantments?.first.sourceItemId, 18330);
        expect(item.enchantments?.first.sourceItemName, 'Arcanum of Focus');
        expect(item.itemSet?.id, 201);
        expect(item.itemSet?.name, 'Arcanist Regalia');
        expect(item.itemSet?.displayString, 'Arcanist Regalia (3/8)');
        expect(item.itemSet?.equippedCount, 2);
        expect(item.itemSet?.totalCount, 3);
        expect(item.itemSet?.effects?.first.requiredCount, 3);
        expect(item.itemSet?.effects?.first.isActive, isTrue);
        expect(item.sockets?.first.socketType, 'PRISMATIC');
        expect(item.sockets?.first.socketTypeName, 'Prismatic Socket');
        expect(item.sockets?.first.itemId, 100);
        expect(item.sockets?.first.itemName, 'Ruby');
        expect(item.sockets?.first.displayString, '+10 Intellect');
        expect(item.stats?.first.type, 'INTELLECT');
        expect(item.stats?.first.name, 'Intellect');
        expect(item.stats?.first.value, 27);
        expect(item.stats?.first.displayString, '+27 Intellect');
        expect(item.stats?.first.isNegated, isFalse);
        expect(item.stats?.first.isEquipBonus, isFalse);

        checkValue(
          () => ForeverItemEnchantment.fromJson(const <String, dynamic>{
            'enchantment_id': 1,
          }),
        );
        checkValue(
          () => ForeverItemSet.fromJson(const <String, dynamic>{
            'item_set': <String, dynamic>{'id': 1},
          }),
        );
        checkValue(
          () => ForeverItemSetEffect.fromJson(const <String, dynamic>{
            'required_count': 2,
            'display_string': 'd',
          }),
        );
        checkValue(
          () => ForeverItemSocket.fromJson(const <String, dynamic>{
            'socket_type': <String, dynamic>{'type': 'RED'},
            'item': <String, dynamic>{'id': 1},
          }),
        );
        checkValue(
          () => ForeverItemStat.fromJson(const <String, dynamic>{
            'type': <String, dynamic>{'type': 'STR'},
            'value': 10,
          }),
        );
      },
    );

    test(
      'Expanded ForeverCharacterPvpSummaryResponse & ForeverCharacterPvpBracketResponse',
      () {
        const String raw =
            '{"honor_level":10,"honorable_kills":2500,"dishonorable_kills":2,'
            '"pvp_rank":11,"weekly_honor":45000,"standing":12,'
            '"pvp_map_statistics":['
            '{"world_map":{"id":489,"name":"Warsong Gulch"},'
            '"match_statistics":{"played":50,"won":32,"lost":18}},'
            '{"world_map":{"id":529,"name":"Arathi Basin"},'
            '"matches_played":20,"matches_won":12,"matches_lost":8}],'
            '"brackets":[{"href":"https://eu.api.blizzard.com/profile/wow/character/ada-brightwood/pvp-bracket/2v2?namespace=profile-forever-eu"}]}';
        checkValue(() => ForeverCharacterPvpSummaryResponse.fromRawJson(raw));
        final ForeverCharacterPvpSummaryResponse pvp =
            ForeverCharacterPvpSummaryResponse.fromRawJson(raw);
        expect(pvp.dishonorableKills, 2);
        expect(pvp.pvpRank, 11);
        expect(pvp.weeklyHonor, 45000);
        expect(pvp.standing, 12);
        expect(pvp.pvpMapStatistics?.length, 2);
        expect(pvp.pvpMapStatistics?.first.worldMapId, 489);
        expect(pvp.pvpMapStatistics?.first.worldMapName, 'Warsong Gulch');
        expect(pvp.pvpMapStatistics?.first.matchesPlayed, 50);
        expect(pvp.pvpMapStatistics?.first.matchesWon, 32);
        expect(pvp.pvpMapStatistics?.first.matchesLost, 18);
        expect(pvp.pvpMapStatistics?.last.matchesPlayed, 20);
        expect(pvp.pvpMapStatistics?.last.matchesWon, 12);
        expect(pvp.pvpMapStatistics?.last.matchesLost, 8);
        expect(pvp.brackets?.first.bracketId, '2v2');

        checkValue(
          () => ForeverPvpMapStatistic.fromJson(const <String, dynamic>{
            'world_map': <String, dynamic>{'id': 489, 'name': 'WSG'},
            'played': 10,
            'won': 6,
            'lost': 4,
          }),
        );
        checkValue(
          () => ForeverPvpBracketRef.fromJson(const <String, dynamic>{
            'href':
                'https://eu.api.blizzard.com/profile/wow/character/a-b/pvp-bracket/3v3',
          }),
        );

        const String bracketRaw =
            '{"character":{"slug":"ada-brightwood"},'
            '"bracket":{"id":1,"type":"ARENA_2v2"},"rating":1900,'
            '"season_match_statistics":{"played":30,"won":20,"lost":10}}';
        checkValue(
          () => ForeverCharacterPvpBracketResponse.fromRawJson(bracketRaw),
        );
        checkValue(
          () => ForeverPvpMatchStatistics.fromJson(const <String, dynamic>{
            'played': 10,
            'won': 6,
            'lost': 4,
          }),
        );
        final ForeverCharacterPvpBracketResponse emptyBracket =
            ForeverCharacterPvpBracketResponse.fromRawJson('{}');
        expect(emptyBracket.rating, isNull);
        expect(emptyBracket.seasonMatchStatistics, isNull);
      },
    );

    test('Expanded ForeverReputationEntry & ForeverReputationStanding', () {
      const String raw =
          '{"reputations":[{"faction":{"id":72,"name":"Stormwind"},'
          '"standing":{"raw":21500,"value":500,"max":21000,"tier":6,"name":"Revered"}}]}';
      final ForeverCharacterReputationsResponse reps =
          ForeverCharacterReputationsResponse.fromRawJson(raw);
      final ForeverReputationEntry entry = reps.reputations.first;
      expect(entry.standing, 500);
      expect(entry.standingRaw, 21500);
      expect(entry.standingMax, 21000);
      expect(entry.standingTier, 6);
      expect(entry.standingName, 'Revered');
      expect(entry.standingDetails?.value, 500);
      checkValue(
        () => ForeverReputationStanding.fromJson(const <String, dynamic>{
          'raw': 21500,
          'value': 500,
          'max': 21000,
          'tier': 6,
          'name': 'Revered',
        }),
      );
    });

    test('Expanded ForeverProfessionEntry, tiers, and knownRecipes', () {
      const String raw =
          '{"primaries":[{"profession":{"id":171,"name":"Alchemy"},'
          '"tiers":[{"tier":{"id":2485,"name":"Artisan Alchemy"},'
          '"skill_points":300,"max_skill_points":300,'
          '"known_recipes":[{"id":17556,"name":"Major Healing Potion"}]}]}],'
          '"secondaries":[{"profession":{"id":185,"name":"Cooking"},'
          '"skill_points":225,"max_skill_points":300}]}';
      final ForeverCharacterProfessionsResponse profs =
          ForeverCharacterProfessionsResponse.fromRawJson(raw);
      final ForeverProfessionEntry alch = profs.primaries.first;
      expect(alch.tierId, 2485);
      expect(alch.tierName, 'Artisan Alchemy');
      expect(alch.knownRecipes?.first.id, 17556);
      expect(alch.knownRecipes?.first.name, 'Major Healing Potion');
      expect(alch.tiers?.length, 1);
      expect(profs.secondaries.first.skillPoints, 225);
      expect(profs.secondaries.first.maxSkillPoints, 300);

      checkValue(
        () => ForeverProfessionTier.fromJson(const <String, dynamic>{
          'tier': <String, dynamic>{'id': 1, 'name': 'Artisan'},
          'skill_points': 300,
          'max_skill_points': 300,
        }),
      );
      checkValue(
        () => ForeverRecipeRef.fromJson(const <String, dynamic>{
          'id': 17556,
          'name': 'Major Healing Potion',
        }),
      );
    });

    test(
      'Expanded ForeverCharacterSpecializationsResponse (groups, spentPoints, talents)',
      () {
        const String raw =
            '{"active_specialization":{"id":64,"name":"Frost"},'
            '"specializations":[{"specialization":{"id":64,"name":"Frost"},"spent_points":31,'
            '"talents":[{"talent":{"id":100,"name":"Ice Barrier"},'
            '"spell_tooltip":{"spell":{"id":11426,"name":"Ice Barrier"},"description":"Shields you."},'
            '"talent_rank":1,"tier_index":6,"column_index":1}]}],'
            '"specialization_groups":[{"is_active":true,"specializations":['
            '{"specialization_name":"Arcane","spent_points":20,"talents":[]},'
            '{"specialization_name":"Frost","spent_points":31,"talents":['
            '{"talent":{"id":100},"spell_tooltip":{"spell":{"id":11426,"name":"Ice Barrier"}},"rank":1}]}]}]}';
        final ForeverCharacterSpecializationsResponse specs =
            ForeverCharacterSpecializationsResponse.fromRawJson(raw);
        expect(specs.specializations.first.spentPoints, 31);
        final ForeverTalentEntry t = specs.specializations.first.talents!.first;
        expect(t.talentId, 100);
        expect(t.talentName, 'Ice Barrier');
        expect(t.spellId, 11426);
        expect(t.description, 'Shields you.');
        expect(t.rank, 1);
        expect(t.tierIndex, 6);
        expect(t.columnIndex, 1);
        expect(specs.specializationGroups?.first.isActive, isTrue);
        expect(
          specs.specializationGroups?.first.specializations.first.specName,
          'Arcane',
        );
        expect(
          specs.specializationGroups?.first.specializations.first.spentPoints,
          20,
        );
        expect(
          specs
              .specializationGroups
              ?.first
              .specializations
              .last
              .talents
              ?.first
              .talentName,
          'Ice Barrier',
        );

        checkValue(
          () => ForeverSpecGroup.fromJson(const <String, dynamic>{
            'is_active': true,
            'specializations': <dynamic>[],
          }),
        );
        checkValue(
          () => ForeverTalentEntry.fromJson(const <String, dynamic>{
            'talent': <String, dynamic>{'id': 100, 'name': 'Ice Barrier'},
            'talent_rank': 1,
          }),
        );
      },
    );

    test(
      'ForeverCharacterCombatStatisticsResponse, ForeverStatValue, ForeverRatingStat',
      () {
        const String raw =
            '{"character":{"slug":"ada-brightwood"},"health":4500,"power":5000,'
            '"power_type":{"id":0,"name":"Mana"},'
            '"strength":{"base":30,"effective":40},'
            '"agility":55,'
            '"intellect":{"base":120,"effective":300},'
            '"stamina":{"base":80,"effective":250},'
            '"spirit":{"base":100,"effective":180},'
            '"melee_crit":{"rating":10,"rating_bonus":1.2,"value":5.5},'
            '"melee_haste":3.0,'
            '"melee_hit":{"rating":0,"value":2.0},'
            '"ranged_crit":{"value":4.5},"ranged_haste":{"value":1.0},"ranged_hit":{"value":1.0},'
            '"spell_crit":{"value":15.2},"spell_haste":{"value":2.0},"spell_hit":{"value":6.0},'
            '"spell_power":380,"spell_penetration":20,'
            '"attack_power":120,"ranged_attack_power":90,'
            '"main_hand_damage_min":40.5,"main_hand_damage_max":85.5,'
            '"main_hand_speed":2.4,"main_hand_dps":26.25,'
            '"off_hand_damage_min":0.0,"off_hand_damage_max":0.0,'
            '"off_hand_speed":0.0,"off_hand_dps":0.0,'
            '"mana_regen":45.0,"mana_regen_combat":15.0,'
            '"armor":{"base":800,"effective":1200},'
            '"defense":{"base":300,"effective":305},'
            '"dodge":{"value":4.2},"parry":{"value":0.0},"block":{"value":0.0},'
            '"block_value":0,"mastery":{"value":0.0},'
            '"versatility":0.0,"versatility_damage_done_bonus":0.0,'
            '"versatility_healing_done_bonus":0.0,"versatility_damage_taken_bonus":0.0}';
        checkValue(
          () => ForeverCharacterCombatStatisticsResponse.fromRawJson(raw),
        );
        final ForeverCharacterCombatStatisticsResponse stats =
            ForeverCharacterCombatStatisticsResponse.fromRawJson(raw);
        expect(stats.strength?.base, 30);
        expect(stats.strength?.effective, 40);
        expect(stats.agility?.effective, 55);
        expect(stats.meleeHaste?.value, 3.0);
        expect(stats.spellPower, 380);
        expect(stats.spellPenetration, 20);
        expect(stats.mainHandDps, 26.25);
        expect(stats.defense?.effective, 305);

        final ForeverCharacterCombatStatisticsResponse empty =
            ForeverCharacterCombatStatisticsResponse.fromRawJson('{}');
        expect(empty.health, isNull);
        expect(empty.strength, isNull);
        expect(empty.meleeCrit, isNull);

        checkValue(
          () => ForeverStatValue.tryParse(const <String, dynamic>{
            'base': 1,
            'effective': 2,
          })!,
        );
        checkValue(
          () => ForeverRatingStat.tryParse(const <String, dynamic>{
            'rating': 1,
            'rating_bonus': 0.5,
            'value': 5.0,
          })!,
        );
      },
    );
  });

  group('Forever account, item and ruleset models', () {
    test('Account models', () {
      checkValue(
        () => ForeverAccountProfileResponse.fromRawJson(
          '{"wow_accounts":[{"id":1,"characters":[{"slug":"a-b","name":"A","level":1,'
          '"playable_class":{"id":1},"playable_race":{"id":2}}]}]}',
        ),
      );
      checkValue(
        () => ForeverWowAccount.fromJson(const <String, dynamic>{'id': 1}),
      );
      checkValue(
        () => ForeverAccountCharacter.fromJson(const <String, dynamic>{
          'slug': 's',
        }),
      );
    });

    test('ForeverItemResponse quality mapping', () {
      checkValue(
        () => ForeverItemResponse.fromRawJson(
          '{"id":1,"name":"n","quality":{"type":"EPIC"},"level":2,"required_level":3,'
          '"item_class":{"id":4},"item_subclass":{"id":5}}',
        ),
      );
      expect(
        ForeverItemResponse.fromRawJson('{"quality":{"type":"EPIC"}}').quality,
        4,
      );
      expect(
        ForeverItemResponse.fromRawJson('{"quality":{"type":"???"}}').quality,
        1,
      );
      expect(ForeverItemResponse.fromRawJson('{}').quality, isNull);
    });

    test('Ruleset models', () {
      checkValue(
        () => ForeverRulesetIndexResponse.fromRawJson(
          '{"rulesets":[{"id":1,"name":"n"}]}',
        ),
      );
      checkValue(
        () => ForeverRulesetRef.fromJson(const <String, dynamic>{'id': 1}),
      );
      checkValue(
        () => ForeverRulesetResponse.fromRawJson(
          '{"id":1,"name":"n","slug":"s","population":{"value":2}}',
        ),
      );
    });

    test('ForeverAuctionPageResponse pagination and ForeverAuctionItem', () {
      const String raw =
          '{"auctions":[{"id":1,"item":{"id":1}},{"id":2,"item":{"id":2}},{"id":3,"item":{"id":3}}]}';
      checkValue(
        () => ForeverAuctionPageResponse.fromRawJson(raw, pageSize: 2),
      );
      final ForeverAuctionPageResponse last =
          ForeverAuctionPageResponse.fromRawJson(raw, page: 2, pageSize: 2);
      expect(last.hasNextPage, isFalse);
      expect(last.auctions.length, 1);
      final ForeverAuctionPageResponse beyond =
          ForeverAuctionPageResponse.fromRawJson(raw, page: 9, pageSize: 2);
      expect(beyond.auctions, isEmpty);
      expect(ForeverAuctionPageResponse.fromRawJson('{}').totalAuctions, 0);
      checkValue(
        () => ForeverAuctionItem.fromJson(const <String, dynamic>{
          'id': 1,
          'item': <String, dynamic>{'id': 2},
          'quantity': 1,
          'unit_price': 2,
          'buyout': 3,
          'bid': 4,
          'time_left': 'LONG',
        }),
      );
    });
  });
}
