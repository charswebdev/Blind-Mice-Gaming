local addonName, LPL = ...

LPL.ActionBarCursor = {
    pending = nil,
    wowCursorPickup = false,
}

local codec = LPL.ActionBarCodec

local pickupFrame

local function EnsurePickupFrame()
    if pickupFrame then
        return pickupFrame
    end

    pickupFrame = CreateFrame("Frame", "LPLActionBarPickupCursor", UIParent)
    pickupFrame:SetFrameStrata("TOOLTIP")
    pickupFrame:SetFrameLevel(200)
    pickupFrame:SetSize(33, 33)
    pickupFrame:EnableMouse(false)
    pickupFrame:Hide()

    local border = pickupFrame:CreateTexture(nil, "BACKGROUND")
    border:SetPoint("TOPLEFT", pickupFrame, "TOPLEFT", -2, 2)
    border:SetPoint("BOTTOMRIGHT", pickupFrame, "BOTTOMRIGHT", 2, -2)
    border:SetColorTexture(0, 0, 0, 0.65)

    local icon = pickupFrame:CreateTexture(nil, "ARTWORK")
    icon:SetPoint("TOPLEFT", pickupFrame, "TOPLEFT", 1, -1)
    icon:SetPoint("BOTTOMRIGHT", pickupFrame, "BOTTOMRIGHT", -1, 1)
    pickupFrame.icon = icon

    pickupFrame:SetScript("OnUpdate", function(self)
        local pending = LPL.ActionBarCursor.pending
        if pending and pending.useWowCursor and GetCursorInfo and not GetCursorInfo() then
            LPL.ActionBarCursor.pending = nil
            LPL.ActionBarCursor.wowCursorPickup = false
            self:Hide()
            return
        end
        local x, y = GetCursorPosition()
        local scale = UIParent:GetEffectiveScale()
        self:ClearAllPoints()
        self:SetPoint("CENTER", UIParent, "BOTTOMLEFT", x / scale, y / scale)
    end)

    return pickupFrame
end

function LPL.ActionBarCursor:ShowPickupVisual(action)
    if not action or not action.type then
        self:HidePickupVisual()
        return
    end

    local iconTexture = codec:ResolveActionDisplay(action, false)
    if not iconTexture then
        self:HidePickupVisual()
        return
    end

    local frame = EnsurePickupFrame()
    frame:SetAlpha(1)
    frame.icon:SetTexture(iconTexture)
    frame:Show()
end

function LPL.ActionBarCursor:HidePickupVisual()
    if pickupFrame then
        pickupFrame:Hide()
    end
end

function LPL.ActionBarCursor:Clear()
    self.pending = nil
    self.wowCursorPickup = false
    self:HidePickupVisual()
    if ClearCursor then
        ClearCursor()
    end
end

function LPL.ActionBarCursor:HasPickup()
    local pending = self.pending
    if not pending then
        return false
    end
    if pending.useWowCursor and GetCursorInfo and not GetCursorInfo() then
        self.pending = nil
        self:HidePickupVisual()
        return false
    end
    return true
end

function LPL.ActionBarCursor:IsPendingFrom(slotID, isPet)
    local pending = self.pending
    if not pending then
        return false
    end
    return pending.sourceSlot == slotID and pending.sourceIsPet == isPet
end

function LPL.ActionBarCursor:PickupFromDraft(draftSet, slotID, isPet)
    local action = codec:GetStoredAction(draftSet, slotID, isPet)
    if not action or not action.type then
        return false
    end
    self.pending = {
        action = CopyTable(action),
        sourceSlot = slotID,
        sourceIsPet = isPet,
    }
    codec:ClearSlotAction(draftSet, slotID, isPet)

    -- Keep the source slot on the pending pickup so a drop on another filled
    -- slot can swap. The game cursor is also set when the client allows it.
    if LPL.ActionBarActivate and LPL.ActionBarActivate.PickupAction then
        LPL.ActionBarActivate:PickupAction(action)
        if GetCursorInfo and GetCursorInfo() then
            self.pending.useWowCursor = true
            self.wowCursorPickup = true
            local frame = EnsurePickupFrame()
            frame:SetAlpha(0)
            frame:Show()
            return true
        end
    end

    self.pending.useWowCursor = false
    local frame = EnsurePickupFrame()
    frame:SetAlpha(1)
    self:ShowPickupVisual(self.pending.action)
    return true
end

function LPL.ActionBarCursor:HoldDisplaced(action)
    if not action or not action.type then
        return
    end
    self.pending = {
        action = CopyTable(action),
    }
    self.wowCursorPickup = false
    if LPL.ActionBarActivate and LPL.ActionBarActivate.PickupAction then
        LPL.ActionBarActivate:PickupAction(action)
        if GetCursorInfo and GetCursorInfo() then
            self.pending = nil
            self.wowCursorPickup = true
            self:HidePickupVisual()
            return
        end
    end
    self:ShowPickupVisual(action)
end

function LPL.ActionBarCursor:PlaceOnSlot(draftSet, slotID, isPet)
    self:HasPickup()

    local newAction
    local sourceSlot
    local sourceIsPet

    if self.pending then
        newAction = CopyTable(self.pending.action)
        sourceSlot = self.pending.sourceSlot
        sourceIsPet = self.pending.sourceIsPet
        self.pending = nil
        self.wowCursorPickup = false
        self:HidePickupVisual()
        if ClearCursor then
            ClearCursor()
        end
    else
        if isPet then
            newAction = codec:BuildPetActionTableFromCursor()
            if not newAction then
                newAction = codec:BuildActionTableFromCursor()
                if newAction and newAction.type == "spell" then
                    newAction = {
                        type = "petspell",
                        id = newAction.id,
                        spellID = newAction.id,
                        icon = newAction.icon,
                        name = newAction.name,
                    }
                end
            end
        else
            newAction = codec:BuildActionTableFromCursor()
        end
        if not newAction or not newAction.type then
            return false
        end
        if ClearCursor then
            ClearCursor()
        end
    end

    local oldDest = codec:GetStoredAction(draftSet, slotID, isPet)
    local sameSlot = sourceSlot == slotID and sourceIsPet == isPet
    codec:SetSlotAction(draftSet, slotID, isPet, newAction)

    if sourceSlot and not sameSlot then
        if oldDest and oldDest.type then
            codec:SetSlotAction(draftSet, sourceSlot, sourceIsPet, oldDest)
        else
            codec:ClearSlotAction(draftSet, sourceSlot, sourceIsPet)
        end
        return true
    end

    -- A spell, item, or macro from the game lands in this slot.
    -- The icon that was here is picked up so it can be dropped somewhere else.
    if not sameSlot and oldDest and oldDest.type then
        self:HoldDisplaced(oldDest)
    end

    return true
end

function LPL.ActionBarCursor:CanEdit()
    if InCombatLockdown and InCombatLockdown() then
        return false, "Cannot edit action bars in combat."
    end
    return true
end
