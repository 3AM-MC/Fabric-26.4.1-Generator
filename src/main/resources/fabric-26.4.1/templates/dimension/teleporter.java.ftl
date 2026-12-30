<#-- @formatter:off -->
<#include "../mcitems.ftl">

package ${package}.world.teleporter;

public class ${name}Teleporter {

	public static Holder<PoiType> poi = null;

	public static void registerPointOfInterest() {
		poi = PoiTypes.register(
				ResourceKey.create(Registries.POINT_OF_INTEREST_TYPE, Identifier.parse("${modid}:${registryname}_portal")),
				ImmutableSet.copyOf(${JavaModName}Blocks.${REGISTRYNAME}_PORTAL.getStateDefinition().getPossibleStates()), 0, 1);
	}

	private final ServerLevel level;

	public ${name}Teleporter(ServerLevel level) {
		this.level = level;
	}

	${mcc.getMethod("net.minecraft.world.level.portal.PortalForcer", "findClosestPortalPosition", "BlockPos", "boolean", "WorldBorder")
		 .replace("PoiTypes.NETHER_PORTAL", "poi.unwrapKey().get()")
		 .replace("PoiTypeIds.NETHER_PORTAL", "poi.unwrapKey().get()")
		 .replace("Comparator.comparingDouble", "Comparator.<BlockPos>comparingDouble")}

	${(mcc.getMethod("net.minecraft.world.level.portal.PortalForcer", "createPortal", "BlockPos", "Direction.Axis")
		 .replace("Blocks.OBSIDIAN", mappedBlockToBlock(data.portalFrame)?string)
		 .replace("Blocks.NETHER_PORTAL", JavaModName + "Blocks." + REGISTRYNAME + "_PORTAL"))
		 ?replace(", ?portalBlockState, ?18[)];", ", portalBlockState, 18);\nthis.level.getPoiManager().add(mutable, poi);", "r")}

	${mcc.getMethod("net.minecraft.world.level.portal.PortalForcer", "canHostFrame", "BlockPos", "BlockPos.MutableBlockPos", "Direction", "int")}

	private boolean canPortalReplaceBlock(BlockPos.MutableBlockPos pos) {
		BlockState blockstate = this.level.getBlockState(pos);
		return blockstate.canBeReplaced() && blockstate.getFluidState().isEmpty();
	}
}

<#-- @formatter:on -->
