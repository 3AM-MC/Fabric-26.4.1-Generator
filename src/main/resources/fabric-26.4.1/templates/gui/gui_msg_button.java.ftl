<#-- @formatter:off -->
<#include "../procedures.java.ftl">

package ${package}.network;

public record ${name}ButtonMessage(int buttonID, int x, int y, int z) implements CustomPacketPayload {

	public static final Type<${name}ButtonMessage> TYPE = new Type<>(Identifier.fromNamespaceAndPath(${JavaModName}.MODID, "${registryname}_buttons"));

	public static final StreamCodec<RegistryFriendlyByteBuf, ${name}ButtonMessage> STREAM_CODEC = StreamCodec.of(
			(RegistryFriendlyByteBuf buffer, ${name}ButtonMessage message) -> {
				buffer.writeInt(message.buttonID);
				buffer.writeInt(message.x);
				buffer.writeInt(message.y);
				buffer.writeInt(message.z);
			},
			(RegistryFriendlyByteBuf buffer) -> new ${name}ButtonMessage(buffer.readInt(), buffer.readInt(), buffer.readInt(), buffer.readInt())
	);

	@Override public Type<${name}ButtonMessage> type() {
		return TYPE;
	}

	public static void handleData(final ${name}ButtonMessage message, final ServerPlayNetworking.Context context) {
		context.server().execute(() -> handleButtonAction(context.player(), message.buttonID, message.x, message.y, message.z));
	}

	public static void handleButtonAction(Player entity, int buttonID, int x, int y, int z) {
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

		<#assign btid = 0>
		<#list data.getComponentsOfType("Button") as component>
			<#if hasProcedure(component.onClick)>
				if (buttonID == ${btid}) {
					<@procedureOBJToCode component.onClick/>
				}
			</#if>
			<#assign btid +=1>
		</#list>
		<#list data.getComponentsOfType("ImageButton") as component>
			<#if hasProcedure(component.onClick)>
				if (buttonID == ${btid}) {
					<@procedureOBJToCode component.onClick/>
				}
			</#if>
			<#assign btid +=1>
		</#list>

		<#-- the button procedure usually mutates the bound container or the block NBT on the server only,
		     so push the resulting state back to the open GUI, otherwise the client keeps showing stale slots -->
		if (entity.containerMenu instanceof ${package}.world.inventory.${name}Menu menu) {
			menu.broadcastChanges();
			BlockPos buttonPos = BlockPos.containing(x, y, z);
			if (world.getBlockEntity(buttonPos) instanceof BlockEntity buttonBlockEntity)
				world.sendBlockUpdated(buttonPos, buttonBlockEntity.getBlockState(), buttonBlockEntity.getBlockState(), 3);
		}
	}
}
<#-- @formatter:on -->