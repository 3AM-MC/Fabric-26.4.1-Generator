<#-- @formatter:off -->
<#include "procedures.java.ftl">

package ${package}.command;

<#if data.type == "CLIENTSIDE">@Environment(EnvType.CLIENT)</#if>
public class ${name}Command {

	public static void register(CommandDispatcher<CommandSourceStack> dispatcher, CommandBuildContext commandBuildContext, Commands.CommandSelection environment) {
		<#if data.type = "MULTIPLAYER_ONLY" || data.type = "SINGLEPLAYER_ONLY">
		if (environment.include${data.type?replace("MULTIPLAYER_ONLY", "Dedicated")?replace("SINGLEPLAYER_ONLY", "Integrated")})
		</#if>
		dispatcher.register(Commands.literal("${data.commandName}")
			<#if data.permissionLevel != "No requirement">.requires(Commands.hasPermission(new PermissionCheck.Require(new Permission.HasCommandLevel(PermissionLevel.${permissionLevelName(data.permissionLevel)}))))</#if>
			${argscode}
		);
	}
}

<#function permissionLevelName level>
	<#if level == "0">
		<#return "ALL">
	<#elseif level == "1">
		<#return "MODERATORS">
	<#elseif level == "2">
		<#return "GAMEMASTERS">
	<#elseif level == "3">
		<#return "ADMINS">
	<#elseif level == "4">
		<#return "OWNERS">
	</#if>
</#function>
<#-- @formatter:on -->