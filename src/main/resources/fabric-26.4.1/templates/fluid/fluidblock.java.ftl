<#-- @formatter:off -->
<#include "../procedures.java.ftl">
<#include "../triggers.java.ftl">
package ${package}.block;

import net.minecraft.world.level.block.state.BlockBehaviour.Properties;

<@javacompress>
public class ${name}Block extends LiquidBlock {

	public ${name}Block(BlockBehaviour.Properties properties) {
		super(${JavaModName}Fluids.${REGISTRYNAME},
			properties
			<#if (data.colorOnMap!"DEFAULT") != "DEFAULT">
			.mapColor(MapColor.${data.colorOnMap})
			<#else>
			.mapColor(MapColor.${(data.type=="WATER")?then("WATER","FIRE")})
			</#if>
			.strength(${data.resistance}f)
			<#if data.emissiveRendering>.postProcess((bs, br, bp) -> bp).emissiveRendering(bs -> true)</#if>
			<#if data.luminance != 0>.lightLevel(state -> ${data.luminance})</#if>
			<#if data.ignitedByLava>.ignitedByLava()</#if>
			.noCollision().noLootTable().liquid().pushReaction(PushReaction.POPPED).noSound().replaceable()
		);

		<#if data.flammability != 0 && data.fireSpreadSpeed != 0>
			FlammableBlockRegistry.getDefaultInstance().add(this, ${data.flammability}, ${data.fireSpreadSpeed});
		</#if>
	}

	<#if data.lightOpacity == 0>
	@Override public boolean propagatesSkylightDown(BlockState state) {
		return true;
	}
	<#elseif data.lightOpacity != 1>
	@Override public int getLightDampening(BlockState state) {
		return ${data.lightOpacity};
	}
	</#if>

	<@onBlockAdded data.onBlockAdded, hasProcedure(data.onTickUpdate) && data.tickRate gt 0, data.tickRate/>

	<@onRedstoneOrNeighborChanged "", "", data.onNeighbourChanges/>

	<#if hasProcedure(data.onTickUpdate)>
	@Override public void tick(BlockState blockstate, ServerLevel world, BlockPos pos, RandomSource random) {
		super.tick(blockstate, world, pos, random);
		<@procedureCode data.onTickUpdate, {
			"x": "pos.getX()",
			"y": "pos.getY()",
			"z": "pos.getZ()",
			"world": "world",
			"blockstate": "blockstate"
		}/>
		<#if (data.tickRate > 0)>
		world.scheduleTick(pos, this, ${data.tickRate});
		</#if>
	}
	</#if>

	<@onEntityCollides data.onEntityCollides/>

	<@onAnimateTick data.onRandomUpdateEvent/>

	<@onDestroyedByExplosion data.onDestroyedByExplosion/>

}</@javacompress>