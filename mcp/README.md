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
| Unreal 5.9 | Epic first-party Unreal MCP + Unreal Assistant ([5.9 notes](https://dev.epicgames.com/documentation/unreal-engine/unreal-engine-5-9-release-notes), [release coverage](https://radiancefields.com/unreal-engine-5-9-ships-experimental-gaussian-splats)) | **official**, experimental, **in the 5.9 release** (~10 Dec 2026) | In the shipping 5.9, Unreal MCP (Experimental) **launches automatically with the editor**, so turn it off or restrict allowed origins in projects that matter. Unreal Assistant works with Claude Code, Codex, Cursor or OpenCode. The rest is as in the November Preview: a big step from 5.8. MCP server settings (port, allowed origins, protocol version), an **MCP Client** toolset for external servers, a Toolset Registry to limit what agents can use, a Knowledge Base, and Assistant access levels (Ask/Read/Edit/Auto/Full). Claude Code is a selectable agent. Unreal Canvas Bridge exposes Movie Render Graph as MCP tools. Epic says the preview was largely agent-written and parts are prototypes, so use a scratch project and keep access at Ask or Read. |
| 3ds Max 2027.3 | Autodesk integrated MCP server ([CG Channel](https://www.cgchannel.com/?p=180392)) | **official** (Autodesk), tech preview (Nov 2026) | Connects Max to external agents (Claude or ChatGPT are named). Runs MAXScript; safeguards are script preview, a sandbox mode, or turning off write access entirely. Sits beside Autodesk Assistant's "Do work for me" preview (Safe Mode on by default, one undo step per action). Windows only, so not usable on the Mac. Keep write access off until it's out of preview. |
| Unreal 5.8 | Epic first-party plugin | experimental | Minimal toolset; the API is still changing. [Notes](https://www.strayspark.studio/blog/epic-official-mcp-plugin-ue5-8-vs-third-party) |
| Houdini | [tmdag/houdini-mcp](https://github.com/tmdag/houdini-mcp) | very early | H22, about 190 tools, Solaris "stage" profile, Hydra viewport capture. Linux-tested only. Good base to fork. |
| Houdini | [healkeiser/fxhoudinimcp](https://github.com/healkeiser/fxhoudinimcp) | community, active | MIT. 188 tools, 8 resources, 9 prompts. CI-tested on 20.5, 21.0 and 22.0.368. Install docs for macOS, Windows and Linux. **The best Mac option for H22 right now.** No tagged releases, so pin a commit. |
| Houdini | [dcc-mcp/dcc-mcp-houdini](https://github.com/dcc-mcp/dcc-mcp-houdini/releases) | community, frequent releases (v0.45.0, Oct 2026) | Part of the DCC-MCP family. About 296 typed tools, including HDA management, Solaris AOVs and EXR denoise. Fast-moving, so pin a version. |
| Houdini | [JTCHE/houdini-mcp](https://github.com/JTCHE/houdini-mcp) ([PyPI `houdini-mcp-server`](https://pypi.org/project/houdini-mcp-server/)) | community, beta, v0.8.2 (16 Dec 2026) | MIT. Houdini 20.5–22. Tool groups: Read, Edit, Run (cook/render/PDG), See (viewport capture), offline Docs, and Session, which **can start a headless hython**, so it's useful for agent jobs with no GUI. Plugin plus a TCP server on localhost:9877. `execute` runs arbitrary Python: save first and pin the version. Not affiliated with SideFX. |
| Houdini | [eliiik/houdini-mcp](https://github.com/eliiik/houdini-mcp) | experimental | Smaller alternative. |
| Houdini | SideFX Apex Script MCP server ([JPR](https://www.jonpeddie.com/news/sidefx-and-nvidia-bring-mcp-powered-ai-agents-to-houdini-22s-rigging-workflow-at-siggraph-2026/)) | **official** (SideFX), preview only | Part of the Apex Script Comfort Package for H22: VS Code extension, Python panel, and an MCP server with a validator for APEX rigging code. Shown at the H22 launch with NVIDIA; headed to SideFX Labs but not released yet. Narrow scope (rigging), not a general Houdini server. |
| TouchDesigner | [TouchDesigner/TDMCP](https://github.com/TouchDesigner/TDMCP) ([post](https://derivative.ca/community-post/derivative-tdmcp-mcp-server-touchdesigner-beta/75406)) | **official** (Derivative), public beta, v1.1.64 (11 Dec 2026) | One `.tox` serving MCP on localhost. Since 1.1.64 every tool is titled and every non-read-only tool is marked destructive (`get_docs` marked as reaching outside the machine), so Claude Code can prompt on writes only; 1.1.59 was the last feature release for TD 2025 builds. 26 tools: create, wire and edit ops; sample CHOP/TOP/SOP/POP/DAT live; render an op to an image; cook profiling; docs lookup. Agent skills live in [TDMCPSkills](https://github.com/TouchDesigner/TDMCPSkills). Needs TD 2025.33070+. "Shared Use" licence: free to use, not to redistribute. |
| TouchDesigner | [8beeeaaat/touchdesigner-mcp](https://github.com/8beeeaaat/touchdesigner-mcp) | community | MIT, `.tox` bridge, good docs. Superseded by TDMCP for most uses. [Guide](https://mcp.directory/blog/touchdesigner-mcp-complete-guide-2026) |
| Nuke | [Pimpolo123/nuke-mcp](https://github.com/Pimpolo123/nuke-mcp), [fxphd/nuke_mcp](https://github.com/fxphd/nuke_mcp) | experimental | 57 tools: node graph, 3D, deep, tracking, render. |
| DaVinci Resolve | Built-in MCP server (Resolve Studio 21.1+) | **official** (Blackmagic), Studio only | Supports Claude Code. Analyses projects, organises media, adjusts settings, batch-renders. 21.2 extends the assistant to Color and Fusion. [21.1 notes](https://www.cined.com/davinci-resolve-21-1-released-ai-assistant-integration-via-mcp-individual-hdr-trims-and-python-scripting-moves-to-studio/) |
| DaVinci Resolve | [samuelgursky/davinci-resolve-mcp](https://github.com/samuelgursky/davinci-resolve-mcp) | community | Most-cited community server. From 21.1, advanced Python scripting is Studio only, so expect it to need Studio as well. |

## Day-one suggestion

1. **Derivative TDMCP**, the official server. Try "build me a feedback network driven by audio" and let it render the TOP back to check its own work.
2. **Official Blender MCP**, in a scratch scene.
3. **Comfy MCP**, once comfy-cloud is up, so Claude can build and run workflows directly.
