<#-- @formatter:off -->

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

@Environment(EnvType.CLIENT) public class ${JavaModName}ArmorModels {
    public static Map<Item, ArmorModel> ARMOR_MODELS = new Reference2ObjectOpenHashMap<>();

    public static interface ArmorModel {
        default Model getHumanoidArmorModel(ItemStack itemStack, EquipmentClientInfo.LayerType layerType, Model original) {
            return original;
        }

        @Nullable default Identifier getArmorTexture(ItemStack stack, EquipmentClientInfo.LayerType type, EquipmentClientInfo.Layer layer, Identifier _default) {
            return null;
        }

        default boolean isTranslucent(ItemStack stack, EquipmentClientInfo.LayerType type) {
            return false;
        }

        default Model getGenericArmorModel(ItemStack itemStack, EquipmentClientInfo.LayerType layerType, Model original) {
            Model replacement = getHumanoidArmorModel(itemStack, layerType, original);
            if (replacement != original) {
                if (original instanceof HumanoidModel<?> originalHumanoid && replacement instanceof HumanoidModel<?> replacementHumanoid) {
                    copyModelPartProperties(originalHumanoid.head, replacementHumanoid.head);
                    copyModelPartProperties(originalHumanoid.hat, replacementHumanoid.hat);
                    copyModelPartProperties(originalHumanoid.body, replacementHumanoid.body);
                    copyModelPartProperties(originalHumanoid.rightArm, replacementHumanoid.rightArm);
                    copyModelPartProperties(originalHumanoid.leftArm, replacementHumanoid.leftArm);
                    copyModelPartProperties(originalHumanoid.rightLeg, replacementHumanoid.rightLeg);
                    copyModelPartProperties(originalHumanoid.leftLeg, replacementHumanoid.leftLeg);
                }
                return replacement;
            }
            return original;
        }

        private void copyModelPartProperties(ModelPart original, ModelPart replacement) {
            replacement.visible = original.visible;
            replacement.x = original.x;
            replacement.y = original.y;
            replacement.z = original.z;
            replacement.xRot = original.xRot;
            replacement.yRot = original.yRot;
            replacement.zRot = original.zRot;
            replacement.xScale = original.xScale;
            replacement.yScale = original.yScale;
            replacement.zScale = original.zScale;
        }
    }

    public static void clientLoad() {
        <#list armors as armor>
            ${armor.getModElement().getName()}Armor.clientLoad();
        </#list>
    }
}
<#-- @formatter:on -->
