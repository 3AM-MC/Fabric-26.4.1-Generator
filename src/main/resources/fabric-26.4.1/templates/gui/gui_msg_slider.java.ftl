<#-- @formatter:off -->
<#include "../procedures.java.ftl">

package ${package}.network;

public record ${name}SliderMessage(int sliderID, int x, int y, int z, double value) implements CustomPacketPayload {

	public static final Type<${name}SliderMessage> TYPE = new Type<>(Identifier.fromNamespaceAndPath(${JavaModName}.MODID, "${registryname}_sliders"));

	public static final StreamCodec<RegistryFriendlyByteBuf, ${name}SliderMessage> STREAM_CODEC = StreamCodec.of(
			(RegistryFriendlyByteBuf buffer, ${name}SliderMessage message) -> {
				buffer.writeInt(message.sliderID);
				buffer.writeInt(message.x);
				buffer.writeInt(message.y);
				buffer.writeInt(message.z);
				buffer.writeDouble(message.value);
			},
			(RegistryFriendlyByteBuf buffer) -> new ${name}SliderMessage(buffer.readInt(), buffer.readInt(), buffer.readInt(), buffer.readInt(), buffer.readDouble())
	);

	@Override public Type<${name}SliderMessage> type() {
		return TYPE;
	}

	public static void handleData(final ${name}SliderMessage message, final ServerPlayNetworking.Context context) {
		context.server().execute(() -> handleSliderAction(context.player(), message.sliderID, message.x, message.y, message.z, message.value));
	}

	public static void handleSliderAction(Player entity, int sliderID, int x, int y, int z, double value) {
		Level world = entity.level();

		<#-- the client menu only knows the player position, so take the block position from the bound server menu -->
		if (entity.containerMenu instanceof ${package}.world.inventory.${name}Menu serverMenu && (serverMenu.x != 0 || serverMenu.y != 0 || serverMenu.z != 0)) {
			x = serverMenu.x;
			y = serverMenu.y;
			z = serverMenu.z;
		}

		// security measure to prevent arbitrary chunk generation
		if (!world.getChunkSource().hasChunk(SectionPos.blockToSectionCoord(x), SectionPos.blockToSectionCoord(z)))
			return;

		<#assign slid = 0>
		<#list data.getComponentsOfType("Slider") as component>
			<#if hasProcedure(component.whenSliderMoves)>
				if (sliderID == ${slid}) {
					<@procedureOBJToCode component.whenSliderMoves/>
				}
			</#if>
			<#assign slid +=1>
		</#list>
	}
}
<#-- @formatter:on -->