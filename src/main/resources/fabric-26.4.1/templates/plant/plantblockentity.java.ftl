<#-- @formatter:off -->
package ${package}.block.entity;

public class ${name}BlockEntity extends BlockEntity {

	public ${name}BlockEntity(BlockPos pos, BlockState state) {
		super(${JavaModName}BlockEntities.${REGISTRYNAME}, pos, state);
	}

	@Override public ClientboundBlockEntityDataPacket getUpdatePacket() {
		return ClientboundBlockEntityDataPacket.create(this);
	}

	@Override public CompoundTag getUpdateTag(HolderGetter.Provider lookupProvider) {
		return this.saveWithFullMetadata(lookupProvider);
	}
}
<#-- @formatter:on -->