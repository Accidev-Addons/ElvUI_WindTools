local W, F, E, L = unpack((select(2, ...))) ---@type WindTools, Functions, ElvUI, LocaleTable
local RM = W:NewModule("RectangleMinimap", "AceEvent-3.0", "AceHook-3.0") ---@class RectangleMinimap : AceModule, AceEvent-3.0, AceHook-3.0
local M = E:GetModule("Minimap")

local _G = _G
local abs = abs
local pairs = pairs
local select = select

local InCombatLockdown = InCombatLockdown
local Minimap = _G.Minimap

local LOCATION_HEIGHT = 22

function RM:SetHereBeDragonsPinShown(pin, isShown)
	local forceShown = not self.db or not self.db.enable or not self.db.fixHereBeDragons
	if isShown or forceShown then
		if pin.__windHidden then
			pin:SetAlpha(1, true)
			pin.__windHidden = nil
		end
	else
		if not pin.__windHidden then
			pin:SetAlpha(0, true)
			pin.__windHidden = true
		end
	end
end

function RM:HereBeDragonsPinsFix()
	if self.hereBeDragonsPinsFixed or not self.db or not self.db.fixHereBeDragons then
		return
	end

	local lib = _G.LibStub("HereBeDragons-Pins-2.0", true)
	if not lib or not lib.updateFrame or not lib.activeMinimapPins then
		return
	end

	local OnUpdate = lib.updateFrame.GetScript and lib.updateFrame:GetScript("OnUpdate")
	if not OnUpdate then
		return
	end

	self:SecureHookScript(lib.updateFrame, "OnUpdate", function()
		local minimapCenterY = lib.Minimap and select(2, lib.Minimap:GetCenter())
		if not minimapCenterY or not self.effectiveHeight then
			return
		end

		local halfHeightLimit = self.effectiveHeight / 2 - self.db.pinHidingTolerance
		for pin in pairs(lib.activeMinimapPins) do
			if pin and pin.IsObjectType and pin:IsObjectType("Frame") then
				if not self:IsHooked(pin, "SetAlpha") then
					self:SecureHook(pin, "SetAlpha", function(_pin, _, skipFlag)
						if not skipFlag and _pin.__windHidden then
							_pin:SetAlpha(0, true)
						end
					end)
				end

				if not self:IsHooked(pin, "Show") then
					self:SecureHook(pin, "Show", function()
						if pin.__windHidden then
							pin:SetAlpha(0, true)
						end
					end)
				end

				local pinCenterY = select(2, pin:GetCenter())
				if pinCenterY then
					self:SetHereBeDragonsPinShown(pin, abs(pinCenterY - minimapCenterY) <= halfHeightLimit)
				end
			end
		end
	end)

	self.hereBeDragonsPinsFixed = true
end

function RM:ChangeShape()
	if not self.db or not M.Initialized then
		return
	end

	if InCombatLockdown() then
		self:RegisterEvent("PLAYER_REGEN_ENABLED", "ChangeShape")
		return
	end

	self:UnregisterEvent("PLAYER_REGEN_ENABLED")

	local holder = M.MapHolder
	local panel = _G.MinimapPanel

	-- Resize the Minimap frame itself to a real rectangle instead of keeping it square
	-- and cropping it with a band mask. This way the map is rendered into the actual
	-- rectangular shape and the frame corners match the visible area.
	local heightPct = self.db.enable and self.db.heightPercentage or 1
	local newHeight = E.MinimapSize * heightPct

	local mmOffset = E.PixelMode and 1 or 3
	local mmScale = E.db.general.minimap.scale
	local locationPanel = M.LocationPanel
	local aboveSize = locationPanel:IsShown() and (E:Scale(LOCATION_HEIGHT) - E:Scale(1)) or 0

	self.effectiveHeight = newHeight
	self:UpdateMiniMapHolderAndMover(aboveSize)

	if panel:IsShown() then
		panel:ClearAllPoints()
		panel:Point("TOPLEFT", Minimap, "BOTTOMLEFT", -E.Border, E.PixelMode and 0 or -3)
		panel:Point("BOTTOMRIGHT", Minimap, "BOTTOMRIGHT", E.Border, -23)
	end

	Minimap:SetClampedToScreen(true)
	Minimap:SetClampRectInsets(0, 0, 0, 0)
	Minimap:ClearAllPoints()
	Minimap:Point("TOPRIGHT", holder, -mmOffset / mmScale, -mmOffset / mmScale - aboveSize)
	Minimap:Size(E.MinimapSize, newHeight)

	-- A plain square mask keeps the whole rectangular frame visible (no band cropping).
	-- When the module is disabled, restore the shape ElvUI would use.
	if self.db.enable then
		Minimap:SetMaskTexture([[Interface\ChatFrame\ChatFrameBackground]])
	else
		M:SetMinimapMask(not M.db.circle)
	end

	Minimap:SetHitRectInsets(0, 0, 0, 0)

	Minimap.backdrop:ClearAllPoints()
	Minimap.backdrop:SetOutside(Minimap, mmOffset, mmOffset)

	locationPanel:ClearAllPoints()
	locationPanel:Point("BOTTOMLEFT", Minimap, "TOPLEFT", -E.Border, E.PixelMode and 0 or 3)
	locationPanel:Point("TOPRIGHT", Minimap, "TOPRIGHT", E.Border, LOCATION_HEIGHT)

	if Minimap.location and not locationPanel:IsShown() then
		Minimap.location:ClearAllPoints()
		Minimap.location:Point("TOP", Minimap, 0, -4)
	end

	-- ElvUI anchors the minimap icons to the corners of the Minimap frame; since the
	-- frame is now rectangular they land on the visible edges, so re-apply their positions.
	M:UpdateIcons()

	self:HereBeDragonsPinsFix()
end

function RM:UpdateMiniMapHolderAndMover(aboveSize)
	local panel = _G.MinimapPanel
	local holder = M.MapHolder
	local mover = _G.MinimapMover
	local scale = E.db.general.minimap.scale

	local mWidth, mHeight = _G.Minimap:GetWidth(), self.effectiveHeight
	local bWidth, bHeight = E:Scale(E.PixelMode and 2 or 6), E:Scale(E.PixelMode and 2 or 8)
	local panelSize, joinPanel = (panel:IsShown() and panel:GetHeight()) or E:Scale(E.PixelMode and 1 or -1), E:Scale(1)
	local HEIGHT, WIDTH = (mHeight * scale) + (panelSize - joinPanel) + aboveSize, mWidth * scale

	holder:Size(WIDTH + bWidth, HEIGHT + bHeight)
	mover:Size(WIDTH + bWidth, HEIGHT + bHeight)
end

function RM:SetUpdateHook()
	if not self.initialized and M.Initialized then
		self:SecureHook(M, "SetGetMinimapShape", "ChangeShape")
		self:SecureHook(M, "UpdateSettings", "ChangeShape")
		self.initialized = true
	end

	self:ChangeShape()
end

function RM:Initialize()
	self.db = E.db.WT.maps.rectangleMinimap
	if not self.db or not self.db.enable or not M.Initialized then
		return
	end

	F.TaskManager:AfterLogin(self.SetUpdateHook, self)
end

function RM:ProfileUpdate()
	self.db = E.db.WT.maps.rectangleMinimap

	if not self.db then
		return
	end

	if self.db.enable then
		self:SetUpdateHook()
	elseif self.initialized then
		self:ChangeShape()
	end
end

W:RegisterModule(RM:GetName())
