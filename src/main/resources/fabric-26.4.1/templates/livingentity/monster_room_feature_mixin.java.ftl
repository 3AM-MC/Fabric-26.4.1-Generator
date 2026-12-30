<#-- @formatter:off -->
<#compress>
package ${package}.mixin;

import org.spongepowered.asm.mixin.Mutable;

@Mixin(MonsterRoomFeature.class)
public abstract class MonsterRoomFeatureMixin {

	@Shadow @Final @Mutable
	private static EntityType<?>[] MOBS;

	@Inject(method = "<clinit>", at = @At("TAIL"), require = 0)
	private static void injectCustomEntity(CallbackInfo ci) {
		List<EntityType<?>> entities = new ArrayList<>(Arrays.asList(MOBS));
        <#list entities as entity>
        <#if entity.getModElement().getTypeString() == "livingentity" && entity.spawnInDungeons>
        entities.add(${JavaModName}Entities.${entity.getModElement().getRegistryNameUpper()});
        </#if>
        </#list>
		MOBS = entities.toArray(new EntityType[0]);
	}
}
</#compress>
<#-- @formatter:on -->