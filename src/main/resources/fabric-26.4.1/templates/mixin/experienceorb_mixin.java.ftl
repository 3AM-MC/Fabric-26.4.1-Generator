<#-- @formatter:off -->
<#include "../procedures.java.ftl">

package ${package}.mixin;

@Mixin(ExperienceOrb.class)
public abstract class ExperienceOrbMixin {
	@Inject(method = "playerTouch(Lnet/minecraft/world/entity/player/Player;)V", at = @At("HEAD"), cancellable = true, require = 0)
	public void playerTouch(Player player, CallbackInfo ci) {
	    if (player instanceof ServerPlayer serverPlayer)
	        if (serverPlayer.takeXpDelay == 0)
		        if (!PlayerEvents.PICKUP_XP.invoker().onPickupXp(serverPlayer))
			        ci.cancel();
	}
}
<#-- @formatter:on -->