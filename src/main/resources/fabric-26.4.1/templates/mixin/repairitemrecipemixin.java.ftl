<#-- @formatter:off -->
package ${package}.mixin;

import com.google.common.collect.Lists;
import org.spongepowered.asm.mixin.injection.Constant;

@Mixin(RepairItemRecipe.class)
public abstract class RepairItemRecipeMixin {

	@Inject(method = "assemble(Lnet/minecraft/world/item/crafting/CraftingInput;)Lnet/minecraft/world/item/ItemStack;", at = @At("HEAD"), require = 0)
	public void assemble(CraftingInput input, CallbackInfoReturnable<ItemStack> cir) {
		ItemStack itemStack, itemStack3;
		ArrayList<ItemStack> list = Lists.newArrayList();
		for (int i = 0; i < input.ingredientCount(); ++i) {
			itemStack = input.getItem(i);
			if (itemStack.isEmpty())
				continue;
			list.add(itemStack);
		}

        itemStack3 = list.get(0);
		<#list items?filter(e -> e.stayInGridWhenCrafting?? && e.stayInGridWhenCrafting) as item>
		if (itemStack3.is(${JavaModName}Items.${item.getModElement().getRegistryNameUpper()}))
			cir.setReturnValue(ItemStack.EMPTY);
		<#sep>else
		</#list>
	}
}
<#-- @formatter:on -->
