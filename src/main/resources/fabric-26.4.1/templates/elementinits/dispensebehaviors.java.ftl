<#--
 # This file is part of Fabric-Generator-MCreator.
 # Copyright (C) 2012-2020, Pylo
 # Copyright (C) 2020-2026, Pylo, opensource contributors
 # Copyright (C) 2020-2026, Goldorion, opensource contributors
 #
 # Fabric-Generator-MCreator is free software: you can redistribute it and/or modify
 # it under the terms of the GNU General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 #
 # Fabric-Generator-MCreator is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 # GNU General Public License for more details.
 #
 # You should have received a copy of the GNU General Public License
 # along with Fabric-Generator-MCreator. If not, see <https://www.gnu.org/licenses/>.
-->

<#-- @formatter:off -->
<#include "../mcitems.ftl">
<#include "../procedures.java.ftl">

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

import java.util.List;

import net.minecraft.core.Holder;
import net.minecraft.core.component.DataComponents;
import net.minecraft.core.dispenser.DispenseBehavior;
import net.minecraft.core.dispenser.BlockSource;
import net.minecraft.world.item.ItemStack;

<#assign itemextensions = types.itemextensions?filter(e -> e.hasDispenseBehavior)>

<@javacompress>
public class ${JavaModName}DispenseBehaviors {

	public static void load() {
		<#list itemextensions as extension>
		Registry.register(BuiltInRegistries.DISPENSE_BEHAVIOR_TYPE,
				Identifier.fromNamespaceAndPath(${JavaModName}.MODID, "dispense_behavior/${extension.getModElement().getRegistryName()}"),
				${extension.getModElement().getName()}DispenseBehavior.CODEC);
		</#list>

		DefaultItemComponentEvents.MODIFY.register(context -> {
			<#list itemextensions as extension>
			context.modify(${mappedMCItemToItem(extension.item)}, builder -> builder.set(DataComponents.DISPENSE_BEHAVIOR,
					Holder.direct(List.<DispenseBehavior>of(new ${extension.getModElement().getName()}DispenseBehavior()))));
			</#list>
		});
	}
	<#list itemextensions as extension>

	/** Dispense behavior of the ${extension.getModElement().getName()} item, driven by procedures. */
	public static final class ${extension.getModElement().getName()}DispenseBehavior implements DispenseBehavior {

		public static final MapCodec<${extension.getModElement().getName()}DispenseBehavior> CODEC = MapCodec.unit(new ${extension.getModElement().getName()}DispenseBehavior());

		<#if hasProcedure(extension.dispenseSuccessCondition)>
		@Override public DispenseResult execute(BlockSource blockSource, ItemStack stack) {
			ItemStack itemstack = stack.copy();
			Level world = blockSource.level();
			Direction direction = blockSource.state().getValue(DispenserBlock.FACING);
			int x = blockSource.pos().getX();
			int y = blockSource.pos().getY();
			int z = blockSource.pos().getZ();

			boolean success = <@procedureOBJToConditionCode extension.dispenseSuccessCondition/>;

			<#if hasProcedure(extension.dispenseResultItemstack)>
				<#if hasReturnValueOf(extension.dispenseResultItemstack, "itemstack")>
					ItemStack result = <@procedureOBJToItemstackCode extension.dispenseResultItemstack, false/>;
				<#else>
					<@procedureOBJToCode extension.dispenseResultItemstack/>
					if (success) {
						itemstack.shrink(1);
					}
					ItemStack result = itemstack;
				</#if>
			<#else>
				if (success) {
					itemstack.shrink(1);
				}
				ItemStack result = itemstack;
			</#if>

			return success ? DispenseResult.success(result) : DispenseResult.failure();
		}
		<#else>
		@Override public DispenseResult execute(BlockSource blockSource, ItemStack itemstack) {
			<#if hasProcedure(extension.dispenseResultItemstack)>
				<#if hasReturnValueOf(extension.dispenseResultItemstack, "itemstack")>
					ItemStack result = <@procedureCode extension.dispenseResultItemstack, {
						"x": "blockSource.pos().getX()",
						"y": "blockSource.pos().getY()",
						"z": "blockSource.pos().getZ()",
						"itemstack": "itemstack.copy()",
						"world": "blockSource.level()",
						"direction": "blockSource.state().getValue(DispenserBlock.FACING)",
						"success": "true"
					}, false/>;
				<#else>
					<@procedureCode extension.dispenseResultItemstack, {
						"x": "blockSource.pos().getX()",
						"y": "blockSource.pos().getY()",
						"z": "blockSource.pos().getZ()",
						"itemstack": "itemstack.copy()",
						"world": "blockSource.level()",
						"direction": "blockSource.state().getValue(DispenserBlock.FACING)",
						"success": "true"
					}/>
					itemstack.shrink(1);
					ItemStack result = itemstack;
				</#if>
			<#else>
				itemstack.shrink(1);
				ItemStack result = itemstack;
			</#if>

			return DispenseResult.success(result);
		}
		</#if>

		@Override public MapCodec<${extension.getModElement().getName()}DispenseBehavior> codec() {
			return CODEC;
		}
	}
	</#list>
}
</@javacompress>
<#-- @formatter:on -->
