<#-- @formatter:off -->
<@javacompress>

/*
 *    MCreator note: This file will be REGENERATED on each build.
 */

<#assign signs = blocks?filter(e -> e.isSign())>
package ${package}.init;

public class ${JavaModName}WoodTypes {
	<#list signs as block>
	public static final WoodType ${block.getModElement().getRegistryNameUpper()}_WOOD_TYPE = WoodTypeBuilder.copyOf(WoodType.OAK).build(Identifier.parse("${modid}:${block.getModElement().getRegistryName()}"), BlockSetType.DEFAULT_WOOD);
	</#list>

	public static void load() {
	    <#list signs as block>
	        BlockEntityTypes.<#if block.blockBase == "HangingSign">HANGING_</#if>SIGN.addValidBlock(${JavaModName}Blocks.${block.getModElement().getRegistryNameUpper()});
	        BlockEntityTypes.<#if block.blockBase == "HangingSign">HANGING_</#if>SIGN.addValidBlock(${JavaModName}Blocks.${block.getWallRegistryNameUpper()});
	    </#list>
	}
}</@javacompress>
<#-- @formatter:on -->