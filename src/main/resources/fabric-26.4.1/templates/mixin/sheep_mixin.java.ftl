<#-- @formatter:off -->
package ${package}.mixin;
<#assign shears = types.tools?filter(e -> e.toolType.equals('Shears'))>

@Mixin(Sheep.class)
public abstract class SheepMixin {

	@Inject(method = "mobInteract(Lnet/minecraft/world/entity/player/Player;Lnet/minecraft/world/InteractionHand;)Lnet/minecraft/world/InteractionResult;", at = @At("HEAD"), cancellable = true, require = 0)
	public void mobInteract(Player player, InteractionHand hand, CallbackInfoReturnable<InteractionResult> cir) {
		Sheep sheep = (Sheep) (Object) this;
		ItemStack itemStack = player.getItemInHand(hand);

		if (<#list shears as tool>itemStack.is(${JavaModName}Items.${tool.getModElement().getRegistryNameUpper()})<#sep>||</#list>) {
			if (sheep.level() instanceof ServerLevel serverLevel && sheep.readyForShearing()) {
				sheep.shear(serverLevel, SoundSource.PLAYERS, itemStack);
				sheep.gameEvent(GameEvent.SHEAR, player);
				itemStack.hurtAndBreak(1, player, hand.asEquipmentSlot());
				cir.setReturnValue(InteractionResult.SUCCESS_SERVER);
			}

			cir.setReturnValue(InteractionResult.CONSUME);
		}
	}
}
<#-- @formatter:on -->