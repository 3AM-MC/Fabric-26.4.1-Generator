<#-- @formatter:off -->
<#include "../mcitems.ftl">

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

public class ${JavaModName}VillagerProfessions {

	private static final Map<String, ProfessionPoiType> POI_TYPES = new HashMap<>();

	<#list villagerprofessions as villagerprofession>
		public static VillagerProfession ${villagerprofession.getModElement().getRegistryNameUpper()};
	</#list>

	public static void load() {
		<#list villagerprofessions as villagerprofession>
			${villagerprofession.getModElement().getRegistryNameUpper()} =
				registerProfession(
					"${villagerprofession.getModElement().getRegistryName()}",
					() -> ${mappedBlockToBlock(villagerprofession.pointOfInterest)},
					() -> BuiltInRegistries.SOUND_EVENT.getValue(Identifier.parse("${villagerprofession.actionSound}"))
				);
		</#list>

		for (Map.Entry<String, ProfessionPoiType> entry : POI_TYPES.entrySet()) {
			Block block = entry.getValue().block.get();
			String name = entry.getKey();

			Optional<Holder<PoiType>> existingCheck = PoiTypes.forState(block.defaultBlockState());
			if (existingCheck.isPresent()) {
				${JavaModName}.LOGGER.error("Skipping villager profession " + name + " that uses POI block " + block + " that is already in use by " + existingCheck);
				continue;
			}

			Holder<PoiType> poiType = PoiTypes.register(ResourceKey.create(Registries.POINT_OF_INTEREST_TYPE, Identifier.fromNamespaceAndPath("${modid}", name)), ImmutableSet.copyOf(block.getStateDefinition().getPossibleStates()), 1, 1);
			entry.getValue().poiType = poiType;
		}
	}

	private static VillagerProfession registerProfession(String name, Supplier<Block> block, Supplier<SoundEvent> soundEvent) {
		POI_TYPES.put(name, new ProfessionPoiType(block, null));

		Predicate<Holder<PoiType>> poiPredicate = poiTypeHolder -> (POI_TYPES.get(name).poiType != null) && (poiTypeHolder.value() == POI_TYPES.get(name).poiType.value());

		return Registry.register(BuiltInRegistries.VILLAGER_PROFESSION, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, name),
		        new VillagerProfession(Component.translatable("entity.villager." + ${JavaModName}.MODID + "." + name),
            	        poiPredicate, poiPredicate, ImmutableSet.of(), ImmutableSet.of(), soundEvent.get(), Int2ObjectMap.ofEntries(
            			Int2ObjectMap.entry(1, tradeSetResourceKey(name, 1)),
            			Int2ObjectMap.entry(2, tradeSetResourceKey(name, 2)),
            			Int2ObjectMap.entry(3, tradeSetResourceKey(name, 3)),
            			Int2ObjectMap.entry(4, tradeSetResourceKey(name, 4)),
            			Int2ObjectMap.entry(5, tradeSetResourceKey(name, 5))
                )));
	}

	private static ResourceKey<TradeSet> tradeSetResourceKey(String name, int level) {
		return ResourceKey.create(Registries.TRADE_SET, Identifier.fromNamespaceAndPath("${modid}", name + "/level_" + level));
	}

	private static class ProfessionPoiType {

		final Supplier<Block> block;
		Holder<PoiType> poiType;

		ProfessionPoiType(Supplier<Block> block, Holder<PoiType> poiType) {
			this.block = block;
			this.poiType = poiType;
		}
	}
}
<#-- @formatter:on -->
