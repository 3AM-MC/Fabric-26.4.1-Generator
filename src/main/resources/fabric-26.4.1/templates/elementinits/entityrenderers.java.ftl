<#-- @formatter:off -->

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

@Environment(EnvType.CLIENT) public class ${JavaModName}EntityRenderers {

	public static void clientLoad() {
		<#list entities as entity>
			<#if entity.getModElement().getTypeString() == "projectile">
				<#if entity.isCustomModel()>
				EntityRenderers.register(BuiltInClientRegistries.ENTITY_RENDERER, 
${JavaModName}Entities.${entity.getModElement().getRegistryNameUpper()}, ${entity.getModElement().getName()}Renderer::new);
				<#else>
				EntityRenderers.register(BuiltInClientRegistries.ENTITY_RENDERER, 
${JavaModName}Entities.${entity.getModElement().getRegistryNameUpper()}, ThrownItemRenderer::new);
				</#if>
			<#elseif entity.getModElement().getTypeString() == "livingentity">
				EntityRenderers.register(BuiltInClientRegistries.ENTITY_RENDERER, 
${JavaModName}Entities.${entity.getModElement().getRegistryNameUpper()}, ${entity.getModElement().getName()}Renderer::new);
				<#if entity.hasCustomProjectile()>
				EntityRenderers.register(BuiltInClientRegistries.ENTITY_RENDERER, 
${JavaModName}Entities.${entity.getModElement().getRegistryNameUpper()}_PROJECTILE, ThrownItemRenderer::new);
				</#if>
			<#elseif entity.getModElement().getTypeString() == "specialentity">
				EntityRenderers.register(BuiltInClientRegistries.ENTITY_RENDERER, 
${JavaModName}Entities.${entity.getModElement().getRegistryNameUpper()},
						context -> new <#if entity.isAnyRaft()>Raft<#else>Boat</#if>Renderer(context, ${JavaModName}Models.${entity.getModElement().getRegistryNameUpper()}_LAYER_LOCATION));
			</#if>
		</#list>
	}
}
<#-- @formatter:on -->