local GlobalAddonName = ...
---@class AliasesNamespace
local AliasesNamespace = select(2, ...)

local issecretvalue = issecretvalue or function() return false end
local function isBackendAvailable(name)
	return C_AddOns.GetAddOnEnableState(name, AliasesNamespace.charName) ~= 0 and
		C_AddOns.IsAddOnLoadable(name, AliasesNamespace.charName)
end

local addonName = "WeakAuras"
for _, candidate in ipairs({"M33kAuras", "ForeverAuras", "WeakAuras"}) do
	if isBackendAvailable(candidate) then
		addonName = candidate
		break
	end
end

local module = AliasesNamespace:NewModule("weakauras", {
	name = addonName,
	desc = AliasesNamespace.L["Changes names formatted by WeakAuras, M33kAuras or ForeverAuras"],
	addonName = addonName,
})

function AliasesNamespace.HookWeakAuras()
	if isBackendAvailable(module.addonName) then
		EventUtil.ContinueOnAddOnLoaded(module.addonName, function()
			local WeakAuras = _G[module.addonName]
			if not WeakAuras then return end

			local RG_UnitName = AliasesNamespace.RG_UnitName
			local UnitName = AliasesNamespace.UnitName

			if WeakAuras.GetName then
				WeakAuras.GetName = function(name)
					if not name or issecretvalue(name) then return name end

					return RG_ALTS_DB[name] or RG_UnitName(name) or name
				end
			end

			if WeakAuras.UnitName then
				WeakAuras.UnitName = function(unit)
					if not unit or issecretvalue(unit) then return end

					local name, realm = UnitName(unit)

					if not name then return end

					return RG_UnitName(unit) or name, realm
				end
			end

			if WeakAuras.GetUnitName then
				WeakAuras.GetUnitName = function(unit, showServerName)
					if not unit then return end

					if not UnitIsPlayer(unit) then
						return GetUnitName(unit)
					end

					local name = UnitNameUnmodified(unit)
					local nameRealm = GetUnitName(unit, showServerName)
					local suffix = AliasesNamespace.REGIONAL_NAMES_ENABLED and "" or nameRealm:match(".+(%s%(%*%))") or nameRealm:match(".+(%-.+)") or ""

					return string.format("%s%s", RG_UnitName(unit) or name, suffix)
				end
			end

			if WeakAuras.UnitFullName then
				WeakAuras.UnitFullName = function(unit)
					if not unit then return end

					local name, realm = UnitFullName(unit)

					if not name then return end

					return RG_UnitName(unit) or name, realm
				end
			end

			AliasesNamespace.debugPrint(module.addonName .. " HOOKED")
			AliasesNamespace.hookedModules["weakauras"] = true
		end)
	end
end
