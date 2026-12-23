<#--
 # This file is part of Fabric-Generator-MCreator.
 # Copyright (C) 2012-2020, Pylo
 # Copyright (C) 2020-2025, Pylo, opensource contributors
 # Copyright (C) 2020-2026, Goldorion, opensource contributors
-->

<#-- @formatter:off -->
/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

<#macro makeBiomeSelector biomesList>
	<#local selectorMethod = "includeByKey">
	<#local resourceKey = "ResourceKey">
	<#local filteredBiomes = w.filterBrokenReferences(biomesList)>
	<#if filteredBiomes?has_content>
		<#list filteredBiomes as restrictionBiome>
			<#if restrictionBiome?contains("#")>
				<#local selectorMethod = "tag">
				<#local resourceKey = "TagKey">
				<#break>
			</#if>
		</#list>
		BiomeSelectors.${selectorMethod}(
			<#list filteredBiomes as restrictionBiome>
				${resourceKey}.create(Registries.BIOME, Identifier.parse("${restrictionBiome?replace("#", "")}"))<#sep>,
			</#list>
		)
	<#else>
		BiomeSelectors.all()
	</#if>
</#macro>

<#assign hasStructureFeatureClass = w.getElementsOfType("feature")?filter(e -> e.getMetadata("has_nbt_structure")??)?size != 0>

package ${package}.init;

<@javacompress>
public class ${JavaModName}Features {

	public static void load() {
		<#-- 1. Alle Feature-Elemente (inklusive NBT-Strukturen) -->
		<#list w.getElementsOfType("feature") as featureElement>
			<#assign feature = featureElement.getGeneratableElement()>
			<#if feature.hasGenerationConditions()>
				registerType("${featureElement.getRegistryName()}", ${featureElement.getName()}Feature.CODEC);
			</#if>
			<#if feature.hasPlacedFeature() || featureElement.getMetadata("has_nbt_structure")??>
				addToBiomes(
					"${featureElement.getRegistryName()}",
					<@makeBiomeSelector feature.restrictionBiomes/>,
					GenerationStep.Decoration.${generator.map(feature.generationStep, "generationsteps")?upper_case}
				);
			</#if>
		</#list>

		<#-- 2. Custom StructureFeature für .nbt-Strukturen -->
		<#if hasStructureFeatureClass>
			registerType("structure_feature", StructureFeature.CODEC);
		</#if>

		<#-- 3. Alle Erz-Blöcke mit Weltgenerierung -->
		<#list w.getElementsOfType("block") as blockElement>
			<#assign block = blockElement.getGeneratableElement()>
			<#if (block.generateFeature!false) || (block.hasGenerationConditions?? && block.hasGenerationConditions())>
				addToBiomes(
					"${blockElement.getRegistryName()}",
					<@makeBiomeSelector block.restrictionBiomes/>,
					GenerationStep.Decoration.UNDERGROUND_ORES
				);
			</#if>
		</#list>

		<#-- 4. Alle Pflanzen mit Weltgenerierung -->
		<#list w.getElementsOfType("plant") as plantElement>
			<#assign plant = plantElement.getGeneratableElement()>
			<#if (plant.generateFeature!false) || (plant.hasGenerationConditions?? && plant.hasGenerationConditions())>
				addToBiomes(
					"${plantElement.getRegistryName()}",
					<@makeBiomeSelector plant.restrictionBiomes/>,
					GenerationStep.Decoration.VEGETAL_DECORATION
				);
			</#if>
		</#list>
	}

	private static void addToBiomes(String registryname, Predicate<BiomeSelectionContext> biomes, GenerationStep.Decoration stage) {
	 	BiomeModifications.addFeature(biomes, stage, ResourceKey.create(Registries.PLACED_FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, registryname)));
	}

	private static void registerType(String registryname, MapCodec<? extends Feature> codec) {
		Registry.register(BuiltInRegistries.FEATURE_TYPE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, registryname), codec);
	}
}
</@javacompress>
<#-- @formatter:on -->
