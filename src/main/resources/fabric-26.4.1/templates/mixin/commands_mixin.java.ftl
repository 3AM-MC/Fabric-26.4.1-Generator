<#-- @formatter:off -->
package ${package}.mixin;

import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.commands.ParseBox;

@Mixin(Commands.class)
public abstract class CommandsMixin {
	@Inject(method = "performCommand(Lnet/minecraft/commands/CommandSourceStack;Lnet/minecraft/commands/ParseBox$Result;Ljava/lang/String;)V", at = @At("HEAD"), cancellable = true, require = 0)
	private static void performCommand(CommandSourceStack source, ParseBox.Result parseResults, String commandString, CallbackInfo ci) {
		final CommandContext<CommandSourceStack> arguments;
		try {
			arguments = parseResults.unpack().getTopContext();
		} catch (CommandSyntaxException e) {
			return;
		}
		if (!MiscEvents.COMMAND_EXECUTE.invoker().onCommandExecuted(source, commandString, arguments))
			ci.cancel();
	}
}
<#-- @formatter:on -->
