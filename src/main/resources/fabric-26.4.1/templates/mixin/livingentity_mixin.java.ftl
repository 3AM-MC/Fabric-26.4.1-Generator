<#-- @formatter:off -->
<#include "../procedures.java.ftl">

<#assign itemsWithEntitySwing = []>
<#list types.items?filter(e -> hasProcedure(e.onEntitySwing)) as item>
	<#assign itemsWithEntitySwing += [item]>
</#list>
<#list types.tools?filter(e -> hasProcedure(e.onEntitySwing)) as tool>
	<#assign itemsWithEntitySwing += [tool]>
</#list>

package ${package}.mixin;

@Mixin(LivingEntity.class)
public abstract class LivingEntityMixin {
    @Shadow
    protected int lastHurtByPlayerMemoryTime;

    @Shadow
    protected boolean isAlwaysExperienceDropper() {
        return false;
    }

	@Inject(method = "swing(Lnet/minecraft/world/InteractionHand;Lnet/minecraft/world/item/component/SwingAnimation;Z)Z", at = @At("HEAD"), require = 0)
	public void swing(InteractionHand hand, SwingAnimation swingAnimation, boolean updateSelf, CallbackInfoReturnable<Boolean> cir) {
		ItemStack stack = ((LivingEntity) (Object) this).getItemInHand(hand);
		if (!stack.isEmpty()) {
            <#list itemsWithEntitySwing as item>
                if (stack.getItem() instanceof ${item.getModElement().getName()}Item item)
                    item.onEntitySwing(stack, (LivingEntity) (Object) this, hand);
                <#sep>else
            </#list>
		}
	}
	
	@Inject(method = "startUsingItem(Lnet/minecraft/world/InteractionHand;)V", at = @At("HEAD"), require = 0)
	public void startUsingItem(InteractionHand hand, CallbackInfo ci) {
		LivingEntity entity = (LivingEntity) (Object) this;
		ItemStack stack = entity.getItemInHand(hand);
		if (!stack.isEmpty() && !entity.isUsingItem())
			LivingEntityEvents.START_USE_ITEM.invoker().onStartUseItem(entity, stack);
	}

	@Inject(method = "heal(F)V", at = @At("HEAD"), cancellable = true, require = 0)
	public void heal(float amount, CallbackInfo ci) {
		if (!LivingEntityEvents.ENTITY_HEAL.invoker().onEntityHeal((LivingEntity) (Object) this, amount))
			ci.cancel();
	}

	@Inject(method = "applyItemBlocking(Lnet/minecraft/server/level/ServerLevel;Lnet/minecraft/world/damagesource/DamageSource;F)Ljava/util/Optional;", at = @At("HEAD"), cancellable = true, require = 0)
	public void applyItemBlocking(ServerLevel serverLevel, DamageSource damageSource, float f, CallbackInfoReturnable<java.util.Optional<Float>> cir) {
		if (!LivingEntityEvents.ENTITY_BLOCK.invoker().onEntityBlock((LivingEntity) (Object) this, damageSource, (double) f))
			cir.setReturnValue(java.util.Optional.empty());
	}

	@Inject(method = "dropExperience(Lnet/minecraft/server/level/ServerLevel;Lnet/minecraft/world/entity/Entity;)V", at = @At("HEAD"), cancellable = true, require = 0)
	public void dropExperience(ServerLevel serverLevel, Entity entity, CallbackInfo ci) {
	    LivingEntity self = (LivingEntity) (Object) this;

	    if (!self.wasExperienceConsumed() && (this.isAlwaysExperienceDropper() || this.lastHurtByPlayerMemoryTime > 0 && self.shouldDropExperience() && serverLevel.getGameRules().get(GameRules.MOB_DROPS))) {
		    if (!LivingEntityEvents.ENTITY_DROP_XP.invoker().onEntityDropXp(self, self.getLastHurtByPlayer(), (double) self.getExperienceReward(serverLevel, entity)))
			    ci.cancel();
	    }
	}

	@Inject(method = "causeFallDamage(DFLnet/minecraft/world/damagesource/DamageSource;)Z", at = @At("HEAD"), cancellable = true, require = 0)
	public void causeFallDamage(double d, float f, DamageSource damageSource, CallbackInfoReturnable<Boolean> cir) {
		if (!LivingEntityEvents.ENTITY_FALL.invoker().onEntityFall((LivingEntity) (Object) this, d, (double) f))
			cir.setReturnValue(false);
	}

	@Inject(method = "onItemPickup(Lnet/minecraft/world/entity/item/ItemEntity;)V", at = @At("HEAD"), require = 0)
	public void onItemPickup(ItemEntity itemEntity, CallbackInfo ci) {
        LivingEntityEvents.ENTITY_PICKUP_ITEM.invoker().onEntityPickupItem(itemEntity.getOwner(), itemEntity.getItem());
	}

	@Inject(method = "jumpFromGround()V", at = @At("TAIL"), require = 0)
	public void jumpFromGround(CallbackInfo ci) {
        LivingEntityEvents.ENTITY_JUMP.invoker().onEntityJump((LivingEntity) (Object) this);
	}

	@Inject(method = "releaseUsingItem()V", at = @At("HEAD"), require = 0)
	public void releaseUsingItem(CallbackInfo ci) {
		LivingEntity entity = (LivingEntity) (Object) this;
		if (!entity.getUseItem().isEmpty())
			LivingEntityEvents.ENTITY_STOP_USING_ITEM.invoker().onStopUsingItem(entity, entity.getUseItem(), entity.getUseItemRemainingTicks());
	}

	@Inject(method = "tick()V", at = @At("TAIL"), require = 0)
	public void tick(CallbackInfo ci) {
		LivingEntityEvents.END_ENTITY_TICK.invoker().onEndTick((LivingEntity) (Object) this);
	}
}
<#-- @formatter:on -->
