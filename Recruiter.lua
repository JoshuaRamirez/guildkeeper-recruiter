-- Recruiter.lua
-- GuildKeeper Recruiter: a GuildKeeper plugin. GuildKeeper holds the code; this folder only switches on recruiting
-- (GuildKeeper.Activate, GuildKeeper/Core/Core.lua). Switching on what is already on changes nothing, so this
-- folder can be ticked beside any other GuildKeeper plugin. Design:
-- docs/design/2026-11-28-guildkeeper-fat-core-thin-shells.md.

local ADDON = ...
local GK = rawget(_G, "GuildKeeper")
if not (type(GK) == "table" and type(GK.Activate) == "function") then return end -- no GuildKeeper: nothing to switch on

for _, capability in ipairs({ "recruiting" }) do
	GK.Activate(capability, ADDON)
end
