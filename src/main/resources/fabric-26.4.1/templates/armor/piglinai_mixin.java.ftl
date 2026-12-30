<#-- @formatter:off -->
<#include "../procedures.java.ftl">

package ${package}.mixin;

@Mixin(PiglinAi.class)
public abstract class PiglinAiMixin {
	@Inject(method = "isWearingSafeArmor(Lnet/minecraft/world/entity/LivingEntity;)Z", at = @At("HEAD"), cancellable = true, require = 0)
	private static void isWearingSafeArmor(LivingEntity entity, CallbackInfoReturnable<Boolean> cir) {
		for (EquipmentSlot equipmentslot : EquipmentSlotGroup.ARMOR) {
			<#list armors as armor>
				<#if armor.enableHelmet && (hasProcedure(armor.helmetPiglinNeutral) || armor.helmetPiglinNeutral.getFixedValue())>
					if (entity.getItemBySlot(equipmentslot).getItem() instanceof ${armor.getModElement().getName()}Item.Helmet helmet)
						if (helmet.makesPiglinsNeutral(entity.getItemBySlot(equipmentslot), entity))
							cir.setReturnValue(true);
				</#if>
				<#if armor.enableBody && (hasProcedure(armor.bodyPiglinNeutral) || armor.bodyPiglinNeutral.getFixedValue())>
					if (entity.getItemBySlot(equipmentslot).getItem() instanceof ${armor.getModElement().getName()}Item.Chestplate chestplate)
						if (chestplate.makesPiglinsNeutral(entity.getItemBySlot(equipmentslot), entity))
							cir.setReturnValue(true);
				</#if>
				<#if armor.enableLeggings && (hasProcedure(armor.leggingsPiglinNeutral) || armor.leggingsPiglinNeutral.getFixedValue())>
					if (entity.getItemBySlot(equipmentslot).getItem() instanceof ${armor.getModElement().getName()}Item.Leggings leggings)
						if (leggings.makesPiglinsNeutral(entity.getItemBySlot(equipmentslot), entity))
							cir.setReturnValue(true);
				</#if>
				<#if armor.enableBoots && (hasProcedure(armor.bootsPiglinNeutral) || armor.bootsPiglinNeutral.getFixedValue())>
					if (entity.getItemBySlot(equipmentslot).getItem() instanceof ${armor.getModElement().getName()}Item.Boots boots)
						if (boots.makesPiglinsNeutral(entity.getItemBySlot(equipmentslot), entity))
							cir.setReturnValue(true);
				</#if>
			</#list>
		}
	}
}
<#-- @formatter:on -->