from mcp.server.fastmcp import FastMCP
import subprocess

# Create MCP server instance
mcp = FastMCP("Shell Server")


@mcp.tool()
def terminal_tool(command: str) -> str:
    """
    Run a terminal command and return the output.
    
    Args:
        command: The shell command to execute.
    """
    try:
        result = subprocess.run(
            command,
            shell=True,
            capture_output=True,
            text=True,
            check=False
        )
        return result.stdout + result.stderr
    except Exception as e:
        return str(e)

if __name__ == "__main__":
    # Use stdio transport (default) for Docker interactive mode
    mcp.run()

