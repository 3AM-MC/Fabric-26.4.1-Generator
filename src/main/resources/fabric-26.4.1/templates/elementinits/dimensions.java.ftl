<#-- @formatter:off -->
<#include "../procedures.java.ftl">
<#include "../mcitems.ftl">

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

<#if dimensions?filter(e -> e.hasDimensionTriggers())?size != 0>
import net.fabricmc.fabric.api.entity.event.v1.ServerEntityLevelChangeEvents;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.world.level.Level;
</#if>
<#list dimensions as dimension>
<#if dimension.enablePortal>
import ${package}.world.teleporter.${dimension.getModElement().getName()}Teleporter;
</#if>
</#list>

<@javacompress>
public class ${JavaModName}Dimensions {

	public static void load() {
		<#if dimensions?filter(e -> e.hasDimensionTriggers())?size != 0>
		ServerEntityLevelChangeEvents.AFTER_PLAYER_CHANGE_LEVEL.register((entity, origin, destination) -> {
            Level world = entity.level();
            double x = entity.getX();
            double y = entity.getY();
            double z = entity.getZ();
		<#list dimensions as dimension>
		    <#if dimension.hasDimensionTriggers()>
                <#if hasProcedure(dimension.onPlayerLeavesDimension)>
                if (origin.dimension() == ResourceKey.create(Registries.DIMENSION, Identifier.parse("${modid}:${dimension.getModElement().getRegistryName()}"))) {
                    <@procedureOBJToCode dimension.onPlayerLeavesDimension/>
                }
                </#if>

                <#if hasProcedure(dimension.onPlayerEntersDimension)>
                if (destination.dimension() == ResourceKey.create(Registries.DIMENSION, Identifier.parse("${modid}:${dimension.getModElement().getRegistryName()}"))) {
                    <@procedureOBJToCode dimension.onPlayerEntersDimension/>
                }
                </#if>
		    </#if>
		</#list>
		});
		</#if>

		<#list dimensions as dimension>
			<#if dimension.enablePortal>
				${dimension.getModElement().getName()}Teleporter.registerPointOfInterest();
			</#if>
		</#list>
	}
}</@javacompress>
<#-- @formatter:on -->