local W, F, E, L = unpack((select(2, ...))) ---@type WindTools, Functions, ElvUI, LocaleTable
local S = W.Modules.Skins ---@type Skins
local UF = E:GetModule("UnitFrames")

local CreateFrame = CreateFrame

function S:ElvUI_UnitFrames_SkinCastBar(_, frame)
	if not frame or not frame.Castbar or not frame.Castbar.backdrop or not frame.db or not frame.db.castbar then
		return
	end

	local db = frame.db.castbar

	if not frame.Castbar.windShadowBackdrop then
		frame.Castbar.windShadowBackdrop = CreateFrame("Frame", nil, frame.Castbar)
		frame.Castbar.windShadowBackdrop:SetFrameStrata(frame.Castbar.backdrop:GetFrameStrata())
		frame.Castbar.windShadowBackdrop:SetFrameLevel(frame.Castbar.backdrop:GetFrameLevel() or 1)
	end

	local windBg = frame.Castbar.windShadowBackdrop
	local iconBg = frame.Castbar.ButtonIcon.bg
	local mode
	if db.iconAttached then
		mode = frame.ORIENTATION == "RIGHT" and "AttachRight" or "AttachLeft"
	else
		mode = "NotAttach"
	end

	if mode == "NotAttach" then
		if windBg.mode ~= mode then
			-- Icon shadow
			self:CreateShadow(frame.Castbar.ButtonIcon.bg)
			if frame.Castbar.ButtonIcon.bg.shadow then
				frame.Castbar.ButtonIcon.bg.shadow:Show()
			end

			-- Bar shadow
			windBg:ClearAllPoints()
			windBg:SetAllPoints(frame.Castbar.backdrop)
			windBg.mode = mode
		end
	elseif windBg.mode ~= mode then
		-- Disable icon shadow
		if frame.Castbar.ButtonIcon.bg.shadow then
			frame.Castbar.ButtonIcon.bg.shadow:Hide()
		end

		windBg:ClearAllPoints()
		if mode == "AttachRight" then
			-- |--------------- Time Bar ---------------|-- Icon --|
			-- |---------------- windShadowBackdrop ----------------|
			windBg:Point("TOPLEFT", frame.Castbar.backdrop, "TOPLEFT")
			windBg:Point("BOTTOMLEFT", frame.Castbar.backdrop, "BOTTOMLEFT")
			windBg:Point("TOPRIGHT", iconBg, "TOPRIGHT")
			windBg:Point("BOTTOMRIGHT", iconBg, "BOTTOMRIGHT")
		else
			-- |-- Icon --| ---------------- Time Bar ---------------|
			-- |---------------- windShadowBackdrop -----------------|
			windBg:Point("TOPRIGHT", frame.Castbar.backdrop, "TOPRIGHT")
			windBg:Point("BOTTOMRIGHT", frame.Castbar.backdrop, "BOTTOMRIGHT")
			windBg:Point("TOPLEFT", iconBg, "TOPLEFT")
			windBg:Point("BOTTOMLEFT", iconBg, "BOTTOMLEFT")
		end
		windBg.mode = mode
	end

	self:CreateShadow(windBg)
end

function S:ElvUI_CastBars()
	if not E.private.unitframe.enable then
		return
	end
	if not (E.private.WT.skins.elvui.enable and E.private.WT.skins.elvui.castBars) then
		return
	end

	if not self:IsHooked(UF, "Configure_Castbar") then
		self:SecureHook(UF, "Configure_Castbar", "ElvUI_UnitFrames_SkinCastBar")
	end
end

S:AddCallback("ElvUI_CastBars")
