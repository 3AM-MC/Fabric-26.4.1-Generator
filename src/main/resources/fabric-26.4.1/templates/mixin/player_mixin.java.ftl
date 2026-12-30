<#-- @formatter:off -->
package ${package}.mixin;

@Mixin(Player.class)
public abstract class PlayerMixin {

	@Inject(method = "tick()V", at = @At("TAIL"), require = 0)
	public void tick(CallbackInfo ci) {
		PlayerEvents.END_PLAYER_TICK.invoker().onEndTick((Player) (Object) this);
	}

	@Inject(method = "giveExperiencePoints(I)V", at = @At("HEAD"), require = 0)
	public void giveExperiencePoints(int amount, CallbackInfo ci) {
		PlayerEvents.XP_CHANGE.invoker().onXpChange((Player) (Object) this, amount);
	}

	@Inject(method = "giveExperienceLevels(I)V", at = @At("HEAD"), require = 0)
	public void giveExperienceLevels(int amount, CallbackInfo ci) {
		PlayerEvents.LEVEL_CHANGE.invoker().onLevelChange((Player) (Object) this, amount);
	}
}
<#-- @formatter:on -->