<#-- @formatter:off -->
/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

@Environment(EnvType.CLIENT) public class ${JavaModName}Overlays {

	public static void clientLoad() {
		<#list overlays as overlay>
			register(<#if overlay.overlayTarget != "VanillaHudElements.MISC_OVERLAYS" && overlay.overlayTarget?starts_with("VanillaHudElements")>${overlay.overlayTarget},</#if>"${overlay.getModElement().getRegistryName()}", ${overlay.getModElement().getName()}Overlay::extractRenderState);
		</#list>
	}

	private static void register(Identifier identifier, String registryname, HudElement element) {
		HudElementRegistry.attachElementAfter(identifier, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, registryname), element);
	}

	private static void register(String registryname, HudElement element) {
		register(VanillaHudElements.MISC_OVERLAYS, registryname, element);
	}
}
<#-- @formatter:on -->