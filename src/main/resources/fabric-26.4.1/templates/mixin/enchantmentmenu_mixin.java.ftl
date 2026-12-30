<#-- @formatter:off -->
package ${package}.mixin;

@Mixin(EnchantmentMenu.class)
public abstract class EnchantmentMenuMixin {

	@Unique
	private static final HashMap<Block, Integer> VALUES = new HashMap<>() {{
		put(Blocks.BOOKSHELF, 1);
		<#list types.blocks?filter(e -> e.enchantPowerBonus gt 0) as block>
		put(${JavaModName}Blocks.${block.getModElement().getRegistryNameUpper()}, ${block.enchantPowerBonus?round});
		</#list>
	}};

	@Final @Shadow private Container enchantSlots;
	@Final @Shadow private ContainerLevelAccess access;
	@Final @Shadow private RandomSource random;
	@Final @Shadow private DataSlot enchantmentSeed;

	@Unique private final EnchantmentMenu self = (EnchantmentMenu) (Object) this;

	@Inject(method = "slotsChanged(Lnet/minecraft/world/Container;)V", at = @At(value = "TAIL"), require = 0)
	public void slotsChangedInject(Container container, CallbackInfo ci) {
		${mcc.getCodeFor("net.minecraft.world.inventory.EnchantmentMenu", 115, 127)
				.replace("this.costs", "self.costs")
				.replace("this.enchantClue", "self.enchantClue")
				.replace("this.levelClue", "self.levelClue")
				.replace("IdMap<Holder<Holder<Enchantment>>> holders", "IdMap<Holder<Enchantment>> holders")
				.replace("this.", "")}

		for (BlockPos blockPos2 : EnchantingTableBlock.BOOKSHELF_OFFSETS) {
			Block block = level.getBlockState(pos.offset(blockPos2)).getBlock();
			if (EnchantingTableBlock.isValidBookShelf(level, pos, blockPos2))
				bookcases++;
			else if (VALUES.containsKey(block))
				bookcases += VALUES.get(block);
		}

		${mcc.getCodeFor("net.minecraft.world.inventory.EnchantmentMenu", 132, 150).replace("this.getEnchantmentList", "self.getEnchantmentList")
				.replace("this.costs", "self.costs")
				.replace("this.enchantClue", "self.enchantClue")
				.replace("this.levelClue", "self.levelClue")
				.replace("this.broadcastChanges()", "self.broadcastChanges()")
				.replace("this.", "")}
	}

}
<#-- @formatter:on -->