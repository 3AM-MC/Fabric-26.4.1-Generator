<#-- @formatter:off -->
package ${package}.event;

import com.mojang.brigadier.context.CommandContext;
import net.minecraft.commands.CommandSourceStack;

public class MiscEvents {

	public static final Event<CommandExecute> COMMAND_EXECUTE = EventFactory.createArrayBacked(CommandExecute.class, (callbacks) -> (source, command, arguments) -> {
		for (CommandExecute event : callbacks) {
			boolean result = event.onCommandExecuted(source, command, arguments);
			if (!result) {
				return false;
			}
		}
		return true;
	});

	@FunctionalInterface
	public interface CommandExecute {
		boolean onCommandExecuted(CommandSourceStack source, String command, CommandContext<CommandSourceStack> arguments);
	}
}
<#-- @formatter:on -->
