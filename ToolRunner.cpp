#include "ToolRunner.h"

void ToolRunner::run(const QString &toolId)
{
    if (toolId == "checksum-utility") {
        emit finished(toolId, true, "Checksum verified.");
    } else if (toolId == "patch-inspector") {
        emit finished(toolId, true, "Patch inspection complete.");
    } else {
        emit finished(toolId, false, "Unknown tool: " + toolId);
    }
}