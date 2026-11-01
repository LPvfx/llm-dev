# MCP servers for DCCs and creative apps

MCP lets Claude Code drive an app directly: run tools in it, query its scene,
grab viewport captures. It goes beyond writing scripts for you to paste. This
list is updated by the weekly radar (see vfx-toolkit `radar/`).

Each entry links to the project. Install commands change often, so follow the
README at the link. Generally it's a plugin or bridge inside the app, plus:

```bash
claude mcp add --scope user <name> -- <command from the server's README>
claude mcp list      # check it connected
```

> **Safety.** Most of these run model-written Python inside the app with your
> user's permissions, unsandboxed. Use throwaway scenes and never point them at
> production files or studio networks. Several community servers have had CVEs.
> Prefer official servers and pin versions.

| app | server | maturity | notes |
|---|---|---|---|
| ComfyUI | [Comfy-Org/comfy-mcp](https://github.com/Comfy-Org/comfy-mcp) ([docs](https://docs.comfy.org/agent-tools/local)) | **official**, new (2026) | Run and validate workflows, inspect nodes and models, fetch outputs. Pairs with comfy-cloud through the tunnel. |
| Blender | Blender Lab official MCP | **official**, v1.0 (Apr 2026) | Needs Blender 5.1+. Backend of Anthropic's Blender connector. Its README recommends a VM. [Comparison](https://www.strayspark.studio/blog/official-blender-mcp-server-comparison-2026) |
| Blender | "MCP for Blender" (ahujasid, community) | mature, very popular | Had 4 CVEs in 2026. Prefer the official server. |
| Unreal 5.8 | Epic first-party plugin | experimental | Minimal toolset; the API is still changing. [Notes](https://www.strayspark.studio/blog/epic-official-mcp-plugin-ue5-8-vs-third-party) |
| Houdini | [tmdag/houdini-mcp](https://github.com/tmdag/houdini-mcp) | very early | H22, about 190 tools, Solaris "stage" profile, Hydra viewport capture. Linux-tested only. Good base to fork. |
| Houdini | [JTCHE/houdini-mcp](https://github.com/JTCHE/houdini-mcp), [eliiik/houdini-mcp](https://github.com/eliiik/houdini-mcp) | experimental | Smaller alternatives. No official SideFX server yet. |
| TouchDesigner | [8beeeaaat/touchdesigner-mcp](https://github.com/8beeeaaat/touchdesigner-mcp) | community, the most usable | MIT, `.tox` bridge, best docs. [Guide](https://mcp.directory/blog/touchdesigner-mcp-complete-guide-2026) |
| Nuke | [Pimpolo123/nuke-mcp](https://github.com/Pimpolo123/nuke-mcp), [fxphd/nuke_mcp](https://github.com/fxphd/nuke_mcp) | experimental | 57 tools: node graph, 3D, deep, tracking, render. |
| DaVinci Resolve | [samuelgursky/davinci-resolve-mcp](https://github.com/samuelgursky/davinci-resolve-mcp) | community | Most-cited Resolve server; the free Resolve has limited scripting. |

## Day-one suggestion

1. **TouchDesigner MCP**, free and the most usable. Try "build me a feedback network driven by audio".
2. **Official Blender MCP**, in a scratch scene.
3. **Comfy MCP**, once comfy-cloud is up, so Claude can build and run workflows directly.
