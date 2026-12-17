<#include "procedures.java.ftl">
public ${name}Procedure() {
	MiscEvents.COMMAND_EXECUTE.register((source, command, arguments) -> {
		Entity entity = source.getEntity();
		if (entity != null) {
			<#assign dependenciesCode>
				<@procedureDependenciesCode dependencies, {
					"x": "entity.getX()",
					"y": "entity.getY()",
					"z": "entity.getZ()",
					"world": "entity.level()",
					"entity": "entity",
					"command": "command",
					"arguments": "arguments"
				}/>
			</#assign>
			execute(${dependenciesCode});
		}
		boolean result = eventResult;
		eventResult = true;
		return result;
	});
}
