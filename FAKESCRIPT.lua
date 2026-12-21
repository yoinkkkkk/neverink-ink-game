13:16:38 -- [PB ALWAYS RESOLVE V4] ========== START ==========
13:16:38 -- [PB ALWAYS RESOLVE V4] placeId=122764594952227 jobId=22f86bbb-8225-485c-a62e-10a1e0b3a841 isClient=true player=ink_lov2
13:16:38 -- [PB ALWAYS RESOLVE V4] targets=172 skippedByLimit=0
13:16:38 -- [PB ALWAYS RESOLVE V4] ServerScriptService visibleScriptDescendants=0
13:16:38 -- [PB ALWAYS RESOLVE V4] ServerStorage visibleScriptDescendants=0
13:16:38 -- [PB ALWAYS RESOLVE V4] PROGRESS 1/172 Players.ink_lov2.PlayerScripts.cf label=live-main-combat-client
13:16:38 -- [PB ALWAYS RESOLVE V4] PRIMARY_HIT Players.ink_lov2.PlayerScripts.cf bytes=871616 AlwaysResolveHits=3 relatedHits=199
13:16:38 -- [PB ALWAYS RESOLVE V4] --- ALWAYSRESOLVE CONTEXT Players.ink_lov2.PlayerScripts.cf #1 keys=AlwaysResolve range=21069-23269 ---
13:16:38 -- [PB ALWAYS RESOLVE V4] d

                u68:StopLayer(4)
                u68:StopLayer(3)

                if v1 then
                    u68:PlayAnim("ButterflyHold", true)
                    u68:PlayAnim("ButterflyEquip", true)

                    return
                end

                Ru()
            end
        end
    end

    function u17.SetButterfly(a1) -- Line: 4; upvalues: Rq (val)
        Rq()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(Ru)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(Rq)
    Ru()
    Rq()
end

da.SetKarambit = u17.SetKarambit
u2514.SetKarambit = u17.SetKarambit
da.SetButterfly = u17.SetButterfly
u2514.SetButterfly = u17.SetButterfly

if u2058 then
    u2058.HvHCombat = u17
end

local u3070 = {
    NoSpread = false,
    RapidFire = false,
    UnhitableHitboxes = false,
    AlwaysResolve = false,
    InfWallbang = false,
    InfAmmo = false,
    X2Bhop = false,
}
u17.AdminModifiers = u3070

do
    local function v15(a1) -- Line: 4
        return {
            Enabled = a1,
            Ragebot = true,
            SilentAim = true,
            AutoScope = true,
            AutoStop = true,
            AutoStopOptions = {Early = true, IfAir = false, FullStop = true, MoveBetweenShoots = false},
            DoubleTap = false,
            DoubleTapActive = false,
            DoubleTapKey = "NONE",
            DoubleTapMode = "Toggle",
            TargetSelection = "Highest damage",
            Hitchance = 50,
            MinDmg = false,
            MinDmgValue = 10,
            OverrideMinDmg = false,
            OverrideMinDmgActive = false,
            OverrideMinDmgKey = "NONE",
            OverrideMinDmgMode = "Toggle",
            OverrideMinDmgValue = 20,
            BAim = false,
            BAimActive = false,
            BAimKey = "NONE",
            BAimMode = "Always",
            BAimTargetMode = "If lethal",
            SafePoint = false,
            SafePointActive = false,
            SafePointKey = "NONE",
            SafePointMode = "Always",
            SafePointTargetMode = "Prefer",
            SafePointHitparts = {"Head", "Chest", "Stomach"},
            Hitparts = {
                H
13:16:38 -- [PB ALWAYS RESOLVE V4] --- ALWAYSRESOLVE CONTEXT Players.ink_lov2.PlayerScripts.cf #2 keys=u3070.AlwaysResolve range=312266-314472 ---
13:16:38 -- [PB ALWAYS RESOLVE V4] adSyncCrosshair(a1)

                if v1 ~= "" then
                    local v2 = es.Deserialize(v1)

                    if u2818 then
                        u2818(v2)
                    end
                end
            end
        )

        u1452.RegisterHandler(
            SV_ADMIN_SYNC,
            function(a1, a2)
                -- Line: 4
                -- upvalues: ReadAdminSync (val), u3070 (upval), u2085 (upval), LocalPlayer (upval)
                if a2 < 2 then
                    return
                end

                local v1, v2, v3, v4 = ReadAdminSync(a1)
                u3070.NoSpread = bit32.band(v1, 1) ~= 0
                u3070.FriendlyFire = bit32.band(v1, 512) ~= 0
                u3070.RapidFire = bit32.band(v1, 2) ~= 0
                u3070.UnhitableHitboxes = bit32.band(v1, 4) ~= 0
                u3070.AlwaysResolve = bit32.band(v1, 8) ~= 0
                u3070.InfWallbang = bit32.band(v1, 16) ~= 0
                u3070.InfAmmo = bit32.band(v1, 32) ~= 0
                u3070.X2Bhop = bit32.band(v1, 64) ~= 0

                u2085.SetInfWallbang(u3070.InfWallbang)
                LocalPlayer:SetAttribute("EffectiveMods", v1)
                LocalPlayer:SetAttribute("AdminRole", v4)
                LocalPlayer:SetAttribute("ServerVisualizers", v2)
                LocalPlayer:SetAttribute("AdminStateMask", v3)
            end
        )

        u1452.RegisterHandler(
            SV_ANNOUNCE,
            function(a1, a2) -- Line: 4; upvalues: ReadServerAnnounce (val), di (val)
                if a2 < 6 then
                    return
                end

                local v1, v2, v3, v4, v5 = ReadServerAnnounce(a1)

                if v5 ~= "" and di and di.Show then
                    di.Show({
                        Scope = v1,
                        Duration = v2,
                        Style = v3,
                        Sender = v4,
                        Text = v5,
                    })
                end
            end
        )

        u2752.OnClientEvent:Connect(function(a1) -- Line: 4; upvalues: u1452 (upval)
            if typeof(a1) ~= "buffer" then
                return
            end

            local
13:16:38 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT Players.ink_lov2.PlayerScripts.cf #1 keys=AntiAim range=8388-13934 ---
13:16:38 -- [PB ALWAYS RESOLVE V4] nd

local EnumToId = eh.EnumToId
local IdToEnum = eh.IdToEnum
local u2958 = require(u1748:WaitForChild("en"))
local u2980 = true
local u3002 = false
local u3024 = true
local u3046 = false
local u3068 = false
local u409 = false
local u410 = 0

u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)

local u419 = false
local u420 = nil

local function RB(a1)
    -- Line: 4
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u2316 (val)
    -- upvalues: u2980 (ref), u3002 (ref), u3068 (ref), u420 (ref), u1934 (val)
    local v1, v2, v3
    u419 = false
    local v4 = if not u2058 or u2058.Overrides.Yaw == nil then
        u410
    else
        math.round((math.deg(u2058.Overrides.Yaw)))
    local YawModifier_2 = if not u2058 or u2058.Overrides.YawModifier == nil then
        u17 and u17.AntiAimYawModifier
    else
        if type(u2058.Overrides.YawModifier) ~= "string" then
            u17 and u17.AntiAimYawModifier
        else
            u2058.Overrides.YawModifier
    local v5 = 0

    if YawModifier_2 == "Center" or YawModifier_2 == "Jitter" then
        v5 = 1
    elseif YawModifier_2 == "Offset" then
        v5 = 2
    elseif YawModifier_2 == "Random" then
        v5 = 3
    elseif YawModifier_2 == "Spin" then
        v5 = 4
    elseif YawModifier_2 == "3-Way" then
        v5 = 5
    elseif YawModifier_2 == "5-Way" then
        v5 = 6
    end

    local FakeLagLimit = if not u2058 then
        if not u2058 then
            if not u17 then 0 else if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
        else
            if not u2058.IsFakeLagActive() then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                u2058.GetFakeLagLimit()
    else
        if not u2058.GetConfiguredFakeLagLimit then
            if not u2058 then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                if not u2058.IsFakeLagActive() then
                    if not u17 then
                        0
                    else
                        if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
                else
                    u2058.GetFakeLagLimit()
        else
            u2058.GetConfiguredFakeLagLimit()
    local v6 = u17 and u17.DoubleTapIsCharging == true
    local v7 = u17 and u17.GetFakeDuckActive and u17.GetFakeDuckActive() or false

    if not u17 then
        v3 = false
    else
        v3 = true

        if u17.AntiAimAtTargets ~= true then
            v3 = false
        end
    end

    local AntiAimYawModifierOffset = u17 and u17.AntiAimYawModifierOffset or 0
    local v8 = u17 and u17.AutoStop == true
    local AutoStopOptions = v8

    if AutoStopOptions then
        AutoStopOptions = false

        if u17.RagebotWantsAutoStop == true then
            AutoStopOptions = u17.AutoStopOptions and u17.AutoStopOptions.IfAir == true
        end
    end

    local v9 = u3024 or v8
    v8 = u3046 or AutoStopOptions == true

    u2316.SetMovementOptions(u2980, u3002, v9, v8, u3068)
    u2316.SetFakeLagUi(FakeLagLimit)

    local v10 = if not u2058 then 0 else u2058.GetFakePitchAngle()
    local v11 = if not u2058 then 0 else u2058.GetRollAngle()
    local format = string.format
    local v12 = tostring(u2980)
    local v13 = tostring(u3002)
    local v14 = tostring(v9)
    local v15 = tostring(if not u2058 then u409 else u2058.IsYawActive())
    local v16 = tostring(v8)
    local v17 = tostring(v3)
    local v18 = tostring(v6)
    local v19 = tostring(v7)
    local v20 = u3068
    local v21 = format("%s_%s_%s_%s_%d_%s_%s_%d_%d_%d_%s_%s_%d_%d_%d_%s", v12, v13, v14, v15, v4, v16, v17, v5, AntiAimYawModifierOffset, FakeLagLimit, v18, v19, if not u2058 then 0 else u2058.GetExtendedAngles(), v10, v11, (tostring(v20)))

    if a1 == true then
        u420 = nil
    end

    if not a1 and v21 == u420 then
        return
    end

    u420 = v21
    u1934.SendMoveConfig(u2980, u3002, v9, v1, v4, v8, v3, v5, AntiAimYawModifierOffset, FakeLagLimit, v6, v7, v2, v10, v11, u3068)
end

local function u2795(a1, a2) -- Line: 4; upvalues: RB (val), u420 (ref), u419 (ref)
    if a1 == true then
        RB(a2)
        return
    end

    if a2 == true then
        u420 = nil
    end

    if not u419 then
        u419 = true
        task.defer(RB)
    end
end

if u2058 then
    u2058.SyncMoveConfig = u2795
end

function u2514.SetBhopEnabled(a1)
    -- Line: 4
    -- upvalues: u2980 (ref), u2316 (val), u3002 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u2980 = true
    u2316.SetMovementOptions(true, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.GetBhopEnabled() -- Line: 4
    return true
end

function u2514.SetWasdStrafeEnabled(a1)
    -- Line: 4
    -- upvalues: u3002 (ref), u2316 (val), u2980 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3002 = a1
    u2316.SetMovementOptions(u2980, a1, u3024, u3046, u3068)
    u2795()
end

function u2514.GetWasdStrafeEnabled() -- Line: 4; upvalues: u3002 (ref)
    return u3002
end

function u2514.SetFastStopEnabled(a1)
    -- Line: 4
    -- upvalues: u3024 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3024 = a1
    u2316.SetMovementOptions(u2980, u3002, a1, u3046, u3068)
    u2795()
end

function u2514.GetFastStopEnable
13:16:38 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT Players.ink_lov2.PlayerScripts.cf #2 keys=AntiAim,BodyYaw,Freestanding range=15029-19716 ---
13:16:38 -- [PB ALWAYS RESOLVE V4]  PeekAssistIsRetreating = false,
        PeekMarkerPart = nil,
        PeekAssistColorInactive = Color3.fromRGB(80, 160, 255),
        PeekAssistColorActive = Color3.fromRGB(255, 120, 60),
        PeekAssistSize = 3.5,
        PeekAssistTransparency = 0.2,
        TargetSelection = "Highest damage",
        Hitchance = 0,
        MinDmg = false,
        MinDmgValue = 0,
        OverrideMinDmg = false,
        OverrideMinDmgActive = false,
        OverrideMinDmgValue = 0,
        BAim = false,
        BAimActive = false,
        BAimKey = "NONE",
        BAimMode = "Always",
        BAimTargetMode = "If lethal",
        SafePoint = false,
        SafePointActive = false,
        SafePointKey = "NONE",
        SafePointMode = "Always",
        SafePointTargetMode = "Prefer",
        SafePointHitparts = {"Head", "Chest", "Stomach"},
        AntiAimEngine = u2058,
        RageEngine = u2061,
        AntiAimPitch = "Disabled",
        CurrentLocalAntiAimPitch = 0,
        AntiAimYaw = false,
        AntiAimYawOffset = 0,
        AntiAimAtTargets = false,
        AntiAimYawModifier = "Disabled",
        AntiAimYawModifierOffset = 0,
        CurrentLocalAntiAimYaw = 0,
        LastRagebotSlotId = nil,
        Hitparts = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        Multipoints = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        MultipointScale = 0,
        FakeLag = false,
        FakeLagLimit = 14,
        FakeLagVariability = 0,
        ShowFake = false,
        FakeLagVisualizer = false,
        Backtrack = false,
        BacktrackTicks = 4,
        Manuals = false,
        ActiveManual = nil,
        ManualIndicators = false,
        ManualIndicatorsOffset = 80,
        ManualIndicatorsScale = 1,
        LastSentPos = Vector3.new(0, 0, 0),
        LastSentYaw = 0,
        LastSentFeetYaw = 0,
        LastSentFakeFeetYaw = nil,
        LastSentFakeTwist = nil,
        LastSentPitch = nil,
        LaggedFeetYaw = 0,
        LaggedFakeFeetYaw = nil,
        LaggedFakeTwist = nil,
        LaggedPitch = nil,
        FakeLagChoking = false,
        FakeLagUnchokeTriggered = false,
        ChokedAnimDuration = 0,
        FlushChokedPackets = nil,
        UnchokeFakeLag = nil,
        PendingShot = false,
        PendingShotYaw = nil,
        PendingShotPitch = nil,
        NoViewmodelBob = false,
        VMScale = 0.2,
        NoRecoil = false,
        BodyYaw = false,
        BodyYawInverter = false,
        BodyYawLeftLimit = 84,
        BodyYawRightLimit = 84,
        BodyYawFreestandingMode = "Off",
        BodyYawFreestanding = false,
        FreestandingDisableModifiers = false,
        FreestandingInverter = nil,
        FreestandingYaw = nil,
        FreestandingDebugData = nil,
        BodyYawOptions = {Jitter = false, RandomizeJitter = false, AntiBruteforce = false, AvoidOverlap = false},
        BodyYawAntiBruteforceInvert = false,
        BodyYawAntiBruteforceLastHitTime = 0,
        BodyYawJitterState = false,
        BodyYawJitterNextTime = 0,
        TriggerAntiBruteforce = nil,
        DoubleTap = false,
        DoubleTapActive = false,
        DoubleTapChargedTicks = 0,
        DoubleTapIsCharging = false,
        DoubleTapShifting = false,
        DoubleTapRechargeCooldownTicks = 0,
        DoubleTapKey = "NONE",
        DoubleTapMode = "Toggle",
        DoubleTapKeybind = nil,
        ExecuteDoubleTapShift = nil,
        ResetDoubleTap = nil,
        SetDoubleTapActive = nil,
        FakeDuck = false,
        FakeDuckActive = false,
        FakeDuckKey = "NONE",
        FakeDuckMode = "Hold",
        FakeDuckKeybind = nil,
        SetFakeDuckActive = nil,
        GetFakeDuckActive = nil,
        SyncMoveConfig = nil,
        Knifebot = false,
        Karambit = false,
        Butterfly = false,
        SmoothCamFollow = false,
        SmoothCamFollowAmount = 50,
        CurrentRagebotTargetSlot = nil,
    }
    v1.LastRagebotSlotId = nil

    return v1
end)()
u17.SyncMoveConfig = u2795
u2514.HvHCombat = u17

if da then
    da.HvHCombat = u17
end

do
    local function Ru()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref)
        local v1 = LocalPlayer:GetAttribute("Karambit") == true
        u17.Karambit = v1

        if u1934 and u1934.SendSetKarambit then
  
13:16:38 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT Players.ink_lov2.PlayerScripts.cf #3 keys=Resolve range=21075-23275 ---
13:16:38 -- [PB ALWAYS RESOLVE V4]              u68:StopLayer(4)
                u68:StopLayer(3)

                if v1 then
                    u68:PlayAnim("ButterflyHold", true)
                    u68:PlayAnim("ButterflyEquip", true)

                    return
                end

                Ru()
            end
        end
    end

    function u17.SetButterfly(a1) -- Line: 4; upvalues: Rq (val)
        Rq()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(Ru)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(Rq)
    Ru()
    Rq()
end

da.SetKarambit = u17.SetKarambit
u2514.SetKarambit = u17.SetKarambit
da.SetButterfly = u17.SetButterfly
u2514.SetButterfly = u17.SetButterfly

if u2058 then
    u2058.HvHCombat = u17
end

local u3070 = {
    NoSpread = false,
    RapidFire = false,
    UnhitableHitboxes = false,
    AlwaysResolve = false,
    InfWallbang = false,
    InfAmmo = false,
    X2Bhop = false,
}
u17.AdminModifiers = u3070

do
    local function v15(a1) -- Line: 4
        return {
            Enabled = a1,
            Ragebot = true,
            SilentAim = true,
            AutoScope = true,
            AutoStop = true,
            AutoStopOptions = {Early = true, IfAir = false, FullStop = true, MoveBetweenShoots = false},
            DoubleTap = false,
            DoubleTapActive = false,
            DoubleTapKey = "NONE",
            DoubleTapMode = "Toggle",
            TargetSelection = "Highest damage",
            Hitchance = 50,
            MinDmg = false,
            MinDmgValue = 10,
            OverrideMinDmg = false,
            OverrideMinDmgActive = false,
            OverrideMinDmgKey = "NONE",
            OverrideMinDmgMode = "Toggle",
            OverrideMinDmgValue = 20,
            BAim = false,
            BAimActive = false,
            BAimKey = "NONE",
            BAimMode = "Always",
            BAimTargetMode = "If lethal",
            SafePoint = false,
            SafePointActive = false,
            SafePointKey = "NONE",
            SafePointMode = "Always",
            SafePointTargetMode = "Prefer",
            SafePointHitparts = {"Head", "Chest", "Stomach"},
            Hitparts = {
                Head = 
13:16:38 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT Players.ink_lov2.PlayerScripts.cf #4 keys=AntiAim range=36283-39488 ---
13:16:38 -- [PB ALWAYS RESOLVE V4]   v9 = nil

        for i6, i7 in u538, v8, v9 do
            v1 = Multipoints_2[i7] == true
            Multipoints[i7] = v1
        end

        Multipoints.UpperTorso = if Multipoints_2.UpperTorso == nil then
            Multipoints_2.Torso == true
        else
            Multipoints_2.UpperTorso == true
        Multipoints.LowerTorso = if Multipoints_2.LowerTorso == nil then
            Multipoints_2.Torso == true
        else
            Multipoints_2.LowerTorso == true
        local UpperTorso_2 = Multipoints.UpperTorso or Multipoints.LowerTorso
        Multipoints.Torso = UpperTorso_2
        v3 = u17
        local MultipointScale = v7.MultipointScale or Global.MultipointScale or 50
        v3.MultipointScale = MultipointScale

        u2795()
    end
end

u2514.SyncActiveCombatConfig = u17.SyncActiveCombatConfig

function u17.SetAntiAimPitch(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.AntiAimPitch = a1 or "Disabled"
    u2058.SetPitch(a1)

    if u17.ResetDeltaSentCache then
        u17.ResetDeltaSentCache()
    end

    u2795()
end

function u17.GetAntiAimPitch() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetPitch()
end

function u17.SetAntiAimFakePitch(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetFakePitchMode(a1)
    u2795()
end

function u17.GetAntiAimFakePitch() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFakePitchMode()
end

u2514.SetAntiAimFakePitch = u17.SetAntiAimFakePitch
u2514.GetAntiAimFakePitch = u17.GetAntiAimFakePitch

function u17.SetAntiAimFakePitchAngle(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetFakePitchAngle(a1)
    u2795()
end

function u17.GetAntiAimFakePitchAngle() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFakePitchAngle()
end

u2514.SetAntiAimFakePitchAngle = u17.SetAntiAimFakePitchAngle
u2514.GetAntiAimFakePitchAngle = u17.GetAntiAimFakePitchAngle

function u17.SetAntiAimExtendedAnglesEnabled(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetExtendedAnglesEnabled(a1)
    u2795()
end

function u17.GetAntiAimExtendedAnglesEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetExtendedAnglesEnabled()
end

u2514.SetAntiAimExtendedAnglesEnabled = u17.SetAntiAimExtendedAnglesEnabled
u2514.GetAntiAimExtendedAnglesEnabled = u17.GetAntiAimExtendedAnglesEnabled

function u17.SetAntiAimExtendedAngles(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetExtendedAngles(a1)
    u2795()
end

function u17.GetAntiAimExtendedAngles() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetExtendedAngles()
end

u2514.SetAntiAimExtendedAngles = u17.SetAntiAimExtendedAngles
u2514.GetAntiAimExtendedAngles = u17.GetAntiAimExtendedAngles

function u17.SetAntiAimRoll(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetRollAngle(a1)
    u2795()
end

function u17.GetAntiAimRoll() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetRollAngle()
end

u2514.SetAntiAimRoll = u17.SetAntiAimRoll
u2514.GetAntiAimRoll = u17.GetAntiAimRoll

function u2514.SetAntiAimYawEnabled(a1) -- Line: 4; upvalues: u409 (ref), u17 (ref), u2058 (val), u2795 (ref)
    u409 = a1
    u17.AntiAimYaw = a1

    u2058.SetYawEnabled(a
13:16:38 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT Players.ink_lov2.PlayerScripts.cf #5 keys=BodyYaw,GetBodyYaw,Freestanding,Resolver,GetResolve range=44914-53358 ---
13:16:38 -- [PB ALWAYS RESOLVE V4] lues: u17 (ref), u2795 (ref)
    u17.FakeDuck = a1 == true

    if not u17.FakeDuck then
        u17.SetFakeDuckActive(false)

        if u17.FakeDuckKeybind and u17.FakeDuckKeybind.SetActive then
            u17.FakeDuckKeybind:SetActive(false, true)
        end

        u2795(true)
    end
end

function u17.GetFakeDuckEnabled() -- Line: 4; upvalues: u17 (ref)
    return u17.FakeDuck == true
end

function u17.SetFakeDuckActive(a1) -- Line: 4; upvalues: u17 (ref), u2795 (ref)
    local FakeDuckActive = u17.FakeDuckActive
    u17.FakeDuckActive = a1 == true

    if FakeDuckActive ~= u17.FakeDuckActive then
        u2795(true)
    end
end

function u17.GetFakeDuckActive() -- Line: 4; upvalues: u17 (ref)
    local v1 = false

    if u17.FakeDuck == true then
        v1 = u17.FakeDuckActive == true
    end

    return v1
end

function u17.SetBodyYawEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.BodyYaw = a1 == true
    u2058.SetBodyYawEnabled(a1)
    u2795()
end

function u17.GetBodyYawEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetBodyYawEnabled()
end

function u17.SetBodyYawInverter(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.BodyYawInverter = a1 == true
    u2058.SetBodyYawInverter(a1)
    u2795()
end

function u17.GetBodyYawInverter() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetBodyYawInverter()
end

function u17.SetBodyYawLeftLimit(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    local v1 = math.clamp(math.floor(a1 or 84), 0, 84)
    u17.BodyYawLeftLimit = v1

    u2058.SetBodyYawLimits(v1, u17.BodyYawRightLimit or 84)
    u2795()
end

function u17.GetBodyYawLeftLimit() -- Line: 4; upvalues: u2058 (val)
    return (u2058.GetBodyYawLimits())
end

function u17.SetBodyYawRightLimit(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    local v1 = math.clamp(math.floor(a1 or 84), 0, 84)
    u17.BodyYawRightLimit = v1

    u2058.SetBodyYawLimits(u17.BodyYawLeftLimit or 84, v1)
    u2795()
end

function u17.GetBodyYawRightLimit() -- Line: 4; upvalues: u2058 (val)
    local v1
    _, v1 = u2058.GetBodyYawLimits()

    return v1
end

function u17.SetBodyYawFreestanding(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    u17.BodyYawFreestanding = a1 == true
    u2058.SetFreestanding(a1)

    if not a1 then
        if u17.BodyYawFreestandingMode == "Off" or not u17.BodyYaw then
            u17.FreestandingInverter = nil
            u17.FreestandingYaw = nil
            u2058.State.FreestandingInverter = nil
            u2058.State.FreestandingYaw = nil
        end
    end
end

function u17.GetBodyYawFreestanding() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFreestanding()
end

function u17.SetBodyYawFreestandingMode(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    u17.BodyYawFreestandingMode = a1 or "Off"
    u2058.SetFreestandingMode(a1)

    if a1 == "Off" and not u17.BodyYawFreestanding then
        u17.FreestandingInverter = nil
        u2058.State.FreestandingInverter = nil
    end
end

function u17.GetBodyYawFreestandingMode() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFreestandingMode()
end

function u17.SetFreestandingDisableModifiers(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    u17.FreestandingDisableModifiers = a1 == true
    u2058.SetFreestandingDisableModifiers(a1)
end

function u17.GetFreestandingDisableModifiers() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFreestandingDisableModifiers()
end

function u17.SetBodyYawOptions(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    if typeof(a1) == "table" then
        u17.BodyYawOptions = {
            Jitter = a1.Jitter == true,
            RandomizeJitter = a1["Randomize Jitter"] == true,
            AntiBruteforce = a1["Anti bruteforce"] == true,
            AvoidOverlap = a1["Avoid Overlap"] == true,
        }
        u2058.SetBodyYawOptions(u17.BodyYawOptions)
    end
end

function u17.GetBodyYawOptions() -- Line: 4; upvalues: u2058 (val)
    local v1 = u2058.GetBodyYawOptions()
    return {
        Jitter = v1.Jitter == true,
        ["Randomize Jitter"] = v1.RandomizeJitter == true,
        ["Anti bruteforce"] = v1.AntiBruteforce == true,
        ["Avoid Overlap"] = v1.AvoidOverlap == true,
    }
end

function u17.GetBodyYawOptionsList() -- Line: 4; upvalues: u17 (ref)
    local v1 = {}
    local BodyYawOptions = u17.BodyYawOptions or {}

    if BodyYawOptions.Jitter then
        table.insert(v1, "Jitter")
    end

    if BodyYawOptions.RandomizeJitter then
        table.insert(v1, "Randomize Jitter")
    end

    if BodyYawOptions.AntiBruteforce then
        table.insert(v1, "Anti bruteforce")
    end

    if BodyYawOptions.AvoidOverlap then
        table.insert(v1, "Avoid Overlap")
    end

    return v1
end

function u17.TriggerAntiBruteforce() -- Line: 4; upvalues: u17 (ref)
    local BodyYawOptions = u17.BodyYawOptions

    if u17.BodyYaw and BodyYawOptions and BodyYawOptions.AntiBruteforce then
        local v1 = os.clock()

        if v1 - (u17.BodyYawAntiBruteforceLastHitTime or 0) < 0.25 then
            return
        end

        u17.BodyYawAntiBruteforceLastHitTime = v1
        u17.BodyYawAntiBruteforceInvert = not (u17.BodyYawAntiBruteforceInvert == true)
    end
end

function u17.SetResolverEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    u17.Resolver = a1 == true

    if u2061 and u2061.SetResolverEnabled then
        u2061.SetResolverEnabled(a1)
    end
end

function u17.GetResolverEnabled() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverEnabled then
        return u2061.GetResolverEnabled()
    end

    return u17.Resolver == true
end

function u17.SetResolverMode(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    u17.ResolverMode = a1 or "Brute-force"

    if u2061 and u2061.SetResolverMode then
        u2061.SetResolverMode(a1)
    end
end

function u17.GetResolverMode() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverMode then
        return u2061.GetResolverMode()
    end

    return u17.ResolverMode or "Brute-force"
end

function u17.SetResolverMissLimit(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    local v1 = math.clamp(math.floor(a1 or 2), 1, 5)
    u17.ResolverMissLimit = v1

    if u2061 and u2061.SetResolverMissLimit then
        u2061.SetResolverMissLimit(v1)
    end
end

function u17.GetResolverMissLimit() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverMissLimit then
        return u2061.GetResolverMissLimit()
    end

    return u17.ResolverMissLimit or 2
end

function u17.SetResolverBaimAfterMisses(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    local v1 = math.clamp(math.floor(a1 or 0), 0, 5)
    u17.ResolverBaimAfterMisses = v1

    if u2061 and u2061.SetResolverBaimAfterMisses then
        u2061.SetResolverBaimAfterMisses(v1)
    end
end

function u17.GetResolverBaimAfterMisses() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverBaimAfterMisses then
        return u2061.GetResolverBaimAfterMisses()
    end

    return u17.ResolverBaimAfterMisses or 2
end

u67 = da.LocalInventory or require(u1748:WaitForChild("ax")).New(9)
da.LocalInventory = u67
u2514.localInventory = u67

if not u67:GetItem(3) then
    u67:SetItem(
        3,
        {
            Id = "Knife",
            Name = "Knife",
            Slot = 3,
            Category = "Melee",
            Ammo = 0,
            Reserve = 0,
        }
    )
end

if u67:GetEquippedSlot() == 0 then
    u67:EquipSlot(3)
end

local Characters = workspace:WaitForChild("Characters")
u17.FsRaycastParams = RaycastParams.new()
u17.FsRaycastParams.FilterType = Enum.RaycastFilterType.Exclude
u17.FsRaycastParams.RespectCanCollide = false
u17.FsRaycastParams.IgnoreWater = true

do
    local v16 = workspace:FindFirstChild("GhostFolder")

    if not v16 then
        v16 = Instance.new("Folder")
        v16.Name = "GhostFolder"
        v16.Parent = workspace
    end

    local v17 = {Characters, v16}
    local v18 = workspace:FindFirstChild("fe")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("BulletHoles")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("PlayerChams")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = CurrentCamera:FindFirstChild("VMTempStorag
13:16:38 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT Players.ink_lov2.PlayerScripts.cf #6 keys=CalculateFreestanding range=58398-61225 ---
13:16:38 -- [PB ALWAYS RESOLVE V4] alse

                    if Attribute_2 ~= "None" then
                        v1 = false

                        if Attribute_2 ~= "" then
                            v1 = Attribute_2 == Attribute
                        end
                    end
                end

                return v1
            end

            return false
        end

        return false
    end

    function u17.GetAtTargetsYaw(a1, a2, a3)
        -- Line: 4
        -- upvalues: u2058 (val), u17 (ref), u3189 (val), u3134 (ref), at (val), da (val), u3176 (val), u3184 (val)
        local v1, v2 = u2058.GetAtTargetsYaw(a1, a2, a3, u17.CurrentRagebotTargetSlot, u3189, u3134, at, da.IsDead, da.Health, u3176, u3184, u17.TargetSelection)

        if v2 then
            u17.CurrentRagebotTargetSlot = nil
        end

        return v1
    end

    function u17.CalculateFreestanding(a1, a2, a3, a4, a5)
        -- Line: 4
        -- upvalues: u2058 (val), u17 (ref), u3189 (val), u3134 (ref), u3176 (val), u3184 (val), da (val)
        local CalculateFreestanding = u2058.CalculateFreestanding
        local FsRaycastParams = u17.FsRaycastParams
        local CurrentRagebotTargetSlot = u17.CurrentRagebotTargetSlot
        local v1 = u3134
        local IsDead = da.IsDead
        local Health = da.Health
        local v2 = u17.BodyYawFreestanding == true
        local v3 = true

        if u17.BodyYaw ~= true then
            v3 = u2058.IsBodyYawActive()
        end

        return CalculateFreestanding(a1, a2, a3, a4, a5, FsRaycastParams, CurrentRagebotTargetSlot, u3189, v1, u3176, u3184, IsDead, Health, v2, v3, u17.BodyYawFreestandingMode or "Off", u17.CurrentLocalAntiAimPitch, u17.BodyYawLeftLimit, u17.BodyYawRightLimit, u17.GetAtTargetsYaw)
    end

    local u3211 = {
        Knife = "KnifeAttack",
        HE = "HEThrow",
        Molotov = "MolotovThrow",
        Zeus = "ZeusShoot",
        C4 = "C4Plant",
    }
    local u3212 = {Knife = "KnifeInspect", Zeus = "ZeusInspect", C4 = "C4Inspect"}
    local u1586 = {}
    local v20 = nil
    local v21 = nil

    for i6, i7 in eh.Weapons, v20, v21 do
        v1 = i7.Animations

        if v1 then
            if not u3211[i6] and v1.Shoot then
                u3211[i6] = v1.Shoot
            end

            if not u3212[i6] and v1.Inspect then
                u3212[i6] = v1.Inspect
            end

            if not u1586[i6] and v1.Reload then
                u1586[i6] = v1.Reload
            end
        end
    end

    local u1266 = {}
    local u1267 = false
    local u1268 = 0
    local u1269 = 0
    local u1270 = false
    local u1271 = 0
    local u1272 = 0
    local u1273 = false
    local u1274 = 0
    local u1275 = 0

    function da.GetEquippedItem() -- Line: 4; upvalues: u67 (ref)
        if u67 then
            return (u67:GetEquippedItem())
 
13:16:38 -- [PB ALWAYS RESOLVE V4] RELATED_CONTEXTS_OMITTED Players.ink_lov2.PlayerScripts.cf count=18
13:16:38 -- [PB ALWAYS RESOLVE V4] PROGRESS 2/172 StarterPlayer.StarterPlayerScripts.cf label=starter-main-combat-client
13:16:39 -- [PB ALWAYS RESOLVE V4] PRIMARY_HIT StarterPlayer.StarterPlayerScripts.cf bytes=871620 AlwaysResolveHits=3 relatedHits=199
13:16:39 -- [PB ALWAYS RESOLVE V4] --- ALWAYSRESOLVE CONTEXT StarterPlayer.StarterPlayerScripts.cf #1 keys=AlwaysResolve range=21073-23273 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] d

                u68:StopLayer(4)
                u68:StopLayer(3)

                if v1 then
                    u68:PlayAnim("ButterflyHold", true)
                    u68:PlayAnim("ButterflyEquip", true)

                    return
                end

                Ru()
            end
        end
    end

    function u17.SetButterfly(a1) -- Line: 4; upvalues: Rq (val)
        Rq()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(Ru)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(Rq)
    Ru()
    Rq()
end

da.SetKarambit = u17.SetKarambit
u2514.SetKarambit = u17.SetKarambit
da.SetButterfly = u17.SetButterfly
u2514.SetButterfly = u17.SetButterfly

if u2058 then
    u2058.HvHCombat = u17
end

local u3070 = {
    NoSpread = false,
    RapidFire = false,
    UnhitableHitboxes = false,
    AlwaysResolve = false,
    InfWallbang = false,
    InfAmmo = false,
    X2Bhop = false,
}
u17.AdminModifiers = u3070

do
    local function v15(a1) -- Line: 4
        return {
            Enabled = a1,
            Ragebot = true,
            SilentAim = true,
            AutoScope = true,
            AutoStop = true,
            AutoStopOptions = {Early = true, IfAir = false, FullStop = true, MoveBetweenShoots = false},
            DoubleTap = false,
            DoubleTapActive = false,
            DoubleTapKey = "NONE",
            DoubleTapMode = "Toggle",
            TargetSelection = "Highest damage",
            Hitchance = 50,
            MinDmg = false,
            MinDmgValue = 10,
            OverrideMinDmg = false,
            OverrideMinDmgActive = false,
            OverrideMinDmgKey = "NONE",
            OverrideMinDmgMode = "Toggle",
            OverrideMinDmgValue = 20,
            BAim = false,
            BAimActive = false,
            BAimKey = "NONE",
            BAimMode = "Always",
            BAimTargetMode = "If lethal",
            SafePoint = false,
            SafePointActive = false,
            SafePointKey = "NONE",
            SafePointMode = "Always",
            SafePointTargetMode = "Prefer",
            SafePointHitparts = {"Head", "Chest", "Stomach"},
            Hitparts = {
                H
13:16:39 -- [PB ALWAYS RESOLVE V4] --- ALWAYSRESOLVE CONTEXT StarterPlayer.StarterPlayerScripts.cf #2 keys=u3070.AlwaysResolve range=312270-314476 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] adSyncCrosshair(a1)

                if v1 ~= "" then
                    local v2 = es.Deserialize(v1)

                    if u2818 then
                        u2818(v2)
                    end
                end
            end
        )

        u1452.RegisterHandler(
            SV_ADMIN_SYNC,
            function(a1, a2)
                -- Line: 4
                -- upvalues: ReadAdminSync (val), u3070 (upval), u2085 (upval), LocalPlayer (upval)
                if a2 < 2 then
                    return
                end

                local v1, v2, v3, v4 = ReadAdminSync(a1)
                u3070.NoSpread = bit32.band(v1, 1) ~= 0
                u3070.FriendlyFire = bit32.band(v1, 512) ~= 0
                u3070.RapidFire = bit32.band(v1, 2) ~= 0
                u3070.UnhitableHitboxes = bit32.band(v1, 4) ~= 0
                u3070.AlwaysResolve = bit32.band(v1, 8) ~= 0
                u3070.InfWallbang = bit32.band(v1, 16) ~= 0
                u3070.InfAmmo = bit32.band(v1, 32) ~= 0
                u3070.X2Bhop = bit32.band(v1, 64) ~= 0

                u2085.SetInfWallbang(u3070.InfWallbang)
                LocalPlayer:SetAttribute("EffectiveMods", v1)
                LocalPlayer:SetAttribute("AdminRole", v4)
                LocalPlayer:SetAttribute("ServerVisualizers", v2)
                LocalPlayer:SetAttribute("AdminStateMask", v3)
            end
        )

        u1452.RegisterHandler(
            SV_ANNOUNCE,
            function(a1, a2) -- Line: 4; upvalues: ReadServerAnnounce (val), di (val)
                if a2 < 6 then
                    return
                end

                local v1, v2, v3, v4, v5 = ReadServerAnnounce(a1)

                if v5 ~= "" and di and di.Show then
                    di.Show({
                        Scope = v1,
                        Duration = v2,
                        Style = v3,
                        Sender = v4,
                        Text = v5,
                    })
                end
            end
        )

        u2752.OnClientEvent:Connect(function(a1) -- Line: 4; upvalues: u1452 (upval)
            if typeof(a1) ~= "buffer" then
                return
            end

            local
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT StarterPlayer.StarterPlayerScripts.cf #1 keys=AntiAim range=8392-13938 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] nd

local EnumToId = eh.EnumToId
local IdToEnum = eh.IdToEnum
local u2958 = require(u1748:WaitForChild("en"))
local u2980 = true
local u3002 = false
local u3024 = true
local u3046 = false
local u3068 = false
local u409 = false
local u410 = 0

u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)

local u419 = false
local u420 = nil

local function RB(a1)
    -- Line: 4
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u2316 (val)
    -- upvalues: u2980 (ref), u3002 (ref), u3068 (ref), u420 (ref), u1934 (val)
    local v1, v2, v3
    u419 = false
    local v4 = if not u2058 or u2058.Overrides.Yaw == nil then
        u410
    else
        math.round((math.deg(u2058.Overrides.Yaw)))
    local YawModifier_2 = if not u2058 or u2058.Overrides.YawModifier == nil then
        u17 and u17.AntiAimYawModifier
    else
        if type(u2058.Overrides.YawModifier) ~= "string" then
            u17 and u17.AntiAimYawModifier
        else
            u2058.Overrides.YawModifier
    local v5 = 0

    if YawModifier_2 == "Center" or YawModifier_2 == "Jitter" then
        v5 = 1
    elseif YawModifier_2 == "Offset" then
        v5 = 2
    elseif YawModifier_2 == "Random" then
        v5 = 3
    elseif YawModifier_2 == "Spin" then
        v5 = 4
    elseif YawModifier_2 == "3-Way" then
        v5 = 5
    elseif YawModifier_2 == "5-Way" then
        v5 = 6
    end

    local FakeLagLimit = if not u2058 then
        if not u2058 then
            if not u17 then 0 else if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
        else
            if not u2058.IsFakeLagActive() then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                u2058.GetFakeLagLimit()
    else
        if not u2058.GetConfiguredFakeLagLimit then
            if not u2058 then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                if not u2058.IsFakeLagActive() then
                    if not u17 then
                        0
                    else
                        if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
                else
                    u2058.GetFakeLagLimit()
        else
            u2058.GetConfiguredFakeLagLimit()
    local v6 = u17 and u17.DoubleTapIsCharging == true
    local v7 = u17 and u17.GetFakeDuckActive and u17.GetFakeDuckActive() or false

    if not u17 then
        v3 = false
    else
        v3 = true

        if u17.AntiAimAtTargets ~= true then
            v3 = false
        end
    end

    local AntiAimYawModifierOffset = u17 and u17.AntiAimYawModifierOffset or 0
    local v8 = u17 and u17.AutoStop == true
    local AutoStopOptions = v8

    if AutoStopOptions then
        AutoStopOptions = false

        if u17.RagebotWantsAutoStop == true then
            AutoStopOptions = u17.AutoStopOptions and u17.AutoStopOptions.IfAir == true
        end
    end

    local v9 = u3024 or v8
    v8 = u3046 or AutoStopOptions == true

    u2316.SetMovementOptions(u2980, u3002, v9, v8, u3068)
    u2316.SetFakeLagUi(FakeLagLimit)

    local v10 = if not u2058 then 0 else u2058.GetFakePitchAngle()
    local v11 = if not u2058 then 0 else u2058.GetRollAngle()
    local format = string.format
    local v12 = tostring(u2980)
    local v13 = tostring(u3002)
    local v14 = tostring(v9)
    local v15 = tostring(if not u2058 then u409 else u2058.IsYawActive())
    local v16 = tostring(v8)
    local v17 = tostring(v3)
    local v18 = tostring(v6)
    local v19 = tostring(v7)
    local v20 = u3068
    local v21 = format("%s_%s_%s_%s_%d_%s_%s_%d_%d_%d_%s_%s_%d_%d_%d_%s", v12, v13, v14, v15, v4, v16, v17, v5, AntiAimYawModifierOffset, FakeLagLimit, v18, v19, if not u2058 then 0 else u2058.GetExtendedAngles(), v10, v11, (tostring(v20)))

    if a1 == true then
        u420 = nil
    end

    if not a1 and v21 == u420 then
        return
    end

    u420 = v21
    u1934.SendMoveConfig(u2980, u3002, v9, v1, v4, v8, v3, v5, AntiAimYawModifierOffset, FakeLagLimit, v6, v7, v2, v10, v11, u3068)
end

local function u2795(a1, a2) -- Line: 4; upvalues: RB (val), u420 (ref), u419 (ref)
    if a1 == true then
        RB(a2)
        return
    end

    if a2 == true then
        u420 = nil
    end

    if not u419 then
        u419 = true
        task.defer(RB)
    end
end

if u2058 then
    u2058.SyncMoveConfig = u2795
end

function u2514.SetBhopEnabled(a1)
    -- Line: 4
    -- upvalues: u2980 (ref), u2316 (val), u3002 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u2980 = true
    u2316.SetMovementOptions(true, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.GetBhopEnabled() -- Line: 4
    return true
end

function u2514.SetWasdStrafeEnabled(a1)
    -- Line: 4
    -- upvalues: u3002 (ref), u2316 (val), u2980 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3002 = a1
    u2316.SetMovementOptions(u2980, a1, u3024, u3046, u3068)
    u2795()
end

function u2514.GetWasdStrafeEnabled() -- Line: 4; upvalues: u3002 (ref)
    return u3002
end

function u2514.SetFastStopEnabled(a1)
    -- Line: 4
    -- upvalues: u3024 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3024 = a1
    u2316.SetMovementOptions(u2980, u3002, a1, u3046, u3068)
    u2795()
end

function u2514.GetFastStopEnable
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT StarterPlayer.StarterPlayerScripts.cf #2 keys=AntiAim,BodyYaw,Freestanding range=15033-19720 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]  PeekAssistIsRetreating = false,
        PeekMarkerPart = nil,
        PeekAssistColorInactive = Color3.fromRGB(80, 160, 255),
        PeekAssistColorActive = Color3.fromRGB(255, 120, 60),
        PeekAssistSize = 3.5,
        PeekAssistTransparency = 0.2,
        TargetSelection = "Highest damage",
        Hitchance = 0,
        MinDmg = false,
        MinDmgValue = 0,
        OverrideMinDmg = false,
        OverrideMinDmgActive = false,
        OverrideMinDmgValue = 0,
        BAim = false,
        BAimActive = false,
        BAimKey = "NONE",
        BAimMode = "Always",
        BAimTargetMode = "If lethal",
        SafePoint = false,
        SafePointActive = false,
        SafePointKey = "NONE",
        SafePointMode = "Always",
        SafePointTargetMode = "Prefer",
        SafePointHitparts = {"Head", "Chest", "Stomach"},
        AntiAimEngine = u2058,
        RageEngine = u2061,
        AntiAimPitch = "Disabled",
        CurrentLocalAntiAimPitch = 0,
        AntiAimYaw = false,
        AntiAimYawOffset = 0,
        AntiAimAtTargets = false,
        AntiAimYawModifier = "Disabled",
        AntiAimYawModifierOffset = 0,
        CurrentLocalAntiAimYaw = 0,
        LastRagebotSlotId = nil,
        Hitparts = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        Multipoints = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        MultipointScale = 0,
        FakeLag = false,
        FakeLagLimit = 14,
        FakeLagVariability = 0,
        ShowFake = false,
        FakeLagVisualizer = false,
        Backtrack = false,
        BacktrackTicks = 4,
        Manuals = false,
        ActiveManual = nil,
        ManualIndicators = false,
        ManualIndicatorsOffset = 80,
        ManualIndicatorsScale = 1,
        LastSentPos = Vector3.new(0, 0, 0),
        LastSentYaw = 0,
        LastSentFeetYaw = 0,
        LastSentFakeFeetYaw = nil,
        LastSentFakeTwist = nil,
        LastSentPitch = nil,
        LaggedFeetYaw = 0,
        LaggedFakeFeetYaw = nil,
        LaggedFakeTwist = nil,
        LaggedPitch = nil,
        FakeLagChoking = false,
        FakeLagUnchokeTriggered = false,
        ChokedAnimDuration = 0,
        FlushChokedPackets = nil,
        UnchokeFakeLag = nil,
        PendingShot = false,
        PendingShotYaw = nil,
        PendingShotPitch = nil,
        NoViewmodelBob = false,
        VMScale = 0.2,
        NoRecoil = false,
        BodyYaw = false,
        BodyYawInverter = false,
        BodyYawLeftLimit = 84,
        BodyYawRightLimit = 84,
        BodyYawFreestandingMode = "Off",
        BodyYawFreestanding = false,
        FreestandingDisableModifiers = false,
        FreestandingInverter = nil,
        FreestandingYaw = nil,
        FreestandingDebugData = nil,
        BodyYawOptions = {Jitter = false, RandomizeJitter = false, AntiBruteforce = false, AvoidOverlap = false},
        BodyYawAntiBruteforceInvert = false,
        BodyYawAntiBruteforceLastHitTime = 0,
        BodyYawJitterState = false,
        BodyYawJitterNextTime = 0,
        TriggerAntiBruteforce = nil,
        DoubleTap = false,
        DoubleTapActive = false,
        DoubleTapChargedTicks = 0,
        DoubleTapIsCharging = false,
        DoubleTapShifting = false,
        DoubleTapRechargeCooldownTicks = 0,
        DoubleTapKey = "NONE",
        DoubleTapMode = "Toggle",
        DoubleTapKeybind = nil,
        ExecuteDoubleTapShift = nil,
        ResetDoubleTap = nil,
        SetDoubleTapActive = nil,
        FakeDuck = false,
        FakeDuckActive = false,
        FakeDuckKey = "NONE",
        FakeDuckMode = "Hold",
        FakeDuckKeybind = nil,
        SetFakeDuckActive = nil,
        GetFakeDuckActive = nil,
        SyncMoveConfig = nil,
        Knifebot = false,
        Karambit = false,
        Butterfly = false,
        SmoothCamFollow = false,
        SmoothCamFollowAmount = 50,
        CurrentRagebotTargetSlot = nil,
    }
    v1.LastRagebotSlotId = nil

    return v1
end)()
u17.SyncMoveConfig = u2795
u2514.HvHCombat = u17

if da then
    da.HvHCombat = u17
end

do
    local function Ru()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref)
        local v1 = LocalPlayer:GetAttribute("Karambit") == true
        u17.Karambit = v1

        if u1934 and u1934.SendSetKarambit then
  
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT StarterPlayer.StarterPlayerScripts.cf #3 keys=Resolve range=21079-23279 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]              u68:StopLayer(4)
                u68:StopLayer(3)

                if v1 then
                    u68:PlayAnim("ButterflyHold", true)
                    u68:PlayAnim("ButterflyEquip", true)

                    return
                end

                Ru()
            end
        end
    end

    function u17.SetButterfly(a1) -- Line: 4; upvalues: Rq (val)
        Rq()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(Ru)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(Rq)
    Ru()
    Rq()
end

da.SetKarambit = u17.SetKarambit
u2514.SetKarambit = u17.SetKarambit
da.SetButterfly = u17.SetButterfly
u2514.SetButterfly = u17.SetButterfly

if u2058 then
    u2058.HvHCombat = u17
end

local u3070 = {
    NoSpread = false,
    RapidFire = false,
    UnhitableHitboxes = false,
    AlwaysResolve = false,
    InfWallbang = false,
    InfAmmo = false,
    X2Bhop = false,
}
u17.AdminModifiers = u3070

do
    local function v15(a1) -- Line: 4
        return {
            Enabled = a1,
            Ragebot = true,
            SilentAim = true,
            AutoScope = true,
            AutoStop = true,
            AutoStopOptions = {Early = true, IfAir = false, FullStop = true, MoveBetweenShoots = false},
            DoubleTap = false,
            DoubleTapActive = false,
            DoubleTapKey = "NONE",
            DoubleTapMode = "Toggle",
            TargetSelection = "Highest damage",
            Hitchance = 50,
            MinDmg = false,
            MinDmgValue = 10,
            OverrideMinDmg = false,
            OverrideMinDmgActive = false,
            OverrideMinDmgKey = "NONE",
            OverrideMinDmgMode = "Toggle",
            OverrideMinDmgValue = 20,
            BAim = false,
            BAimActive = false,
            BAimKey = "NONE",
            BAimMode = "Always",
            BAimTargetMode = "If lethal",
            SafePoint = false,
            SafePointActive = false,
            SafePointKey = "NONE",
            SafePointMode = "Always",
            SafePointTargetMode = "Prefer",
            SafePointHitparts = {"Head", "Chest", "Stomach"},
            Hitparts = {
                Head = 
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT StarterPlayer.StarterPlayerScripts.cf #4 keys=AntiAim range=36287-39492 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]   v9 = nil

        for i6, i7 in u538, v8, v9 do
            v1 = Multipoints_2[i7] == true
            Multipoints[i7] = v1
        end

        Multipoints.UpperTorso = if Multipoints_2.UpperTorso == nil then
            Multipoints_2.Torso == true
        else
            Multipoints_2.UpperTorso == true
        Multipoints.LowerTorso = if Multipoints_2.LowerTorso == nil then
            Multipoints_2.Torso == true
        else
            Multipoints_2.LowerTorso == true
        local UpperTorso_2 = Multipoints.UpperTorso or Multipoints.LowerTorso
        Multipoints.Torso = UpperTorso_2
        v3 = u17
        local MultipointScale = v7.MultipointScale or Global.MultipointScale or 50
        v3.MultipointScale = MultipointScale

        u2795()
    end
end

u2514.SyncActiveCombatConfig = u17.SyncActiveCombatConfig

function u17.SetAntiAimPitch(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.AntiAimPitch = a1 or "Disabled"
    u2058.SetPitch(a1)

    if u17.ResetDeltaSentCache then
        u17.ResetDeltaSentCache()
    end

    u2795()
end

function u17.GetAntiAimPitch() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetPitch()
end

function u17.SetAntiAimFakePitch(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetFakePitchMode(a1)
    u2795()
end

function u17.GetAntiAimFakePitch() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFakePitchMode()
end

u2514.SetAntiAimFakePitch = u17.SetAntiAimFakePitch
u2514.GetAntiAimFakePitch = u17.GetAntiAimFakePitch

function u17.SetAntiAimFakePitchAngle(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetFakePitchAngle(a1)
    u2795()
end

function u17.GetAntiAimFakePitchAngle() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFakePitchAngle()
end

u2514.SetAntiAimFakePitchAngle = u17.SetAntiAimFakePitchAngle
u2514.GetAntiAimFakePitchAngle = u17.GetAntiAimFakePitchAngle

function u17.SetAntiAimExtendedAnglesEnabled(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetExtendedAnglesEnabled(a1)
    u2795()
end

function u17.GetAntiAimExtendedAnglesEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetExtendedAnglesEnabled()
end

u2514.SetAntiAimExtendedAnglesEnabled = u17.SetAntiAimExtendedAnglesEnabled
u2514.GetAntiAimExtendedAnglesEnabled = u17.GetAntiAimExtendedAnglesEnabled

function u17.SetAntiAimExtendedAngles(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetExtendedAngles(a1)
    u2795()
end

function u17.GetAntiAimExtendedAngles() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetExtendedAngles()
end

u2514.SetAntiAimExtendedAngles = u17.SetAntiAimExtendedAngles
u2514.GetAntiAimExtendedAngles = u17.GetAntiAimExtendedAngles

function u17.SetAntiAimRoll(a1) -- Line: 4; upvalues: u2058 (val), u2795 (ref)
    u2058.SetRollAngle(a1)
    u2795()
end

function u17.GetAntiAimRoll() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetRollAngle()
end

u2514.SetAntiAimRoll = u17.SetAntiAimRoll
u2514.GetAntiAimRoll = u17.GetAntiAimRoll

function u2514.SetAntiAimYawEnabled(a1) -- Line: 4; upvalues: u409 (ref), u17 (ref), u2058 (val), u2795 (ref)
    u409 = a1
    u17.AntiAimYaw = a1

    u2058.SetYawEnabled(a
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT StarterPlayer.StarterPlayerScripts.cf #5 keys=BodyYaw,GetBodyYaw,Freestanding,Resolver,GetResolve range=44918-53362 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] lues: u17 (ref), u2795 (ref)
    u17.FakeDuck = a1 == true

    if not u17.FakeDuck then
        u17.SetFakeDuckActive(false)

        if u17.FakeDuckKeybind and u17.FakeDuckKeybind.SetActive then
            u17.FakeDuckKeybind:SetActive(false, true)
        end

        u2795(true)
    end
end

function u17.GetFakeDuckEnabled() -- Line: 4; upvalues: u17 (ref)
    return u17.FakeDuck == true
end

function u17.SetFakeDuckActive(a1) -- Line: 4; upvalues: u17 (ref), u2795 (ref)
    local FakeDuckActive = u17.FakeDuckActive
    u17.FakeDuckActive = a1 == true

    if FakeDuckActive ~= u17.FakeDuckActive then
        u2795(true)
    end
end

function u17.GetFakeDuckActive() -- Line: 4; upvalues: u17 (ref)
    local v1 = false

    if u17.FakeDuck == true then
        v1 = u17.FakeDuckActive == true
    end

    return v1
end

function u17.SetBodyYawEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.BodyYaw = a1 == true
    u2058.SetBodyYawEnabled(a1)
    u2795()
end

function u17.GetBodyYawEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetBodyYawEnabled()
end

function u17.SetBodyYawInverter(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.BodyYawInverter = a1 == true
    u2058.SetBodyYawInverter(a1)
    u2795()
end

function u17.GetBodyYawInverter() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetBodyYawInverter()
end

function u17.SetBodyYawLeftLimit(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    local v1 = math.clamp(math.floor(a1 or 84), 0, 84)
    u17.BodyYawLeftLimit = v1

    u2058.SetBodyYawLimits(v1, u17.BodyYawRightLimit or 84)
    u2795()
end

function u17.GetBodyYawLeftLimit() -- Line: 4; upvalues: u2058 (val)
    return (u2058.GetBodyYawLimits())
end

function u17.SetBodyYawRightLimit(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    local v1 = math.clamp(math.floor(a1 or 84), 0, 84)
    u17.BodyYawRightLimit = v1

    u2058.SetBodyYawLimits(u17.BodyYawLeftLimit or 84, v1)
    u2795()
end

function u17.GetBodyYawRightLimit() -- Line: 4; upvalues: u2058 (val)
    local v1
    _, v1 = u2058.GetBodyYawLimits()

    return v1
end

function u17.SetBodyYawFreestanding(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    u17.BodyYawFreestanding = a1 == true
    u2058.SetFreestanding(a1)

    if not a1 then
        if u17.BodyYawFreestandingMode == "Off" or not u17.BodyYaw then
            u17.FreestandingInverter = nil
            u17.FreestandingYaw = nil
            u2058.State.FreestandingInverter = nil
            u2058.State.FreestandingYaw = nil
        end
    end
end

function u17.GetBodyYawFreestanding() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFreestanding()
end

function u17.SetBodyYawFreestandingMode(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    u17.BodyYawFreestandingMode = a1 or "Off"
    u2058.SetFreestandingMode(a1)

    if a1 == "Off" and not u17.BodyYawFreestanding then
        u17.FreestandingInverter = nil
        u2058.State.FreestandingInverter = nil
    end
end

function u17.GetBodyYawFreestandingMode() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFreestandingMode()
end

function u17.SetFreestandingDisableModifiers(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    u17.FreestandingDisableModifiers = a1 == true
    u2058.SetFreestandingDisableModifiers(a1)
end

function u17.GetFreestandingDisableModifiers() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFreestandingDisableModifiers()
end

function u17.SetBodyYawOptions(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    if typeof(a1) == "table" then
        u17.BodyYawOptions = {
            Jitter = a1.Jitter == true,
            RandomizeJitter = a1["Randomize Jitter"] == true,
            AntiBruteforce = a1["Anti bruteforce"] == true,
            AvoidOverlap = a1["Avoid Overlap"] == true,
        }
        u2058.SetBodyYawOptions(u17.BodyYawOptions)
    end
end

function u17.GetBodyYawOptions() -- Line: 4; upvalues: u2058 (val)
    local v1 = u2058.GetBodyYawOptions()
    return {
        Jitter = v1.Jitter == true,
        ["Randomize Jitter"] = v1.RandomizeJitter == true,
        ["Anti bruteforce"] = v1.AntiBruteforce == true,
        ["Avoid Overlap"] = v1.AvoidOverlap == true,
    }
end

function u17.GetBodyYawOptionsList() -- Line: 4; upvalues: u17 (ref)
    local v1 = {}
    local BodyYawOptions = u17.BodyYawOptions or {}

    if BodyYawOptions.Jitter then
        table.insert(v1, "Jitter")
    end

    if BodyYawOptions.RandomizeJitter then
        table.insert(v1, "Randomize Jitter")
    end

    if BodyYawOptions.AntiBruteforce then
        table.insert(v1, "Anti bruteforce")
    end

    if BodyYawOptions.AvoidOverlap then
        table.insert(v1, "Avoid Overlap")
    end

    return v1
end

function u17.TriggerAntiBruteforce() -- Line: 4; upvalues: u17 (ref)
    local BodyYawOptions = u17.BodyYawOptions

    if u17.BodyYaw and BodyYawOptions and BodyYawOptions.AntiBruteforce then
        local v1 = os.clock()

        if v1 - (u17.BodyYawAntiBruteforceLastHitTime or 0) < 0.25 then
            return
        end

        u17.BodyYawAntiBruteforceLastHitTime = v1
        u17.BodyYawAntiBruteforceInvert = not (u17.BodyYawAntiBruteforceInvert == true)
    end
end

function u17.SetResolverEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    u17.Resolver = a1 == true

    if u2061 and u2061.SetResolverEnabled then
        u2061.SetResolverEnabled(a1)
    end
end

function u17.GetResolverEnabled() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverEnabled then
        return u2061.GetResolverEnabled()
    end

    return u17.Resolver == true
end

function u17.SetResolverMode(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    u17.ResolverMode = a1 or "Brute-force"

    if u2061 and u2061.SetResolverMode then
        u2061.SetResolverMode(a1)
    end
end

function u17.GetResolverMode() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverMode then
        return u2061.GetResolverMode()
    end

    return u17.ResolverMode or "Brute-force"
end

function u17.SetResolverMissLimit(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    local v1 = math.clamp(math.floor(a1 or 2), 1, 5)
    u17.ResolverMissLimit = v1

    if u2061 and u2061.SetResolverMissLimit then
        u2061.SetResolverMissLimit(v1)
    end
end

function u17.GetResolverMissLimit() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverMissLimit then
        return u2061.GetResolverMissLimit()
    end

    return u17.ResolverMissLimit or 2
end

function u17.SetResolverBaimAfterMisses(a1) -- Line: 4; upvalues: u17 (ref), u2061 (val)
    local v1 = math.clamp(math.floor(a1 or 0), 0, 5)
    u17.ResolverBaimAfterMisses = v1

    if u2061 and u2061.SetResolverBaimAfterMisses then
        u2061.SetResolverBaimAfterMisses(v1)
    end
end

function u17.GetResolverBaimAfterMisses() -- Line: 4; upvalues: u2061 (val), u17 (ref)
    if u2061 and u2061.GetResolverBaimAfterMisses then
        return u2061.GetResolverBaimAfterMisses()
    end

    return u17.ResolverBaimAfterMisses or 2
end

u67 = da.LocalInventory or require(u1748:WaitForChild("ax")).New(9)
da.LocalInventory = u67
u2514.localInventory = u67

if not u67:GetItem(3) then
    u67:SetItem(
        3,
        {
            Id = "Knife",
            Name = "Knife",
            Slot = 3,
            Category = "Melee",
            Ammo = 0,
            Reserve = 0,
        }
    )
end

if u67:GetEquippedSlot() == 0 then
    u67:EquipSlot(3)
end

local Characters = workspace:WaitForChild("Characters")
u17.FsRaycastParams = RaycastParams.new()
u17.FsRaycastParams.FilterType = Enum.RaycastFilterType.Exclude
u17.FsRaycastParams.RespectCanCollide = false
u17.FsRaycastParams.IgnoreWater = true

do
    local v16 = workspace:FindFirstChild("GhostFolder")

    if not v16 then
        v16 = Instance.new("Folder")
        v16.Name = "GhostFolder"
        v16.Parent = workspace
    end

    local v17 = {Characters, v16}
    local v18 = workspace:FindFirstChild("fe")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("BulletHoles")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("PlayerChams")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = CurrentCamera:FindFirstChild("VMTempStorag
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RELATED RESOLVER CONTEXT StarterPlayer.StarterPlayerScripts.cf #6 keys=CalculateFreestanding range=58402-61229 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] alse

                    if Attribute_2 ~= "None" then
                        v1 = false

                        if Attribute_2 ~= "" then
                            v1 = Attribute_2 == Attribute
                        end
                    end
                end

                return v1
            end

            return false
        end

        return false
    end

    function u17.GetAtTargetsYaw(a1, a2, a3)
        -- Line: 4
        -- upvalues: u2058 (val), u17 (ref), u3189 (val), u3134 (ref), at (val), da (val), u3176 (val), u3184 (val)
        local v1, v2 = u2058.GetAtTargetsYaw(a1, a2, a3, u17.CurrentRagebotTargetSlot, u3189, u3134, at, da.IsDead, da.Health, u3176, u3184, u17.TargetSelection)

        if v2 then
            u17.CurrentRagebotTargetSlot = nil
        end

        return v1
    end

    function u17.CalculateFreestanding(a1, a2, a3, a4, a5)
        -- Line: 4
        -- upvalues: u2058 (val), u17 (ref), u3189 (val), u3134 (ref), u3176 (val), u3184 (val), da (val)
        local CalculateFreestanding = u2058.CalculateFreestanding
        local FsRaycastParams = u17.FsRaycastParams
        local CurrentRagebotTargetSlot = u17.CurrentRagebotTargetSlot
        local v1 = u3134
        local IsDead = da.IsDead
        local Health = da.Health
        local v2 = u17.BodyYawFreestanding == true
        local v3 = true

        if u17.BodyYaw ~= true then
            v3 = u2058.IsBodyYawActive()
        end

        return CalculateFreestanding(a1, a2, a3, a4, a5, FsRaycastParams, CurrentRagebotTargetSlot, u3189, v1, u3176, u3184, IsDead, Health, v2, v3, u17.BodyYawFreestandingMode or "Off", u17.CurrentLocalAntiAimPitch, u17.BodyYawLeftLimit, u17.BodyYawRightLimit, u17.GetAtTargetsYaw)
    end

    local u3211 = {
        Knife = "KnifeAttack",
        HE = "HEThrow",
        Molotov = "MolotovThrow",
        Zeus = "ZeusShoot",
        C4 = "C4Plant",
    }
    local u3212 = {Knife = "KnifeInspect", Zeus = "ZeusInspect", C4 = "C4Inspect"}
    local u1586 = {}
    local v20 = nil
    local v21 = nil

    for i6, i7 in eh.Weapons, v20, v21 do
        v1 = i7.Animations

        if v1 then
            if not u3211[i6] and v1.Shoot then
                u3211[i6] = v1.Shoot
            end

            if not u3212[i6] and v1.Inspect then
                u3212[i6] = v1.Inspect
            end

            if not u1586[i6] and v1.Reload then
                u1586[i6] = v1.Reload
            end
        end
    end

    local u1266 = {}
    local u1267 = false
    local u1268 = 0
    local u1269 = 0
    local u1270 = false
    local u1271 = 0
    local u1272 = 0
    local u1273 = false
    local u1274 = 0
    local u1275 = 0

    function da.GetEquippedItem() -- Line: 4; upvalues: u67 (ref)
        if u67 then
            return (u67:GetEquippedItem())
 
13:16:39 -- [PB ALWAYS RESOLVE V4] RELATED_CONTEXTS_OMITTED StarterPlayer.StarterPlayerScripts.cf count=18
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 3/172 Players.ink_lov2.PlayerScripts.dg label=live-round-and-vote-ui
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 4/172 ReplicatedStorage.SharedEngine.bb.er label=ragebot-target-and-hitchance-solver
13:16:39 -- [PB ALWAYS RESOLVE V4] RELATED_HIT ReplicatedStorage.SharedEngine.bb.er bytes=97605 resolverHits=34
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.er #1 keys=Freestanding range=23695-25895 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]                 elseif not (v26 <= v10) then
                                            break
                                        else
                                            dispatch2 = 62
                                        end
                                    elseif dispatch2 < 65 then
                                        dispatch2 = if dispatch2 < 64 then
                                            if v9 ~= nil then 67 else 64
                                        else
                                            if a17 == true then 67 else 65
                                    elseif dispatch2 < 66 then
                                        dispatch2 = if not hvhCombat then 85 else 66
                                    elseif dispatch2 < 67 then
                                        dispatch2 = if hvhCombat.Freestanding ~= true then 85 else 67
                                    else
                                        v22 = worldBulletRaycast(a2, v19 * (v26 - 0.2))
                                        dispatch2 = if not v22 then 85 else 68
                                    end
                                elseif dispatch2 < 73 then
                                    dispatch2 = if dispatch2 < 70 then
                                        if dispatch2 < 69 then
                                            if not (v22.Distance < v26 - 0.35) then 85 else 69
                                        else
                                            if a17 ~= true then 84 else 70
                                    else
                                        if dispatch2 < 71 then
                                            if not hvhCombat then 84 else 71
                                        else
                                            if dispatch2 < 72 then
                                                if hvhCombat.Awall then 73 else 72
                                            else
                                                if not hvhCombat.Autowall then 84 else 73
                                elseif dispatch2 < 76 then
                                    dispatch2 = if dispatch2 < 74 then
             
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.er #2 keys=resolve range=37949-40149 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]     if dispatchExit then
                        break
                    end
                end

                if not dispatchExit then end

                dispatch = 145
            end
        elseif dispatch < 53 then
            v14 = not (dispatch < 52)
            dispatch = 53
        elseif dispatch < 54 then
            dispatch = if not v14 then 55 else 54
        else
            v15 = math.ceil(Hitchance * (u101 / 100))
            dispatch = 56
        end
    end
end

u93.LastCycleSlotId = 0

function u93.GetTarget(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 4
    -- upvalues: u74 (val), identity (val), e (val), u92 (val), I (val), sqrt (val), u44 (val), u93 (val), u171 (val)
    -- upvalues: u177 (val), u203 (val), u83 (val), u19 (val)
    local ExtendedAngle, TargetSelection, animCode, count, crouching, pitch, pos, resolvedSpeed, twist, v1, v2, v3,
        v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26,
        v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, yaw
    local solverCtx = u74.solverCtx

    if not solverCtx then
        return nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 0, 0, 0, false, false
    end

    local Overrides = u74.Overrides
    local slotToCollide = solverCtx.slotToCollide
    local v46 = solverCtx.getLocalCollide()
    local isTeammate = solverCtx.isTeammate
    local isProtected = solverCtx.isProtected
    local remoteVisualRigs = solverCtx.remoteVisualRigs
    local remotePrevPositions = solverCtx.remotePrevPositions
    local remoteAnimControllers = solverCtx.remoteAnimControllers
    local hvhCombat = solverCtx.hvhCombat
    local clientState = solverCtx.clientState
    local u41 = solverCtx.camYaw()
    local u44_2 = solverCtx.camPitch()
    local u2934 = nil
    local u2670 = nil
    local u47 = 999
    local u2805 = 999999999
    local u3001 = -1
    local u50 = 999999999
    local u3004 = -1
    local u52 = 999999999
    local u2989 = nil
    local Hitboxes = if not Overrides.Hitboxes then
        hvhCombat and hvhCombat.Hitparts
    else
        Overrides.Hitboxes

    if Overrides.TargetSe
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.er #3 keys=GetResolve,resolve,Resolver range=71127-75465 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]                                   clientState.Yaw[i]
                                v32 = if not clientState then
                                    0
                                else
                                    if not clientState.Pitch then
                                        0
                                    else
                                        if not clientState.Pitch[i] then
                                            0
                                        else
                                            clientState.Pitch[i]
                                v33 = if not clientState then
                                    nil
                                else
                                    if not clientState.Twist then nil else clientState.Twist[i]
                                v34, v35 = u83.GetResolvedEnemyYaw(i, v30, v31, v27, a1, v33)
                                v36 = u83.GetResolvedEnemyPitch(i, v32)
                                ExtendedAngle = v28 and v28.ExtendedAngle or 0

                                if not v28 then
                                    v43, v44, v45, v1, v2, v3 = u44.EvaluateR6Transforms(v27, v34, v36, false, 0, nil, v35, 0, ExtendedAngle)
                                else
                                    v43, v44, v45, v1, v2, v3 = v28:EvaluateWorldTransforms(v27, v34, v35, v36)
                                end

                                v37 = v43
                                v38 = v44
                                v39 = v45
                                v40 = v1
                                v41 = v2
                                v42 = v3
                                u83_2 = (u92.IsSafePointForced(i))
                                u84 = (u92.IsSafePointPreferred(i))
                                resolvedSpeed = 0
                                v44 = u74.ResolverState[i]

                                if not v44 then
                                    if remotePrevPositions[j] then
                                        v33 = v27 - remotePrevPositions[j]
                                        v32 = v33.X * v33.X + v33.Z * v33.Z

                                        if v32 > 0.04 then
                                            resolvedSpeed = sqrt(v32) * 64
                                        end
                                    end
                                elseif v44.resolvedSpeed then
                                    resolvedSpeed = v44.resolvedSpeed
                                elseif remotePrevPositions[j] then
                                    v33 = v27 - remotePrevPositions[j]
                                    v32 = v33.X * v33.X + v33.Z * v33.Z

                                    if v32 > 0.04 then
                                        resolvedSpeed = sqrt(v32) * 64
                                    end
                                end

                                u85 = resolvedSpeed > 1.2

                                if not u85 then
                                    v44 = if not v35 then
                                        -1.0122909661567112
                                    else
                                        if not (0.05 < (math.abs(v35))) then
                                            -1.0122909661567112
                                        else
                                            -v35
                                    v43 = u74.NormalizeAngle(v31 - v44)

                                    if not v28 then
                                        v45, v1, v2, v3, v4, v5 = u44.EvaluateR6Transforms(v27, v43, v36, false, 0, nil, v44, 0, ExtendedAngle)
                                        u92_2 = v45
                                        u93_2 = v1
                                        u94 = v2
                                        u95 = v3
                                        u96 = v4
                                        u97 = v5
                                        v45, v1, v2, v3, v4, v5 = u44.EvaluateR6Transforms(v27, v31, v36, false, 0, nil, 0, 0, ExtendedAngle)
                                    else
                                        v45, v1, v2, v3, v4, v5 = v28:EvaluateWorldTransforms(v27, v43, v44, v36)
                       
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.er #4 keys=GetResolve range=79544-81850 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]                        v7 = v7

                                        for k = 1, v7 do
                                            v42 = v4.GetEntryFromLatest(v3, k)

                                            if not v42 then
                                                break
                                            end

                                            pos = v42.pos
                                            yaw = v42.yaw
                                            pitch = v42.pitch
                                            twist = v42.twist
                                            crouching = v42.crouching
                                            animCode = v42.animCode
                                            v42 = u74.NormalizeAngle(yaw - twist)
                                            v9, v10 = u83.GetResolvedEnemyYaw(i, v42, yaw, pos, a1, twist)
                                            v11 = u83.GetResolvedEnemyPitch(i, pitch)
                                            v12 = v10 or twist
                                            v13 = clientState
                                                and clientState.Weapon and clientState.Weapon[i]
                                                or 0
                                            v14, v15, v16, v17, v18, v19 = u44.EvaluateR6Transforms(pos, v9, v11, crouching, animCode, v6, v12, v13, ExtendedAngle)
                                            u86 = v14
                                            u87 = v15
                                            u88 = v16
                                            u89 = v17
                                            u90 = v18
                                            u91 = v19
                                            u104 = v9

                                            if not u85 then
                                                v10 = if not v12 then
                                                    -1.0122909661567112
                                                else
                                                    if not (0.05 < (math.abs(v12))) then
                                                        -1.0122909661567112
                                                    else
                           
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.er #5 keys=GetResolve,resolve,Resolver range=83880-87798 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] Frame:ToOrientation()
                    v31 = if not clientState then
                        v30
                    else
                        if not clientState.Yaw then
                            v30
                        else
                            if not clientState.Yaw[i] then v30 else clientState.Yaw[i]
                    v32 = if not clientState then
                        0
                    else
                        if not clientState.Pitch then
                            0
                        else
                            if not clientState.Pitch[i] then 0 else clientState.Pitch[i]
                    v33 = if not clientState then
                        nil
                    else
                        if not clientState.Twist then nil else clientState.Twist[i]
                    v34, v35 = u83.GetResolvedEnemyYaw(i, v30, v31, v27, a1, v33)
                    v36 = u83.GetResolvedEnemyPitch(i, v32)
                    ExtendedAngle = v28 and v28.ExtendedAngle or 0

                    if not v28 then
                        v43, v44, v45, v1, v2, v3 = u44.EvaluateR6Transforms(v27, v34, v36, false, 0, nil, v35, 0, ExtendedAngle)
                    else
                        v43, v44, v45, v1, v2, v3 = v28:EvaluateWorldTransforms(v27, v34, v35, v36)
                    end

                    v37 = v43
                    v38 = v44
                    v39 = v45
                    v40 = v1
                    v41 = v2
                    v42 = v3
                    u83_2 = (u92.IsSafePointForced(i))
                    u84 = (u92.IsSafePointPreferred(i))
                    resolvedSpeed = 0
                    v44 = u74.ResolverState[i]

                    if not v44 then
                        if remotePrevPositions[j] then
                            v33 = v27 - remotePrevPositions[j]
                            v32 = v33.X * v33.X + v33.Z * v33.Z

                            if v32 > 0.04 then
                                resolvedSpeed = sqrt(v32) * 64
                            end
                        end
                    elseif v44.resolvedSpeed then
                        resolvedSpeed = v44.resolvedSpeed
                    elseif remotePrevPositions[j] then
                        v33 = v27 - remotePrevPositions[j]
                        v32 = v33.X * v33.X + v33.Z * v33.Z

                        if v32 > 0.04 then
                            resolvedSpeed = sqrt(v32) * 64
                        end
                    end

                    u85 = resolvedSpeed > 1.2

                    if not u85 then
                        v44 = if not v35 then
                            -1.0122909661567112
                        else
                            if not (0.05 < (math.abs(v35))) then -1.0122909661567112 else -v35
                        v43 = u74.NormalizeAngle(v31 - v44)

                        if not v28 then
                            v45, v1, v2, v3, v4, v5 = u44.EvaluateR6Transforms(v27, v43, v36, false, 0, nil, v44, 0, ExtendedAngle)
                            u92_2 = v45
                            u93_2 = v1
                            u94 = v2
                            u95 = v3
                            u96 = v4
                            u97 = v5
                            v45, v1, v2, v3, v4, v5 = u44.EvaluateR6Transforms(v27, v31, v36, false, 0, nil, 0, 0, ExtendedAngle)
                        else
                            v45, v1, v2, v3, v4, v5 = v28:EvaluateWorldTransforms(v27, v43, v44, v36)
                            u92_2 = v45
                            u93_2 = v1
                            u94 = v2
                            u95 = v3
                            u96 = v4
                            u97 = v5
                            v45, v1, v2, v3, v4, v5 = v28:EvaluateWorldTransforms(v27, v31, 0, v36)
                        end

13:16:39 -- [PB ALWAYS RESOLVE V4] RELATED_CONTEXTS_OMITTED ReplicatedStorage.SharedEngine.bb.er count=1
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 5/172 ReplicatedStorage.SharedEngine.bb.fr label=combat-solver-sibling
13:16:39 -- [PB ALWAYS RESOLVE V4] RELATED_HIT ReplicatedStorage.SharedEngine.bb.fr bytes=29158 resolverHits=13
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.fr #1 keys=Resolve range=365-2565 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] d("SharedEngine")
else
    Parent = script.Parent.Parent

    if not Parent then
        Parent = ReplicatedStorage_2:WaitForChild("SharedEngine")
    end
end

local u40 = require(script.Parent:WaitForChild("c"))
local u49 = require(script.Parent:WaitForChild("bu"))
local u50 = {}
local u51 = nil
local u52 = nil
local u53 = 0
local u54 = 0
local u55 = {}
local u56 = nil

local function Z() -- Line: 4; upvalues: u56 (ref), Parent (val)
    if u56 == nil then
        local p = Parent and Parent:FindFirstChild("p")

        if p and p:IsA("ModuleScript") then
            local success, err = pcall(require, p)

            if success then
                u56 = err
            end
        end
    end

    return u56
end

function u50.SetSlotMappings(a1, a2) -- Line: 4; upvalues: u51 (ref), u52 (ref)
    u51 = a1
    u52 = a2
end

function u50.ResolveSlotId(a1) -- Line: 4; upvalues: u40 (val), u15 (val), u51 (ref), u52 (ref)
    if type(a1) == "number" then
        if a1 >= 0 and a1 <= u40.MAX_SLOTS then
            return a1
        end

        return nil
    end

    if type(a1) == "string" then
        local v1 = tonumber(a1)

        if v1 and v1 >= 0 and v1 <= u40.MAX_SLOTS then
            return v1
        end

        v1 = u15:FindFirstChild(a1)

        if v1 then
            a1 = v1
        end
    end

    if typeof(a1) == "Instance" then
        local Attribute = a1:GetAttribute("SlotId")

        if type(Attribute) == "number" and Attribute >= 0 and Attribute <= u40.MAX_SLOTS then
            return Attribute
        end

        if not a1:IsA("Player") then
            if a1:IsA("Model") then
                local Collide = a1:FindFirstChild("Collide")

                if Collide and Collide:IsA("BasePart") then
                    local Attribute_2 = Collide:GetAttribute("SlotId")

                    if type(Attribute_2) == "number"
                        and Attribute_2 >= 0
                        and Attribute_2 <= u40.MAX_SLOTS then
                        return Attribute_2
                    end

                    if u52 and u52[Collide] ~= nil then
                        return u52[Collide]
                    end
                end

     
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.fr #2 keys=Resolve,Resolver range=4467-10965 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] al), u50 (val)
    local v1

    if not a1 then
        return false
    end

    if typeof(a1) == "Instance" then
        if a1:GetAttribute("Protected") == true then
            return true
        end

        if a1:IsA("Player") then
            return a1:GetAttribute("Protected") == true
        end

        if a1:IsA("Model") then
            v1 = u15:FindFirstChild(a1.Name)

            if v1 and v1:GetAttribute("Protected") == true then
                return true
            end
        elseif a1:IsA("BasePart") and a1.Parent then
            if a1.Parent:GetAttribute("Protected") == true then
                return true
            end

            v1 = u15:FindFirstChild(a1.Parent.Name)

            if v1 and v1:GetAttribute("Protected") == true then
                return true
            end
        end
    end

    v1 = u50.ResolveSlotId(a1)

    if v1 then
        local v2 = u50.GetSlotPlayer(v1)

        if v2 and v2:GetAttribute("Protected") == true then
            return true
        end
    end

    return false
end

function u50.SetPlist(a1, a2, a3) -- Line: 4; upvalues: u50 (val), u40 (val)
    local v1 = u50.ResolveSlotId(a1)

    if v1 == nil then
        return false
    end

    local v2 = u40.PlistData[v1]

    if not v2 then
        u40.PlistData[v1] = {}
    end

    v2[a2] = a3

    if a2 ~= "Force pitch" then
        if a2 ~= "Force pitch value" then
            if a2 == "Override pitch" then
                if type(a3) == "number" then
                    v2["Force pitch"] = true
                    v2["Force pitch value"] = a3
                elseif a3 == false or a3 == nil then
                    v2["Force pitch"] = false
                    v2["Force pitch value"] = nil
                end
            end
        elseif a3 == nil then
            v2["Force pitch"] = false
            v2["Override pitch"] = nil
        else
            v2["Force pitch"] = true
            v2["Override pitch"] = a3
        end
    elseif type(a3) == "number" then
        v2["Force pitch"] = true
        v2["Force pitch value"] = a3
        v2["Override pitch"] = a3
    elseif a3 == false or a3 == nil then
        v2["Force pitch"] = false
        v2["Force pitch value"] = nil
        v2["Override pitch"] = nil
    end

    return true
end

function u50.GetPlist(a1, a2) -- Line: 4; upvalues: u50 (val), u40 (val)
    local v1 = u50.ResolveSlotId(a1)

    if v1 == nil then
        return nil
    end

    local v2 = u40.PlistData[v1]

    if v2 then
        return v2[a2]
    end

    return nil
end

function u50.ResetPlist(a1) -- Line: 4; upvalues: u50 (val), u40 (val)
    local v1 = u50.ResolveSlotId(a1)

    if v1 ~= nil and u40.PlistData[v1] then
        table.clear(u40.PlistData[v1])
    end
end

function u50.ResetAllPlist() -- Line: 4; upvalues: u40 (val)
    local MAX_SLOTS = u40.MAX_SLOTS

    for i = 0, MAX_SLOTS do
        if u40.PlistData[i] then
            table.clear(u40.PlistData[i])
        end
    end
end

function u50.GetEffectiveMinDmg(a1, a2, a3) -- Line: 4; upvalues: u40 (val)
    local v1

    if a1 ~= nil then
        v1 = u40.PlistData[a1]

        if v1 then
            local v2 = v1["Override min damage"] or v1["Override min dmg"] or v1["Min dmg"]

            if type(v2) == "number" and v2 >= 0 then
                return v2
            end
        end
    end

    if a2 then
        v1 = u40.NormalizeHitbox(a2)

        if v1 and u40.Overrides.HitboxMinDmg[v1] ~= nil then
            return u40.Overrides.HitboxMinDmg[v1]
        end
    end

    if u40.Overrides.MinDmg ~= nil then
        return u40.Overrides.MinDmg
    end

    return a3
end

function u50.GetEffectiveHitchance(a1, a2, a3) -- Line: 4; upvalues: u40 (val)
    if a2 then
        local v1 = u40.NormalizeHitbox(a2)

        if v1 and u40.Overrides.HitboxHitchance[v1] ~= nil then
            return u40.Overrides.HitboxHitchance[v1]
        end
    end

    if u40.Overrides.Hitchance ~= nil then
        return u40.Overrides.Hitchance
    end

    return a3
end

function u50.IsBodyAimForced(a1, a2) -- Line: 4; upvalues: u40 (val)
    if a1 ~= nil then
        local v1 = u40.PlistData[a1]

        if v1 then
            local v2 = v1["Override prefer body aim"] or v1["Force body aim"]

            if v2 ~= "Force" and v2 ~= "On" and v2 ~= true then
                if v2 ~= "Off" and v2 ~= false and v2 ~= "-" then
                    if u40.ResolverConfig.Enabled and 0 < u40.ResolverConfig.BaimAfterMisses then
                        v1 = u40.ResolverState[a1]

                        if v1 and u40.ResolverConfig.BaimAfterMisses <= v1.misses then
                            return true
                        end
                    end

                    if u40.Overrides.ForceBAim ~= nil then
                        return u40.Overrides.ForceBAim
                    end

                    return a2
                end

                return false
            end

            return true
        end

        if u40.ResolverConfig.Enabled and 0 < u40.ResolverConfig.BaimAfterMisses then
            v1 = u40.ResolverState[a1]

            if v1 and u40.ResolverConfig.BaimAfterMisses <= v1.misses then
                return true
            end
        end
    end

    if u40.Overrides.ForceBAim ~= nil then
        return u40.Overrides.ForceBAim
    end

    return a2
end

function u50.IsSafePointPreferred(a1) -- Line: 4; upvalues: u40 (val)
    local hvhCombat, v1

    if a1 ~= nil then
        local v2 = u40.PlistData[a1]

        if v2 then
            v1 = v2["Override safe point"] or v2["Prefer safe point"]

            if v1 ~= "Prefer" and v1 ~= "On" and v1 ~= true then
                if v1 ~= "Off" and v1 ~= false then
                    v1 = if not u40.solverCtx then nil else u40.solverCtx.hvhCombat

                    if v1 then
                        v1 = false

                        if hvhCombat.SafePoint == true then
                            v1 = false

                            if hvhCombat.SafePointActive == true then
                                v1 = hvhCombat.SafePointTargetMode == "Prefer"
                            end
                        end
                    end

                    return v1
                end

                return false
            end

            return true
        end
    end

    v1 = if not u40.solverCtx then nil else u40.solverCtx.hvhCombat

    if v1 then
        v1 = false

        if hvhCombat.SafePoint ==
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 6/172 ReplicatedStorage.SharedEngine.fh label=weapon-math-and-spread
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 7/172 ReplicatedStorage.SharedEngine.db label=packet-codecs
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 8/172 ReplicatedStorage.SharedEngine.df label=network-send-wrappers
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 9/172 ReplicatedStorage.SharedEngine.dy label=opcode-definitions
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 10/172 ReplicatedStorage.SharedEngine.da label=combat-state-api
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 11/172 ReplicatedStorage.SharedEngine.p.ce.w label=weapon-and-resolver-api
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 12/172 ReplicatedStorage.SharedEngine.eh label=weapon-definitions
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 13/172 ReplicatedStorage.SharedEngine.ab label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 14/172 ReplicatedStorage.SharedEngine.ad label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 15/172 ReplicatedStorage.SharedEngine.ap label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 16/172 ReplicatedStorage.SharedEngine.as label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 17/172 ReplicatedStorage.SharedEngine.at label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 18/172 ReplicatedStorage.SharedEngine.av label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 19/172 ReplicatedStorage.SharedEngine.av.cj label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 20/172 ReplicatedStorage.SharedEngine.av.cv label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 21/172 ReplicatedStorage.SharedEngine.av.fe label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 22/172 ReplicatedStorage.SharedEngine.av.fy label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 23/172 ReplicatedStorage.SharedEngine.ax label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 24/172 ReplicatedStorage.SharedEngine.ay label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 25/172 ReplicatedStorage.SharedEngine.az label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 26/172 ReplicatedStorage.SharedEngine.b label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 27/172 ReplicatedStorage.SharedEngine.bb label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] RELATED_HIT ReplicatedStorage.SharedEngine.bb bytes=11785 resolverHits=35
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb #1 keys=Resolve,GetResolve,Resolver range=1-3528 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] -- Script path: game:GetService("ReplicatedStorage").SharedEngine.bb
-- Decompile time: 5.45 ms

local find = table.find
local insert = table.insert
local u9 = require(script:WaitForChild("c"))
local u17 = require(script:WaitForChild("bu"))
local u25 = require(script:WaitForChild("er"))
local fr = require(script:WaitForChild("fr"))
local u33 = {
    Overrides = u9.Overrides,
    PlistData = u9.PlistData,
    CurrentTarget = u9.CurrentTarget,
    LastCycleSlotId = 0,
    NormalizeHitbox = u9.NormalizeHitbox,
    HitboxNameToIndex = u9.HitboxNameToIndex,
    HitboxIndexToName = u9.HitboxIndexToName,
    SetSlotMappings = fr.SetSlotMappings,
    ResolveSlotId = fr.ResolveSlotId,
    GetSlotPlayer = fr.GetSlotPlayer,
    IsProtected = fr.IsProtected,
    SetPlist = fr.SetPlist,
    GetPlist = fr.GetPlist,
    ResetPlist = fr.ResetPlist,
    ResetAllPlist = fr.ResetAllPlist,
    GetResolvedEnemyPitch = u17.GetResolvedEnemyPitch,
    GetResolvedEnemyYaw = u17.GetResolvedEnemyYaw,
}

function u33.GetResolverState(a1) -- Line: 4; upvalues: u9 (val)
    return u9.ResolverState[a1]
end

u33.ResetResolverState = u9.ResetResolverState

function u33.SetResolverEnabled(a1) -- Line: 4; upvalues: u9 (val), u17 (val)
    u9.ResolverConfig.Enabled = a1 == true
    u17.InvalidateCache()
end

function u33.GetResolverEnabled() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.Enabled == true
end

function u33.SetResolverMode(a1) -- Line: 4; upvalues: u9 (val), u17 (val)
    u9.ResolverConfig.Mode = a1 or "Adaptive"
    u17.InvalidateCache()
end

function u33.GetResolverMode() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.Mode or "Adaptive"
end

function u33.SetResolverMissLimit(a1) -- Line: 4; upvalues: u9 (val)
    u9.ResolverConfig.MissLimit = math.max(1, (math.floor(a1 or 1)))
end

function u33.GetResolverMissLimit() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.MissLimit or 1
end

function u33.SetResolverBaimAfterMisses(a1) -- Line: 4; upvalues: u9 (val)
    u9.ResolverConfig.BaimAfterMisses = math.max(0, (math.floor(a1 or 0)))
end

function u33.GetResolverBaimAfterMisses() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.BaimAfterMisses or 2
end

function u33.OverrideEnabled(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.Enabled = a1
end

function u33.GetOverrideEnabled() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.Enabled
end

function u33.IsRagebotActive() -- Line: 4; upvalues: u9 (val)
    local Overrides = u9.Overrides

    if Overrides.Enabled ~= nil then
        return Overrides.Enabled == true
    end

    if Overrides.MinDmg == nil
        and Overrides.Hitchance == nil
        and Overrides.Hitboxes == nil
        and Overrides.HitboxPriority == nil
        and Overrides.TargetSelection == nil then
        return nil
    end

    return true
end

function u33.OverrideSilentAim(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.SilentAim = a1
end

function u33.GetOverrideSilentAim() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.SilentAim
end

function u33.OverrideAwall(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.Awall = a1
    u9.Overrides.Autowall = a1
end

function u33.OverrideAutowall(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.Awall = a1
    u9.Overrides.Autowall = a1
end

function u33.GetOverrideAwall() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.Awall
end

function u33.GetOverrideAutowall() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.Autowall
end

functio
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 28/172 ReplicatedStorage.SharedEngine.bb.bu label=SharedEngine-module-scan
13:16:39 -- [PB ALWAYS RESOLVE V4] RELATED_HIT ReplicatedStorage.SharedEngine.bb.bu bytes=56379 resolverHits=46
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.bu #1 keys=GetResolve,EyeYaw range=514-4349 ---
13:16:39 -- [PB ALWAYS RESOLVE V4] script.Parent:WaitForChild("c"))
local v1 = {}
local u35 = {86, -86, 58, -58, 29, -29, 0, 180}
local u44 = nil

local function P() -- Line: 4; upvalues: u44 (ref), Parent (val)
    if u44 == nil then
        local be = Parent and Parent:FindFirstChild("be")

        if be and be:IsA("ModuleScript") then
            local success, err = pcall(require, be)

            if success then
                if type(err) ~= "table" then
                    if type(err) == "function" then
                        u44 = select(14, err())
                    end
                elseif type(err.BulletRaycast) == "function" then
                    u44 = err.BulletRaycast
                elseif type(err) == "function" then
                    u44 = select(14, err())
                end
            end
        end
    end

    return u44
end

function v1.GetResolvedEnemyPitch(a1, a2) -- Line: 4; upvalues: u33 (val), abs (val), rad (val)
    local v1 = a2 or 0

    if v1 ~= v1 then
        v1 = 0
    end

    if a1 == nil then
        return v1
    end

    local v2 = u33.PlistData[a1]

    if v2 then
        local v3 = v2["Force pitch"]
        local v4 = v2["Force pitch value"] or v2["Override pitch"] or v2["Override pitch value"]

        if type(v3) == "number" then
            v4 = v3
            v3 = true
        elseif type(v2["Override pitch"]) == "number" and v3 == nil then
            v4 = v2["Override pitch"]
            v3 = true
        end

        if v3 ~= true and v3 ~= "Force" and v3 ~= "On" then
            if v3 ~= false and v3 ~= "Off" and v3 ~= "-" then
                return v1
            end

            return v1
        end

        if type(v4) == "string" then
            if v4 == "Down" then
                return 1.55
            end

            if v4 == "Up" then
                return -1.55
            end

            if v4 == "Zero" then
                return 0
            end

            v4 = tonumber(v4)
        end

        if type(v4) == "number" and v4 == v4 then
            return (math.clamp(if not (3.2 < (abs(v4))) then v4 else rad(v4), -1.55, 1.55))
        end
    end

    return v1
end

function v1.GetResolvedEnemyYaw(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 4
    -- upvalues: u33 (val), rad (val), abs (val), P (val), u24 (val), u35 (val)
    local EvaluateR6Transforms, EvaluateR6Transforms_2, NormalizeAngle, Position, Position_2, baseSide, c, lastFsTime,
        lastHitOffsetDeg, lastHitOffsetDeg_2, preDefensiveEyeYaw, side, twistHistory, u1396, u32, u7, u780, u8, u887,
        v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23
    local dispatch = 0

    while true do
        if dispatch < 155 then
            if dispatch < 70 then
                if dispatch < 35 then
                    if dispatch < 17 then
                        if dispatch < 8 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        u7 = a4
                                        u8 = a5
                                        NormalizeAngle = u33.NormalizeAngle
                                        dispatch = if typeof(a3) ~= "Vector3" then 2 else 1
                                    else
                                        u8 = a4
                                        u7 = a3
                                        u1396 = a2 or 0
                                        dispatch = 5
                                    end
                                elseif dispatch < 3 then
                                    dispatch = if typeof(a3) ~= "number" then 4 else 3
                                else
                                    u1396 = a3
         
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.bu #2 keys=resolver range=5475-7675 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]                             elseif dispatch < 11 then
                                u32 = nil
                                dispatch = 11
                            else
                                v3 = u33.PlistData[a1]

                                if not v3 then
                                    v2, v1, v23 = a2, a1, a7
                                    dispatch = 34
                                else
                                    dispatch = 12
                                end
                            end
                        elseif dispatch < 14 then
                            if dispatch < 13 then
                                v4 = v3["Force body yaw"]
                                dispatch = if v4 then 14 else 13
                            else
                                v4 = v3["Override resolver"]
                                dispatch = 14
                            end
                        elseif dispatch < 15 then
                            dispatch = if v4 ~= true then 30 else 15
                        elseif dispatch < 16 then
                            v5 = nil
                            v6 = nil
                            v7 = v3["Force body yaw value"]
                            dispatch = if v7 then 17 else 16
                        else
                            v7 = v3["Override yaw"]
                            dispatch = 17
                        end
                    elseif dispatch < 25 then
                        if dispatch < 21 then
                            if dispatch < 19 then
                                if dispatch < 18 then
                                    v8 = v3["Override yaw offset"]
                                    dispatch = if type(v3["Override yaw"]) ~= "number" then 19 else 18
                                else
                                    v5 = NormalizeAngle((rad(v3["Override yaw"])))
                                    v6 = NormalizeAngle(u1396 - v5)
                                    dispatch = 25
                                end
                            elseif dispatch < 20 then
                                dispatch = if type(v8
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.bu #3 keys=Resolver,EyeYaw range=9478-13315 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]       if not (dispatch < 31) then
                            v5 = rad(v3["Override yaw offset"])
                            return (NormalizeAngle(u1396 - v5)), v5
                        end

                        dispatch = if type(v3["Override yaw offset"]) ~= "number" then 32 else 31
                    elseif dispatch < 33 then
                        if type(v3["Override yaw"]) ~= "number" then
                            v2, v1, v23 = a2, a1, a7
                            dispatch = 34
                        else
                            dispatch = 33
                        end
                    elseif dispatch < 34 then
                        v5 = NormalizeAngle((rad(v3["Override yaw"])))
                        return v5, (NormalizeAngle(u1396 - v5))
                    else
                        dispatch = if u33.ResolverConfig.Enabled == true then 36 else 35
                    end
                elseif dispatch < 52 then
                    if dispatch < 43 then
                        if dispatch < 39 then
                            if dispatch < 37 then
                                if dispatch < 36 then
                                    return v2, u32
                                else
                                    u887 = u33.ResolverState[v1]
                                    dispatch = if u887 then 38 else 37
                                end
                            elseif dispatch < 38 then
                                u887 = u33.createSlotState()
                                u33.ResolverState[v1] = u887
                                dispatch = 38
                            else
                                v5 = u33.ResolverConfig.Mode or "Adaptive"
                                u780 = v23
                                dispatch = if u780 then 40 else 39
                            end
                        elseif dispatch < 41 then
                            if dispatch < 40 then
                                u780 = os.clock()
                                dispatch = 40
                            else
                                dispatch = if not u887.cachedTime then 62 else 41
                            end
                        else
                            dispatch = if dispatch < 42 then
                                if not (u780 - u887.cachedTime < 0.015) then 62 else 42
                            else
                                if u887.cachedEyeYaw ~= u1396 then 62 else 43
                        end
                    elseif dispatch < 47 then
                        if dispatch < 45 then
                            dispatch = if dispatch < 44 then
                                if u887.cachedNetTwist ~= u32 then 62 else 44
                            else
                                if u7 ~= nil then 46 else 45
                        elseif dispatch < 46 then
                            v7 = true
                            dispatch = if u887.cachedEPos == nil then 51 else 46
                        else
                            v7 = false
                            dispatch = if u7 == nil then 51 else 47
                        end
                    elseif dispatch < 49 then
                        if dispatch < 48 then
                            v7 = false
                            dispatch = if u887.cachedEPos == nil then 51 else 48
                        else
                            dispatch = if (u7 - u887.cachedEPos).Magnitude < 0.3 then 50 else 49
                        end
                    elseif dispatch < 50 then
                        v7 = false
                        dispatch = 51
                    elseif dispatch < 51 then
                        v7 = true
                        dispatch = 51
                    else
     
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.bu #4 keys=EyeYaw,resolve,Resolve range=14632-25363 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]     else
                        v8 = not (dispatch < 57)
                        dispatch = 58
                    end
                elseif dispatch < 65 then
                    if not (dispatch < 63) then
                        dispatch = if dispatch < 64 then
                            if not u887.lastEnemyPos then 68 else 64
                        else
                            if not u887.lastEnemyTime then 68 else 65
                    elseif dispatch < 62 then
                        return u887.cachedYaw, u887.cachedTwist
                    else
                        function c(a1, a2)
                            -- Line: 4
                            -- upvalues: u887 (ref), u780 (val), u1396 (ref), u32 (val), u7 (ref), u8 (ref)
                            u887.cachedTime = u780
                            u887.cachedEyeYaw = u1396
                            u887.cachedNetTwist = u32
                            u887.cachedEPos = u7
                            u887.cachedLPos = u8
                            u887.cachedYaw = a1
                            u887.cachedTwist = a2

                            return a1, a2
                        end

                        v7 = 0
                        dispatch = if not u7 then 69 else 63
                    end
                elseif dispatch < 67 then
                    if dispatch < 66 then
                        dispatch = if not (0.001 < u780 - u887.lastEnemyTime) then 68 else 66
                    else
                        v8 = u780 - u887.lastEnemyTime
                        dispatch = if not (v8 < 0.35) then 68 else 67
                    end
                elseif dispatch < 68 then
                    v9 = u7.X - u887.lastEnemyPos.X
                    v10 = u7.Z - u887.lastEnemyPos.Z
                    v7 = math.sqrt(v9 * v9 + v10 * v10) / v8
                    dispatch = 68
                elseif dispatch < 69 then
                    u887.lastEnemyPos = u7
                    u887.lastEnemyTime = u780
                    u887.resolvedSpeed = v7
                    dispatch = 69
                else
                    dispatch = if not (v7 > 1.2) then 71 else 70
                end
            elseif dispatch < 104 then
                if dispatch < 87 then
                    if dispatch < 78 then
                        if dispatch < 74 then
                            if dispatch < 72 then
                                if dispatch < 71 then
                                    u887.isMoving = true
                                    u887.lastMoveTime = u780
                                    u887.nextLbyUpdateTime = u780 + 0.22
                                    u887.lbyFlickActive = false
                                    u887.detectedMode = "moving_lby"
                                    u887.lastResolvedOffsetDeg = 0
                                    u887.side = 0

                                    return (c(u1396, 0))
                                else
                                    dispatch = if not u887.isMoving then 73 else 72
                                end
                            elseif dispatch < 73 then
                                u887.isMoving = false
                                u887.nextLbyUpdateTime = u780 + 0.22
                                dispatch = 73
                            else
                                dispatch = if not u887.nextLbyUpdateTime then 79 else 74
                            end
                        elseif dispatch < 76 then
                            dispatch = if dispatch < 75 then
                                if not (0 < u887.nextLbyUpdateTime) then 79 else 75
                            else
                                if not (u887.nextLbyUpdateTime <= u780) then 79 else 76
                        else
                            if not (dispatch < 77) then
                                u887.lbyFlickActive = true
                                u887.detectedMode = "lby_update_predict"
                                u887.lastResolvedOffsetDeg = 0

                                return (c(u1396, 0))
                            end

                            dispatch = if not (u780 - u887.nextLbyUpdateTime < 0.12) then 78 else 77
                        end
                    elseif dispatch < 82 then
                        if dispatch < 80 then
                            if dispatch < 79 then
                                u887.lbyFlickActive = false
                                u887.nextLbyUpdateTime = u780 + 1.1
                                dispatch = 79
                            else
                                dispatch = if u887.lastEyeYaw == nil then 81 else 80
                            end
                        else
                            v7 = if dispatch < 81 then
                                NormalizeAngle(u1396 - u887.lastEyeYaw)
                            else
                                0
                            dispatch = 82
                        end
                    elseif dispatch < 84 then
                        dispatch = if dispatch < 83 then
                            if u887.lastEyeYaw == nil then 88 else 83
                        else
                            if not (1.745 < (abs(v7))) then 88 else 84
                    elseif dispatch < 85 then
                        u887.defensiveTicks = 5
                        u887.defensiveActive = true
                        u887.defensiveType = "yaw_flick"
                        dispatch = if u887.preDefensiveEyeYaw == nil then 86 else 85
                    elseif dispatch < 86 then
                        dispatch = if not (0.4 < u780 - (u887.lastEyeYawTime or 0)) then 87 else 86
                    else
                        u887.preDefensiveEyeYaw = u887.lastEyeYaw
                        dispatch = 87
                    end
                elseif dispatch < 95 then
                    if dispatch < 91 then
                        if dispatch < 89 then
                            if dispatch < 88 then
                                u887.defensiveFlickYaw = u1396
                                dispatch = 93
                            else
                                dispatch = if not u887.defensiveTicks then 92 else 89
                            end
                        elseif dispatch < 90 then
                            dispatch = if not (0 < u887.defensiveTicks) then 92 else 90
                        else
                            u887.defensiveTicks = u887.defensiveTicks - 1
                            dispatch = if not (u887.defensiveTicks <= 0) then 93 else 91
                        end
                    elseif dispatch < 93 then
                        if dispatch < 92 then
                            u887.defensiveActive = false
                            u887.preDefensiveEyeYaw = nil
                        else
                            u887.defensiveActive = false
                        end

                        dispatch = 93
                    elseif dispatch < 94 then
                        u887.lastEyeYaw = u1396
                        u887.lastEyeYawTime = u780
                        dispatch = if not u887.defensiveActive then 106 else 94
                    else
                        dispatch = if u887.preDefensiveEyeYaw == nil then 106 else 95
                    end
                elseif dispatch < 99 then
                    if dispatch < 97 then
                        if dispatch < 96 then
                            u887.detectedMode = "defensive_counter"
                            dispatch = if u887.side == 0 then 97 else 96
                        else
                            side = u887.side
                            dispatch = 98
                        end
                    elseif dispatch < 98 then
                        side = 1
                        dispatch = 98
                    else
                        v9 = u887.misses % 4
                        preDefensiveEyeYaw = u887.preDefensiveEyeYaw
                        dispatch = if v9 ~= 0 then 100 else 99
                    end
                elseif dispatch < 101 then
                    if dispatch < 100 then
                        v11 = side * 58
                        dispatch = 105
                    else
                        dispatch = if v9 ~= 1 then 102 else 101
                    end
                elseif dispatch < 102 then
                    preDefensiveEyeYaw = u887.defensiveFlickYaw or u1396
                    v11 = -side * 58
                    dispatch = 105
                else
                    if not (dispatch < 103) then
                        u887.lastResolvedOffsetDeg = 0
                        return (c(preDefensiveEyeYaw, 0))
                    end

                    dispatch = if v9 ~= 2 then 104 else 103
                end
            elseif dispatch < 137 then
                if dispatch < 128 then
                    if dispatch < 108 then
                        if dispatch < 106 then
                            if not (dispatch < 105) then
                                v9 = rad(v11)
                                u887.lastResolvedOffsetDeg = v11

                                return (c(NormalizeAngle(preDefensiveEyeYaw - v9), v9))
                            end

                            v11 = -side * 86
                            dispatch = 105
                        elseif dispatch < 107 then
                            dispatch = if u887.twistHistory then 108 else 107
                        else
                            u887.twistHistory = table.create(16, 0)
                            u887.twistHistoryIdx = 1
                            u887.twistHistoryCount = 0
                            dispatch = 108
                        end
                    elseif dispatch < 110 then
                        if dispatch < 109 then
                            v7 = NormalizeAngle(u1396 - v2)
                            v8 = u32 or v7
                            dispatch = if v8 == nil then 139 else 109
                        else
                            twistHistory = u887.twistHistory
                            v10 = u887.twistHistoryIdx or 1
                            twistHistory[v10] = v8
                            u887.twistHistoryIdx = v10 % 16 + 1
                            v10 = math.min(16, (u887.twistHistoryCount or 0) + 1)
                            u887.twistHistoryCount = v10
                            dispatch = if not (v10 >= 4) then 138 else 110
                        end
                    elseif dispa
13:16:39 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.bu #5 keys=desync,Resolve range=31511-33752 ---
13:16:39 -- [PB ALWAYS RESOLVE V4]    if dispatch < 142 then
                        v8 = true
                        dispatch = if 0.15 <= (abs(v7)) then 145 else 142
                    else
                        dispatch = if u887.jitterDetected == true then 144 else 143
                    end
                elseif dispatch < 144 then
                    v8 = false
                    dispatch = 145
                elseif dispatch < 145 then
                    v8 = true
                    dispatch = 145
                else
                    dispatch = if v8 then 151 else 146
                end
            elseif dispatch < 150 then
                if dispatch < 148 then
                    if dispatch < 147 then
                        dispatch = if u887.jitterDetected then 151 else 147
                    else
                        u887.detectedMode = "no_desync"
                        u887.lastResolvedOffsetDeg = 0
                        u887.side = 0
                        v9 = u32 or 0
                        dispatch = if not (0.001 < (abs(v9))) then 149 else 148
                    end
                else
                    v10 = if dispatch < 149 then NormalizeAngle(u1396 - v9) else u1396
                    dispatch = 150
                end
            elseif dispatch < 152 then
                if dispatch < 151 then
                    return (c(v10, v9))
                else
                    v9 = false
                    dispatch = if u32 == nil then 155 else 152
                end
            elseif dispatch < 153 then
                dispatch = if 1.25 <= (abs(u32)) then 154 else 153
            else
                v9 = not (dispatch < 154)
                dispatch = 155
            end
        elseif dispatch < 224 then
            if dispatch < 189 then
                if dispatch < 172 then
                    if dispatch < 163 then
                        if dispatch < 159 then
                            if dispatch < 157 then
                                if dispatch < 156 then
                                    dispatch = if not v9 then 157 else 156
                                else
                                    v10 = 1.5009831567151233
                                    dispatc
13:16:39 -- [PB ALWAYS RESOLVE V4] RELATED_CONTEXTS_OMITTED ReplicatedStorage.SharedEngine.bb.bu count=4
13:16:39 -- [PB ALWAYS RESOLVE V4] PROGRESS 29/172 ReplicatedStorage.SharedEngine.bb.c label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] RELATED_HIT ReplicatedStorage.SharedEngine.bb.c bytes=8202 resolverHits=23
13:16:40 -- [PB ALWAYS RESOLVE V4] --- RESOLVER CONTEXT ReplicatedStorage.SharedEngine.bb.c #1 keys=Resolver,resolve,EyeYaw,resolved_yaw range=956-8202 ---
13:16:40 -- [PB ALWAYS RESOLVE V4] ftArm",
    rightleg = "RightLeg",
    right_leg = "RightLeg",
    rleg = "RightLeg",
    r_leg = "RightLeg",
    ["6"] = "RightLeg",
    leftleg = "LeftLeg",
    left_leg = "LeftLeg",
    lleg = "LeftLeg",
    l_leg = "LeftLeg",
    ["7"] = "LeftLeg",
}
u0.HITBOX_INDEX_TO_NAME = {"Head", "UpperTorso", "LowerTorso", "RightArm", "LeftArm", "RightLeg", "LeftLeg"}
u0.HITBOX_NAME_TO_INDEX = {
    Head = 1,
    UpperTorso = 2,
    LowerTorso = 3,
    RightArm = 4,
    LeftArm = 5,
    RightLeg = 6,
    LeftLeg = 7,
}
u0.DEFAULT_HITBOX_PRIORITY = {"Head", "LowerTorso", "UpperTorso", "RightArm", "LeftArm", "RightLeg", "LeftLeg"}
u0.Overrides = {HitboxMinDmg = {}, HitboxHitchance = {}, HitboxMultipoints = {}}
u0.PlistData = table.create(u0.MAX_SLOTS + 1)
local MAX_SLOTS_2 = u0.MAX_SLOTS

for i = 0, MAX_SLOTS_2 do
    u0.PlistData[i] = {}
end

u0.ResolverConfig = {Enabled = true, Mode = "Adaptive", MissLimit = 1, BaimAfterMisses = 2}

function u0.createSlotState() -- Line: 4
    return {
        misses = 0,
        cycleIndex = 1,
        side = 1,
        baseSide = 1,
        lastMissTime = 0,
        lastHitSide = nil,
        lastHitOffsetDeg = nil,
        lastHitTime = 0,
        lastEnemyPos = nil,
        lastEnemyTime = nil,
        resolvedSpeed = nil,
        detectedMode = nil,
        lastTwist = nil,
        lastResolvedOffsetDeg = 58,
        jitterCount = 0,
        lastJitterTime = 0,
        jitterDetected = false,
        jitterType = "none",
        jitterPeriod = 1,
        jitterClusterPos = 1.0122909661567112,
        jitterClusterNeg = -1.0122909661567112,
        jitterMean = 0,
        twistHistory = table.create(16, 0),
        twistHistoryIdx = 1,
        twistHistoryCount = 0,
        isMoving = false,
        lastMoveTime = 0,
        nextLbyUpdateTime = 0,
        lastLbyYaw = 0,
        lastEyeYaw = nil,
        lastEyeYawTime = 0,
        lbyBreakerDetected = false,
        lbyFlickActive = false,
        defensiveActive = false,
        defensiveTicks = 0,
        preDefensiveEyeYaw = nil,
        defensiveFlickYaw = nil,
        defensiveType = nil,
        cachedTime = 0,
        cachedEyeYaw = nil,
        cachedNetTwist = nil,
        cachedEPos = nil,
        cachedLPos = nil,
        cachedYaw = nil,
        cachedTwist = nil,
        lastFsTime = 0,
        lastFsSide = 0,
        lastFsEPos = nil,
        lastFsLPos = nil,
    }
end

u0.ResolverState = table.create(u0.MAX_SLOTS + 1)
local MAX_SLOTS_4 = u0.MAX_SLOTS

for j = 0, MAX_SLOTS_4 do
    u0.ResolverState[j] = (u0.createSlotState())
end

u0.CurrentTarget = {
    damage = 0,
    hitchance = 0,
    distance = 0,
    resolved_yaw = 0,
    resolved_yaw_deg = 0,
    is_safe_point = false,
    is_baim = false,
    time = 0,
}
u0.EventListeners = {aim_fire = {}, aim_hit = {}, aim_miss = {}}
u0.solverCtx = nil

function u0.NormalizeHitbox(a1) -- Line: 4; upvalues: u0 (val)
    if type(a1) == "number" then
        return u0.HITBOX_INDEX_TO_NAME[a1]
    end

    if type(a1) == "string" then
        local v1 = u0.CANONICAL_HITBOX_MAP[string.lower(a1)]

        if v1 then
            return v1
        end

        if u0.HITBOX_NAME_TO_INDEX[a1] ~= nil then
            return a1
        end
    end

    return nil
end

function u0.HitboxNameToIndex(a1) -- Line: 4; upvalues: u0 (val)
    return u0.HITBOX_NAME_TO_INDEX[a1] or 1
end

function u0.HitboxIndexToName(a1) -- Line: 4; upvalues: u0 (val)
    return u0.HITBOX_INDEX_TO_NAME[a1] or "Head"
end

function u0.ResetOverrides() -- Line: 4; upvalues: u0 (val)
    local Overrides = u0.Overrides
    Overrides.Enabled = nil
    Overrides.SilentAim = nil
    Overrides.MinDmg = nil
    Overrides.Hitchance = nil
    Overrides.Hitboxes = nil
    Overrides.HitboxPriority = nil

    table.clear(Overrides.HitboxMinDmg)
    table.clear(Overrides.HitboxHitchance)
    table.clear(Overrides.HitboxMultipoints)

    Overrides.MultipointScale = nil
    Overrides.ForceBAim = nil
    Overrides.ForceSafePoint = nil
    Overrides.SafePointHitparts = nil
    Overrides.TargetSelection = nil
end

function u0.ClearCurrentTarget() -- Line: 4; upvalues: u0 (val)
    local CurrentTarget = u0.CurrentTarget
    CurrentTarget.slot = nil
    CurrentTarget.player = nil
    CurrentTarget.character = nil
    CurrentTarget.part_name = nil
    CurrentTarget.part_index = nil
    CurrentTarget.aim_point = nil
    CurrentTarget.damage = 0
    CurrentTarget.hitchance = 0
    CurrentTarget.distance = 0
    CurrentTarget.resolved_yaw = 0
    CurrentTarget.resolved_yaw_deg = 0
    CurrentTarget.is_safe_point = false
    CurrentTarget.is_baim = false
    CurrentTarget.time = 0
end

function u0.SetCurrentTarget(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12) -- Line: 4; upvalues: u0 (val)
    local CurrentTarget = u0.CurrentTarget
    CurrentTarget.slot = a1
    CurrentTarget.player = a2
    CurrentTarget.character = a3
    CurrentTarget.part_name = a4
    CurrentTarget.part_index = a5
    CurrentTarget.aim_point = a6
    CurrentTarget.damage = a7
    CurrentTarget.hitchance = a8
    CurrentTarget.distance = a9
    CurrentTarget.resolved_yaw = a10
    CurrentTarget.resolved_yaw_deg = math.deg(a10)
    CurrentTarget.is_safe_point = a11
    CurrentTarget.is_baim = a12
    CurrentTarget.time = os.clock()
end

function u0.GetCurrentTarget() -- Line: 4; upvalues: u0 (val)
    if u0.CurrentTarget.slot ~= nil and os.clock() - u0.CurrentTarget.time < 0.25 then
        return u0.CurrentTarget
    end

    return nil
end

local function C(a1) -- Line: 4
    a1.misses = 0
    a1.cycleIndex = 1
    a1.side = 1
    a1.baseSide = 1
    a1.lastMissTime = 0
    a1.lastHitSide = nil
    a1.lastHitOffsetDeg = nil
    a1.lastHitTime = 0
    a1.lastEnemyPos = nil
    a1.lastEnemyTime = nil
    a1.resolvedSpeed = nil
    a1.detectedMode = nil
    a1.lastTwist = nil
    a1.jitterCount = 0
    a1.lastJitterTime = 0
    a1.jitterDetected = false
    a1.jitterType = "none"
    a1.jitterPeriod = 1
    a1.jitterClusterPos = 1.0122909661567112
    a1.jitterClusterNeg = -1.0122909661567112
    a1.jitterMean = 0

    if not a1.twistHistory then
        a1.twistHistory = table.create(16, 0)
    else
        table.clear(a1.twistHistory)
    end

    a1.twistHistoryIdx = 1
    a1.twistHistoryCount = 0
    a1.lastResolvedOffsetDeg = 58
    a1.isMoving = false
    a1.lastMoveTime = 0
    a1.nextLbyUpdateTime = 0
    a1.lastLbyYaw = 0
    a1.lastEyeYaw = nil
    a1.lastEyeYawTime = nil
    a1.lbyBreakerDetected = false
    a1.lbyFlickActive = false
    a1.defensiveActive = false
    a1.defensiveTicks = 0
    a1.preDefensiveEyeYaw = nil
    a1.defensiveFlickYaw = nil
    a1.defensiveType = nil
    a1.cachedTime = 0
    a1.cachedYaw = nil
    a1.cachedTwist = nil
    a1.lastFsTime = 0
    a1.lastFsSide = 0
    a1.lastFsEPos = nil
    a1.lastFsLPos = nil
end

function u0.ResetResolverState(a1) -- Line: 4; upvalues: u0 (val), C (val)
    local v1

    if a1 ~= nil then
        local v2 = u0.ResolverState[a1]

        if not v2 then
            return
        end

        C(v2)

        return
    end

    local MAX_SLOTS = u0.MAX_SLOTS

    for i = 0, MAX_SLOTS do
        v1 = u0.ResolverState[i]

        if v1 then
            C(v1)
        end
    end
end

return u0
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 30/172 ReplicatedStorage.SharedEngine.be label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 31/172 ReplicatedStorage.SharedEngine.bf label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 32/172 ReplicatedStorage.SharedEngine.bj label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 33/172 ReplicatedStorage.SharedEngine.bl label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 34/172 ReplicatedStorage.SharedEngine.bl.bh label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 35/172 ReplicatedStorage.SharedEngine.bl.n label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 36/172 ReplicatedStorage.SharedEngine.bo label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 37/172 ReplicatedStorage.SharedEngine.bs label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 38/172 ReplicatedStorage.SharedEngine.bs.ao label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 39/172 ReplicatedStorage.SharedEngine.bs.ar label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 40/172 ReplicatedStorage.SharedEngine.bs.bc label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 41/172 ReplicatedStorage.SharedEngine.bs.bw label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 42/172 ReplicatedStorage.SharedEngine.bs.bz.aa label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 43/172 ReplicatedStorage.SharedEngine.bs.bz.bk label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 44/172 ReplicatedStorage.SharedEngine.bs.bz.dc label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 45/172 ReplicatedStorage.SharedEngine.bs.bz.dk label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 46/172 ReplicatedStorage.SharedEngine.bs.ck label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 47/172 ReplicatedStorage.SharedEngine.bs.cr label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 48/172 ReplicatedStorage.SharedEngine.bs.cy label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 49/172 ReplicatedStorage.SharedEngine.bs.dj.ak label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 50/172 ReplicatedStorage.SharedEngine.bs.dj.bg label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 51/172 ReplicatedStorage.SharedEngine.bs.dj.bq label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 52/172 ReplicatedStorage.SharedEngine.bs.dj.bv label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 53/172 ReplicatedStorage.SharedEngine.bs.dj.ca label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 54/172 ReplicatedStorage.SharedEngine.bs.dj.co label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 55/172 ReplicatedStorage.SharedEngine.bs.dj.cp label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 56/172 ReplicatedStorage.SharedEngine.bs.dj.cq label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 57/172 ReplicatedStorage.SharedEngine.bs.dj.dl label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 58/172 ReplicatedStorage.SharedEngine.bs.dj.dz label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 59/172 ReplicatedStorage.SharedEngine.bs.dj.ee label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 60/172 ReplicatedStorage.SharedEngine.bs.dj.ei label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 61/172 ReplicatedStorage.SharedEngine.bs.dj.ej label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 62/172 ReplicatedStorage.SharedEngine.bs.dj.fk label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 63/172 ReplicatedStorage.SharedEngine.bs.dj.fz label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 64/172 ReplicatedStorage.SharedEngine.bs.dj.g label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 65/172 ReplicatedStorage.SharedEngine.bs.dj.j label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 66/172 ReplicatedStorage.SharedEngine.bs.dj.o label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 67/172 ReplicatedStorage.SharedEngine.bs.dm label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 68/172 ReplicatedStorage.SharedEngine.bs.dn label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 69/172 ReplicatedStorage.SharedEngine.bs.du label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 70/172 ReplicatedStorage.SharedEngine.bs.ey label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 71/172 ReplicatedStorage.SharedEngine.bs.fc label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 72/172 ReplicatedStorage.SharedEngine.bs.fi label=SharedEngine-module-scan
13:16:40 -- [PB ALWAYS RESOLVE V4] PROGRESS 73/172 ReplicatedStorage.SharedEngine.bs.fj label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 74/172 ReplicatedStorage.SharedEngine.bs.fo label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 75/172 ReplicatedStorage.SharedEngine.bs.fu label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 76/172 ReplicatedStorage.SharedEngine.bs.i label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 77/172 ReplicatedStorage.SharedEngine.bs.m label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 78/172 ReplicatedStorage.SharedEngine.bs.r label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 79/172 ReplicatedStorage.SharedEngine.bs.x label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 80/172 ReplicatedStorage.SharedEngine.cc label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 81/172 ReplicatedStorage.SharedEngine.cg label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 82/172 ReplicatedStorage.SharedEngine.cs label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 83/172 ReplicatedStorage.SharedEngine.cx label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 84/172 ReplicatedStorage.SharedEngine.di label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 85/172 ReplicatedStorage.SharedEngine.ds label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 86/172 ReplicatedStorage.SharedEngine.ds.aw label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 87/172 ReplicatedStorage.SharedEngine.ds.d label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 88/172 ReplicatedStorage.SharedEngine.ds.dt label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 89/172 ReplicatedStorage.SharedEngine.ds.fb label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 90/172 ReplicatedStorage.SharedEngine.ds.fd label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 91/172 ReplicatedStorage.SharedEngine.dw label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 92/172 ReplicatedStorage.SharedEngine.e label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 93/172 ReplicatedStorage.SharedEngine.ea label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 94/172 ReplicatedStorage.SharedEngine.ea.au label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 95/172 ReplicatedStorage.SharedEngine.ea.ba label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 96/172 ReplicatedStorage.SharedEngine.ea.y label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 97/172 ReplicatedStorage.SharedEngine.ed label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 98/172 ReplicatedStorage.SharedEngine.ed.ai label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 99/172 ReplicatedStorage.SharedEngine.ed.eg label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 100/172 ReplicatedStorage.SharedEngine.ed.eq label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 101/172 ReplicatedStorage.SharedEngine.ed.k label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 102/172 ReplicatedStorage.SharedEngine.em.bd label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 103/172 ReplicatedStorage.SharedEngine.em.bn label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 104/172 ReplicatedStorage.SharedEngine.em.cm label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 105/172 ReplicatedStorage.SharedEngine.em.cw label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 106/172 ReplicatedStorage.SharedEngine.em.fq label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 107/172 ReplicatedStorage.SharedEngine.en label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 108/172 ReplicatedStorage.SharedEngine.ep label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 109/172 ReplicatedStorage.SharedEngine.ep.c label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 110/172 ReplicatedStorage.SharedEngine.ep.ek label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 111/172 ReplicatedStorage.SharedEngine.ep.z label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 112/172 ReplicatedStorage.SharedEngine.es label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 113/172 ReplicatedStorage.SharedEngine.et label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 114/172 ReplicatedStorage.SharedEngine.et.am label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 115/172 ReplicatedStorage.SharedEngine.et.by label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 116/172 ReplicatedStorage.SharedEngine.et.ci label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 117/172 ReplicatedStorage.SharedEngine.et.dv label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 118/172 ReplicatedStorage.SharedEngine.et.eb label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 119/172 ReplicatedStorage.SharedEngine.et.ec label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 120/172 ReplicatedStorage.SharedEngine.et.eo label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 121/172 ReplicatedStorage.SharedEngine.et.fp label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 122/172 ReplicatedStorage.SharedEngine.ev.dd.dh label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 123/172 ReplicatedStorage.SharedEngine.ev.dd.u label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 124/172 ReplicatedStorage.SharedEngine.ev.dp.bm label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 125/172 ReplicatedStorage.SharedEngine.ev.dp.cl label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 126/172 ReplicatedStorage.SharedEngine.ev.ef label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 127/172 ReplicatedStorage.SharedEngine.ev.el label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 128/172 ReplicatedStorage.SharedEngine.ev.s.ah label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 129/172 ReplicatedStorage.SharedEngine.ev.s.aj label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 130/172 ReplicatedStorage.SharedEngine.ev.s.al label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 131/172 ReplicatedStorage.SharedEngine.ev.s.dq label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 132/172 ReplicatedStorage.SharedEngine.ev.s.dr label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 133/172 ReplicatedStorage.SharedEngine.ev.s.fa label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 134/172 ReplicatedStorage.SharedEngine.ev.s.fx label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 135/172 ReplicatedStorage.SharedEngine.ew label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 136/172 ReplicatedStorage.SharedEngine.ez label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 137/172 ReplicatedStorage.SharedEngine.ez.an label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 138/172 ReplicatedStorage.SharedEngine.ez.au label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 139/172 ReplicatedStorage.SharedEngine.ez.fm label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 140/172 ReplicatedStorage.SharedEngine.f label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 141/172 ReplicatedStorage.SharedEngine.ff label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 142/172 ReplicatedStorage.SharedEngine.fl label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 143/172 ReplicatedStorage.SharedEngine.fs label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 144/172 ReplicatedStorage.SharedEngine.ft label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 145/172 ReplicatedStorage.SharedEngine.fv label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 146/172 ReplicatedStorage.SharedEngine.ga label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 147/172 ReplicatedStorage.SharedEngine.p label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 148/172 ReplicatedStorage.SharedEngine.p.a label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 149/172 ReplicatedStorage.SharedEngine.p.ae label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 150/172 ReplicatedStorage.SharedEngine.p.af label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 151/172 ReplicatedStorage.SharedEngine.p.bi label=SharedEngine-module-scan
13:16:41 -- [PB ALWAYS RESOLVE V4] PROGRESS 152/172 ReplicatedStorage.SharedEngine.p.bp label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 153/172 ReplicatedStorage.SharedEngine.p.ce label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 154/172 ReplicatedStorage.SharedEngine.p.ce.ag label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 155/172 ReplicatedStorage.SharedEngine.p.ce.bt label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 156/172 ReplicatedStorage.SharedEngine.p.ce.cd label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 157/172 ReplicatedStorage.SharedEngine.p.ce.cu label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 158/172 ReplicatedStorage.SharedEngine.p.ce.fw label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 159/172 ReplicatedStorage.SharedEngine.p.ct label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 160/172 ReplicatedStorage.SharedEngine.p.cy label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 161/172 ReplicatedStorage.SharedEngine.p.de label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 162/172 ReplicatedStorage.SharedEngine.p.eu label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 163/172 ReplicatedStorage.SharedEngine.p.fg label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 164/172 ReplicatedStorage.SharedEngine.p.fn label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 165/172 ReplicatedStorage.SharedEngine.p.fn.br label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 166/172 ReplicatedStorage.SharedEngine.p.fn.cb label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 167/172 ReplicatedStorage.SharedEngine.p.fn.ch label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 168/172 ReplicatedStorage.SharedEngine.p.h label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 169/172 ReplicatedStorage.SharedEngine.p.l label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 170/172 ReplicatedStorage.SharedEngine.q label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 171/172 ReplicatedStorage.SharedEngine.t label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] PROGRESS 172/172 ReplicatedStorage.SharedEngine.v label=SharedEngine-module-scan
13:16:42 -- [PB ALWAYS RESOLVE V4] ========== SUMMARY ==========
13:16:42 -- [PB ALWAYS RESOLVE V4] targets=172 scanned=172 primarySources=2 primaryHits=6 relatedSources=5 relatedHits=151 decompileFailures=0 truncatedSources=0 skipped=0 outputChars=144518
13:16:42 -- [PB ALWAYS RESOLVE V4] NOTE: No server state or remotes were modified. Server-only implementation may not be visible to a client.
13:16:42 -- [PB ALWAYS RESOLVE V4] ========== END ==========
13:17:42 -- [PB NS STATE]	State changed
13:17:42 -- IsVipServer:	false
13:17:42 -- AllAdminMods:	0
13:17:42 -- AdminNoSpreadBit:	false
13:17:42 -- NoSpreadRound:	false
13:17:42 -- RoundNoSpreadVoteActive:	false
13:17:42 -- NoSpreadVote:	
13:17:42 -- State:	RoundEnded
