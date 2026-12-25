AQUELIS LAGCOMP / CHARACTER REPLICATION DUMP
PlaceId: 122764594952227
Player: ink_lov2
Sources: 236
Matched: 173
Decompile failures: 0

========== REMOTE INVENTORY ==========
RemoteFunction | ReplicatedStorage.ex.MedalAdminAction
RemoteEvent | ReplicatedStorage.ex.InventoryPacketEvent
RemoteEvent | ReplicatedStorage.ex.WeaponDropSwap
RemoteFunction | ReplicatedStorage.ex.LuaTextFilter
RemoteFunction | ReplicatedStorage.ex.LuaHttpProxy
RemoteFunction | ReplicatedStorage.ex.AdminModeration
RemoteFunction | ReplicatedStorage.ex.GetServerList
RemoteEvent | ReplicatedStorage.ex.dx
UnreliableRemoteEvent | ReplicatedStorage.ex.aq
RemoteEvent | ReplicatedStorage.Http

========== MATCHED SOURCE CONTEXTS ==========

SOURCE: PlayerScripts/Players.ink_lov2.PlayerScripts.cf | matched terms: 21
TERM: Interpolate
TERM: CFrame
TERM: HumanoidRootPart
TERM: MoveDirection
TERM: FireServer
TERM: ServerSimTimeOffset
TERM: Ping
TERM: Network
TERM: Tick
TERM: Timestamp
TERM: Character
TERM: RemotePrevPositions
TERM: AdaptiveInterpDelay
TERM: RootPart
TERM: Stepped
TERM: Velocity
TERM: Position
TERM: RemoteRenderTick
TERM: Heartbeat
TERM: RenderStepped
TERM: RemoteRenderAlpha

--- SOURCE BYTES 5782-8869 ---
h = 0
        camYaw = 0
        camRoll = 0
        vpX = 0
        vpY = 0
        vpZ = 0
        apX = 0
        apY = 0
        apZ = 0
        u64 = false
        u63 = true
        u1817 = false
        u1841 = false
        ClientState.IsDeathCamActive = false

        if mySlotId then
            ClientState.IsDead[mySlotId] = false
            ClientState.Health[mySlotId] = 100
        end

        if u17 then
            u17.DoubleTapIsCharging = false
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapShifting = false
        end

        if localCollide then
            local u48 = CFrame.new(a1 + Vector3.new(0, 2.5, 0))
            localCollide.CFrame = u48

            if localCollide.Parent then
                pcall(function() -- Line: 4; upvalues: u48 (val)
                    localCollide.Parent:PivotTo(u48)
                end)
            end
        end

        CurrentCamera = workspace.CurrentCamera or CurrentCamera

        if CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            local v1 = u2538(a1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
            CurrentCamera.CFrame = v1
            CurrentCamera.Focus = v1
        end
    end

    if v14 then
        v14(function() -- Line: 4; upvalues: LocalPlayer (val), Rk (val)
            local Characters = workspace:FindFirstChild("Characters")
            local Character = Characters and Characters:FindFirstChild(LocalPlayer.Name)
                or LocalPlayer.Character
            local _localCollide = Character and Character:FindFirstChild("Collide") or localCollide
            local v1 = if LocalPlayer:GetAttribute("Team") ~= "T" then
                Vector3.new(-224.47000122070312, 838, -542.9000244140625)
            else
                Vector3.new(-334.1199951171875, 845, -759.4299926757812)

            Rk(if not _localCollide then v1 else if not ((math.abs(_localCollide.Position.Y)) < 5000) then v1 else _localCollide.Position)
        end)
    end
end

local u2180 = require(u1748:WaitForChild("ds"))
u2180.Init()

local u2729 = u1934.GetUnreliableEvent()
local u2752 = u1934.GetReliableEvent()
local u2775 = 0
local u2818 = nil
local u2841 = nil
local u2864 = nil
local u2887 = nil
local da = require(u1748:WaitForChild("da"))

function da.OnLocalJumped(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerJump then
        u2180.OnLocalPlayerJump(a1)
    end
end

function da.OnLocalLanded(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerLand then
        u2180.OnLocalPlayerLand(a1)
    end
end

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
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u

--- SOURCE BYTES 16444-19733 ---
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
            u1934.S

--- SOURCE BYTES 23585-27126 ---
 = false,
                LowerTorso = false,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            MultipointScale = 50,
            Autowall = true,
            Awall = true,
        }
    end

    u2514.HvHWeaponConfigs = {Global = v15(true), ["SSG 08"] = v15(false), ["Desert Eagle"] = v15(false)}
end

function u17.ResetDoubleTap() -- Line: 4; upvalues: u17 (ref)
    u17.DoubleTapChargedTicks = 0
    u17.DoubleTapIsCharging = false
    u17.DoubleTapShifting = false
    u17.DoubleTapRechargeCooldownTicks = 0
    u17.DoubleTapActive = false

    if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
        u17.DoubleTapKeybind:SetActive(false, true)
    end
end

do
    local u522 = 0

    function u17.SetDoubleTapActive(a1)
        -- Line: 4
        -- upvalues: u17 (ref), u2316 (val), u522 (ref), u2795 (ref), u1793 (ref), u2224 (val)
        local v1 = a1 == true
        local v2 = u17.DoubleTapActive == true
        local v3, v4 = u2316.GetDTStats()

        if v1 == v2 then
            return
        end

        local v5 = os.clock()

        if v5 - u522 < 0.22 then
            if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
                u17.DoubleTapKeybind:SetActive(v2, true)
            end

            return
        end

        u522 = v5
        u17.DoubleTapActive = v1

        if v1 then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false

            if u17.FlushChokedPackets then
                u17.FlushChokedPackets()
            end

            if not u2795 then
                return
            end

            u2795(true)

            return
        end

        if u17.FlushChokedPackets then
            u17.FlushChokedPackets()
        end

        if not v2 or not (v4 <= v3) then
            if not u17.CancelDoubleTapCharge then
                u17.DoubleTapChargedTicks = 0
                u17.DoubleTapIsCharging = false
                u17.DoubleTapRechargeCooldownTicks = 0

                u2316.ResetDTState()
            else
                u17.CancelDoubleTapCharge()
            end
        elseif not u1793 then
            u2316.QueueDTRelease()

            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = u2224.DT_COOLDOWN_TICKS
        elseif not u17.CancelDoubleTapCharge then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = 0

            u2316.ResetDTState()
        else
            u17.CancelDoubleTapCharge()
        end

        if u2795 then
            u2795(true)
        end
    end
end

u2514.SetDoubleTapActive = u17.SetDoubleTapActive

do
    local u538 = {"Head", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}

    function u17.SyncActiveCombatConfig(a1)
        -- Line: 4
        -- upvalues: u2514 (val), u2061 (val), u17 (ref), u538 (val), u2795 (ref)
        local Awall, v1, v2, v3
        local HvHWeaponConfigs = u2514.HvHWeaponConfigs or {}
        local Global = HvHWeaponConfigs.Global or {}
        local v4 = HvHWeaponConfigs["SSG 08"]
        local v5 = HvHWeaponConfigs["Desert Eagle"]
        local v6 = false
        local v7 = Global

        if a1 ~= "Scout" or not v4 then
            if a1 == "Deagle" and v5 and v5.Enabled == true then
                v7 = v5
                v6 = true
            end


--- SOURCE BYTES 42797-44407 ---
pvalues: u17 (ref), u2056 (val)
    u17.BacktrackVisualize = a1 == true

    if a1 ~= true and u2056 and u2056.SetAllVisible then
        u2056.SetAllVisible(false)
    end
end

function u17.GetBacktrackVisualize() -- Line: 4; upvalues: u17 (ref)
    return u17.BacktrackVisualize == true
end

local u3090 = nil
local u3110 = nil

function u17.GetBacktrackSnapshot(a1) -- Line: 4; upvalues: u3090 (ref)
    if u3090 then
        return u3090(a1)
    end

    return nil
end

function u17.GetBacktrackInterpolated(a1, a2) -- Line: 4; upvalues: u3110 (ref)
    if u3110 then
        return u3110(a1, a2)
    end

    return false, 0, 0, 0, 0, 0, 0, 0, false, nil
end

function u17.SetManualsEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.Manuals = a1 == true
    u2058.SetManualsEnabled(a1)

    if not u17.Manuals then
        u17.ActiveManual = nil
        u2058.SetActiveManual(nil)
    end

    u2795()
end

function u17.GetManualsEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetManualsEnabled()
end

function u17.SetActiveManual(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.ActiveManual = a1
    u2058.SetActiveManual(a1)
    u2795()
end

function u17.GetActiveManual() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetActiveManual()
end

function u17.SetManualIndicators(a1) -- Line: 4; upvalues: u17 (ref)
    u17.ManualIndicators = a1 == true
end

function u17.GetManualIndicators() -- Line: 4; upvalues: u17 (ref)
    return u17.ManualIndicators == true
end

function u17.SetManualIndicatorsOffset(a1) -- Line: 4; upvalues: u17

--- SOURCE BYTES 52023-54080 ---
AfterMisses()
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

    v18 = CurrentCamera:FindFirstChild("VMTempStorage")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("ServerBulletVisualizers")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("HitboxVisualizers")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = ReplicatedStorage:FindFirstChild("Weapons")

    if v18 then
        for i, j in v18:GetChildren() do
            if j:IsA("Tool") then
                for k, n in j:GetDescendants() do
                    if n:IsA("BasePart") then
                        n.CanCollide = false
                        n.CanQuery = false
                        n.CanTouch = false
                    end
                end
            

--- SOURCE BYTES 56175-57813 ---
ot u17.Karambit then "KnifeHold" else "KarambitHold"
    else
        "ButterflyHold"
    u68:PlayAnim(v19)
end

local u3165 = 0
local u3168 = 0
local u3171 = 0
local u3174 = 0
local u3176 = {}

function da.GetVisualRig(a1) -- Line: 4; upvalues: u3176 (val)
    return u3176[a1]
end

local u3179 = {}
local u3182 = {}
local u3184 = {}
local u3187 = {}
local u3189 = {}
local u3192 = {}
local u3195 = {}
local u3198 = {}

do
    local u3200 = {}
    local u3203 = {}

    if u2061 and u2061.SetSlotMappings then
        u2061.SetSlotMappings(u3189, u3192)
    end

    local u2512 = {}
    local u3205 = nil
    local u3207 = nil
    local u2414 = {
        ArmsEnabled = false,
        ArmsMaterial = "Default",
        ArmsTransparency = 0,
        WeaponEnabled = false,
        WeaponMaterial = "Default",
        WeaponTransparency = 0,
    }
    u2414.ArmsColor = Color3.fromRGB(255, 255, 255)
    u2414.WeaponColor = Color3.fromRGB(255, 255, 255)
    u2514.CustomVM = u2414

    local function at(a1) -- Line: 4; upvalues: u3070 (val), LocalPlayer (val), u3200 (val), u1647 (val)
        if a1 and not u3070.FriendlyFire then
            local Attribute = LocalPlayer:GetAttribute("Team")

            if Attribute and Attribute ~= "None" and Attribute ~= "" then
                local v1
                local v2 = u3200[a1]

                if v2 ~= nil then
                    v1 = false

                    if v2 ~= "" then
                        v1 = false

                        if v2 ~= "None" then
                            v1 = v2 == Attribute
                        end
                    end

                    

--- SOURCE BYTES 74572-78171 ---
Part.CanQuery = false
                Part.CastShadow = false
                Part.Anchored = true
                Part.Parent = workspace.CurrentCamera
                local ImageHandleAdornment = Instance.new("ImageHandleAdornment")
                ImageHandleAdornment.Name = "Adornment"
                ImageHandleAdornment.Adornee = Part
                ImageHandleAdornment.AlwaysOnTop = true
                ImageHandleAdornment.Size = Vector2.new(v1, v1)
                ImageHandleAdornment.CFrame = CFrame.Angles(-1.5707963267948966, 0, 0)
                ImageHandleAdornment.Image = "rbxassetid://80534883972788"
                ImageHandleAdornment.Color3 = PeekAssistColorActive
                ImageHandleAdornment.Transparency = v2
                ImageHandleAdornment.ZIndex = 1
                ImageHandleAdornment.Parent = Part
                local SurfaceGui = Instance.new("SurfaceGui")
                SurfaceGui.Name = "SurfaceGui"
                SurfaceGui.Adornee = Part
                SurfaceGui.Face = Enum.NormalId.Top
                SurfaceGui.AlwaysOnTop = true
                SurfaceGui.LightInfluence = 0
                SurfaceGui.PixelsPerStud = 50
                SurfaceGui.Parent = Part
                local ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Name = "Glow"
                ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.Image = "rbxassetid://80534883972788"
                ImageLabel.ImageColor3 = PeekAssistColorActive
                ImageLabel.ImageTransparency = v2
                ImageLabel.Parent = SurfaceGui
                u17.PeekMarkerPart = Part
                PeekMarkerPart = Part
            end

            local PeekAssistOrigin = u17.PeekAssistOrigin
            local v3 = u17.PeekAssistNormal or Vector3.new(0, 1, 0)
            PeekMarkerPart.Size = Vector3.new(v1, 0.05, v1)
            local v4 = math.abs(v3.Y)

            if not (v4 < 0.999) or not (0.5 < v3.Magnitude) then
                PeekMarkerPart.CFrame = CFrame.new(PeekAssistOrigin.X, PeekAssistOrigin.Y + 0.04, PeekAssistOrigin.Z)
            else
                v4 = Vector3.new(0, 1, 0):Cross(v3)

                if v4.Magnitude < 0.001 then
                    v4 = Vector3.new(1, 0, 0):Cross(v3)
                end

                local Unit = v4.Unit
                local Unit_2 = (v3:Cross(Unit)).Unit
                PeekMarkerPart.CFrame = CFrame.fromMatrix(Vector3.new(PeekAssistOrigin.X, PeekAssistOrigin.Y + 0.04, PeekAssistOrigin.Z), Unit, v3, Unit_2)
            end

            local Adornment = PeekMarkerPart:FindFirstChild("Adornment")

            if Adornment then
                Adornment.Size = Vector2.new(v1, v1)
                Adornment.Color3 = PeekAssistColorActive
                Adornment.Transparency = v2
            end

            local SurfaceGui_2 = PeekMarkerPart:FindFirstChild("SurfaceGui")
            local v5 = SurfaceGui_2 and SurfaceGui_2:FindFirstChild("Glow")

            if not v5 then
                return
            end

            v5.ImageColor3 = PeekAssistColorActive
            v5.ImageTransparency = v2

            return
        end

        if u17.PeekMarkerPart then
            u17.PeekMarkerPart:Destroy()

            u17.PeekMarkerPart = nil
        end
    end

    function u17.ResetPeekAssist() -- Line: 4; upvalues: u17 (ref)
        u17.PeekAssistActive = false
        u17.PeekAssistOrigin = nil
        u17.PeekAssistNormal = nil
        u17.PeekAssistIsRetreating = false

  

--- SOURCE BYTES 79163-82804 ---
            end
        end

        if u17.PeekAssist and u63 and not v3 then
            if not a1 then
                u17.PeekAssistActive = false
                u17.PeekAssistOrigin = nil
                u17.PeekAssistNormal = nil
            else
                u17.PeekAssistActive = true
                local X = u1286
                local Y_2 = u1287
                local Z = u1288
                local Y = Y_2

                if u3134 and u3134.Parent then
                    local Position = u3134.Position
                    X = Position.X
                    Y_2 = Position.Y - (if not u1302 then 5 else 3.6) * 0.5
                    Z = Position.Z
                    Y = Position.Y
                end

                local v4 = Vector3.new(X, Y + 1.2, Z)
                local v5 = u2438 and u2438(v4, (Vector3.new(0, -35, 0)))
                local Normal = Vector3.new(0, 1, 0)

                if v5 then
                    Y_2 = v5.Position.Y
                    Normal = v5.Normal
                end

                u17.PeekAssistOrigin = Vector3.new(X, Y_2, Z)
                u17.PeekAssistNormal = Normal
            end

            u17.PeekAssistIsRetreating = false
            u17.UpdatePeekMarker()

            return
        end

        u17.PeekAssistActive = false
        u17.PeekAssistOrigin = nil
        u17.PeekAssistNormal = nil
        u17.PeekAssistIsRetreating = false

        u17.UpdatePeekMarker()

        if not a1 and u17.ResetPeekAssistUI then
            u17.ResetPeekAssistUI()
        end
    end

    function u17.SetPeekAssistEnabled(a1) -- Line: 4; upvalues: u17 (ref)
        u17.PeekAssist = a1

        if not a1 then
            u17.SetPeekAssistActive(false)
        end
    end

    function u17.SetPeekAssistRetreatMode(a1) -- Line: 4; upvalues: u17 (ref)
        u17.PeekAssistRetreatMode = a1
    end

    function u17.SetPeekAssistColors(a1, a2) -- Line: 4; upvalues: u17 (ref)
        if a1 then
            u17.PeekAssistColorInactive = a1
        end

        if a2 then
            u17.PeekAssistColorActive = a2
        end

        if u17.UpdatePeekMarker then
            u17.UpdatePeekMarker()
        end
    end

    function u17.SetPeekAssistVisuals(a1, a2) -- Line: 4; upvalues: u17 (ref)
        if a1 then
            u17.PeekAssistSize = a1
        end

        if a2 then
            u17.PeekAssistTransparency = a2
        end

        if u17.UpdatePeekMarker then
            u17.UpdatePeekMarker()
        end
    end

    LocalPlayer.CharacterAdded:Connect(function() -- Line: 4; upvalues: u17 (ref)
        if u17.ResetPeekAssist then
            u17.ResetPeekAssist()
        end
    end)

    local u1451 = {}
    local u1452 = {}

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), ReplicatedStorage (val), ft (val), CurrentCamera (ref), u2414 (val), u2610 (ref)
        -- upvalues: u3142 (val), u69 (ref), u3150 (val), u3154 (val), u3146 (ref), LocalPlayer (val), u64 (ref)
        -- upvalues: u3132 (ref), da (val), u3192 (val), u3195 (val), u1647 (val), u67 (ref), u17 (ref), u3162 (ref)
        -- upvalues: u3200 (val), u1887 (ref), u3134 (ref), u3138 (ref), u68 (ref), u3176 (val), u3179 (val)
        -- upvalues: u3158 (ref), u3205 (ref), u3207 (ref), u3165 (ref), u1310 (ref), u3168 (ref), u1286 (ref)
        -- upvalues: u1287 (ref), u1288 (ref), u1986 (val), u1311 (ref), u1267 (ref), u1268 (ref), u1272 (ref)
        -- upvalues: u1273 (ref), u1274 (ref), u1429 (ref), u1428 (ref), u1269 (ref), u1270 (ref), u1958 (val)
        -- upvalues: u1271 (ref), u1266 (val), IdToEnum (val), eh (val), u3203 (val),

--- SOURCE BYTES 94262-96938 ---
TempStorage)
        end

        function u2414.SetWeaponEffectOfHolding(a1) -- Line: 4; upvalues: u2414 (upval), bf (val), VMTempStorage (ref)
            u2414.EffectOfHolding = a1 == true
            u2414.ApplyWeapon()
            bf.ApplyCustom(u2414.WeaponEnabled, u2414.EffectOfHolding, u2414.WeaponColor, u2414.WeaponMaterial, u2414.WeaponTransparency, VMTempStorage)
        end

        function u2414.GetWeaponCenter() -- Line: 4; upvalues: u3142 (upval), u3146 (upval)
            local Position, v1
            local b = u3142.b
            local v2 = 0
            local v3 = 0
            local v4 = 0
            local v5 = 0
            local v6 = #b

            for i = 1, v6 do
                v1 = b[i]

                if v1 and v1.Parent and v1.Transparency < 1 then
                    Position = v1.Position
                    v2 = v2 + Position.X
                    v3 = v3 + Position.Y
                    v4 = v4 + Position.Z
                    v5 = v5 + 1
                end
            end

            if v5 > 0 then
                local v7 = 1 / v5
                return (Vector3.new(v2 * v7, v3 * v7, v4 * v7))
            end

            if u3146 and u3146.Parent then
                return u3146.Position
            end

            return nil
        end

        function u2414.GetWeaponMuzzle() -- Line: 4; upvalues: u3142 (upval), u2414 (upval)
            local BulletStart, CFrame_3, Size, v1, v2, v3
            local CurrentCamera = workspace.CurrentCamera
            local CFrame_2 = CurrentCamera and CurrentCamera.CFrame
            local LookVector = if not CFrame_2 then Vector3.new(0, 0, -1) else CFrame_2.LookVector
            local Position = if not CFrame_2 then Vector3.new(0, 0, 0) else CFrame_2.Position
            local b = u3142.b
            local v4 = nil
            local v5 = (-1 / 0)
            local v6 = #b

            for i = 1, v6 do
                v3 = b[i]

                if v3 and v3.Parent then
                    BulletStart = v3:FindFirstChild("BulletStart") or v3:FindFirstChild("Muzzle")

                    if BulletStart and BulletStart:IsA("Attachment") then
                        return BulletStart.WorldPosition
                    end

                    if v3.Name ~= "BulletStart" and v3.Name ~= "Muzzle" then
                        if v3.Transparency < 1 then
                            CFrame_3 = v3.CFrame
                            Size = v3.Size
                            v1 = CFrame_3.Position
                                + LookVector
                                    * ((math.abs((CFrame_3.RightVector:Dot(LookVector))))
                               

--- SOURCE BYTES 131414-141505 ---
 v6:IsA("BasePart") then
                        if v6:IsA("Decal") then
                            v8 = if not v11 then 1 else 0

                            if v6.Transparency ~= v8 then
                                v6.Transparency = v8
                            end
                        end
                    elseif not v11 or not v7 then
                        v8 = if not v11 then
                            1
                        else
                            if v6.Name == "HumanoidRootPart" then
                                1
                            else
                                if v6.Name ~= "Collide" then 0 else 1

                        if v6.Transparency ~= v8 then
                            v6.Transparency = v8
                        end
                    end

                    Children_2 = v6:GetChildren()
                    v1 = #Children_2

                    for j = 1, v1 do
                        v6 = Children_2[j]
                        v2 = v9 and (v7 or v6.Name == "EquippedWeapon")

                        if not v6:IsA("BasePart") then
                            if v6:IsA("Decal") then
                                v3 = if not v11 then 1 else 0

                                if v6.Transparency ~= v3 then
                                    v6.Transparency = v3
                                end
                            end
                        elseif not v11 or not v2 then
                            v3 = if not v11 then
                                1
                            else
                                if v6.Name == "HumanoidRootPart" then
                                    1
                                else
                                    if v6.Name ~= "Collide" then 0 else 1

                            if v6.Transparency ~= v3 then
                                v6.Transparency = v3
                            end
                        end

                        Children_3 = v6:GetChildren()
                        v4 = #Children_3

                        for k = 1, v4 do
                            v6 = Children_3[k]

                            if not v6:IsA("BasePart") then
                                if v6:IsA("Decal") then
                                    v5 = if not v11 then 1 else 0

                                    if v6.Transparency ~= v5 then
                                        v6.Transparency = v5
                                    end
                                end
                            elseif not v11 or not v2 then
                                v5 = if not v11 then
                                    1
                                else
                                    if v6.Name == "HumanoidRootPart" then
                                        1
                                    else
                                        if v6.Name ~= "Collide" then 0 else 1

                                if v6.Transparency ~= v5 then
                                    v6.Transparency = v5
                                end
                            end
                        end
                    end
                elseif v6 ~= u69 and v6.Name ~= "VisualSkin" then
                    v7 = v9

                    if v7 then
                        v7 = true

                        if v6.Name ~= "Right Arm" then
                            v7 = true

                            if v6.Name ~= "Left Arm" then
                                v7 = v6.Name == "EquippedWeapon"
                            end
                        end
                    end

                    if not v6:IsA("BasePart") then
                        if v6:IsA("Decal") then
                            v8 = if not v11 then 1 else 0

                            if v6.Transparency ~= v8 then
                                v6.Transparency = v8
                            end
                        end
                    elseif not v11 or not v7 then
                        v8 = if not v11 then
                            1
                        else
                            if v6.Name == "HumanoidRootPart" then
                                1
                            else
                                if v6.Name ~= "Collide" then 0 else 1

                        if v6.Transparency ~= v8 then
                            v6.Transparency = v8
                        end
                    end

                    Children_2 = v6:GetChildren()
                    v1 = #Children_2

                    for n = 1, v1 do
                        v6 = Children_2[n]
                        v2 = v9 and (v7 or v6.Name == "EquippedWeapon")

                        if not v6:IsA("BasePart") then
                            if v6:IsA("Decal") then
                                v3 = if not v11 then 1 else 0

                                if v6.Transparency ~= v3 then
                                    v6.Transparency = v3
                                end
                            end
                        elseif not v11 or not v2 then
                            v3 = if not v11 then
                                1
                            else
                                if v6.Name == "HumanoidRootPart" then
                                    1
                                else
                                    if v6.Name ~= "Collide" then 0 else 1

                            if v6.Transparency ~= v3 then
                                v6.Transparency = v3
                            end
                        end

                        Children_3 = v6:GetChildren()
                        v4 = #Children_3

                        for m = 1, v4 do
                            v6 = Children_3[m]

                            if not v6:IsA("BasePart") then
                                if v6:IsA("Decal") then
                                    v5 = if not v11 then 1 else 0

                                    if v6.Transparency ~= v5 then
                                        v6.Transparency = v5
                                    end
                                end
                            elseif not v11 or not v2 then
                                v5 = if not v11 then
                                    1
                                else
                                    if v6.Name == "HumanoidRootPart" then
                                        1
                                    else
                                        if v6.Name ~= "Collide" then 0 else 1

                                if v6.Transparency ~= v5 then
                                    v6.Transparency = v5
                                end
                            end
                        end
                    end
                end
            end

            if v9 and v11 then
                u2414.ApplyArms()
                u2414.ApplyWeapon()
            end
        end

        function u3207(a1, a2) -- Line: 4; upvalues: u69 (upval)
            local Children_2, Children_3, v1, v2, v3
            local v4 = math.clamp(a2, 0, 1)
            local Children = a1:GetChildren()
            local v5 = #Children

            for i = 1, v5 do
                v2 = Children[i]

                if v2 ~= u69 and v2.Name ~= "VisualSkin" then
                    if not v2:IsA("BasePart") then
                        if v2:IsA("Decal") and v2.Transparency ~= v4 then
                            v2.Transparency = v4
                        end
                    elseif v2.Name ~= "HumanoidRootPart"
                        and v2.Name ~= "Collide"
                        and v2.Transparency ~= v4 then
                        v2.Transparency = v4
                    end

                    Children_2 = v2:GetChildren()
                    v3 = #Children_2

                    for j = 1, v3 do
                        v2 = Children_2[j]

                        if not v2:IsA("BasePart") then
                            if v2:IsA("Decal") and v2.Transparency ~= v4 then
                                v2.Transparency = v4
                            end
                        elseif v2.Name ~= "HumanoidRootPart"
                            and v2.Name ~= "Collide"
                            and v2.Transparency ~= v4 then
                            v2.Transparency = v4
                        end

                        Children_3 = v2:GetChildren()
                        v1 = #Children_3

                        for k = 1, v1 do
                            v2 = Children_3[k]

                            if not v2:IsA("BasePart") then
                                if v2:IsA("Decal") and v2.Transparency ~= v4 then
                                    v2.Transparency = v4
                                end
                            elseif v2.Name ~= "HumanoidRootPart"
                                and v2.Name ~= "Collide"
                                and v2.Transparency ~= v4 then
                                v2.Transparency = v4
                            end
                        end
                    end
                end
            end
        end

        local function hW(a1) -- Line: 4; upvalues: cx (val)
            return (cx.BuildR6Rig(a1 or "FallbackRig"))
        end

        local u110 = nil

        local function hP() -- Line: 4; upvalues: u110 (ref), cx (val)
            if not u110 or not u110.Parent then
                u110 = cx.BuildR6Rig("Default")
            end

            return u110
        end

        local function YR(a1) -- Line: 4; upvalues: AppearanceCache (val), u110 (ref), cx (val)
            if a1 ~= "" then
                local v1 = AppearanceCache:FindFirstChild(a1)

                if v1 and v1:IsA("Model") then
                    return v1
                end
            end

            local Default = AppearanceCache:FindFirstChild("Default")

            if Default and Default:IsA("Mo

--- SOURCE BYTES 141937-143905 ---
(upval), u3162 (upval), u3165 (upval), u1310 (upval), u3168 (upval)
            -- upvalues: u1286 (upval), u1287 (upval), u1288 (upval), u68 (upval), u1986 (upval), u1311 (upval)
            -- upvalues: u67 (upval), u17 (upval), u1887 (upval)
            local Children_2, v1, v2, v3

            if u69 then
                u69:Destroy()

                u69 = nil
                u3138 = nil
            end

            local v4 = a1:Clone()
            v4.Name = "VisualSkin"
            local HumanoidRootPart = v4:FindFirstChild("HumanoidRootPart") or v4.PrimaryPart

            for i, j in v4:GetDescendants() do
                if j:IsA("BasePart") then
                    j.CanCollide = false
                    j.CanTouch = false
                    j.CanQuery = false
                    j.CastShadow = true

                    if j ~= HumanoidRootPart then
                        j.Anchored = false
                        j.Massless = true
                    else
                        j.Anchored = true
                    end
                end
            end

            EnforceSlimRig(v4)

            v4.Parent = a2
            u69 = v4

            table.clear(u3142.c)
            table.clear(u3142.a)
            table.clear(u3142.b)
            table.clear(u3150)

            u3146 = nil
            local Children = v4:GetChildren()
            local v5 = #Children

            for k = 1, v5 do
                v3 = Children[k]

                if not v3:IsA("BasePart") then
                    if v3:IsA("Accessory") then
                        Children_2 = v3:GetChildren()
                        v1 = #Children_2

                        for n = 1, v1 do
                            v2 = Children_2[n]

                            if v2:IsA("BasePart") then
                                table.insert(u3142.a, v2)
                            end
                        end
                    end
                elseif v3

--- SOURCE BYTES 164036-165644 ---
it") == true
                            end

                            v5:PlayAnim((if v9 ~= "Knife" then v9 else if not v8 then if not v10 then "Knife" else "Karambit" else "Butterfly") .. "Hold")
                            u1887(v2, v9)
                        end

                        if Attribute and u2512[Attribute] then
                            local v11 = u2512[Attribute]
                            u2512[Attribute] = nil
                            local v12 = os.clock() - v11.timestamp

                            if v12 <= 1.5 then
                                local v13 = true

                                if Collide:GetAttribute("Butterfly") ~= true then
                                    v13 = u3195
                                        and u3195[Collide]
                                            and u3195[Collide]:GetAttribute("Butterfly") == true
                                end

                                v12 = true

                                if Collide:GetAttribute("Karambit") ~= true then
                                    v12 = u3195
                                        and u3195[Collide]
                                            and u3195[Collide]:GetAttribute("Karambit") == true
                                end

                                local v14 = if not v13 then
                                    if not v12 then "Knife" else "Karambit"
                                else
                                    "Butterfly"

                                if v11.actionType == 1 then
                               

--- SOURCE BYTES 193797-195497 ---
 Line: 4; upvalues: u18 (ref), u17_2 (ref)
            if u18 == -1 then
                u18 = a1
                return a1
            end

            local v1 = (a1 - u18) % 65536

            if v1 > 32768 then
                v1 = v1 - 65536
            end

            u18 = a1
            u17_2 = u17_2 + v1

            return u17_2
        end

        function u1452.GetCurrentServerSimTime() -- Line: 4; upvalues: da (upval), u19 (ref)
            local v1 = os.clock()
            local ServerSimTimeOffset = da.ServerSimTimeOffset or u19 or 0

            return v1 + ServerSimTimeOffset
        end

        function u1452.GetEstimatedServerTick() -- Line: 4; upvalues: u20 (ref), u18 (ref), u19 (ref), u2224 (upval)
            if not u20 then
                return u18 >= 0 and u18 or 0
            end

            return (os.clock() + u19) * u2224.TICK_RATE
        end

        function u1452.FindSlotCollide(a1) -- Line: 4; upvalues: u3189 (upval), Characters (upval), u3192 (upval)
            local v1 = u3189[a1]

            if v1 then
                return v1
            end

            if Characters then
                for i, j in Characters:GetChildren() do
                    v1 = j:FindFirstChild("Collide")

                    if v1 then
                        if v1:GetAttribute("SlotId") ~= a1 and j:GetAttribute("SlotId") ~= a1 then
                            continue
                        end

                        u3189[a1] = v1
                        u3192[v1] = a1

                        return v1
                    end
                end
            end

            return nil
        end

        function u1452.ResolveWeaponPrefix(a1, a2

--- SOURCE BYTES 197305-198913 ---
     if a2 == "Knife" then 0.2 else if a2 ~= "Zeus" then 0.07 else 0.2
                        else
                            0.2
                    else
                        0.5

                if u9 - v2 < v3 then
                    return
                end

                u11[a1] = u9
                v3 = u3179[a3]

                if not v3 then
                    u2512[a1] = {
                        actionType = 1,
                        weaponId = a2,
                        timestamp = u9,
                        shotYaw = a4,
                        shotPitch = a5,
                        shotOrigin = a6,
                    }
                    return
                end

                u3187[a3] = 0
                v3:SetFrozen(false)

                v2 = if a2 ~= "Knife" then
                    u3211[a2]
                else
                    (u1452.ResolveWeaponPrefix("Knife", a3)) .. "Attack"

                if v2 then
                    v3:PlayAnim(v2, true)
                end

                if a2 == "Knife" then
                    task.delay(
                        0.04,
                        function()
                            -- Line: 4
                            -- upvalues: u12 (upval), a1 (val), u9 (val), a4 (val), u2204 (upval), dh (upval)
                            -- upvalues: da (upval), a5 (val), a6 (val), a3 (val), u2486 (upval), u2510 (upval)
                            -- upvalues: PlaySpatial (upval), u1982 (upval)
                            if (u12[a1] or 0) < u9 then
                                local v1, v2, v3
  

--- SOURCE BYTES 205426-207170 ---
.15
                end
            end

            u15 = v25
            u16 = v18

            if u20 then
                v18 = v26 - u19
                v20 = math.abs(v18)

                if not (v20 > 1.5) then
                    v20 = u19
                    u19 = v20 + v18 * (if not (v18 > 0) then 0.025 else 0.12)
                else
                    u19 = v26
                end
            else
                u19 = v26
                u20 = true
            end

            da.AdaptiveInterpDelay = math.clamp(2 * FIXED_DT + u14 * 2, 0.015625, 0.046875)
            da.PredictiveLead = 0
            da.ServerSimTimeOffset = u19

            if v23 == 0 then
                u2316.OnAckOnly(v22, u14)
                return
            end

            v26 = u2157.GetSharedParams()
            v20 = false

            for i = 1, v23 do
                v1 = v24[i]
                slotId = v1.slotId
                stateFlags = v1.stateFlags
                v3 = bit32.band(stateFlags, STATE_ON_GROUND) ~= 0
                v4 = bit32.band(stateFlags, STATE_FORCE_SNAP) ~= 0
                v5 = bit32.band(stateFlags, STATE_CROUCHING) ~= 0
                v6 = bit32.band(stateFlags, STATE_FAKELAG) ~= 0
                v7 = bit32.band(stateFlags, STATE_CLIMBING) ~= 0
                v8 = bit32.band(stateFlags, STATE_OWNER_CORR) ~= 0
                v2 = v1.duckByte / 255
                v9 = v1.tagPenaltyByte / 255

                if u3132 == nil or slotId ~= u3132 then
                    v10 = u3189[slotId]

                    if not v10 and Characters and 0.05 < v25 - u13 then
                        u13 = v25
                        v10 = u1452.FindSlotCollide(slotId)
                    end

          

--- SOURCE BYTES 218189-219798 ---
d

                    u17.DoubleTapChargedTicks = 0
                    u17.DoubleTapIsCharging = false
                    u17.DoubleTapShifting = false
                    u17.DoubleTapRechargeCooldownTicks = 14

                    if u17.ResetPeekAssist then
                        u17.ResetPeekAssist()
                    end

                    if u17.ResetFakeLagQueue then
                        u17.ResetFakeLagQueue()
                    end
                end

                u2752.FireServer(u2752, WriteWorldSync(u2980, u3002, u3024))
                u2795(true, true)
            end
        )

        u1452.RegisterHandler(
            SV_BACKPACK_SYNC,
            function(a1, a2) -- Line: 4; upvalues: u67 (upval), da (upval)
                if a2 < 3 then
                    return
                end

                u67:Deserialize(a1, 1)

                if da.OnLocalInventorySynced then
                    da.OnLocalInventorySynced()
                end
            end
        )

        u1452.RegisterHandler(
            SV_WEAPON_ACTION,
            function(a1, a2)
                -- Line: 4
                -- upvalues: ReadServerWeaponAction (val), EnumToId (upval), u3189 (upval), u3134 (upval), u3132 (upval)
                -- upvalues: da (upval), u1272 (upval), u67 (upval), u1645 (upval), u1273 (upval), u1274 (upval)
                -- upvalues: PlaySpatial (val), u3179 (upval), u2512 (upval), ft (upval), u1452 (upval), u3212 (upval)
                -- upvalues: u1586 (upval), PlaySequence (val), u3176 (upval), u1887 (upval), u30 (val)
                loca

--- SOURCE BYTES 220953-222561 ---
 0
                            u1273 = false
                            u1274 = 0
                            da.LocalScopeLevel = 0
                        end
                    end

                    return
                end

                if u16 and not v9 then
                    v9 = u3179[u16]

                    if not v9 then
                        u2512[u5] = {
                            actionType = v2,
                            weaponId = v8,
                            timestamp = os.clock(),
                            shotYaw = v5,
                            shotPitch = v6,
                            shotOrigin = v7,
                        }
                        return
                    end

                    if v2 == 1 then
                        ft.StopSequence(u16)
                        u1452.ExecuteRemoteAttack(u5, v8, u16, v5, v6, v7)

                        return
                    end

                    if v2 == 2 then
                        v4 = if v8 ~= "Knife" then
                            u3212[v8]
                        else
                            (u1452.ResolveWeaponPrefix("Knife", u16)) .. "Inspect"

                        if not v4 then
                            return
                        end

                        v9:PlayAnim(v4, true)

                        return
                    end

                    if v2 == 3 then
                        v1 = u1586[v8]

                        if v1 then
                            v9:PlayAnim(v1, true)
                        end

                        f

--- SOURCE BYTES 302328-304290 ---
c: %d%%]", inacc, (math.round(hitchance)))
                elseif v3 == 2 then
                    v7 = "resolver"
                elseif v3 == 3 then
                    v7 = "occlusion"
                elseif v3 ~= 4 then
                    if v3 == 5 then
                        v7 = "death (target)"
                    elseif v3 == 7 then
                        v7 = string.format("lagcomp [delta: %+dt | rewind: %dt | ~%dms rtt]", (v6 or 32768) - 32768, v5 or 0, (math.round((LocalPlayer:GetNetworkPing()) * 2000)))
                    end
                elseif v6 == nil then
                    v7 = "death (local)"
                else
                    local NetworkPing = LocalPlayer:GetNetworkPing()
                    v7 = string.format("death (local) [diff: %dt | ~%dt (~%dms) ping]", v6, math.round(NetworkPing * 64), (math.round(NetworkPing * 1000)))
                end

                local v8 = u2061.HitboxIndexToName(v2)
                local v9 = u3189[v1]
                local Name = "Unknown"
                v3 = nil

                if not v9 then
                    for i, j in u1647:GetPlayers() do
                        Character = j.Character
                        Collide = Character and Character:FindFirstChild("Collide")

                        if Collide and Collide:GetAttribute("SlotId") == v1 then
                            Name = j.Name
                            v3 = j
                            break
                        end
                    end
                elseif not v9.Parent then
                    for k, n in u1647:GetPlayers() do
                        Character = n.Character
                        Collide = Character and Character:FindFirstChild("Collide")

                        if Collide and Collide:GetAttribute("SlotId") == v1 then
                            Name = n.Name
                            v3 = n
                            break
                        end


--- SOURCE BYTES 314519-317413 ---
en
                return
            end

            local v2 = u1452.ReliableHandlers[buffer.readu8(a1, 0)]

            if v2 then
                v2(a1, v1)
            end
        end)

        function u2864(a1) -- Line: 4; upvalues: u1934 (upval), es (val)
            u1934.SendSaveCrosshair(es.Serialize(a1))
        end

        function u2887() -- Line: 4; upvalues: u1934 (upval)
            u1934.SendFetchCrosshair()
        end

        if bs then
            function bs.OnSaveConfigNetwork(a1, a2) -- Line: 4; upvalues: u1934 (upval), hy (val)
                u1934.SendSaveConfig(hy(a1), a2)
            end

            function bs.RequestCloudConfig(a1) -- Line: 4; upvalues: u1934 (upval)
                u1934.SendLoadConfig(a1)
            end

            function bs.OnDeleteConfigNetwork(a1) -- Line: 4; upvalues: u1934 (upval), hy (val)
                u1934.SendDeleteConfig(hy(a1))
            end

            function bs.FetchCloudConfigs() -- Line: 4; upvalues: u1934 (upval)
                u1934.SendFetchConfigs()
            end

            task.defer(function() -- Line: 4; upvalues: bs (val)
                if bs.FetchCloudConfigs then
                    bs.FetchCloudConfigs()
                end
            end)
        end

        task.defer(function() -- Line: 4; upvalues: u2887 (upval)
            u2887()
        end)

        u1934.SendWorldSync(u2980, u3002, u3024)

        task.spawn(function() -- Line: 4; upvalues: LocalPlayer (upval), u1934 (upval)
            local v1

            while true do
                v1 = math.clamp(math.floor((LocalPlayer:GetNetworkPing()) * 1000 + 0.5), 0, 999)
                LocalPlayer:SetAttribute("Ping", v1)

                if u1934 and u1934.SendPingReport then
                    u1934.SendPingReport(v1)
                end

                task.wait(10)
            end
        end)
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: ft (val), eh (val), u1958 (val), u1934 (val), u2414 (val), u17 (ref), u3198 (val), u1647 (val)
        -- upvalues: u1345 (ref), u1675 (val), LocalPlayer (val), u63 (ref), u64 (ref), u3132 (ref), da (val)
        -- upvalues: u1344 (ref), u2610 (ref), u1272 (ref), u2658 (ref), CurrentCamera (ref), u1310 (ref), u1311 (ref)
        -- upvalues: u2586 (ref), u2958 (val), u1267 (ref), u1273 (ref), u1274 (ref), u1268 (ref), u1269 (ref)
        -- upvalues: u1270 (ref), u1586 (val), u68 (ref), u3134 (ref), u1286 (ref), u1287 (ref), u1288 (ref)
        -- upvalues: u1322 (ref), u1773 (ref), u1271 (ref), u67 (ref), u1645 (ref), u1430 (ref), u1275 (ref)
        -- upvalues: u1302 (ref), u1428 (ref), u1429 (ref), u1619 (val), u2061 (val), u3189 (val), u3192 (val), at (val)
        -- upvalues: u3176 (val), u3184 (val), u3179 (val), u2204 (val), dh (val), u2486 (ref), u2462 (ref), u3070 (val)
        -- upvalues: u2316 (val), u1793 (ref)

--- SOURCE BYTES 331966-333584 ---
-- Line: 4; upvalues: u1310 (upval)
                return u1310
            end,
            camPitch = function() -- Line: 4; upvalues: u1311 (upval)
                return u1311
            end,
            slotToCollide = u3189,
            collideToSlot = u3192,
            getLocalCollide = function() -- Line: 4; upvalues: u3134 (upval)
                return u3134
            end,
            isTeammate = at,
            isProtected = ho,
            remoteVisualRigs = u3176,
            remotePrevPositions = u3184,
            remoteAnimControllers = u3179,
            getBacktrackInterp = function(a1) -- Line: 4; upvalues: u2204 (upval), dh (upval)
                return u2204[a1], dh
            end,
            getEquippedItem = function() -- Line: 4; upvalues: u67 (upval)
                if u67 then
                    return (u67:GetEquippedItem())
                end

                return nil
            end,
            worldBulletRaycast = u2486,
            worldBulletRayParams = u2462,
            hvhCombat = u17,
            adminModifiers = u3070,
            clientState = da,
        })

        local PredictDamage = u2061.PredictDamage
        local CalculateHitchance = u2061.CalculateHitchance
        local GetEffectiveMinDmgValue = u2061.GetEffectiveMinDmgValue
        u17.PredictDamage = PredictDamage
        u17.CalculateHitchance = CalculateHitchance

        function u17.GetRagebotTarget(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 4; upvalues: u2061 (upval)
            return u2061.GetTarget(a1, a2, a3, a4, a5, a6, a7, a8)
        end

        u17.GetEffectiveMinDmg

--- SOURCE BYTES 336008-337626 ---
           -- upvalues: u1272 (upval), u1296 (upval), u1297 (upval), u1298 (upval), u1428 (upval)
            -- upvalues: GetEffectiveMinDmgValue (val), u89 (ref), u2586 (upval), u2538 (upval), u1313 (upval)
            -- upvalues: u1314 (upval), u1315 (upval), u1316 (upval), u1317 (upval), u1318 (upval), u1647 (upval)
            -- upvalues: u2775 (upval), u2085 (upval), u2462 (upval), u10 (val), u1429 (upval), u1319 (upval)
            -- upvalues: u1320 (upval), YR (val)
            local AdaptiveInterpDelay, Angle, Attribute, ClipSize, Color, Color_2, Color_3, Color_4, CreateBulletHole,
                CreateBulletHole_2, CreateBulletHole_3, CreateKnifeCut, DeployTime, EquippedItem, EquippedSlot,
                EvaluateAndPredictGunShot, FireRate, HITBOX_UPPER_TORSO, HITBOX_UPPER_TORSO_2, Id, Id_2, Item, Item_2,
                LastRageTarget, LookVector, LookVector_2, LookVector_3, Magnitude, Magnitude_2, Magnitude_3,
                Magnitude_4, Magnitude_5, Material, Material_2, Material_3, Material_4, Normal, Normal_2, Normal_3,
                Normal_4, Position, Position_2, Position_3, Position_4, Position_5, PredictMeleeHit_2, RecentShots,
                Unit, Unit_2, Unit_3, Walk, damage, hitbox_id, hitchance, hitchance_2, maxReach, partIndex, partName,
                resolvedYaw, slot, target, target_2, u4607, u4610, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
                v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32,
                v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48

--- SOURCE BYTES 419631-422014 ---
      v6 = 0
                                    v7 = u1322 % 65536
                                    dispatch = if v55.Type == "Melee" then 531 else 322
                                end
                            elseif not (dispatch < 324) then
                                dispatch = if dispatch < 325 then
                                    if not u17.DoubleTapIsCharging then 327 else 325
                                else
                                    if not u17.GetEffectiveVelocity then 327 else 326
                            elseif dispatch < 323 then
                                dispatch = if EquippedItem.Id == "Zeus" then 531 else 323
                            else
                                v8 = u1296
                                v9 = u1297
                                v10 = u1298
                                v11 = u1301
                                dispatch = if not u17 then 327 else 324
                            end
                        elseif dispatch < 339 then
                            if dispatch < 332 then
                                if dispatch < 329 then
                                    if dispatch < 327 then
                                        v13, v14, v15, v16 = u17.GetEffectiveVelocity()
                                        v8 = v13
                                        v9 = v14
                                        v10 = v15
                                        v11 = v16
                                        dispatch = 327
                                    elseif dispatch < 328 then
                                        v13 = math.sqrt(v8 * v8 + v10 * v10)
                                        dispatch = if not v55 then 331 else 328
                                    else
                                        dispatch = if not v55.Speed then 331 else 329
                                    end
                                elseif dispatch < 330 then
                                    v14 = v55.Speed[v5]
                                    dispatch = if v14 then 332 else 330
                                elseif dispatch < 331 then
                                    v14 = v55.Speed[1]
                                    dispatch = if v14 then 332 else 331
                                else
                                    v14 = 15.96

--- SOURCE BYTES 473143-476067 ---
 543 then
                            v9 = false
                            dispatch = 544
                        elseif dispatch < 544 then
                            v9 = true
                            dispatch = 544
                        else
                            dispatch = if target_2 == nil then 547 else 545
                        end
                    elseif dispatch < 548 then
                        if dispatch < 546 then
                            dispatch = if not da.RemoteRenderTick then 547 else 546
                        else
                            v13 = if dispatch < 547 then da.RemoteRenderTick[target_2] else nil
                            dispatch = 548
                        end
                    elseif dispatch < 550 then
                        dispatch = if dispatch < 549 then
                            if not v13 then 551 else 549
                        else
                            if not (v13 > 0) then 551 else 550
                    elseif dispatch < 551 then
                        v10 = v13
                        v11 = math.clamp(math.round((da.RemoteRenderAlpha[target_2] or 0) * 255), 0, 255)
                        dispatch = 554
                    else
                        v15 = os.clock() + (da.ServerSimTimeOffset or 0)
                        AdaptiveInterpDelay = da.AdaptiveInterpDelay
                        dispatch = if AdaptiveInterpDelay then 553 else 552
                    end
                elseif dispatch < 559 then
                    if dispatch < 555 then
                        if dispatch < 553 then
                            AdaptiveInterpDelay = 0.0234375
                            dispatch = 553
                        elseif dispatch < 554 then
                            v15 = (v15 - AdaptiveInterpDelay) * 64
                            v14 = math.floor(v15)
                            v10 = v14 % 65536
                            v11 = math.clamp(math.round((v15 - v14) * 255), 0, 255)
                            dispatch = 554
                        else
                            SendWeaponAction(1, EquippedItem.Id, v7, v60, v44, v4, v6, target_2, hitbox_id, u1286, u1287, u1288, v9, v10, v11)

                            dispatch = if not da.RecentShots then 559 else 555
                        end
                    elseif dispatch < 557 then
                        if dispatch < 556 then
                            RecentShots = da.RecentShots
                            v15 = u1322 % 512
                            v16 = {}
                            dispatch = if not rageShotData then 557 else 556
                        else
                            hitchance_2 = rageShotData.hitchance
                            dispatch = if hitchance_2 then 558 else 557
                        end
                    elseif dispatch < 558 then
                        hitchance_2 = 

--- SOURCE BYTES 498336-499945 ---
      dispatch = 121
                    end
                elseif dispatch < 117 then
                    dispatch = if dispatch < 116 then
                        if not WeaponDropSwap then 122 else 116
                    else
                        if u28 ~= WeaponDropSwap then 118 else 117
                elseif dispatch < 118 then
                    dispatch = if u29 then 119 else 118
                else
                    u28 = WeaponDropSwap
                    u29 = WeaponDropSwap.FireServer
                    dispatch = 119
                end
            end
        end)

        u60.InputEnded:Connect(function(a1, a2)
            -- Line: 4
            -- upvalues: u2958 (upval), LocalPlayer (upval), u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval)
            -- upvalues: u68 (upval)
            if a1.UserInputType == u2958.PrimaryAttack then
                if LocalPlayer:GetAttribute("IsPlanting") == true then
                    u1934.SendWeaponAction(6, "C4", u1322, u1310, u1311)

                    if u68 then
                        u68:StopAnim("C4Plant")
                        u68:PlayAnim("C4Hold", true)
                    end
                end
            elseif a1.KeyCode == Enum.KeyCode.E
                and LocalPlayer:GetAttribute("IsPlanting") == true then
                u1934.SendWeaponAction(6, "C4", u1322, u1310, u1311)

                if u68 then
                    u68:StopAnim("C4Plant")
                    u68:PlayAnim("C4Hold", true)
                end
            end

            if a1.KeyCode == Enum.KeyCode.E then
       

--- SOURCE BYTES 508749-510357 ---
          u1274 = 0

            if u68 then
                u68:StopLayer(4)
            end

            PlaySpatial("scope", u3134 or Vector3.new(u1286, u1287, u1288), 0.9)

            if a2 and a2.Inaccuracy then
                local v1 = u1302 and a2.Inaccuracy.Duck[2] or a2.Inaccuracy.Stand[2]

                if v1 < u1428 then
                    u1428 = v1
                end
            end

            u1934.SendWeaponAction(4, a1, u1322, u1310, u1311, 1)
        end

        u1703.Heartbeat:Connect(function()
            -- Line: 4
            -- upvalues: LocalPlayer (upval), u64 (upval), u3132 (upval), da (upval), u17 (upval), u67 (upval)
            -- upvalues: u3070 (upval), u1271 (upval), u1430 (upval), u1302 (upval), u1287 (upval), u1286 (upval)
            -- upvalues: u1288 (upval), u3189 (upval), u3134 (upval), at (upval), ho (val), u3176 (upval), u3179 (upval)
            -- upvalues: u3184 (upval), u2061 (upval), u65 (val), u70 (val), u75 (val), u80 (val), u85 (val), u88 (val)
            -- upvalues: u2010 (upval), u2486 (upval), u1310 (upval), u1311 (upval), u2586 (upval), u1301 (upval)
            -- upvalues: u1305 (upval), u2958 (upval), u1303 (upval), CurrentCamera (upval), u2538 (upval)
            -- upvalues: u1313 (upval), u1314 (upval), u1315 (upval), u1316 (upval), u1317 (upval), u1318 (upval)
            -- upvalues: YI (val), u152 (ref), u1958 (upval), u1267 (upval), eh (upval), u1272 (upval), u1296 (upval)
            -- upvalues: u1297 (upval), u1298 (upval), u1428 (upval), GetEffectiveMinDmgValue (val), u90 (ref), YM (val)
            -- up

--- SOURCE BYTES 555640-557394 ---
                           v61 = u1298
                                    v3 = u1301
                                    dispatch = if not u17 then 161 else 158
                                end
                            elseif dispatch < 160 then
                                dispatch = if dispatch < 159 then
                                    if not u17.DoubleTapIsCharging then 161 else 159
                                else
                                    if not u17.GetEffectiveVelocity then 161 else 160
                            elseif dispatch < 161 then
                                v4, v5, v6, v7 = u17.GetEffectiveVelocity()
                                v59 = v4
                                v60 = v5
                                v61 = v6
                                v3 = v7
                                dispatch = 161
                            else
                                if not (dispatch < 162) then
                                    u17.RagebotWantsAutoStop = false
                                    return
                                end

                                v4 = math.sqrt(v59 * v59 + v61 * v61)
                                v61 = u2958.IsActionDown("Walk")
                                v59 = os.clock()
                                dispatch = if not (v59 < u1271) then 163 else 162
                            end
                        elseif dispatch < 167 then
                            if dispatch < 165 then
                                if dispatch < 164 then
                                    v6 = v24.FireRate or 0.25
                                    dispatch = if not u3070.RapidFire then 165 else 164
                                else
  

--- SOURCE BYTES 607746-609353 ---
d
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u2316 (val), u17 (ref), u1305 (ref), u1286 (ref), u1288 (ref), u2958 (val), u1451 (val)
        -- upvalues: u2272 (val), FIXED_DT (val), u67 (ref), u1958 (val), u1430 (ref), u1271 (ref), u1269 (ref)
        -- upvalues: u1268 (ref), u1275 (ref), u3070 (val), u1267 (ref), u1428 (ref), u1302 (ref), u1303 (ref)
        -- upvalues: u1287 (ref), u1311 (ref), u1310 (ref)
        local u0 = false

        function u17.GetEffectiveVelocity() -- Line: 4; upvalues: u2316 (upval)
            local v1 = u2316.GetVel()
            return v1.X, v1.Y, v1.Z, u2316.IsOnGround()
        end

        function u17.CancelDoubleTapCharge(a1) -- Line: 4; upvalues: u0 (ref), u17 (upval), u2316 (upval)
            u0 = false
            u17.DoubleTapIsCharging = false
            u17.DoubleTapChargedTicks = 0

            u2316.ResetDTState()
        end

        function u1451.s(a1)
            -- Line: 4
            -- upvalues: u17 (upval), u1305 (upval), u1286 (upval), u1288 (upval), u2958 (upval)
            if a1 then
                return false
            end

            if u17.DoubleTap and u17.DoubleTapActive then
                if u17.PeekAssist
                    and u17.PeekAssistActive
                    and u17.PeekAssistOrigin
                    and not u1305 then
                    local PeekAssistOrigin = u17.PeekAssistOrigin
                    local v1 = PeekAssistOrigin.X - u1286
                    local v2 = PeekAssistOrigin.Z - u1288

                    if 0.5625 < v1 * v1 + v2 * v2 then
               

--- SOURCE BYTES 621129-622741 ---
                              v6 = Z - Position.Z

                                    if v5 * v5 + v6 * v6 <= 6.25
                                        and (math.abs(Y - Position.Y)) <= 4.5 then
                                        return true
                                    end
                                end
                            end
                        end
                    end
                end
            end

            return false
        end

        u1703.RenderStepped:Connect(function(a1)
            -- Line: 4
            -- upvalues: u63 (upval), u2316 (upval), LocalPlayer (upval), u64 (upval), u3132 (upval), da (upval)
            -- upvalues: u12 (ref), u1296 (upval), u1297 (upval), u1298 (upval), u1323 (upval), u1273 (upval)
            -- upvalues: u1272 (upval), u1274 (upval), u1267 (upval), u17 (upval), u1451 (upval), u1675 (upval)
            -- upvalues: u1793 (upval), u2958 (upval), u2980 (upval), u11 (ref), u1301 (upval), u1305 (upval), u13 (ref)
            -- upvalues: u1310 (upval), u1311 (upval), u3068 (upval), u1306 (upval), u1308 (upval), u1286 (upval)
            -- upvalues: u1288 (upval), u67 (upval), u1958 (upval), u1271 (upval), u3070 (upval), u1430 (upval)
            -- upvalues: u3002 (upval), u3024 (upval), u3046 (upval), u1645 (upval), hg (val), u2157 (upval)
            -- upvalues: u2729 (upval), CL_INPUT (val), u1289 (upval), u1290 (upval), u1291 (upval), u1287 (upval)
            -- upvalues: u1303 (upval), u1292 (upval), u1304 (upval), u1302 (upval), u1307 (upval), u1309 (upval)
            -- upvalues: u1322 (upv

--- SOURCE BYTES 680333-682343 ---
7 (val), u3205 (upval), u2204 (upval), u1452 (upval)
                -- upvalues: dh (upval), u2061 (upval), u32 (val), u33 (val), u3184 (upval), u34 (val), u35 (val)
                -- upvalues: u36 (val), u37 (val), u38 (val), u39 (val), u3195 (upval), u1647 (upval), DUCK_BOX (upval)
                -- upvalues: STAND_BOX (upval), u3187 (upval), u42 (val), u45 (val), at (upval), u3198 (upval)
                -- upvalues: u75 (val), u3207 (upval), u3182 (upval), u46 (ref)
                local AdaptiveInterpDelay, AltFunction, ArmsTransparency, BaseC0, Collide, Collide_2, CurrentCamera_2,
                    CurrentYawDelta_3, DeathStats, DeathStats_2, DeathStats_3, EquippedItem, FakePitch,
                    HumanoidRootPart, KillerName, KillerName_2, KillerSlotId, KillerSlotId_2, LaggedFakeFeetYaw,
                    LaggedFakeTwist, Parent, Parent_2, Position, PrimaryPart, ServerSimTimeOffset, UpdateSlot,
                    VisualSkin, Walk, WeaponTransparency, X, X_3, X_4, Y, Y_2, Z, Z_4, Z_5, _crouch, _isSpectating,
                    _isSpectating_2, a, a_2, a_3, b, b_2, c, c_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
                    v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31,
                    v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51
                local dispatch = 0

                while true do
                    if dispatch < 192 then
                        if dispatch < 96 then
                            if dispatch < 48 then
                                if dispatch < 24 then
                                    if dispatch < 12 then
                                        if dispatch < 6 then
                                            if dispatch < 3 then
                                                if dispatch < 1 then
                                                    CurrentCamera_2 = workspace.CurrentCamera
             

--- SOURCE BYTES 760797-762409 ---
                            - 3.141592653589793
                                        dispatch = 319
                                    else
                                        v10 = u2058.GetDisplayTwist(v12)
                                        u68.ExtendedAngle = u2058.GetExtendedAngles()
                                        u68.RollAngle = u2058.GetRollAngle()

                                        u68:SetAimAngles(v7, v10, true)
                                        u68:SetMoveDirection(u1296, u1298, v4)
                                        u68:UpdateMovementState(u1297, v48, u1301, _crouch, v11)

                                        v14, v15, v16, v17 = u2058.GetTurnStepState()
                                        u68:SetTurnStepState(v14, v15, v16, v17)
                                        u2058.StepAnimationFreeze(u68, v1, v9)

                                        dispatch = 320
                                    end
                                elseif dispatch < 323 then
                                    dispatch = if dispatch < 321 then
                                        if not u2058 then 327 else 321
                                    else
                                        if dispatch < 322 then
                                            if not u2058.Overrides then 327 else 322
                                        else
                                            if u2058.Overrides.ShowFake == nil then 327 else 323
                                elseif dispatch < 324 then
                                    dispatch = if u

--- SOURCE BYTES 781078-783439 ---
                if dispatchExit8 then
                                        break
                                    end
                                end

                                dispatch = 411
                            end
                        elseif dispatch < 414 then
                            if dispatch < 412 then
                                dispatch = if not da then 413 else 412
                            elseif dispatch < 413 then
                                ServerSimTimeOffset = da.ServerSimTimeOffset
                                dispatch = if ServerSimTimeOffset then 414 else 413
                            else
                                ServerSimTimeOffset = 0
                                dispatch = 414
                            end
                        elseif dispatch < 415 then
                            v46 = os.clock() + ServerSimTimeOffset
                            dispatch = if not da then 416 else 415
                        elseif dispatch < 416 then
                            AdaptiveInterpDelay = da.AdaptiveInterpDelay
                            dispatch = if AdaptiveInterpDelay then 417 else 416
                        else
                            AdaptiveInterpDelay = FIXED_DT * 0.65
                            dispatch = 417
                        end
                    elseif dispatch < 681 then
                        if dispatch < 420 then
                            dispatch = if dispatch < 418 then
                                if not da then 419 else 418
                            else
                                if dispatch < 419 then if da.PredictiveLead then 420 else 419 else 420
                        elseif dispatch < 679 then
                            v24 = v46 - AdaptiveInterpDelay
                            v50 = math.exp(-18 * v1)
                            v46 = 0
                            v9 = u3176
                            v10 = nil
                            v11 = nil
                            local dispatchExit9 = nil

                            for i9, i10 in v9, v10, v11 do
                                local dispatch8 = 421

                                while true do
                                    if dispatch8 < 549 then
                                        if dispatch8 < 485 then
    

--- SOURCE BYTES 798780-800482 ---
      v19, _, v21, _, _, _, _, _, _, _, _, v31, v32 = dh.Sample(v16, v17, v1, nil)
                                                        dispatch8 = if not v19 then 586 else 472
                                                    else
                                                        X_3 = v19.X
                                                        Y_2 = v19.Y
                                                        Z_4 = v19.Z
                                                        da.RemoteRenderTick[v2] = v31
                                                        da.RemoteRenderAlpha[v2] = v32
                                                        dispatch8 = if not v15 then 565 else 473
                                                    end
                                                elseif dispatch8 < 475 then
                                                    if dispatch8 < 474 then
                                                        dispatch8 = if not v2 then 475 else 474
                                                    else
                                                        v30 = da.Crouching[v2]
                                                        dispatch8 = if v30 then 476 else 475
                                                    end
                                                elseif dispatch8 < 476 then
                                                    v30 = false
                                                    dispatch8 = 476
                                                else
                                                    v37 = X_3
                                                    v38 = Y_2
                  

--- SOURCE BYTES 825814-827426 ---
                                       v15:SetFrozen(true)

                                                            dispatch8 = 564
                                                        else
                                                            u3187[i9] = 0
                                                            i9.Size = v45

                                                            v15:SetAimAngles(v27, v28)
                                                            v15:SetMoveDirection(v40, v39, ((v21 - v15.CurrentYawDelta + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 - 3.141592653589793)

                                                            v47 = v37
                                                            dispatch8 = if v47 then 562 else 559
                                                        end
                                                    elseif dispatch8 < 560 then
                                                        dispatch8 = if 0.0001
                                                            < v41 * v41 + v26 * v26 then
                                                            561
                                                        else
                                                            560
                                                    else
                                                        v47 = false
                                                        dispatch8 = 562
                                                    end
                                         

--- SOURCE BYTES 827983-829595 ---
44, FIXED_DT, 0.35)))

                                                        dispatch8 = 564
                                                    end
                                                elseif dispatch8 < 564 then
                                                    u3187[i9] = nil
                                                    i9.Size = v45

                                                    v15:SetAimAngles(v27, v28)
                                                    v15:SetMoveDirection(v40, v39, ((v21 - v15.CurrentYawDelta + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 - 3.141592653589793)
                                                    v15:UpdateFromAnimCode(v29, v30, v37)
                                                    v15:SetFrozen(false)
                                                    v15:Update(v1)

                                                    dispatch8 = 564
                                                else
                                                    v42 = CFrame.Angles(0, ((v21 - v15.CurrentYawDelta + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 - 3.141592653589793, 0)
                                                    v45 = Y_2 + v43 * 3
                                                    i10.CFrame = CFrame.new(X_3, v45, Z_4) * v42
                                                    v46 = v46 + 1
                                                    u42[v46] = i9
                                                    u45[v46] = CFrame.new(X_3, Y_2 + i9.Size.Y *

--- SOURCE BYTES 863716-865716 ---
2682 (upval)
                if u2682 then
                    return (u2682())
                end

                return false
            end,
            GetBaseFOV = function() -- Line: 4; upvalues: u2658 (upval)
                if u2658 then
                    return (u2658())
                end

                return 70
            end,
            GetAccuracyPenalty = function() -- Line: 4; upvalues: u1428 (upval)
                return u1428
            end,
            GetEffectiveVelocity = function() -- Line: 4; upvalues: u1296 (upval), u1297 (upval), u1298 (upval), u1301 (upval), u17 (upval)
                local v1 = u1296
                local v2 = u1297
                local v3 = u1298
                local v4 = u1301

                if u17 and u17.DoubleTapIsCharging and u17.GetEffectiveVelocity then
                    local v5, v6, v7, v8 = u17.GetEffectiveVelocity()
                    v1 = v5
                    v2 = v6
                    v3 = v7
                    v4 = v8
                end

                return v1, v2, v3, v4
            end,
            IsCrouching = function() -- Line: 4; upvalues: u1302 (upval)
                return u1302
            end,
            IsDead = function() -- Line: 4; upvalues: LocalPlayer (upval), u64 (upval), u3132 (upval), da (upval)
                local Attribute = LocalPlayer:GetAttribute("Team")
                local v1 = true

                if LocalPlayer:GetAttribute("IsDead") ~= true then
                    v1 = (LocalPlayer:GetAttribute("Health") or 0) <= 0
                end

                local v2 = Attribute == "Spectator"
                local v3 = u64

                if not v3 then
                    if u3132 == nil then
                        v3 = v1 or v2
                    else
                        v3 = true

                        if da.IsDead[u3132] ~= true then
                            v3 = v1 or v2
                        end
                    end
           

SOURCE: StarterScripts/StarterPlayer.StarterPlayerScripts.cf | matched terms: 21
TERM: Interpolate
TERM: CFrame
TERM: HumanoidRootPart
TERM: MoveDirection
TERM: FireServer
TERM: ServerSimTimeOffset
TERM: Ping
TERM: Network
TERM: Tick
TERM: Timestamp
TERM: Character
TERM: RemotePrevPositions
TERM: AdaptiveInterpDelay
TERM: RootPart
TERM: Stepped
TERM: Velocity
TERM: Position
TERM: RemoteRenderTick
TERM: Heartbeat
TERM: RenderStepped
TERM: RemoteRenderAlpha

--- SOURCE BYTES 5786-8873 ---
h = 0
        camYaw = 0
        camRoll = 0
        vpX = 0
        vpY = 0
        vpZ = 0
        apX = 0
        apY = 0
        apZ = 0
        u64 = false
        u63 = true
        u1817 = false
        u1841 = false
        ClientState.IsDeathCamActive = false

        if mySlotId then
            ClientState.IsDead[mySlotId] = false
            ClientState.Health[mySlotId] = 100
        end

        if u17 then
            u17.DoubleTapIsCharging = false
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapShifting = false
        end

        if localCollide then
            local u48 = CFrame.new(a1 + Vector3.new(0, 2.5, 0))
            localCollide.CFrame = u48

            if localCollide.Parent then
                pcall(function() -- Line: 4; upvalues: u48 (val)
                    localCollide.Parent:PivotTo(u48)
                end)
            end
        end

        CurrentCamera = workspace.CurrentCamera or CurrentCamera

        if CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            local v1 = u2538(a1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
            CurrentCamera.CFrame = v1
            CurrentCamera.Focus = v1
        end
    end

    if v14 then
        v14(function() -- Line: 4; upvalues: LocalPlayer (val), Rk (val)
            local Characters = workspace:FindFirstChild("Characters")
            local Character = Characters and Characters:FindFirstChild(LocalPlayer.Name)
                or LocalPlayer.Character
            local _localCollide = Character and Character:FindFirstChild("Collide") or localCollide
            local v1 = if LocalPlayer:GetAttribute("Team") ~= "T" then
                Vector3.new(-224.47000122070312, 838, -542.9000244140625)
            else
                Vector3.new(-334.1199951171875, 845, -759.4299926757812)

            Rk(if not _localCollide then v1 else if not ((math.abs(_localCollide.Position.Y)) < 5000) then v1 else _localCollide.Position)
        end)
    end
end

local u2180 = require(u1748:WaitForChild("ds"))
u2180.Init()

local u2729 = u1934.GetUnreliableEvent()
local u2752 = u1934.GetReliableEvent()
local u2775 = 0
local u2818 = nil
local u2841 = nil
local u2864 = nil
local u2887 = nil
local da = require(u1748:WaitForChild("da"))

function da.OnLocalJumped(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerJump then
        u2180.OnLocalPlayerJump(a1)
    end
end

function da.OnLocalLanded(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerLand then
        u2180.OnLocalPlayerLand(a1)
    end
end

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
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u

--- SOURCE BYTES 16448-19737 ---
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
            u1934.S

--- SOURCE BYTES 23589-27130 ---
 = false,
                LowerTorso = false,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            MultipointScale = 50,
            Autowall = true,
            Awall = true,
        }
    end

    u2514.HvHWeaponConfigs = {Global = v15(true), ["SSG 08"] = v15(false), ["Desert Eagle"] = v15(false)}
end

function u17.ResetDoubleTap() -- Line: 4; upvalues: u17 (ref)
    u17.DoubleTapChargedTicks = 0
    u17.DoubleTapIsCharging = false
    u17.DoubleTapShifting = false
    u17.DoubleTapRechargeCooldownTicks = 0
    u17.DoubleTapActive = false

    if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
        u17.DoubleTapKeybind:SetActive(false, true)
    end
end

do
    local u522 = 0

    function u17.SetDoubleTapActive(a1)
        -- Line: 4
        -- upvalues: u17 (ref), u2316 (val), u522 (ref), u2795 (ref), u1793 (ref), u2224 (val)
        local v1 = a1 == true
        local v2 = u17.DoubleTapActive == true
        local v3, v4 = u2316.GetDTStats()

        if v1 == v2 then
            return
        end

        local v5 = os.clock()

        if v5 - u522 < 0.22 then
            if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
                u17.DoubleTapKeybind:SetActive(v2, true)
            end

            return
        end

        u522 = v5
        u17.DoubleTapActive = v1

        if v1 then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false

            if u17.FlushChokedPackets then
                u17.FlushChokedPackets()
            end

            if not u2795 then
                return
            end

            u2795(true)

            return
        end

        if u17.FlushChokedPackets then
            u17.FlushChokedPackets()
        end

        if not v2 or not (v4 <= v3) then
            if not u17.CancelDoubleTapCharge then
                u17.DoubleTapChargedTicks = 0
                u17.DoubleTapIsCharging = false
                u17.DoubleTapRechargeCooldownTicks = 0

                u2316.ResetDTState()
            else
                u17.CancelDoubleTapCharge()
            end
        elseif not u1793 then
            u2316.QueueDTRelease()

            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = u2224.DT_COOLDOWN_TICKS
        elseif not u17.CancelDoubleTapCharge then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = 0

            u2316.ResetDTState()
        else
            u17.CancelDoubleTapCharge()
        end

        if u2795 then
            u2795(true)
        end
    end
end

u2514.SetDoubleTapActive = u17.SetDoubleTapActive

do
    local u538 = {"Head", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}

    function u17.SyncActiveCombatConfig(a1)
        -- Line: 4
        -- upvalues: u2514 (val), u2061 (val), u17 (ref), u538 (val), u2795 (ref)
        local Awall, v1, v2, v3
        local HvHWeaponConfigs = u2514.HvHWeaponConfigs or {}
        local Global = HvHWeaponConfigs.Global or {}
        local v4 = HvHWeaponConfigs["SSG 08"]
        local v5 = HvHWeaponConfigs["Desert Eagle"]
        local v6 = false
        local v7 = Global

        if a1 ~= "Scout" or not v4 then
            if a1 == "Deagle" and v5 and v5.Enabled == true then
                v7 = v5
                v6 = true
            end


--- SOURCE BYTES 42801-44411 ---
pvalues: u17 (ref), u2056 (val)
    u17.BacktrackVisualize = a1 == true

    if a1 ~= true and u2056 and u2056.SetAllVisible then
        u2056.SetAllVisible(false)
    end
end

function u17.GetBacktrackVisualize() -- Line: 4; upvalues: u17 (ref)
    return u17.BacktrackVisualize == true
end

local u3090 = nil
local u3110 = nil

function u17.GetBacktrackSnapshot(a1) -- Line: 4; upvalues: u3090 (ref)
    if u3090 then
        return u3090(a1)
    end

    return nil
end

function u17.GetBacktrackInterpolated(a1, a2) -- Line: 4; upvalues: u3110 (ref)
    if u3110 then
        return u3110(a1, a2)
    end

    return false, 0, 0, 0, 0, 0, 0, 0, false, nil
end

function u17.SetManualsEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.Manuals = a1 == true
    u2058.SetManualsEnabled(a1)

    if not u17.Manuals then
        u17.ActiveManual = nil
        u2058.SetActiveManual(nil)
    end

    u2795()
end

function u17.GetManualsEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetManualsEnabled()
end

function u17.SetActiveManual(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.ActiveManual = a1
    u2058.SetActiveManual(a1)
    u2795()
end

function u17.GetActiveManual() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetActiveManual()
end

function u17.SetManualIndicators(a1) -- Line: 4; upvalues: u17 (ref)
    u17.ManualIndicators = a1 == true
end

function u17.GetManualIndicators() -- Line: 4; upvalues: u17 (ref)
    return u17.ManualIndicators == true
end

function u17.SetManualIndicatorsOffset(a1) -- Line: 4; upvalues: u17

--- SOURCE BYTES 52027-54084 ---
AfterMisses()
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

    v18 = CurrentCamera:FindFirstChild("VMTempStorage")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("ServerBulletVisualizers")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = workspace:FindFirstChild("HitboxVisualizers")

    if v18 then
        table.insert(v17, v18)
    end

    v18 = ReplicatedStorage:FindFirstChild("Weapons")

    if v18 then
        for i, j in v18:GetChildren() do
            if j:IsA("Tool") then
                for k, n in j:GetDescendants() do
                    if n:IsA("BasePart") then
                        n.CanCollide = false
                        n.CanQuery = false
                        n.CanTouch = false
                    end
                end
            

--- SOURCE BYTES 56179-57817 ---
ot u17.Karambit then "KnifeHold" else "KarambitHold"
    else
        "ButterflyHold"
    u68:PlayAnim(v19)
end

local u3165 = 0
local u3168 = 0
local u3171 = 0
local u3174 = 0
local u3176 = {}

function da.GetVisualRig(a1) -- Line: 4; upvalues: u3176 (val)
    return u3176[a1]
end

local u3179 = {}
local u3182 = {}
local u3184 = {}
local u3187 = {}
local u3189 = {}
local u3192 = {}
local u3195 = {}
local u3198 = {}

do
    local u3200 = {}
    local u3203 = {}

    if u2061 and u2061.SetSlotMappings then
        u2061.SetSlotMappings(u3189, u3192)
    end

    local u2512 = {}
    local u3205 = nil
    local u3207 = nil
    local u2414 = {
        ArmsEnabled = false,
        ArmsMaterial = "Default",
        ArmsTransparency = 0,
        WeaponEnabled = false,
        WeaponMaterial = "Default",
        WeaponTransparency = 0,
    }
    u2414.ArmsColor = Color3.fromRGB(255, 255, 255)
    u2414.WeaponColor = Color3.fromRGB(255, 255, 255)
    u2514.CustomVM = u2414

    local function at(a1) -- Line: 4; upvalues: u3070 (val), LocalPlayer (val), u3200 (val), u1647 (val)
        if a1 and not u3070.FriendlyFire then
            local Attribute = LocalPlayer:GetAttribute("Team")

            if Attribute and Attribute ~= "None" and Attribute ~= "" then
                local v1
                local v2 = u3200[a1]

                if v2 ~= nil then
                    v1 = false

                    if v2 ~= "" then
                        v1 = false

                        if v2 ~= "None" then
                            v1 = v2 == Attribute
                        end
                    end

                    

--- SOURCE BYTES 74576-78175 ---
Part.CanQuery = false
                Part.CastShadow = false
                Part.Anchored = true
                Part.Parent = workspace.CurrentCamera
                local ImageHandleAdornment = Instance.new("ImageHandleAdornment")
                ImageHandleAdornment.Name = "Adornment"
                ImageHandleAdornment.Adornee = Part
                ImageHandleAdornment.AlwaysOnTop = true
                ImageHandleAdornment.Size = Vector2.new(v1, v1)
                ImageHandleAdornment.CFrame = CFrame.Angles(-1.5707963267948966, 0, 0)
                ImageHandleAdornment.Image = "rbxassetid://80534883972788"
                ImageHandleAdornment.Color3 = PeekAssistColorActive
                ImageHandleAdornment.Transparency = v2
                ImageHandleAdornment.ZIndex = 1
                ImageHandleAdornment.Parent = Part
                local SurfaceGui = Instance.new("SurfaceGui")
                SurfaceGui.Name = "SurfaceGui"
                SurfaceGui.Adornee = Part
                SurfaceGui.Face = Enum.NormalId.Top
                SurfaceGui.AlwaysOnTop = true
                SurfaceGui.LightInfluence = 0
                SurfaceGui.PixelsPerStud = 50
                SurfaceGui.Parent = Part
                local ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Name = "Glow"
                ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.Image = "rbxassetid://80534883972788"
                ImageLabel.ImageColor3 = PeekAssistColorActive
                ImageLabel.ImageTransparency = v2
                ImageLabel.Parent = SurfaceGui
                u17.PeekMarkerPart = Part
                PeekMarkerPart = Part
            end

            local PeekAssistOrigin = u17.PeekAssistOrigin
            local v3 = u17.PeekAssistNormal or Vector3.new(0, 1, 0)
            PeekMarkerPart.Size = Vector3.new(v1, 0.05, v1)
            local v4 = math.abs(v3.Y)

            if not (v4 < 0.999) or not (0.5 < v3.Magnitude) then
                PeekMarkerPart.CFrame = CFrame.new(PeekAssistOrigin.X, PeekAssistOrigin.Y + 0.04, PeekAssistOrigin.Z)
            else
                v4 = Vector3.new(0, 1, 0):Cross(v3)

                if v4.Magnitude < 0.001 then
                    v4 = Vector3.new(1, 0, 0):Cross(v3)
                end

                local Unit = v4.Unit
                local Unit_2 = (v3:Cross(Unit)).Unit
                PeekMarkerPart.CFrame = CFrame.fromMatrix(Vector3.new(PeekAssistOrigin.X, PeekAssistOrigin.Y + 0.04, PeekAssistOrigin.Z), Unit, v3, Unit_2)
            end

            local Adornment = PeekMarkerPart:FindFirstChild("Adornment")

            if Adornment then
                Adornment.Size = Vector2.new(v1, v1)
                Adornment.Color3 = PeekAssistColorActive
                Adornment.Transparency = v2
            end

            local SurfaceGui_2 = PeekMarkerPart:FindFirstChild("SurfaceGui")
            local v5 = SurfaceGui_2 and SurfaceGui_2:FindFirstChild("Glow")

            if not v5 then
                return
            end

            v5.ImageColor3 = PeekAssistColorActive
            v5.ImageTransparency = v2

            return
        end

        if u17.PeekMarkerPart then
            u17.PeekMarkerPart:Destroy()

            u17.PeekMarkerPart = nil
        end
    end

    function u17.ResetPeekAssist() -- Line: 4; upvalues: u17 (ref)
        u17.PeekAssistActive = false
        u17.PeekAssistOrigin = nil
        u17.PeekAssistNormal = nil
        u17.PeekAssistIsRetreating = false

  

--- SOURCE BYTES 79167-82808 ---
            end
        end

        if u17.PeekAssist and u63 and not v3 then
            if not a1 then
                u17.PeekAssistActive = false
                u17.PeekAssistOrigin = nil
                u17.PeekAssistNormal = nil
            else
                u17.PeekAssistActive = true
                local X = u1286
                local Y_2 = u1287
                local Z = u1288
                local Y = Y_2

                if u3134 and u3134.Parent then
                    local Position = u3134.Position
                    X = Position.X
                    Y_2 = Position.Y - (if not u1302 then 5 else 3.6) * 0.5
                    Z = Position.Z
                    Y = Position.Y
                end

                local v4 = Vector3.new(X, Y + 1.2, Z)
                local v5 = u2438 and u2438(v4, (Vector3.new(0, -35, 0)))
                local Normal = Vector3.new(0, 1, 0)

                if v5 then
                    Y_2 = v5.Position.Y
                    Normal = v5.Normal
                end

                u17.PeekAssistOrigin = Vector3.new(X, Y_2, Z)
                u17.PeekAssistNormal = Normal
            end

            u17.PeekAssistIsRetreating = false
            u17.UpdatePeekMarker()

            return
        end

        u17.PeekAssistActive = false
        u17.PeekAssistOrigin = nil
        u17.PeekAssistNormal = nil
        u17.PeekAssistIsRetreating = false

        u17.UpdatePeekMarker()

        if not a1 and u17.ResetPeekAssistUI then
            u17.ResetPeekAssistUI()
        end
    end

    function u17.SetPeekAssistEnabled(a1) -- Line: 4; upvalues: u17 (ref)
        u17.PeekAssist = a1

        if not a1 then
            u17.SetPeekAssistActive(false)
        end
    end

    function u17.SetPeekAssistRetreatMode(a1) -- Line: 4; upvalues: u17 (ref)
        u17.PeekAssistRetreatMode = a1
    end

    function u17.SetPeekAssistColors(a1, a2) -- Line: 4; upvalues: u17 (ref)
        if a1 then
            u17.PeekAssistColorInactive = a1
        end

        if a2 then
            u17.PeekAssistColorActive = a2
        end

        if u17.UpdatePeekMarker then
            u17.UpdatePeekMarker()
        end
    end

    function u17.SetPeekAssistVisuals(a1, a2) -- Line: 4; upvalues: u17 (ref)
        if a1 then
            u17.PeekAssistSize = a1
        end

        if a2 then
            u17.PeekAssistTransparency = a2
        end

        if u17.UpdatePeekMarker then
            u17.UpdatePeekMarker()
        end
    end

    LocalPlayer.CharacterAdded:Connect(function() -- Line: 4; upvalues: u17 (ref)
        if u17.ResetPeekAssist then
            u17.ResetPeekAssist()
        end
    end)

    local u1451 = {}
    local u1452 = {}

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), ReplicatedStorage (val), ft (val), CurrentCamera (ref), u2414 (val), u2610 (ref)
        -- upvalues: u3142 (val), u69 (ref), u3150 (val), u3154 (val), u3146 (ref), LocalPlayer (val), u64 (ref)
        -- upvalues: u3132 (ref), da (val), u3192 (val), u3195 (val), u1647 (val), u67 (ref), u17 (ref), u3162 (ref)
        -- upvalues: u3200 (val), u1887 (ref), u3134 (ref), u3138 (ref), u68 (ref), u3176 (val), u3179 (val)
        -- upvalues: u3158 (ref), u3205 (ref), u3207 (ref), u3165 (ref), u1310 (ref), u3168 (ref), u1286 (ref)
        -- upvalues: u1287 (ref), u1288 (ref), u1986 (val), u1311 (ref), u1267 (ref), u1268 (ref), u1272 (ref)
        -- upvalues: u1273 (ref), u1274 (ref), u1429 (ref), u1428 (ref), u1269 (ref), u1270 (ref), u1958 (val)
        -- upvalues: u1271 (ref), u1266 (val), IdToEnum (val), eh (val), u3203 (val),

--- SOURCE BYTES 94266-96942 ---
TempStorage)
        end

        function u2414.SetWeaponEffectOfHolding(a1) -- Line: 4; upvalues: u2414 (upval), bf (val), VMTempStorage (ref)
            u2414.EffectOfHolding = a1 == true
            u2414.ApplyWeapon()
            bf.ApplyCustom(u2414.WeaponEnabled, u2414.EffectOfHolding, u2414.WeaponColor, u2414.WeaponMaterial, u2414.WeaponTransparency, VMTempStorage)
        end

        function u2414.GetWeaponCenter() -- Line: 4; upvalues: u3142 (upval), u3146 (upval)
            local Position, v1
            local b = u3142.b
            local v2 = 0
            local v3 = 0
            local v4 = 0
            local v5 = 0
            local v6 = #b

            for i = 1, v6 do
                v1 = b[i]

                if v1 and v1.Parent and v1.Transparency < 1 then
                    Position = v1.Position
                    v2 = v2 + Position.X
                    v3 = v3 + Position.Y
                    v4 = v4 + Position.Z
                    v5 = v5 + 1
                end
            end

            if v5 > 0 then
                local v7 = 1 / v5
                return (Vector3.new(v2 * v7, v3 * v7, v4 * v7))
            end

            if u3146 and u3146.Parent then
                return u3146.Position
            end

            return nil
        end

        function u2414.GetWeaponMuzzle() -- Line: 4; upvalues: u3142 (upval), u2414 (upval)
            local BulletStart, CFrame_3, Size, v1, v2, v3
            local CurrentCamera = workspace.CurrentCamera
            local CFrame_2 = CurrentCamera and CurrentCamera.CFrame
            local LookVector = if not CFrame_2 then Vector3.new(0, 0, -1) else CFrame_2.LookVector
            local Position = if not CFrame_2 then Vector3.new(0, 0, 0) else CFrame_2.Position
            local b = u3142.b
            local v4 = nil
            local v5 = (-1 / 0)
            local v6 = #b

            for i = 1, v6 do
                v3 = b[i]

                if v3 and v3.Parent then
                    BulletStart = v3:FindFirstChild("BulletStart") or v3:FindFirstChild("Muzzle")

                    if BulletStart and BulletStart:IsA("Attachment") then
                        return BulletStart.WorldPosition
                    end

                    if v3.Name ~= "BulletStart" and v3.Name ~= "Muzzle" then
                        if v3.Transparency < 1 then
                            CFrame_3 = v3.CFrame
                            Size = v3.Size
                            v1 = CFrame_3.Position
                                + LookVector
                                    * ((math.abs((CFrame_3.RightVector:Dot(LookVector))))
                               

--- SOURCE BYTES 131418-141509 ---
 v6:IsA("BasePart") then
                        if v6:IsA("Decal") then
                            v8 = if not v11 then 1 else 0

                            if v6.Transparency ~= v8 then
                                v6.Transparency = v8
                            end
                        end
                    elseif not v11 or not v7 then
                        v8 = if not v11 then
                            1
                        else
                            if v6.Name == "HumanoidRootPart" then
                                1
                            else
                                if v6.Name ~= "Collide" then 0 else 1

                        if v6.Transparency ~= v8 then
                            v6.Transparency = v8
                        end
                    end

                    Children_2 = v6:GetChildren()
                    v1 = #Children_2

                    for j = 1, v1 do
                        v6 = Children_2[j]
                        v2 = v9 and (v7 or v6.Name == "EquippedWeapon")

                        if not v6:IsA("BasePart") then
                            if v6:IsA("Decal") then
                                v3 = if not v11 then 1 else 0

                                if v6.Transparency ~= v3 then
                                    v6.Transparency = v3
                                end
                            end
                        elseif not v11 or not v2 then
                            v3 = if not v11 then
                                1
                            else
                                if v6.Name == "HumanoidRootPart" then
                                    1
                                else
                                    if v6.Name ~= "Collide" then 0 else 1

                            if v6.Transparency ~= v3 then
                                v6.Transparency = v3
                            end
                        end

                        Children_3 = v6:GetChildren()
                        v4 = #Children_3

                        for k = 1, v4 do
                            v6 = Children_3[k]

                            if not v6:IsA("BasePart") then
                                if v6:IsA("Decal") then
                                    v5 = if not v11 then 1 else 0

                                    if v6.Transparency ~= v5 then
                                        v6.Transparency = v5
                                    end
                                end
                            elseif not v11 or not v2 then
                                v5 = if not v11 then
                                    1
                                else
                                    if v6.Name == "HumanoidRootPart" then
                                        1
                                    else
                                        if v6.Name ~= "Collide" then 0 else 1

                                if v6.Transparency ~= v5 then
                                    v6.Transparency = v5
                                end
                            end
                        end
                    end
                elseif v6 ~= u69 and v6.Name ~= "VisualSkin" then
                    v7 = v9

                    if v7 then
                        v7 = true

                        if v6.Name ~= "Right Arm" then
                            v7 = true

                            if v6.Name ~= "Left Arm" then
                                v7 = v6.Name == "EquippedWeapon"
                            end
                        end
                    end

                    if not v6:IsA("BasePart") then
                        if v6:IsA("Decal") then
                            v8 = if not v11 then 1 else 0

                            if v6.Transparency ~= v8 then
                                v6.Transparency = v8
                            end
                        end
                    elseif not v11 or not v7 then
                        v8 = if not v11 then
                            1
                        else
                            if v6.Name == "HumanoidRootPart" then
                                1
                            else
                                if v6.Name ~= "Collide" then 0 else 1

                        if v6.Transparency ~= v8 then
                            v6.Transparency = v8
                        end
                    end

                    Children_2 = v6:GetChildren()
                    v1 = #Children_2

                    for n = 1, v1 do
                        v6 = Children_2[n]
                        v2 = v9 and (v7 or v6.Name == "EquippedWeapon")

                        if not v6:IsA("BasePart") then
                            if v6:IsA("Decal") then
                                v3 = if not v11 then 1 else 0

                                if v6.Transparency ~= v3 then
                                    v6.Transparency = v3
                                end
                            end
                        elseif not v11 or not v2 then
                            v3 = if not v11 then
                                1
                            else
                                if v6.Name == "HumanoidRootPart" then
                                    1
                                else
                                    if v6.Name ~= "Collide" then 0 else 1

                            if v6.Transparency ~= v3 then
                                v6.Transparency = v3
                            end
                        end

                        Children_3 = v6:GetChildren()
                        v4 = #Children_3

                        for m = 1, v4 do
                            v6 = Children_3[m]

                            if not v6:IsA("BasePart") then
                                if v6:IsA("Decal") then
                                    v5 = if not v11 then 1 else 0

                                    if v6.Transparency ~= v5 then
                                        v6.Transparency = v5
                                    end
                                end
                            elseif not v11 or not v2 then
                                v5 = if not v11 then
                                    1
                                else
                                    if v6.Name == "HumanoidRootPart" then
                                        1
                                    else
                                        if v6.Name ~= "Collide" then 0 else 1

                                if v6.Transparency ~= v5 then
                                    v6.Transparency = v5
                                end
                            end
                        end
                    end
                end
            end

            if v9 and v11 then
                u2414.ApplyArms()
                u2414.ApplyWeapon()
            end
        end

        function u3207(a1, a2) -- Line: 4; upvalues: u69 (upval)
            local Children_2, Children_3, v1, v2, v3
            local v4 = math.clamp(a2, 0, 1)
            local Children = a1:GetChildren()
            local v5 = #Children

            for i = 1, v5 do
                v2 = Children[i]

                if v2 ~= u69 and v2.Name ~= "VisualSkin" then
                    if not v2:IsA("BasePart") then
                        if v2:IsA("Decal") and v2.Transparency ~= v4 then
                            v2.Transparency = v4
                        end
                    elseif v2.Name ~= "HumanoidRootPart"
                        and v2.Name ~= "Collide"
                        and v2.Transparency ~= v4 then
                        v2.Transparency = v4
                    end

                    Children_2 = v2:GetChildren()
                    v3 = #Children_2

                    for j = 1, v3 do
                        v2 = Children_2[j]

                        if not v2:IsA("BasePart") then
                            if v2:IsA("Decal") and v2.Transparency ~= v4 then
                                v2.Transparency = v4
                            end
                        elseif v2.Name ~= "HumanoidRootPart"
                            and v2.Name ~= "Collide"
                            and v2.Transparency ~= v4 then
                            v2.Transparency = v4
                        end

                        Children_3 = v2:GetChildren()
                        v1 = #Children_3

                        for k = 1, v1 do
                            v2 = Children_3[k]

                            if not v2:IsA("BasePart") then
                                if v2:IsA("Decal") and v2.Transparency ~= v4 then
                                    v2.Transparency = v4
                                end
                            elseif v2.Name ~= "HumanoidRootPart"
                                and v2.Name ~= "Collide"
                                and v2.Transparency ~= v4 then
                                v2.Transparency = v4
                            end
                        end
                    end
                end
            end
        end

        local function hW(a1) -- Line: 4; upvalues: cx (val)
            return (cx.BuildR6Rig(a1 or "FallbackRig"))
        end

        local u110 = nil

        local function hP() -- Line: 4; upvalues: u110 (ref), cx (val)
            if not u110 or not u110.Parent then
                u110 = cx.BuildR6Rig("Default")
            end

            return u110
        end

        local function YR(a1) -- Line: 4; upvalues: AppearanceCache (val), u110 (ref), cx (val)
            if a1 ~= "" then
                local v1 = AppearanceCache:FindFirstChild(a1)

                if v1 and v1:IsA("Model") then
                    return v1
                end
            end

            local Default = AppearanceCache:FindFirstChild("Default")

            if Default and Default:IsA("Mo

--- SOURCE BYTES 141941-143909 ---
(upval), u3162 (upval), u3165 (upval), u1310 (upval), u3168 (upval)
            -- upvalues: u1286 (upval), u1287 (upval), u1288 (upval), u68 (upval), u1986 (upval), u1311 (upval)
            -- upvalues: u67 (upval), u17 (upval), u1887 (upval)
            local Children_2, v1, v2, v3

            if u69 then
                u69:Destroy()

                u69 = nil
                u3138 = nil
            end

            local v4 = a1:Clone()
            v4.Name = "VisualSkin"
            local HumanoidRootPart = v4:FindFirstChild("HumanoidRootPart") or v4.PrimaryPart

            for i, j in v4:GetDescendants() do
                if j:IsA("BasePart") then
                    j.CanCollide = false
                    j.CanTouch = false
                    j.CanQuery = false
                    j.CastShadow = true

                    if j ~= HumanoidRootPart then
                        j.Anchored = false
                        j.Massless = true
                    else
                        j.Anchored = true
                    end
                end
            end

            EnforceSlimRig(v4)

            v4.Parent = a2
            u69 = v4

            table.clear(u3142.c)
            table.clear(u3142.a)
            table.clear(u3142.b)
            table.clear(u3150)

            u3146 = nil
            local Children = v4:GetChildren()
            local v5 = #Children

            for k = 1, v5 do
                v3 = Children[k]

                if not v3:IsA("BasePart") then
                    if v3:IsA("Accessory") then
                        Children_2 = v3:GetChildren()
                        v1 = #Children_2

                        for n = 1, v1 do
                            v2 = Children_2[n]

                            if v2:IsA("BasePart") then
                                table.insert(u3142.a, v2)
                            end
                        end
                    end
                elseif v3

--- SOURCE BYTES 164040-165648 ---
it") == true
                            end

                            v5:PlayAnim((if v9 ~= "Knife" then v9 else if not v8 then if not v10 then "Knife" else "Karambit" else "Butterfly") .. "Hold")
                            u1887(v2, v9)
                        end

                        if Attribute and u2512[Attribute] then
                            local v11 = u2512[Attribute]
                            u2512[Attribute] = nil
                            local v12 = os.clock() - v11.timestamp

                            if v12 <= 1.5 then
                                local v13 = true

                                if Collide:GetAttribute("Butterfly") ~= true then
                                    v13 = u3195
                                        and u3195[Collide]
                                            and u3195[Collide]:GetAttribute("Butterfly") == true
                                end

                                v12 = true

                                if Collide:GetAttribute("Karambit") ~= true then
                                    v12 = u3195
                                        and u3195[Collide]
                                            and u3195[Collide]:GetAttribute("Karambit") == true
                                end

                                local v14 = if not v13 then
                                    if not v12 then "Knife" else "Karambit"
                                else
                                    "Butterfly"

                                if v11.actionType == 1 then
                               

--- SOURCE BYTES 193801-195501 ---
 Line: 4; upvalues: u18 (ref), u17_2 (ref)
            if u18 == -1 then
                u18 = a1
                return a1
            end

            local v1 = (a1 - u18) % 65536

            if v1 > 32768 then
                v1 = v1 - 65536
            end

            u18 = a1
            u17_2 = u17_2 + v1

            return u17_2
        end

        function u1452.GetCurrentServerSimTime() -- Line: 4; upvalues: da (upval), u19 (ref)
            local v1 = os.clock()
            local ServerSimTimeOffset = da.ServerSimTimeOffset or u19 or 0

            return v1 + ServerSimTimeOffset
        end

        function u1452.GetEstimatedServerTick() -- Line: 4; upvalues: u20 (ref), u18 (ref), u19 (ref), u2224 (upval)
            if not u20 then
                return u18 >= 0 and u18 or 0
            end

            return (os.clock() + u19) * u2224.TICK_RATE
        end

        function u1452.FindSlotCollide(a1) -- Line: 4; upvalues: u3189 (upval), Characters (upval), u3192 (upval)
            local v1 = u3189[a1]

            if v1 then
                return v1
            end

            if Characters then
                for i, j in Characters:GetChildren() do
                    v1 = j:FindFirstChild("Collide")

                    if v1 then
                        if v1:GetAttribute("SlotId") ~= a1 and j:GetAttribute("SlotId") ~= a1 then
                            continue
                        end

                        u3189[a1] = v1
                        u3192[v1] = a1

                        return v1
                    end
                end
            end

            return nil
        end

        function u1452.ResolveWeaponPrefix(a1, a2

--- SOURCE BYTES 197309-198917 ---
     if a2 == "Knife" then 0.2 else if a2 ~= "Zeus" then 0.07 else 0.2
                        else
                            0.2
                    else
                        0.5

                if u9 - v2 < v3 then
                    return
                end

                u11[a1] = u9
                v3 = u3179[a3]

                if not v3 then
                    u2512[a1] = {
                        actionType = 1,
                        weaponId = a2,
                        timestamp = u9,
                        shotYaw = a4,
                        shotPitch = a5,
                        shotOrigin = a6,
                    }
                    return
                end

                u3187[a3] = 0
                v3:SetFrozen(false)

                v2 = if a2 ~= "Knife" then
                    u3211[a2]
                else
                    (u1452.ResolveWeaponPrefix("Knife", a3)) .. "Attack"

                if v2 then
                    v3:PlayAnim(v2, true)
                end

                if a2 == "Knife" then
                    task.delay(
                        0.04,
                        function()
                            -- Line: 4
                            -- upvalues: u12 (upval), a1 (val), u9 (val), a4 (val), u2204 (upval), dh (upval)
                            -- upvalues: da (upval), a5 (val), a6 (val), a3 (val), u2486 (upval), u2510 (upval)
                            -- upvalues: PlaySpatial (upval), u1982 (upval)
                            if (u12[a1] or 0) < u9 then
                                local v1, v2, v3
  

--- SOURCE BYTES 205430-207174 ---
.15
                end
            end

            u15 = v25
            u16 = v18

            if u20 then
                v18 = v26 - u19
                v20 = math.abs(v18)

                if not (v20 > 1.5) then
                    v20 = u19
                    u19 = v20 + v18 * (if not (v18 > 0) then 0.025 else 0.12)
                else
                    u19 = v26
                end
            else
                u19 = v26
                u20 = true
            end

            da.AdaptiveInterpDelay = math.clamp(2 * FIXED_DT + u14 * 2, 0.015625, 0.046875)
            da.PredictiveLead = 0
            da.ServerSimTimeOffset = u19

            if v23 == 0 then
                u2316.OnAckOnly(v22, u14)
                return
            end

            v26 = u2157.GetSharedParams()
            v20 = false

            for i = 1, v23 do
                v1 = v24[i]
                slotId = v1.slotId
                stateFlags = v1.stateFlags
                v3 = bit32.band(stateFlags, STATE_ON_GROUND) ~= 0
                v4 = bit32.band(stateFlags, STATE_FORCE_SNAP) ~= 0
                v5 = bit32.band(stateFlags, STATE_CROUCHING) ~= 0
                v6 = bit32.band(stateFlags, STATE_FAKELAG) ~= 0
                v7 = bit32.band(stateFlags, STATE_CLIMBING) ~= 0
                v8 = bit32.band(stateFlags, STATE_OWNER_CORR) ~= 0
                v2 = v1.duckByte / 255
                v9 = v1.tagPenaltyByte / 255

                if u3132 == nil or slotId ~= u3132 then
                    v10 = u3189[slotId]

                    if not v10 and Characters and 0.05 < v25 - u13 then
                        u13 = v25
                        v10 = u1452.FindSlotCollide(slotId)
                    end

          

--- SOURCE BYTES 218193-219802 ---
d

                    u17.DoubleTapChargedTicks = 0
                    u17.DoubleTapIsCharging = false
                    u17.DoubleTapShifting = false
                    u17.DoubleTapRechargeCooldownTicks = 14

                    if u17.ResetPeekAssist then
                        u17.ResetPeekAssist()
                    end

                    if u17.ResetFakeLagQueue then
                        u17.ResetFakeLagQueue()
                    end
                end

                u2752.FireServer(u2752, WriteWorldSync(u2980, u3002, u3024))
                u2795(true, true)
            end
        )

        u1452.RegisterHandler(
            SV_BACKPACK_SYNC,
            function(a1, a2) -- Line: 4; upvalues: u67 (upval), da (upval)
                if a2 < 3 then
                    return
                end

                u67:Deserialize(a1, 1)

                if da.OnLocalInventorySynced then
                    da.OnLocalInventorySynced()
                end
            end
        )

        u1452.RegisterHandler(
            SV_WEAPON_ACTION,
            function(a1, a2)
                -- Line: 4
                -- upvalues: ReadServerWeaponAction (val), EnumToId (upval), u3189 (upval), u3134 (upval), u3132 (upval)
                -- upvalues: da (upval), u1272 (upval), u67 (upval), u1645 (upval), u1273 (upval), u1274 (upval)
                -- upvalues: PlaySpatial (val), u3179 (upval), u2512 (upval), ft (upval), u1452 (upval), u3212 (upval)
                -- upvalues: u1586 (upval), PlaySequence (val), u3176 (upval), u1887 (upval), u30 (val)
                loca

--- SOURCE BYTES 220957-222565 ---
 0
                            u1273 = false
                            u1274 = 0
                            da.LocalScopeLevel = 0
                        end
                    end

                    return
                end

                if u16 and not v9 then
                    v9 = u3179[u16]

                    if not v9 then
                        u2512[u5] = {
                            actionType = v2,
                            weaponId = v8,
                            timestamp = os.clock(),
                            shotYaw = v5,
                            shotPitch = v6,
                            shotOrigin = v7,
                        }
                        return
                    end

                    if v2 == 1 then
                        ft.StopSequence(u16)
                        u1452.ExecuteRemoteAttack(u5, v8, u16, v5, v6, v7)

                        return
                    end

                    if v2 == 2 then
                        v4 = if v8 ~= "Knife" then
                            u3212[v8]
                        else
                            (u1452.ResolveWeaponPrefix("Knife", u16)) .. "Inspect"

                        if not v4 then
                            return
                        end

                        v9:PlayAnim(v4, true)

                        return
                    end

                    if v2 == 3 then
                        v1 = u1586[v8]

                        if v1 then
                            v9:PlayAnim(v1, true)
                        end

                        f

--- SOURCE BYTES 302332-304294 ---
c: %d%%]", inacc, (math.round(hitchance)))
                elseif v3 == 2 then
                    v7 = "resolver"
                elseif v3 == 3 then
                    v7 = "occlusion"
                elseif v3 ~= 4 then
                    if v3 == 5 then
                        v7 = "death (target)"
                    elseif v3 == 7 then
                        v7 = string.format("lagcomp [delta: %+dt | rewind: %dt | ~%dms rtt]", (v6 or 32768) - 32768, v5 or 0, (math.round((LocalPlayer:GetNetworkPing()) * 2000)))
                    end
                elseif v6 == nil then
                    v7 = "death (local)"
                else
                    local NetworkPing = LocalPlayer:GetNetworkPing()
                    v7 = string.format("death (local) [diff: %dt | ~%dt (~%dms) ping]", v6, math.round(NetworkPing * 64), (math.round(NetworkPing * 1000)))
                end

                local v8 = u2061.HitboxIndexToName(v2)
                local v9 = u3189[v1]
                local Name = "Unknown"
                v3 = nil

                if not v9 then
                    for i, j in u1647:GetPlayers() do
                        Character = j.Character
                        Collide = Character and Character:FindFirstChild("Collide")

                        if Collide and Collide:GetAttribute("SlotId") == v1 then
                            Name = j.Name
                            v3 = j
                            break
                        end
                    end
                elseif not v9.Parent then
                    for k, n in u1647:GetPlayers() do
                        Character = n.Character
                        Collide = Character and Character:FindFirstChild("Collide")

                        if Collide and Collide:GetAttribute("SlotId") == v1 then
                            Name = n.Name
                            v3 = n
                            break
                        end


--- SOURCE BYTES 314523-317417 ---
en
                return
            end

            local v2 = u1452.ReliableHandlers[buffer.readu8(a1, 0)]

            if v2 then
                v2(a1, v1)
            end
        end)

        function u2864(a1) -- Line: 4; upvalues: u1934 (upval), es (val)
            u1934.SendSaveCrosshair(es.Serialize(a1))
        end

        function u2887() -- Line: 4; upvalues: u1934 (upval)
            u1934.SendFetchCrosshair()
        end

        if bs then
            function bs.OnSaveConfigNetwork(a1, a2) -- Line: 4; upvalues: u1934 (upval), hy (val)
                u1934.SendSaveConfig(hy(a1), a2)
            end

            function bs.RequestCloudConfig(a1) -- Line: 4; upvalues: u1934 (upval)
                u1934.SendLoadConfig(a1)
            end

            function bs.OnDeleteConfigNetwork(a1) -- Line: 4; upvalues: u1934 (upval), hy (val)
                u1934.SendDeleteConfig(hy(a1))
            end

            function bs.FetchCloudConfigs() -- Line: 4; upvalues: u1934 (upval)
                u1934.SendFetchConfigs()
            end

            task.defer(function() -- Line: 4; upvalues: bs (val)
                if bs.FetchCloudConfigs then
                    bs.FetchCloudConfigs()
                end
            end)
        end

        task.defer(function() -- Line: 4; upvalues: u2887 (upval)
            u2887()
        end)

        u1934.SendWorldSync(u2980, u3002, u3024)

        task.spawn(function() -- Line: 4; upvalues: LocalPlayer (upval), u1934 (upval)
            local v1

            while true do
                v1 = math.clamp(math.floor((LocalPlayer:GetNetworkPing()) * 1000 + 0.5), 0, 999)
                LocalPlayer:SetAttribute("Ping", v1)

                if u1934 and u1934.SendPingReport then
                    u1934.SendPingReport(v1)
                end

                task.wait(10)
            end
        end)
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: ft (val), eh (val), u1958 (val), u1934 (val), u2414 (val), u17 (ref), u3198 (val), u1647 (val)
        -- upvalues: u1345 (ref), u1675 (val), LocalPlayer (val), u63 (ref), u64 (ref), u3132 (ref), da (val)
        -- upvalues: u1344 (ref), u2610 (ref), u1272 (ref), u2658 (ref), CurrentCamera (ref), u1310 (ref), u1311 (ref)
        -- upvalues: u2586 (ref), u2958 (val), u1267 (ref), u1273 (ref), u1274 (ref), u1268 (ref), u1269 (ref)
        -- upvalues: u1270 (ref), u1586 (val), u68 (ref), u3134 (ref), u1286 (ref), u1287 (ref), u1288 (ref)
        -- upvalues: u1322 (ref), u1773 (ref), u1271 (ref), u67 (ref), u1645 (ref), u1430 (ref), u1275 (ref)
        -- upvalues: u1302 (ref), u1428 (ref), u1429 (ref), u1619 (val), u2061 (val), u3189 (val), u3192 (val), at (val)
        -- upvalues: u3176 (val), u3184 (val), u3179 (val), u2204 (val), dh (val), u2486 (ref), u2462 (ref), u3070 (val)
        -- upvalues: u2316 (val), u1793 (ref)

--- SOURCE BYTES 331970-333588 ---
-- Line: 4; upvalues: u1310 (upval)
                return u1310
            end,
            camPitch = function() -- Line: 4; upvalues: u1311 (upval)
                return u1311
            end,
            slotToCollide = u3189,
            collideToSlot = u3192,
            getLocalCollide = function() -- Line: 4; upvalues: u3134 (upval)
                return u3134
            end,
            isTeammate = at,
            isProtected = ho,
            remoteVisualRigs = u3176,
            remotePrevPositions = u3184,
            remoteAnimControllers = u3179,
            getBacktrackInterp = function(a1) -- Line: 4; upvalues: u2204 (upval), dh (upval)
                return u2204[a1], dh
            end,
            getEquippedItem = function() -- Line: 4; upvalues: u67 (upval)
                if u67 then
                    return (u67:GetEquippedItem())
                end

                return nil
            end,
            worldBulletRaycast = u2486,
            worldBulletRayParams = u2462,
            hvhCombat = u17,
            adminModifiers = u3070,
            clientState = da,
        })

        local PredictDamage = u2061.PredictDamage
        local CalculateHitchance = u2061.CalculateHitchance
        local GetEffectiveMinDmgValue = u2061.GetEffectiveMinDmgValue
        u17.PredictDamage = PredictDamage
        u17.CalculateHitchance = CalculateHitchance

        function u17.GetRagebotTarget(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 4; upvalues: u2061 (upval)
            return u2061.GetTarget(a1, a2, a3, a4, a5, a6, a7, a8)
        end

        u17.GetEffectiveMinDmg

--- SOURCE BYTES 336012-337630 ---
           -- upvalues: u1272 (upval), u1296 (upval), u1297 (upval), u1298 (upval), u1428 (upval)
            -- upvalues: GetEffectiveMinDmgValue (val), u89 (ref), u2586 (upval), u2538 (upval), u1313 (upval)
            -- upvalues: u1314 (upval), u1315 (upval), u1316 (upval), u1317 (upval), u1318 (upval), u1647 (upval)
            -- upvalues: u2775 (upval), u2085 (upval), u2462 (upval), u10 (val), u1429 (upval), u1319 (upval)
            -- upvalues: u1320 (upval), YR (val)
            local AdaptiveInterpDelay, Angle, Attribute, ClipSize, Color, Color_2, Color_3, Color_4, CreateBulletHole,
                CreateBulletHole_2, CreateBulletHole_3, CreateKnifeCut, DeployTime, EquippedItem, EquippedSlot,
                EvaluateAndPredictGunShot, FireRate, HITBOX_UPPER_TORSO, HITBOX_UPPER_TORSO_2, Id, Id_2, Item, Item_2,
                LastRageTarget, LookVector, LookVector_2, LookVector_3, Magnitude, Magnitude_2, Magnitude_3,
                Magnitude_4, Magnitude_5, Material, Material_2, Material_3, Material_4, Normal, Normal_2, Normal_3,
                Normal_4, Position, Position_2, Position_3, Position_4, Position_5, PredictMeleeHit_2, RecentShots,
                Unit, Unit_2, Unit_3, Walk, damage, hitbox_id, hitchance, hitchance_2, maxReach, partIndex, partName,
                resolvedYaw, slot, target, target_2, u4607, u4610, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
                v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32,
                v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48

--- SOURCE BYTES 419635-422018 ---
      v6 = 0
                                    v7 = u1322 % 65536
                                    dispatch = if v55.Type == "Melee" then 531 else 322
                                end
                            elseif not (dispatch < 324) then
                                dispatch = if dispatch < 325 then
                                    if not u17.DoubleTapIsCharging then 327 else 325
                                else
                                    if not u17.GetEffectiveVelocity then 327 else 326
                            elseif dispatch < 323 then
                                dispatch = if EquippedItem.Id == "Zeus" then 531 else 323
                            else
                                v8 = u1296
                                v9 = u1297
                                v10 = u1298
                                v11 = u1301
                                dispatch = if not u17 then 327 else 324
                            end
                        elseif dispatch < 339 then
                            if dispatch < 332 then
                                if dispatch < 329 then
                                    if dispatch < 327 then
                                        v13, v14, v15, v16 = u17.GetEffectiveVelocity()
                                        v8 = v13
                                        v9 = v14
                                        v10 = v15
                                        v11 = v16
                                        dispatch = 327
                                    elseif dispatch < 328 then
                                        v13 = math.sqrt(v8 * v8 + v10 * v10)
                                        dispatch = if not v55 then 331 else 328
                                    else
                                        dispatch = if not v55.Speed then 331 else 329
                                    end
                                elseif dispatch < 330 then
                                    v14 = v55.Speed[v5]
                                    dispatch = if v14 then 332 else 330
                                elseif dispatch < 331 then
                                    v14 = v55.Speed[1]
                                    dispatch = if v14 then 332 else 331
                                else
                                    v14 = 15.96

--- SOURCE BYTES 473147-476071 ---
 543 then
                            v9 = false
                            dispatch = 544
                        elseif dispatch < 544 then
                            v9 = true
                            dispatch = 544
                        else
                            dispatch = if target_2 == nil then 547 else 545
                        end
                    elseif dispatch < 548 then
                        if dispatch < 546 then
                            dispatch = if not da.RemoteRenderTick then 547 else 546
                        else
                            v13 = if dispatch < 547 then da.RemoteRenderTick[target_2] else nil
                            dispatch = 548
                        end
                    elseif dispatch < 550 then
                        dispatch = if dispatch < 549 then
                            if not v13 then 551 else 549
                        else
                            if not (v13 > 0) then 551 else 550
                    elseif dispatch < 551 then
                        v10 = v13
                        v11 = math.clamp(math.round((da.RemoteRenderAlpha[target_2] or 0) * 255), 0, 255)
                        dispatch = 554
                    else
                        v15 = os.clock() + (da.ServerSimTimeOffset or 0)
                        AdaptiveInterpDelay = da.AdaptiveInterpDelay
                        dispatch = if AdaptiveInterpDelay then 553 else 552
                    end
                elseif dispatch < 559 then
                    if dispatch < 555 then
                        if dispatch < 553 then
                            AdaptiveInterpDelay = 0.0234375
                            dispatch = 553
                        elseif dispatch < 554 then
                            v15 = (v15 - AdaptiveInterpDelay) * 64
                            v14 = math.floor(v15)
                            v10 = v14 % 65536
                            v11 = math.clamp(math.round((v15 - v14) * 255), 0, 255)
                            dispatch = 554
                        else
                            SendWeaponAction(1, EquippedItem.Id, v7, v60, v44, v4, v6, target_2, hitbox_id, u1286, u1287, u1288, v9, v10, v11)

                            dispatch = if not da.RecentShots then 559 else 555
                        end
                    elseif dispatch < 557 then
                        if dispatch < 556 then
                            RecentShots = da.RecentShots
                            v15 = u1322 % 512
                            v16 = {}
                            dispatch = if not rageShotData then 557 else 556
                        else
                            hitchance_2 = rageShotData.hitchance
                            dispatch = if hitchance_2 then 558 else 557
                        end
                    elseif dispatch < 558 then
                        hitchance_2 = 

--- SOURCE BYTES 498340-499949 ---
      dispatch = 121
                    end
                elseif dispatch < 117 then
                    dispatch = if dispatch < 116 then
                        if not WeaponDropSwap then 122 else 116
                    else
                        if u28 ~= WeaponDropSwap then 118 else 117
                elseif dispatch < 118 then
                    dispatch = if u29 then 119 else 118
                else
                    u28 = WeaponDropSwap
                    u29 = WeaponDropSwap.FireServer
                    dispatch = 119
                end
            end
        end)

        u60.InputEnded:Connect(function(a1, a2)
            -- Line: 4
            -- upvalues: u2958 (upval), LocalPlayer (upval), u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval)
            -- upvalues: u68 (upval)
            if a1.UserInputType == u2958.PrimaryAttack then
                if LocalPlayer:GetAttribute("IsPlanting") == true then
                    u1934.SendWeaponAction(6, "C4", u1322, u1310, u1311)

                    if u68 then
                        u68:StopAnim("C4Plant")
                        u68:PlayAnim("C4Hold", true)
                    end
                end
            elseif a1.KeyCode == Enum.KeyCode.E
                and LocalPlayer:GetAttribute("IsPlanting") == true then
                u1934.SendWeaponAction(6, "C4", u1322, u1310, u1311)

                if u68 then
                    u68:StopAnim("C4Plant")
                    u68:PlayAnim("C4Hold", true)
                end
            end

            if a1.KeyCode == Enum.KeyCode.E then
       

--- SOURCE BYTES 508753-510361 ---
          u1274 = 0

            if u68 then
                u68:StopLayer(4)
            end

            PlaySpatial("scope", u3134 or Vector3.new(u1286, u1287, u1288), 0.9)

            if a2 and a2.Inaccuracy then
                local v1 = u1302 and a2.Inaccuracy.Duck[2] or a2.Inaccuracy.Stand[2]

                if v1 < u1428 then
                    u1428 = v1
                end
            end

            u1934.SendWeaponAction(4, a1, u1322, u1310, u1311, 1)
        end

        u1703.Heartbeat:Connect(function()
            -- Line: 4
            -- upvalues: LocalPlayer (upval), u64 (upval), u3132 (upval), da (upval), u17 (upval), u67 (upval)
            -- upvalues: u3070 (upval), u1271 (upval), u1430 (upval), u1302 (upval), u1287 (upval), u1286 (upval)
            -- upvalues: u1288 (upval), u3189 (upval), u3134 (upval), at (upval), ho (val), u3176 (upval), u3179 (upval)
            -- upvalues: u3184 (upval), u2061 (upval), u65 (val), u70 (val), u75 (val), u80 (val), u85 (val), u88 (val)
            -- upvalues: u2010 (upval), u2486 (upval), u1310 (upval), u1311 (upval), u2586 (upval), u1301 (upval)
            -- upvalues: u1305 (upval), u2958 (upval), u1303 (upval), CurrentCamera (upval), u2538 (upval)
            -- upvalues: u1313 (upval), u1314 (upval), u1315 (upval), u1316 (upval), u1317 (upval), u1318 (upval)
            -- upvalues: YI (val), u152 (ref), u1958 (upval), u1267 (upval), eh (upval), u1272 (upval), u1296 (upval)
            -- upvalues: u1297 (upval), u1298 (upval), u1428 (upval), GetEffectiveMinDmgValue (val), u90 (ref), YM (val)
            -- up

--- SOURCE BYTES 555644-557398 ---
                           v61 = u1298
                                    v3 = u1301
                                    dispatch = if not u17 then 161 else 158
                                end
                            elseif dispatch < 160 then
                                dispatch = if dispatch < 159 then
                                    if not u17.DoubleTapIsCharging then 161 else 159
                                else
                                    if not u17.GetEffectiveVelocity then 161 else 160
                            elseif dispatch < 161 then
                                v4, v5, v6, v7 = u17.GetEffectiveVelocity()
                                v59 = v4
                                v60 = v5
                                v61 = v6
                                v3 = v7
                                dispatch = 161
                            else
                                if not (dispatch < 162) then
                                    u17.RagebotWantsAutoStop = false
                                    return
                                end

                                v4 = math.sqrt(v59 * v59 + v61 * v61)
                                v61 = u2958.IsActionDown("Walk")
                                v59 = os.clock()
                                dispatch = if not (v59 < u1271) then 163 else 162
                            end
                        elseif dispatch < 167 then
                            if dispatch < 165 then
                                if dispatch < 164 then
                                    v6 = v24.FireRate or 0.25
                                    dispatch = if not u3070.RapidFire then 165 else 164
                                else
  

--- SOURCE BYTES 607750-609357 ---
d
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u2316 (val), u17 (ref), u1305 (ref), u1286 (ref), u1288 (ref), u2958 (val), u1451 (val)
        -- upvalues: u2272 (val), FIXED_DT (val), u67 (ref), u1958 (val), u1430 (ref), u1271 (ref), u1269 (ref)
        -- upvalues: u1268 (ref), u1275 (ref), u3070 (val), u1267 (ref), u1428 (ref), u1302 (ref), u1303 (ref)
        -- upvalues: u1287 (ref), u1311 (ref), u1310 (ref)
        local u0 = false

        function u17.GetEffectiveVelocity() -- Line: 4; upvalues: u2316 (upval)
            local v1 = u2316.GetVel()
            return v1.X, v1.Y, v1.Z, u2316.IsOnGround()
        end

        function u17.CancelDoubleTapCharge(a1) -- Line: 4; upvalues: u0 (ref), u17 (upval), u2316 (upval)
            u0 = false
            u17.DoubleTapIsCharging = false
            u17.DoubleTapChargedTicks = 0

            u2316.ResetDTState()
        end

        function u1451.s(a1)
            -- Line: 4
            -- upvalues: u17 (upval), u1305 (upval), u1286 (upval), u1288 (upval), u2958 (upval)
            if a1 then
                return false
            end

            if u17.DoubleTap and u17.DoubleTapActive then
                if u17.PeekAssist
                    and u17.PeekAssistActive
                    and u17.PeekAssistOrigin
                    and not u1305 then
                    local PeekAssistOrigin = u17.PeekAssistOrigin
                    local v1 = PeekAssistOrigin.X - u1286
                    local v2 = PeekAssistOrigin.Z - u1288

                    if 0.5625 < v1 * v1 + v2 * v2 then
               

--- SOURCE BYTES 621133-622745 ---
                              v6 = Z - Position.Z

                                    if v5 * v5 + v6 * v6 <= 6.25
                                        and (math.abs(Y - Position.Y)) <= 4.5 then
                                        return true
                                    end
                                end
                            end
                        end
                    end
                end
            end

            return false
        end

        u1703.RenderStepped:Connect(function(a1)
            -- Line: 4
            -- upvalues: u63 (upval), u2316 (upval), LocalPlayer (upval), u64 (upval), u3132 (upval), da (upval)
            -- upvalues: u12 (ref), u1296 (upval), u1297 (upval), u1298 (upval), u1323 (upval), u1273 (upval)
            -- upvalues: u1272 (upval), u1274 (upval), u1267 (upval), u17 (upval), u1451 (upval), u1675 (upval)
            -- upvalues: u1793 (upval), u2958 (upval), u2980 (upval), u11 (ref), u1301 (upval), u1305 (upval), u13 (ref)
            -- upvalues: u1310 (upval), u1311 (upval), u3068 (upval), u1306 (upval), u1308 (upval), u1286 (upval)
            -- upvalues: u1288 (upval), u67 (upval), u1958 (upval), u1271 (upval), u3070 (upval), u1430 (upval)
            -- upvalues: u3002 (upval), u3024 (upval), u3046 (upval), u1645 (upval), hg (val), u2157 (upval)
            -- upvalues: u2729 (upval), CL_INPUT (val), u1289 (upval), u1290 (upval), u1291 (upval), u1287 (upval)
            -- upvalues: u1303 (upval), u1292 (upval), u1304 (upval), u1302 (upval), u1307 (upval), u1309 (upval)
            -- upvalues: u1322 (upv

--- SOURCE BYTES 680337-682347 ---
7 (val), u3205 (upval), u2204 (upval), u1452 (upval)
                -- upvalues: dh (upval), u2061 (upval), u32 (val), u33 (val), u3184 (upval), u34 (val), u35 (val)
                -- upvalues: u36 (val), u37 (val), u38 (val), u39 (val), u3195 (upval), u1647 (upval), DUCK_BOX (upval)
                -- upvalues: STAND_BOX (upval), u3187 (upval), u42 (val), u45 (val), at (upval), u3198 (upval)
                -- upvalues: u75 (val), u3207 (upval), u3182 (upval), u46 (ref)
                local AdaptiveInterpDelay, AltFunction, ArmsTransparency, BaseC0, Collide, Collide_2, CurrentCamera_2,
                    CurrentYawDelta_3, DeathStats, DeathStats_2, DeathStats_3, EquippedItem, FakePitch,
                    HumanoidRootPart, KillerName, KillerName_2, KillerSlotId, KillerSlotId_2, LaggedFakeFeetYaw,
                    LaggedFakeTwist, Parent, Parent_2, Position, PrimaryPart, ServerSimTimeOffset, UpdateSlot,
                    VisualSkin, Walk, WeaponTransparency, X, X_3, X_4, Y, Y_2, Z, Z_4, Z_5, _crouch, _isSpectating,
                    _isSpectating_2, a, a_2, a_3, b, b_2, c, c_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
                    v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31,
                    v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51
                local dispatch = 0

                while true do
                    if dispatch < 192 then
                        if dispatch < 96 then
                            if dispatch < 48 then
                                if dispatch < 24 then
                                    if dispatch < 12 then
                                        if dispatch < 6 then
                                            if dispatch < 3 then
                                                if dispatch < 1 then
                                                    CurrentCamera_2 = workspace.CurrentCamera
             

--- SOURCE BYTES 760801-762413 ---
                            - 3.141592653589793
                                        dispatch = 319
                                    else
                                        v10 = u2058.GetDisplayTwist(v12)
                                        u68.ExtendedAngle = u2058.GetExtendedAngles()
                                        u68.RollAngle = u2058.GetRollAngle()

                                        u68:SetAimAngles(v7, v10, true)
                                        u68:SetMoveDirection(u1296, u1298, v4)
                                        u68:UpdateMovementState(u1297, v48, u1301, _crouch, v11)

                                        v14, v15, v16, v17 = u2058.GetTurnStepState()
                                        u68:SetTurnStepState(v14, v15, v16, v17)
                                        u2058.StepAnimationFreeze(u68, v1, v9)

                                        dispatch = 320
                                    end
                                elseif dispatch < 323 then
                                    dispatch = if dispatch < 321 then
                                        if not u2058 then 327 else 321
                                    else
                                        if dispatch < 322 then
                                            if not u2058.Overrides then 327 else 322
                                        else
                                            if u2058.Overrides.ShowFake == nil then 327 else 323
                                elseif dispatch < 324 then
                                    dispatch = if u

--- SOURCE BYTES 781082-783443 ---
                if dispatchExit8 then
                                        break
                                    end
                                end

                                dispatch = 411
                            end
                        elseif dispatch < 414 then
                            if dispatch < 412 then
                                dispatch = if not da then 413 else 412
                            elseif dispatch < 413 then
                                ServerSimTimeOffset = da.ServerSimTimeOffset
                                dispatch = if ServerSimTimeOffset then 414 else 413
                            else
                                ServerSimTimeOffset = 0
                                dispatch = 414
                            end
                        elseif dispatch < 415 then
                            v46 = os.clock() + ServerSimTimeOffset
                            dispatch = if not da then 416 else 415
                        elseif dispatch < 416 then
                            AdaptiveInterpDelay = da.AdaptiveInterpDelay
                            dispatch = if AdaptiveInterpDelay then 417 else 416
                        else
                            AdaptiveInterpDelay = FIXED_DT * 0.65
                            dispatch = 417
                        end
                    elseif dispatch < 681 then
                        if dispatch < 420 then
                            dispatch = if dispatch < 418 then
                                if not da then 419 else 418
                            else
                                if dispatch < 419 then if da.PredictiveLead then 420 else 419 else 420
                        elseif dispatch < 679 then
                            v24 = v46 - AdaptiveInterpDelay
                            v50 = math.exp(-18 * v1)
                            v46 = 0
                            v9 = u3176
                            v10 = nil
                            v11 = nil
                            local dispatchExit9 = nil

                            for i9, i10 in v9, v10, v11 do
                                local dispatch8 = 421

                                while true do
                                    if dispatch8 < 549 then
                                        if dispatch8 < 485 then
    

--- SOURCE BYTES 798784-800486 ---
      v19, _, v21, _, _, _, _, _, _, _, _, v31, v32 = dh.Sample(v16, v17, v1, nil)
                                                        dispatch8 = if not v19 then 586 else 472
                                                    else
                                                        X_3 = v19.X
                                                        Y_2 = v19.Y
                                                        Z_4 = v19.Z
                                                        da.RemoteRenderTick[v2] = v31
                                                        da.RemoteRenderAlpha[v2] = v32
                                                        dispatch8 = if not v15 then 565 else 473
                                                    end
                                                elseif dispatch8 < 475 then
                                                    if dispatch8 < 474 then
                                                        dispatch8 = if not v2 then 475 else 474
                                                    else
                                                        v30 = da.Crouching[v2]
                                                        dispatch8 = if v30 then 476 else 475
                                                    end
                                                elseif dispatch8 < 476 then
                                                    v30 = false
                                                    dispatch8 = 476
                                                else
                                                    v37 = X_3
                                                    v38 = Y_2
                  

--- SOURCE BYTES 825818-827430 ---
                                       v15:SetFrozen(true)

                                                            dispatch8 = 564
                                                        else
                                                            u3187[i9] = 0
                                                            i9.Size = v45

                                                            v15:SetAimAngles(v27, v28)
                                                            v15:SetMoveDirection(v40, v39, ((v21 - v15.CurrentYawDelta + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 - 3.141592653589793)

                                                            v47 = v37
                                                            dispatch8 = if v47 then 562 else 559
                                                        end
                                                    elseif dispatch8 < 560 then
                                                        dispatch8 = if 0.0001
                                                            < v41 * v41 + v26 * v26 then
                                                            561
                                                        else
                                                            560
                                                    else
                                                        v47 = false
                                                        dispatch8 = 562
                                                    end
                                         

--- SOURCE BYTES 827987-829599 ---
44, FIXED_DT, 0.35)))

                                                        dispatch8 = 564
                                                    end
                                                elseif dispatch8 < 564 then
                                                    u3187[i9] = nil
                                                    i9.Size = v45

                                                    v15:SetAimAngles(v27, v28)
                                                    v15:SetMoveDirection(v40, v39, ((v21 - v15.CurrentYawDelta + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 - 3.141592653589793)
                                                    v15:UpdateFromAnimCode(v29, v30, v37)
                                                    v15:SetFrozen(false)
                                                    v15:Update(v1)

                                                    dispatch8 = 564
                                                else
                                                    v42 = CFrame.Angles(0, ((v21 - v15.CurrentYawDelta + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 - 3.141592653589793, 0)
                                                    v45 = Y_2 + v43 * 3
                                                    i10.CFrame = CFrame.new(X_3, v45, Z_4) * v42
                                                    v46 = v46 + 1
                                                    u42[v46] = i9
                                                    u45[v46] = CFrame.new(X_3, Y_2 + i9.Size.Y *

--- SOURCE BYTES 863720-865720 ---
2682 (upval)
                if u2682 then
                    return (u2682())
                end

                return false
            end,
            GetBaseFOV = function() -- Line: 4; upvalues: u2658 (upval)
                if u2658 then
                    return (u2658())
                end

                return 70
            end,
            GetAccuracyPenalty = function() -- Line: 4; upvalues: u1428 (upval)
                return u1428
            end,
            GetEffectiveVelocity = function() -- Line: 4; upvalues: u1296 (upval), u1297 (upval), u1298 (upval), u1301 (upval), u17 (upval)
                local v1 = u1296
                local v2 = u1297
                local v3 = u1298
                local v4 = u1301

                if u17 and u17.DoubleTapIsCharging and u17.GetEffectiveVelocity then
                    local v5, v6, v7, v8 = u17.GetEffectiveVelocity()
                    v1 = v5
                    v2 = v6
                    v3 = v7
                    v4 = v8
                end

                return v1, v2, v3, v4
            end,
            IsCrouching = function() -- Line: 4; upvalues: u1302 (upval)
                return u1302
            end,
            IsDead = function() -- Line: 4; upvalues: LocalPlayer (upval), u64 (upval), u3132 (upval), da (upval)
                local Attribute = LocalPlayer:GetAttribute("Team")
                local v1 = true

                if LocalPlayer:GetAttribute("IsDead") ~= true then
                    v1 = (LocalPlayer:GetAttribute("Health") or 0) <= 0
                end

                local v2 = Attribute == "Spectator"
                local v3 = u64

                if not v3 then
                    if u3132 == nil then
                        v3 = v1 or v2
                    else
                        v3 = true

                        if da.IsDead[u3132] ~= true then
                            v3 = v1 or v2
                        end
                    end
           

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ce.fw | matched terms: 12
TERM: Ping
TERM: CFrame
TERM: HumanoidRootPart
TERM: AssemblyLinearVelocity
TERM: Tick
TERM: Stepped
TERM: Character
TERM: Position
TERM: RootPart
TERM: Heartbeat
TERM: Velocity
TERM: RenderStepped

--- SOURCE BYTES 3202-5333 ---
ipt.Parent.Parent
            or u37:FindFirstChild("SharedEngine") and u37.SharedEngine:FindFirstChild("p")
        local cy = Parent and Parent:FindFirstChild("cy")

        if cy and cy:IsA("ModuleScript") then
            local success, err = pcall(require, cy)

            if success then
                u305 = err
            end
        end
    end

    return u305
end

local u338 = 0.016666666666666666

if not pcall(function() -- Line: 4; upvalues: u31 (val), L (val), u338 (ref)
    u31.RenderStepped:Connect(function(a1) -- Line: 4; upvalues: L (upval), u338 (upval)
        local v1 = L()

        if v1 then
            if v1.HasActiveScripts then
                if v1.HasActiveScripts() then
                    if a1 then
                        if a1 > 0 then
                            u338 = a1
                        end
                    end
                end
            end
        end
    end)
end) then
    pcall(function() -- Line: 4; upvalues: u31 (val), L (val), u338 (ref)
        u31.Heartbeat:Connect(function(a1) -- Line: 4; upvalues: L (upval), u338 (upval)
            local v1 = L()

            if v1 and v1.HasActiveScripts and v1.HasActiveScripts() then
                if a1 and a1 > 0 then
                    u338 = a1
                end
            end
        end)
    end)
end

function v3.SetEngine(a1) -- Line: 4; upvalues: u305 (ref)
    u305 = a1
end

local u416 = {}
local u417 = {}

;(function() -- Line: 4; upvalues: u416 (val)
    local v1, v2
    u416.mb1 = Enum.UserInputType.MouseButton1
    u416.mouse1 = Enum.UserInputType.MouseButton1
    u416.m1 = Enum.UserInputType.MouseButton1
    u416.leftclick = Enum.UserInputType.MouseButton1
    u416.left = Enum.UserInputType.MouseButton1
    u416.mb2 = Enum.UserInputType.MouseButton2
    u416.mouse2 = Enum.UserInputType.MouseButton2
    u416.m2 = Enum.UserInputType.MouseButton2
    u416.rightclick = Enum.UserInputType.MouseButton2
    u416.right = Enum.UserInputType.MouseButton2
    u416.mb3 = Enum.UserInputType.MouseButton3
    u416.mouse3 = Enum.UserInputType.MouseButton3
    u416.m3 = Enum.UserInputType.MouseB

--- SOURCE BYTES 7248-8973 ---
utine))
local v17 = table.freeze({clock = os.clock, time = os.time, difftime = os.difftime})
local v18 = table.freeze({UI = 0, System = 1, Plex = 2, Monospace = 3})

local function GW(a1) -- Line: 4; upvalues: u29 (val), u119 (val)
    local Attribute_2, MySlotId, v1, v2

    if a1 == nil then
        return u29.LocalPlayer
    end

    if typeof(a1) == "Instance" then
        if a1:IsA("Player") then
            return a1
        end

        if a1:IsA("Model") then
            local PlayerFromCharacter = u29:GetPlayerFromCharacter(a1)

            if PlayerFromCharacter then
                return PlayerFromCharacter
            end

            return u29:FindFirstChild(a1.Name)
        end
    end

    if type(a1) == "string" then
        v1 = u29:FindFirstChild(a1)

        if v1 then
            return v1
        end

        local v3 = string.lower(a1)
        local Players = u29:GetPlayers()
        local v4 = #Players

        for i = 1, v4 do
            v1 = Players[i]

            if string.lower(v1.Name) ~= v3 and string.lower(v1.DisplayName) ~= v3 then
                continue
            end

            return v1
        end
    end

    if type(a1) ~= "number" then
        return nil
    end

    v1 = math.floor(a1)

    if not u119 or not u119.MySlotId then
        local LocalPlayer = u29.LocalPlayer

        if not LocalPlayer then
            MySlotId = nil
        else
            local Attribute = LocalPlayer:GetAttribute("SlotId")
            MySlotId = if Attribute == nil then nil else tonumber(Attribute)
        end
    else
        MySlotId = u119.MySlotId
    end

    if v1 == (MySlotId or 0) then
        return u29.LocalPlayer
    end

    local Players_2 = u29:GetPlaye

--- SOURCE BYTES 9140-13240 ---
mber(Attribute_2) == v1 then
            return v2
        end
    end

    return nil
end

local function Gm(a1) -- Line: 4; upvalues: u28 (val)
    local v1

    if not a1 then
        return nil
    end

    if typeof(a1) == "Instance" and a1:IsA("Model") then
        return a1
    end

    local Name = if typeof(a1) ~= "Instance" then
        if type(a1) ~= "string" then nil else a1
    else
        if not a1:IsA("Player") then if type(a1) ~= "string" then nil else a1 else a1.Name
    local Characters = u28:FindFirstChild("Characters")

    if Name then
        local v2

        if Characters then
            v2 = Characters:FindFirstChild(Name)

            if v2 and v2:IsA("Model") then
                return v2
            end
        end

        v2 = u28:FindFirstChild(Name)

        if v2 and v2:IsA("Model") then
            return v2
        end
    end

    if type(a1) ~= "number" then
        v1 = a1
    else
        local v3 = math.floor(a1)

        if not Characters then
            v1 = a1
        else
            local Attribute, v4
            local Children = Characters:GetChildren()
            local v5 = #Children

            for i = 1, v5 do
                v4 = Children[i]

                if v4:IsA("Model") then
                    Attribute = v4:GetAttribute("SlotId")

                    if Attribute ~= nil and tonumber(Attribute) == v3 then
                        return v4
                    end
                end
            end
        end
    end

    if typeof(v1) == "Instance"
        and v1:IsA("Player")
        and v1.Character
        and v1.Character:IsA("Model") then
        return v1.Character
    end

    return nil
end

local function Gs(a1) -- Line: 4; upvalues: RageEngine (val), GW (val), Gm (val)
    local v1

    if type(a1) == "number" and a1 >= 0 and a1 <= 255 then
        return a1
    end

    if RageEngine and RageEngine.ResolveSlotId then
        v1 = RageEngine.ResolveSlotId(a1)

        if v1 ~= nil then
            return v1
        end
    end

    v1 = GW(a1)

    if v1 then
        local Attribute = v1:GetAttribute("SlotId")

        if type(Attribute) == "number" then
            return Attribute
        end
    end

    local v2 = Gm(v1 or a1)

    if v2 then
        v1 = v2:GetAttribute("SlotId")

        if type(v1) == "number" then
            return v1
        end

        v1 = v2:FindFirstChild("Collide")

        if v1 then
            local Attribute_2 = v1:GetAttribute("SlotId")

            if type(Attribute_2) == "number" then
                return Attribute_2
            end
        end
    end

    if typeof(a1) == "Instance" and a1:IsA("BasePart") then
        local Attribute_3 = a1:GetAttribute("SlotId")

        if type(Attribute_3) == "number" then
            return Attribute_3
        end
    end

    return nil
end

local function Gt(a1) -- Line: 4
    if not a1 then
        return nil
    end

    return a1.PrimaryPart
        or a1:FindFirstChild("HumanoidRootPart")
            or a1:FindFirstChild("Torso")
                or a1:FindFirstChild("UpperTorso")
                    or a1:FindFirstChild("Collide") or a1:FindFirstChild("Head")
end

local function Gl(a1, a2) -- Line: 4; upvalues: u119 (val), u29 (val)
    local MySlotId

    if not u119 or not u119.MySlotId then
        local LocalPlayer = u29.LocalPlayer

        if not LocalPlayer then
            MySlotId = nil
        else
            local Attribute = LocalPlayer:GetAttribute("SlotId")
            MySlotId = if Attribute == nil then nil else tonumber(Attribute)
        end
    else
        MySlotId = u119.MySlotId
    end

    local v1 = MySlotId or 0

    if a1 ~= nil and a1 ~= v1 then
        if type(a1) == "number" then
            return a1 == v1
        end

        local LocalPlayer_2 = u29.LocalPlayer

        if LocalPlayer_2 == nil then
            return false
        end

        if a1 ~= LocalPlayer_2 and a2 ~= LocalPlayer_2 then
            if typeof(a1) == "Instance"
                and LocalPlayer_2.Character
                and a1 == LocalPlayer_2.Character then


--- SOURCE BYTES 13643-17448 ---
if not v5 then
            return "Unknown"
        end

        local Attribute = v4 and v4:GetAttribute("SlotId") or v5:GetAttribute("SlotId")

        if Attribute ~= nil and u119 and u119.State then
            v4 = tonumber(Attribute)

            if v4 and v4 >= 0 and v4 <= 255 then
                v2 = u119.State[v4]

                if v2 and v2 ~= "" then
                    return v2
                end
            end
        end

        v2 = Gt(v5)
        v3 = Gs(a1)
        local AssemblyLinearVelocity = if v3 == nil then
            nil
        else
            if not u119 then nil else if not u119.RemoteVel then nil else u119.RemoteVel[v3]

        if not AssemblyLinearVelocity and v2 and v2:IsA("BasePart") then
            AssemblyLinearVelocity = v2.AssemblyLinearVelocity
        end

        if AssemblyLinearVelocity then
            local v6 = 1.44
                < AssemblyLinearVelocity.X * AssemblyLinearVelocity.X
                    + AssemblyLinearVelocity.Z * AssemblyLinearVelocity.Z
            local Humanoid = v5:FindFirstChildOfClass("Humanoid")
            local v7 = false

            if Humanoid ~= nil then
                v7 = Humanoid.FloorMaterial == Enum.Material.Air
            end

            local v8 = true

            if v5:GetAttribute("Crouching") ~= true then
                v8 = Humanoid and Humanoid:GetAttribute("Crouching") == true
            end

            if v3 ~= nil and u119 and u119.Crouching and u119.Crouching[v3] ~= nil then
                v8 = u119.Crouching[v3] == true
            end

            if not v7 and not (2 < (math.abs(AssemblyLinearVelocity.Y))) then
                if v8 then
                    if v6 then
                        return "CrouchWalk"
                    end

                    return "Duck"
                end

                if v6 then
                    return "Run"
                end

                return "Stand"
            end

            if 2 < AssemblyLinearVelocity.Y then
                return "Jumping"
            end

            return "Falling"
        end

        if v3 ~= nil and u119 and u119.Crouching and u119.Crouching[v3] == true then
            return "Duck"
        end

        return "Stand"
    end

    if not u119 or not u119.LocalVel then
        local LocalPlayer = u29.LocalPlayer
        local Character = LocalPlayer and LocalPlayer.Character
        v1 = Character
            and (Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Torso"))
        LocalVel = if not v1 then
            Vector3.new(0, 0, 0)
        else
            if not v1:IsA("BasePart") then Vector3.new(0, 0, 0) else v1.AssemblyLinearVelocity
    else
        LocalVel = u119.LocalVel
    end

    v1 = LocalVel.X * LocalVel.X + LocalVel.Z * LocalVel.Z
    v2 = v1 > 1.44
    local LocalPlayer_2 = u29.LocalPlayer
    local Character_2 = LocalPlayer_2 and LocalPlayer_2.Character
    v3 = Character_2 and Character_2:FindFirstChildOfClass("Humanoid")

    if not u119 or u119.LocalOnGround == nil then
        LocalOnGround = true

        if v3 ~= nil then
            LocalOnGround = v3.FloorMaterial ~= Enum.Material.Air
        end
    else
        LocalOnGround = u119.LocalOnGround
    end

    if not u119 then
        if not Character_2 then
            LocalCrouching = v3 and v3:GetAttribute("Crouching") == true
        else
            LocalCrouching = true

            if Character_2:GetAttribute("Crouching") ~= true then
                LocalCrouching = v3 and v3:GetAttribute("Crouching") == true
            end
        end
    elseif u119.LocalCrouching ~= nil then
        LocalCrouching = u119.LocalCrouching
    elseif not Character_2 then
        LocalCrouching = v3 and v3:GetAttribute("Crouching") == true
    else
  

--- SOURCE BYTES 17636-19239 ---
  if LocalOnGround and not (2 < (math.abs(LocalVel.Y))) then
        if LocalCrouching then
            if v2 then
                return "CrouchWalk"
            end

            return "Duck"
        end

        if not v2 then
            return "Stand"
        end

        if v1 < 200 then
            return "Walk"
        end

        if u119 and u119.LocalState == "Walk" then
            return "Walk"
        end

        return "Run"
    end

    if 2 < LocalVel.Y then
        return "Jumping"
    end

    return "Falling"
end

local function GZ(a1) -- Line: 4; upvalues: GW (val), Gm (val), u119 (val), Gs (val)
    local v1 = GW(a1)

    if v1 then
        if v1.Team and v1.Team.Name ~= "" then
            return v1.Team.Name
        end

        local Attribute = v1:GetAttribute("Team")

        if Attribute and type(Attribute) == "string" and Attribute ~= "" then
            return Attribute
        end
    end

    v1 = Gm(a1)

    if v1 then
        local Attribute_2 = v1:GetAttribute("Team")

        if Attribute_2 and type(Attribute_2) == "string" and Attribute_2 ~= "" then
            return Attribute_2
        end

        local Attribute_3 = v1:GetAttribute("SlotId")

        if Attribute_3 ~= nil and u119 and u119.Team then
            local v2 = tonumber(Attribute_3)

            if v2 and v2 >= 0 and v2 <= 255 then
                local v3 = u119.Team[v2]

                if v3 and v3 ~= "" then
                    return v3
                end
            end
        end
    end

    v1 = Gs(a1)

    if v1 ~= nil and u119 and u119.Team then
        local v4 

--- SOURCE BYTES 25047-27000 ---
ocalFeetYaw
    end

    if AntiAimEngine and AntiAimEngine.State and AntiAimEngine.State.RealFeetYaw ~= nil then
        return AntiAimEngine.State.RealFeetYaw
    end

    if u119 and u119.LocalYaw ~= nil then
        local LocalPitch = u119.LocalPitch
        local v1 = u119.LocalYaw or 0
        local LocalRoll = u119.LocalRoll

        return v1
    end

    local CurrentCamera = u28.CurrentCamera

    if not CurrentCamera then
        return 0
    end

    local v2, v3, v4 = CurrentCamera.CFrame:ToOrientation()

    return v3
end

v3.PERSISTENT_SCRIPT_DATABASES = __PENABLOX_DATABASES
v3.sharedEngine = Parent_7
v3.ClientState = u119
v3.AntiAimEngine = AntiAimEngine
v3.RageEngine = RageEngine
v3.WeaponRegistry = u181
v3.SoundEngine = v8
v3.WeaponMath = v9
v3.ChamsEngine = v10
v3.ChamsMaterials = v11
v3.ClantagEngine = v12
v3.getEngineTick = u303
v3.getEngineDelta = v14
v3.RAD_TO_DEG = 57.29577951308232
v3.DEG_TO_RAD = 0.017453292519943295

function v3.getLastRenderDelta() -- Line: 4; upvalues: u338 (ref)
    return u338
end

v3.getLuaEngine = L

function v3.formatArgs(...) -- Line: 4
    local v1
    local v2 = select("#", ...)

    if v2 == 0 then
        return ""
    end

    if v2 == 1 then
        return (tostring(...))
    end

    local v3 = table.create(v2)

    for i = 1, v2 do
        v1 = select(i, ...)
        v3[i] = (tostring(v1))
    end

    return table.concat(v3, "\t")
end

function v3.resolveInputTarget(a1) -- Line: 4; upvalues: u417 (val), u416 (val)
    if typeof(a1) == "EnumItem" then
        return a1
    end

    if type(a1) == "number" then
        if a1 == 1 then
            return Enum.UserInputType.MouseButton1
        end

        if a1 == 2 then
            return Enum.UserInputType.MouseButton2
        end

        if a1 == 3 then
            return Enum.UserInputType.MouseButton3
        end

        return nil
    end

    if type(a1) ~= "string" then
        return nil
    end

    l

--- SOURCE BYTES 27369-30704 ---
ction v3.NormalizeAngle(a1) -- Line: 4
    return ((a1 + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586
        - 3.141592653589793
end

function v3.toVector2(a1, a2, a3) -- Line: 4
    if typeof(a1) == "Vector2" then
        return a1
    end

    if type(a1) == "table" then
        return Vector2.new(tonumber(a1[1] or a1.x or a1.X) or a2 or 0, tonumber(a1[2] or a1.y or a1.Y) or a3 or 0)
    end

    return Vector2.new(a2 or 0, a3 or 0)
end

function v3.getLocalTick() -- Line: 4; upvalues: u303 (ref), u119 (val)
    if u303 then
        local v1 = u303()

        if v1 and v1 > 0 then
            return v1
        end
    end

    if u119 and u119.LocalTick and 0 < u119.LocalTick then
        return u119.LocalTick
    end

    return (math.floor((os.clock()) * 64))
end

function v3.getLocalPos() -- Line: 4; upvalues: u119 (val), u29 (val)
    if u119 and u119.LocalPos then
        local LocalPos = u119.LocalPos

        if LocalPos ~= Vector3.new(0, 0, 0) then
            return LocalPos
        end
    end

    local LocalPlayer = u29.LocalPlayer
    local Character = LocalPlayer and LocalPlayer.Character
    local v1 = Character
        and (Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Torso"))

    if v1 and v1:IsA("BasePart") then
        return v1.Position
    end

    return (Vector3.new(0, 0, 0))
end

function v3.getLocalVel() -- Line: 4; upvalues: u119 (val), u29 (val)
    if u119 and u119.LocalVel then
        return u119.LocalVel
    end

    local LocalPlayer = u29.LocalPlayer
    local Character = LocalPlayer and LocalPlayer.Character
    local v1 = Character
        and (Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Torso"))

    if v1 and v1:IsA("BasePart") then
        return v1.AssemblyLinearVelocity
    end

    return (Vector3.new(0, 0, 0))
end

function v3.getLocalAngles() -- Line: 4; upvalues: u119 (val), u28 (val)
    if u119 and u119.LocalYaw ~= nil then
        return u119.LocalPitch or 0, u119.LocalYaw or 0, u119.LocalRoll or 0
    end

    local CurrentCamera = u28.CurrentCamera

    if not CurrentCamera then
        return 0, 0, 0
    end

    local v1, v2, v3 = CurrentCamera.CFrame:ToOrientation()

    return v1, v2, v3
end

function v3.getLocalSlotId() -- Line: 4; upvalues: u119 (val), u29 (val)
    if u119 and u119.MySlotId then
        return u119.MySlotId
    end

    local LocalPlayer = u29.LocalPlayer

    if LocalPlayer then
        local Attribute = LocalPlayer:GetAttribute("SlotId")

        if Attribute ~= nil then
            return (tonumber(Attribute))
        end
    end

    return nil
end

v3.getLocalScopeLevel = GD
v3.getLocalWeapon = Gc

function v3.getLocalState() -- Line: 4; upvalues: GC (val)
    return (GC(nil))
end

v3.getLocalLBY = Gi

function v3.getLocalFakeLBY() -- Line: 4; upvalues: AntiAimEngine (val), Gi (val)
    if AntiAimEngine
        and AntiAimEngine.IsAntiAimActive
        and AntiAimEngine.IsAntiAimActive()
        and AntiAimEngine.State
        and AntiAimEngine.State.FakeFeetYaw ~= nil then
        return AntiAimEngine.State.FakeFeetYaw
    end

    return (Gi())
end

function v3.getLocalTwist() -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine
        and AntiAimEngine.IsAntiAimActive
        and AntiAimEn

--- SOURCE BYTES 30831-32973 ---
tiAimEngine.State.RealTwist
    end

    return 0
end

v3.resolvePlayer = GW
v3.resolveSlot = Gs
v3.isLocalTarget = Gl
v3.getPlayerCharacter = Gm
v3.getCharacterRoot = Gt

function v3.getCharacterHead(a1) -- Line: 4
    if not a1 then
        return nil
    end

    return a1:FindFirstChild("Head")
end

function v3.getCharacterTorso(a1) -- Line: 4
    if not a1 then
        return nil
    end

    return a1:FindFirstChild("Torso")
        or a1:FindFirstChild("UpperTorso") or a1:FindFirstChild("HumanoidRootPart")
end

function v3.getPlayerParts(a1) -- Line: 4; upvalues: Gm (val)
    local v1 = Gm(a1)

    if not v1 then
        return nil
    end

    local VisualSkin = v1:FindFirstChild("VisualSkin")
    local v2 = VisualSkin and VisualSkin:IsA("Model") and VisualSkin or v1
    local v3 = v2:FindFirstChild("Head") or v1:FindFirstChild("Head")
    local v4 = v2:FindFirstChild("Torso")
        or v2:FindFirstChild("HumanoidRootPart")
            or v1:FindFirstChild("Torso")
                or v1:FindFirstChild("HumanoidRootPart") or v2:FindFirstChild("UpperTorso")
    local v5 = v1:FindFirstChild("Collide")
    local v6 = v2:FindFirstChild("Left Arm")
        or v2:FindFirstChild("LeftArm") or v2:FindFirstChild("LeftUpperArm")
    local v7 = v2:FindFirstChild("Right Arm")
        or v2:FindFirstChild("RightArm") or v2:FindFirstChild("RightUpperArm")
    local v8 = v2:FindFirstChild("Left Leg")
        or v2:FindFirstChild("LeftLeg") or v2:FindFirstChild("LeftUpperLeg")
    local RightLeg = v2:FindFirstChild("Right Leg")
        or v2:FindFirstChild("RightLeg") or v2:FindFirstChild("RightUpperLeg")

    return {
        Model = v1,
        Head = v3,
        Torso = v4,
        Collide = v5,
        LeftArm = v6,
        RightArm = v7,
        LeftLeg = v8,
        RightLeg = RightLeg,
        Root = v4 or v5 or v3,
    }
end

v3.getPlayerTeam = GZ

function v3.isPlayerEnemy(a1) -- Line: 4; upvalues: u29 (val), GW (val), Gl (val), GZ (val), u119 (val)
    local LocalPlayer = u29.LocalPlayer
    local v1 = GW(a1)

    if Gl(a1, v1) then
        return false
    end

    local v2 = if not LocalPlayer then "" 

--- SOURCE BYTES 35987-37592 ---
Id")

    if Attribute ~= nil and u119 and u119.Yaw and u119.Twist then
        v1 = tonumber(Attribute)

        if v1 and v1 >= 0 and v1 <= 255 then
            return (((u119.Yaw[v1] or 0) - (u119.Twist[v1] or 0) + 3.141592653589793)
                % 6.283185307179586
                + 6.283185307179586)
                % 6.283185307179586
                - 3.141592653589793
        end
    end

    local v3 = Gt(v2)

    if v3 and v3:IsA("BasePart") then
        local v4
        _, v4 = v3.CFrame:ToOrientation()

        return v4
    end

    return 0
end

function v3.getPlayerTwist(a1) -- Line: 4; upvalues: u119 (val), Gl (val), AntiAimEngine (val), GW (val), Gm (val)
    local v1

    if type(a1) == "number" and a1 >= 0 and a1 <= 255 and u119 and u119.Twist then
        v1 = math.floor(a1)

        if not Gl(v1, nil) then
            return u119.Twist[v1] or 0
        end

        if AntiAimEngine
            and AntiAimEngine.IsAntiAimActive
            and AntiAimEngine.IsAntiAimActive()
            and AntiAimEngine.State
            and AntiAimEngine.State.RealTwist ~= nil then
            return AntiAimEngine.State.RealTwist
        end

        return 0
    end

    v1 = GW(a1)

    if Gl(a1, v1) then
        if AntiAimEngine
            and AntiAimEngine.IsAntiAimActive
            and AntiAimEngine.IsAntiAimActive()
            and AntiAimEngine.State
            and AntiAimEngine.State.RealTwist ~= nil then
            return AntiAimEngine.State.RealTwist
        end

        return 0
    end

    local v2 = Gm(v1 or a1)
    local Attribute = v1 and v1:GetAttribu

SOURCE: StarterScripts/StarterPlayer.StarterPlayerScripts.dg | matched terms: 11
TERM: Ping
TERM: CFrame
TERM: HumanoidRootPart
TERM: Tick
TERM: Stepped
TERM: FireServer
TERM: Position
TERM: Character
TERM: RootPart
TERM: ServerTime
TERM: RenderStepped

--- SOURCE BYTES 1242-2869 ---
rChild("fh"))
local u69 = require(SharedEngine:WaitForChild("da"))
local u76 = require(SharedEngine:WaitForChild("en"))
local u83 = require(SharedEngine:WaitForChild("df"))
local u90 = require(SharedEngine:WaitForChild("eh"))

require((SharedEngine:WaitForChild("ft")))

local u104 = require(SharedEngine:WaitForChild("fl"))
local fv = require(SharedEngine:WaitForChild("fv"))
local SV_BACKPACK_SYNC = u83.Opcodes.SV_BACKPACK_SYNC

u83.GetUnreliableEvent()

local u117 = u83.GetReliableEvent()
local FireServer = u117.FireServer
local u124 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local u130 = Font.new("rbxassetid://12187375422", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
local u136 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u142 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u143 = {
    Knife = "rbxassetid://70960871195271",
    Karambit = "rbxassetid://120751722413293",
    Butterfly = "rbxassetid://111124636691005",
    Balisong = "rbxassetid://111124636691005",
    Deagle = "rbxassetid://130484320728025",
    ["Desert Eagle"] = "rbxassetid://130484320728025",
    Scout = "rbxassetid://96142540919110",
    ["SSG 08"] = "rbxassetid://96142540919110",
    AK47 = "rbxassetid://128350364872474",
    AWP = "rbxassetid://113148917969890",
    G3SG1 = "rbxassetid://100763505178142",
    Tec9 = "rbxassetid://131664116590709",
    ["Tec-9"] = "rbxassetid://131664116590709",
    ["TEC-9"] = "rbxassetid://131664116590709",
    R8 = "rbxassetid://130484320728025"

--- SOURCE BYTES 7077-18083 ---
Enum.EasingDirection.Out)
local u315 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u319 = u48.create(
    "ScreenGui",
    {
        Name = "KontraHUD",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 105,
        Parent = u37,
    }
)
local u336 = u48.create(
    "Frame",
    {
        Name = "Down",
        Visible = false,
        Active = false,
        Selectable = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.965),
        Size = UDim2.fromScale(0.65, 0.06),
        Parent = u319,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "DownRatio", AspectRatio = 15, Parent = u336}
)

local v1 = u48.create(
    "Frame",
    {
        Name = "Circle",
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.4),
        Size = UDim2.fromScale(0.9, 0.9),
        Corner = UDim.new(1, 0),
        Parent = u336,
    }
)
local u367 = u48.create(
    "UIStroke",
    {
        Name = "CircleStroke",
        Thickness = 0.04,
        Color = u267,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        Parent = v1,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "CircleRatio", DominantAxis = Enum.DominantAxis.Height, Parent = v1}
)

u48.create(
    "ImageLabel",
    {
        Name = "CircleBlur",
        Image = "rbxassetid://108060254555731",
        ImageTransparency = 0.74,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)

local u416 = u48.create(
    "ImageButton",
    {
        Name = "TeamIcon",
        Active = false,
        Image = "rbxassetid://80131603188765",
        ZIndex = 12,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.8, 0.8),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)
local v2 = u48.create(
    "Frame",
    {
        Name = "LeftLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(0, -4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)

u48.create(
    "UIGradient",
    {
        Name = "LeftGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))}),
        Parent = v2,
    }
)

v2 = u48.create(
    "Frame",
    {
        Name = "RightLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(1, 4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)
u48.create(
    "UIGradient",
    {
        Name = "RightGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 1))}),
        Parent = v2,
    }
)

local u487 = nil
local u488 = nil
local u489 = false
local u490 = nil
local u491 = nil
local u492 = nil
local u493 = nil
local u494 = 0
local u495 = 0
local u496 = 0
local u497 = 0
local u498 = nil
local u499 = nil
local u500 = nil
local u501 = nil
local u502 = nil
local u503 = false
local u504 = nil
local u505 = nil
local u506 = nil
local u507 = nil
local u508 = nil
local u509 = nil

;(function()
    -- Line: 4
    -- upvalues: u48 (val), u319 (val), u488 (ref), LocalPlayer (val), u124 (val), u279 (val), u291 (val), u501 (ref)
    -- upvalues: u336 (val), u284 (val), u23 (val), u26 (val), u69 (val), u55 (val), u83 (val), u22 (val), u315 (val)
    -- upvalues: u309 (val), u498 (ref), u499 (ref), u500 (ref), u143 (val), u196 (val), u90 (val), u62 (val)
    -- upvalues: u491 (ref), u117 (val), SV_BACKPACK_SYNC (val), u493 (ref), u494 (ref), u495 (ref), u496 (ref)
    -- upvalues: u497 (ref), u492 (ref), u37 (val), u487 (ref), u416 (val), u367 (val), u273 (val), u267 (val)
    -- upvalues: u502 (ref), u142 (val)
    local Button_2
    local u17 = u48.create(
        "Frame",
        {
            Name = "Money",
            AutoLocalize = false,
            ZIndex = 9,
            Visible = false,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0.015, 0.98),
            Size = UDim2.fromScale(0.8, 0.04),
            Parent = u319,
        }
    )

    u48.create(
        "UIAspectRatioConstraint",
        {
            Name = "UIAspectRatioConstraint",
            AspectRatio = 2.5,
            AspectType = Enum.AspectType.ScaleWithParentSize,
            DominantAxis = Enum.DominantAxis.Height,
            Parent = u17,
        }
    )

    u488 = u48.create(
        "ImageLabel",
        {
            Name = "BuyZone",
            AutoLocalize = false,
            BackgroundTransparency = 0,
            Image = "rbxassetid://76451012510004",
            ZIndex = 18,
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundColor3 = Color3.fromRGB(124, 204, 129),
            ImageColor3 = Color3.fromRGB(50, 50, 50),
            Position = UDim2.fromScale(1.4, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromScale(0.75, 0.75),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Visible = LocalPlayer:GetAttribute("InBuyZone") == true,
            Corner = UDim.new(0.1, 0),
            Parent = u17,
        },
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local create_5 = u48.create
    local v1 = {
        Name = "PlantZone",
        AutoLocalize = false,
        BackgroundTransparency = 0,
        Image = "rbxassetid://137019640976200",
        ZIndex = 18,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = Color3.fromRGB(220, 80, 50),
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.fromScale(1.8, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.75, 0.75),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
    }
    local v2 = false

    if LocalPlayer:GetAttribute("InPlantZone") == true then
        v2 = LocalPlayer:GetAttribute("Team") == "T"
    end

    v1.Visible = v2
    v1.Corner = UDim.new(0.1, 0)
    v1.Parent = u17
    local u135 = create_5(
        "ImageLabel",
        v1,
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local v3 = u48.create(
        "Frame",
        {
            Name = "Frame",
            Size = UDim2.fromScale(1, 1),
            List = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            },
            Parent = u17,
        }
    )
    local u148 = {}

    local function Jj(a1, a2) -- Line: 4; upvalues: u124 (upval), u279 (upval)
        local TextLabel
        local Frame = Instance.new("Frame")
        Frame.Name = tostring(a2)
        Frame.AnchorPoint = Vector2.new(1, 0)
        Frame.AutoLocalize = false
        Frame.BackgroundTransparency = 1
        Frame.ClipsDescendants = true
        Frame.Position = UDim2.fromScale(1, 0)
        Frame.Size = UDim2.fromScale(0.167, 1)
        Frame.ZIndex = 9
        local UIPageLayout = Instance.new("UIPageLayout")
        UIPageLayout.Name = "UIPageLayout"
        UIPageLayout.Circular = true
        UIPageLayout.FillDirection = Enum.FillDirection.Vertical
        UIPageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        UIPageLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIPageLayout.TouchInputEnabled = false
        UIPageLayout.ScrollWheelInputEnabled = false
        UIPageLayout.GamepadInputEnabled = false
        UIPageLayout.Parent = Frame
        local v1 = {}

        for i, j in {"1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "$", " "} do
            TextLabel = Instance.new("TextLabel")
            TextLabel.Name = j
            TextLabel.AnchorPoint = Vector2.new(1, 0)
            TextLabel.AutoLocalize = false
            TextLabel.BackgroundTransparency = 1
            TextLabel.FontFace = u124
            TextLabel.Position = UDim2.fromScale(1, 0)
            TextLabel.Size = UDim2.fromScale(6, 1)
            TextLabel.Text = j
            TextLabel.TextColor3 = u279
            TextLabel.TextScaled = true
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right
            TextLabel.ZIndex = 9
            TextLabel.Parent = Frame
            v1[j] = TextLabel
        end

        Frame.Parent = a1

        return {Frame = Frame, Layout = UIPageLayout, Labels = v1}
    end

    for i = 1, 6 do
        u148[i] = (Jj(v3, i))
    end

    function u501(a1) -- Line: 4; upvalues: u148 (val), u291 (upval)
        local v1, v2
        local v3 = "$" .. tostring(a1)
        local v4 = #v3

        if v4 < 6 then
            v3 = (string.rep(" ", 6 - v4)) .. v3
        end

        for i = 1, 6 do
            v4 = u148[i]

            if v4 then
                v1 = string.sub(v3, i, i)

                if v1 == "" then
                    v1 = " "
                end

                v2 = v4.Labels[v1]

                if v2 then
                    v4.Layout:JumpTo(v2)
                end

                v2 = u291[v1] or 0.166667
                v4.Frame.Size = UDim2.new(v2, 0, 1, 0)
            end
        end
    end

    local Frame_7 = Instance.new("Frame")
    Frame_7.Name = "Health"
    Frame_7.AnchorPoint = Vector2.new(0, 0.5)
    Frame_7.BackgroundTransparency = 1
    Frame_7.Position = UDim2.fromScale(0.125, 0.5)
    Frame_7.Size = UDim2.fromScale(0.065, 0.9)
    Frame_7.Parent = u336
    local u190 = Instance.new("ImageLabel")
    u190.Name = "HPBlur"
    u190.AnchorPoint = Vector2.new(0, 0.5)
    u190.BackgroundTransparency = 1
    u190.Image = "rbxassetid://6430908053"
    u190.ImageColor3 = Color3.fromRGB(255, 75, 75)
    u190.ImageTransparency = 1
    u190.Position = UDim2.fromScale(-0.2, 0.5)
    u190.Size = UDim2.fromScale(1.4, 1.4)
    u190.ScaleType = Enum.ScaleType.Fit
    u190.ZIndex = 1
    u190.Parent = Frame_7
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "DropHP"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u124
    TextLabel.Position = UDim2.fromScale(0.5, 0.45)
    TextLabel.Size = UDim2.fromScale(1, 0.8)
    TextLabel.Text = "100"
    TextLabel.TextColor3 = u284
    TextLabel.TextScaled = true
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 8
    TextLabel.Parent = Frame_7
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name

--- SOURCE BYTES 59214-60822 ---
       end

        if u499 then
            u499(0, false, false)
        end
    end

    function u69.OnDeathCamEnded() -- Line: 4; upvalues: u493 (upval)
        if u493 then
            u493()
        end
    end

    function u69.OnMoneyChanged(a1) -- Line: 4; upvalues: u501 (upval)
        if u501 then
            u501(a1)
        end
    end

    function u69.OnBuyZoneChanged(a1) -- Line: 4; upvalues: u488 (upval)
        u488.Visible = a1
    end

    local v5 = workspace:WaitForChild("Characters")

    local function XQ() -- Line: 4; upvalues: LocalPlayer (upval), u37 (upval)
        if LocalPlayer:GetAttribute("IsMainMenuOpen") == true then
            return true
        end

        local PenabloxMainMenu = u37:FindFirstChild("PenabloxMainMenu")

        if PenabloxMainMenu and PenabloxMainMenu.Enabled then
            local CursorModal
            local MainCanvas = PenabloxMainMenu:FindFirstChild("MainCanvas")
                or PenabloxMainMenu:FindFirstChild("Canvas")

            if MainCanvas and MainCanvas.Visible then
                if MainCanvas:IsA("CanvasGroup") and not (MainCanvas.GroupTransparency < 0.95) then
                    CursorModal = PenabloxMainMenu:FindFirstChild("CursorModal")

                    if CursorModal and CursorModal.Visible then
                        return true
                    end

                    return false
                end

                return true
            end

            CursorModal = PenabloxMainMenu:FindFirstChild("CursorModal")

            if CursorModal and CursorModal.Visible then
                re

--- SOURCE BYTES 182928-184531 ---
       FontFace = u142,
                Text = a1,
                TextColor3 = Color3.fromRGB(170, 175, 185),
                TextXAlignment = a4 or Enum.TextXAlignment.Center,
                Parent = u238,
            }
        )
    end

    JH("PLAYER", 0.01, 0.27, Enum.TextXAlignment.Left)
    JH("MONEY", 0.29, 0.09)
    JH("KILLS", 0.39, 0.07)
    JH("TOTAL", 0.47, 0.09)
    JH("ASSISTS", 0.57, 0.07)
    JH("DEATHS", 0.65, 0.07)
    JH("HS%", 0.73, 0.07)
    JH("DMG", 0.81, 0.09)
    JH("PING", 0.91, 0.08)

    local Frame = Instance.new("Frame")
    Frame.Name = "CT_Container"
    Frame.Position = UDim2.new(0, 0, 0, 22)
    Frame.Size = UDim2.new(1, 0, 0.435, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 143
    Frame.Parent = v2
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Banner"
    Frame_2.Size = UDim2.new(1, 0, 0, 20)
    Frame_2.BackgroundColor3 = Color3.fromRGB(24, 38, 54)
    Frame_2.BorderSizePixel = 0
    Frame_2.ZIndex = 144
    Frame_2.Parent = Frame
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 4)
    UICorner.Parent = Frame_2
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "bv"
    TextLabel.Position = UDim2.new(0, 8, 0, 0)
    TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u124
    TextLabel.Text = "COUNTER-TERRORISTS"
    TextLabel.TextColor3 = u267
    TextLabel.TextSize = 11
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.ZIndex = 145
    TextLabel.Parent = Frame_2
    local Scrolli

--- SOURCE BYTES 192144-196833 ---
              }
            )
        end

        local v6 = {
            Row = u63,
            Pin = v2,
            NameLabel = v3,
            CashLabel = Xa(0.29, 0.09, Color3.fromRGB(130, 215, 130)),
            KillsLabel = Xa(0.39, 0.07),
            TotalKillsLabel = Xa(0.47, 0.09, Color3.fromRGB(255, 210, 110)),
            AssistsLabel = Xa(0.57, 0.07),
            DeathsLabel = Xa(0.65, 0.07),
            HsLabel = Xa(0.73, 0.07),
            DmgLabel = Xa(0.81, 0.09),
            PingLabel = Xa(0.91, 0.08),
            BadgeFX = v4,
            IsLocal = u11,
        }
        u593[a1.UserId] = v6

        return v6
    end

    local function XU(a1, a2, a3)
        -- Line: 4
        -- upvalues: u21 (upval), LocalPlayer (upval), fv (upval), u279 (upval), u104 (upval)
        a1.Row.LayoutOrder = a3
        local Leaderboards = u21:FindFirstChild("Leaderboards")
        local v1 = if not Leaderboards then
            nil
        else
            Leaderboards:FindFirstChild((tostring(a2.UserId)))
        local v2 = v1 and v1:GetAttribute("Cash") or a2:GetAttribute("Cash") or 16000
        local v3 = v1 and v1:GetAttribute("Kills") or a2:GetAttribute("Kills") or 0
        local v4 = v1 and v1:GetAttribute("TotalKills") or a2:GetAttribute("TotalKills") or 0
        local v5 = v1 and v1:GetAttribute("Assists") or a2:GetAttribute("Assists") or 0
        local v6 = v1 and v1:GetAttribute("Deaths") or a2:GetAttribute("Deaths") or 0
        local v7 = v1 and v1:GetAttribute("HeadshotPct") or a2:GetAttribute("HeadshotPct") or 0
        local v8 = v1 and v1:GetAttribute("Damage") or a2:GetAttribute("Damage") or 0
        local v9 = a2:GetAttribute("Ping") or 0
        local v10 = LocalPlayer:GetAttribute("Team")
        local Attribute = v1 and v1:GetAttribute("Team") or a2:GetAttribute("Team")
        local v11 = true

        if v10 ~= "Spectator" then
            v11 = v10 == Attribute
        end

        local v12 = fv.GetPlayerMedal(a2)
        fv.ApplyToVisual(a1.Pin, v12)
        a1.BadgeFX:SetMedal(v12)

        local v13 = fv.Get(v12)

        if not v13 then
            a1.NameLabel.TextColor3 = if not a1.IsLocal then
                Color3.fromRGB(220, 225, 235)
            else
                u279
        else
            local v14 = u279
            a1.NameLabel.TextColor3 = v13.RarityColor:Lerp(v14, 0.45)
        end

        if not a1.Pin.Visible then
            a1.NameLabel.Position = UDim2.new(0, 32, 0.5, 0)
            a1.NameLabel.Size = UDim2.new(0.27, -32, 0.8, 0)
        else
            a1.NameLabel.Position = UDim2.new(0, 50, 0.5, 0)
            a1.NameLabel.Size = UDim2.new(0.27, -50, 0.8, 0)
        end

        local NameLabel_3 = a1.NameLabel
        local DisplayName_2 = if not u104 then
            a2.DisplayName or a2.Name
        else
            u104.FormatName(a2, a2.DisplayName or a2.Name)
        NameLabel_3.Text = DisplayName_2
        a1.CashLabel.Text = if not v11 then "--" else string.format("$%d", v2)
        a1.KillsLabel.Text = tostring(v3)
        a1.TotalKillsLabel.Text = tostring(v4)
        a1.AssistsLabel.Text = tostring(v5)
        a1.DeathsLabel.Text = tostring(v6)
        a1.HsLabel.Text = string.format("%d%%", v7)
        a1.DmgLabel.Text = tostring(v8)
        a1.PingLabel.Text = string.format("%d", v9)

        if v9 < 60 then
            a1.PingLabel.TextColor3 = Color3.fromRGB(130, 215, 130)
            return
        end

        if v9 < 120 then
            a1.PingLabel.TextColor3 = Color3.fromRGB(255, 210, 110)
            return
        end

        a1.PingLabel.TextColor3 = Color3.fromRGB(240, 120, 120)
    end

    u15.PlayerRemoving:Connect(function(a1) -- Line: 4; upvalues: u593 (val)
        local v1 = u593[a1.UserId]

        if v1 then
            v1.Row:Destroy()

            u593[a1.UserId] = nil
        end
    end)

    local u607 = u21:FindFirstChild("Leaderboards")
    local GameStats = u21:FindFirstChild("GameStats")

    local function Xg()
        -- Line: 4
        -- upvalues: u607 (ref), u21 (upval), GameStats (ref), u192 (val), u205 (val), u15 (upval), Xv (val)
        -- upvalues: ScrollingFrame (val), XU (val), ScrollingFrame_2 (val), u593 (val), u193 (val), u206 (val)
        -- upvalues: u104 (upval), u485 (val)
        local DisplayName, DisplayName_2, FormatName, v1, v2, v3

        if not u607 then
            u607 = u21:FindFirstChild("Leaderboards")
        end

        if not GameStats then
            GameStats = u21:FindFirstChild("GameStats")
        end

        if GameStats then
            u192.Text = tostring(GameStats:GetAttribute("CTWins") or 0)
            u205.Text = tostring(GameStats:GetAttrib

--- SOURCE BYTES 198817-200420 ---
etAttribute("Team")

            if v6 == "Spectator" or not v6 or v6 == "None" or v6 == "" then
                if not u104 then
                    DisplayName_2 = i5.DisplayName or i5.Name
                else
                    FormatName = u104.FormatName
                    DisplayName = i5.DisplayName or i5.Name
                    DisplayName_2 = FormatName(i5, DisplayName)
                end

                table.insert(v8, (string.format("%s (%dms)", DisplayName_2, i5:GetAttribute("Ping") or 0)))
            end
        end

        if #v8 > 0 then
            u485.Text = table.concat(v8, ", ")
            u485.TextColor3 = Color3.fromRGB(215, 220, 230)

            return
        end

        u485.Text = "None"
        u485.TextColor3 = Color3.fromRGB(130, 135, 145)
    end

    task.spawn(function() -- Line: 4; upvalues: u607 (ref), u21 (upval), u28 (val), Xg (val), u15 (upval)
        if not u607 then
            u607 = u21:WaitForChild("Leaderboards", 10)
        end

        if u607 then
            local function XK_2(a1) -- Line: 4; upvalues: u28 (upval), Xg (upval)
                a1.AttributeChanged:Connect(function() -- Line: 4; upvalues: u28 (upval), Xg (upval)
                    if u28.Visible then
                        Xg()
                    end
                end)
            end

            u607.ChildAdded:Connect(function(a1) -- Line: 4; upvalues: u28 (upval), Xg (upval)
                a1.AttributeChanged:Connect(function() -- Line: 4; upvalues: u28 (upval), Xg (upval)
                    if u28.Visible then
                        Xg()
    

--- SOURCE BYTES 261104-264189 ---
r3 = u33}
            )
        end

        if u170.Text ~= tostring(v2) then
            u170.Text = tostring(v2)
            u170.TextColor3 = u45

            u48.tween(
                u170,
                u82,
                {TextColor3 = u39}
            )
        end
    end

    local function XO() -- Line: 4; upvalues: u27 (val), u565 (ref)
        if not u27 then
            return
        end

        u565 = u27:GetAttribute("State") or "Warmup"
    end

    local u576 = 0

    v5.RenderStepped:Connect(function()
        -- Line: 4
        -- upvalues: u27 (val), u576 (ref), u566 (ref), u247 (val), u51 (val), u45 (val)
        local v1

        if not u27 then
            return
        end

        local v2 = os.clock()

        if not (u27:GetAttribute("BombPlanted") == true) and v2 - u576 < 0.08 then
            return
        end

        u576 = v2
        local v3 = u27:GetAttribute("State") or "Warmup"
        v2 = u27:GetAttribute("WaitingForPlayers") == true
        local v4 = false

        if v3 == "Warmup" then
            v4 = true

            if u27:GetAttribute("InfWarmup") ~= true then
                v4 = workspace:GetAttribute("InfWarmup") == true
            end
        end

        local ServerTimeNow = workspace:GetServerTimeNow()
        local v5 = u27:GetAttribute("PhaseEndTime") or 0
        local v6 = u27:GetAttribute("BombPlanted") == true
        local v7 = u27:GetAttribute("BombDetonationTime") or 0
        v7 = math.floor((if not v6 then if v6 then math.max(0, (math.ceil((u27:GetAttribute("BombTimer")) or 40))) else if not (v5 > 0) then math.max(0, (math.ceil((u27:GetAttribute("Time")) or 0))) else math.max(0, (math.ceil(v5 - ServerTimeNow))) else if v7 > 0 then math.max(0, (math.ceil(v7 - ServerTimeNow))) else if v6 then math.max(0, (math.ceil((u27:GetAttribute("BombTimer")) or 40))) else if not (v5 > 0) then math.max(0, (math.ceil((u27:GetAttribute("Time")) or 0))) else math.max(0, (math.ceil(v5 - ServerTimeNow)))) / 60)
        v5 = v1 % 60
        local v8 = if v2 then
            "--:--"
        else
            if not v4 then
                if not v6 then
                    string.format("%02d:%02d", v7, v5)
                else
                    string.format("%ds", v1)
            else
                "--:--"

        if v8 ~= u566 then
            u566 = v8
            u247.Text = v8
        end

        if v6 then
            v7 = (math.sin((os.clock()) * 8) + 1) * 0.5
            u247.TextColor3 = Color3.fromRGB(255, math.floor(v7 * 60 + 40), (math.floor(v7 * 60 + 40)))
            u247.TextTransparency = 0

            return
        end

        if v1 <= 10 and v3 == "RoundTime" and not v2 then
            u247.TextColor3 = u51
            return
        end

        u247.TextColor3 = u45
        u247.TextTransparency = 0
    end)

    if u27 then
        (u27:GetAttributeChangedSignal("CTWins")):Connect(XD)
        ;(u27:GetAttributeChangedSignal("TWins")):Connect(XD)
        ;(u27:GetAttributeChangedSignal("State")):Connect(XO)
        ;(u27:GetAttributeChangedSignal("I

--- SOURCE BYTES 280187-281796 ---
 v1 ~= "Warmup" then
            Xx()
            return
        end

        if not v2 and (Attribute or "") ~= "Waiting for players..." then
            if v3 then
                XP("Warmup (Infinite)")
                return
            end

            local v4 = u18:GetAttribute("PhaseEndTime") or 0
            local v5 = if not (v4 > 0) then
                math.max(0, (math.ceil((u18:GetAttribute("Time")) or 0)))
            else
                math.max(0, (math.ceil(v4 - (workspace:GetServerTimeNow()))))

            XP(string.format("Warmup (%d:%02d)", math.floor(v5 / 60), v5 % 60))

            return
        end

        XP("Waiting for players...")
    end

    if u18 then
        (u18:GetAttributeChangedSignal("State")):Connect(XK)
        ;(u18:GetAttributeChangedSignal("WaitingForPlayers")):Connect(XK)
        ;(u18:GetAttributeChangedSignal("StatusText")):Connect(XK)
        ;(u18:GetAttributeChangedSignal("Time")):Connect(XK)
        ;(u18:GetAttributeChangedSignal("PhaseEndTime")):Connect(XK)
        ;(u18:GetAttributeChangedSignal("InfWarmup")):Connect(XK)
        ;(workspace:GetAttributeChangedSignal("InfWarmup")):Connect(XK)

        ;(u18:GetAttributeChangedSignal("BombPlanted")):Connect(function()
            -- Line: 4
            -- upvalues: u18 (val), XF (val), u400 (ref), u188 (val), u236 (val), u214 (val)
            if u18:GetAttribute("BombPlanted") == true then
                XF()
                return
            end

            if u400 then
                task.cancel(u400)

                u400 = nil
            end

            u188.Visible = 

--- SOURCE BYTES 296185-297793 ---
    if u16:GetAttribute("State") == "RoundEnded" then
            Xe()
        end
    end
end)()

;(function() -- Line: 4; upvalues: ga (val), u48 (val), u319 (val), fv (val), u104 (val)
    local u1 = ga[22]
    local v1 = game:GetService("ReplicatedStorage")
    local v2 = ga[17]
    local u11 = ga[7]
    local v3 = ga[20]
    local LocalPlayer = u1.LocalPlayer
    local u19 = LocalPlayer:WaitForChild("PlayerGui")

    v1:WaitForChild("GameStats", 15)

    local u32 = workspace:WaitForChild("Characters", 10)
    local CurrentCamera = workspace.CurrentCamera
    local SharedEngine = v1:WaitForChild("SharedEngine")
    local u45 = require(SharedEngine:WaitForChild("df"))
    local u52 = require(SharedEngine:WaitForChild("da"))
    local u58 = Color3.fromRGB(184, 214, 239)
    local u64 = Color3.fromRGB(234, 210, 139)
    local u70 = Color3.new(1, 1, 1)
    local v4 = Color3.new(0, 0, 0)

    Color3.fromRGB(80, 220, 100)

    local u88 = Color3.fromRGB(235, 60, 60)
    local v5 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    local TouchEnabled = u11.TouchEnabled

    if TouchEnabled then
        TouchEnabled = not u11.KeyboardEnabled

        if not TouchEnabled then
            TouchEnabled = not u11.MouseEnabled
        end
    end

    local u101 = RaycastParams.new()
    u101.FilterType = Enum.RaycastFilterType.Exclude
    u101.RespectCanCollide = true
    u101.IgnoreWater = true
    local u108 = table.create(4)
    local u127 = u48.create(
        "Frame",
        {
            Name = "SpectateBar",
            AutoLocalize = false,
     

--- SOURCE BYTES 306219-308533 ---
Button_3.BorderSizePixel = 0
    TextButton_3.Position = UDim2.new(0.5, 0, 1, -95)
    TextButton_3.Size = UDim2.fromOffset(130, 32)
    TextButton_3.FontFace = v5
    TextButton_3.Text = "Switch Mode"
    TextButton_3.TextColor3 = u70
    TextButton_3.TextScaled = true
    TextButton_3.ZIndex = 85
    v5 = Instance.new("UICorner")
    v5.CornerRadius = UDim.new(0, 3)
    v5.Parent = TextButton_3
    TextButton_3.Parent = u444
    local u554 = Instance.new("Frame")
    u554.Name = "SpectatorJoystickBase"
    u554.Size = UDim2.new(0, 126, 0, 126)
    u554.AnchorPoint = Vector2.new(0, 1)
    u554.Position = UDim2.new(0, 36, 1, -36)
    u554.BackgroundColor3 = Color3.fromRGB(18, 12, 13)
    u554.BackgroundTransparency = 0.35
    u554.BorderSizePixel = 0
    u554.Active = true
    u554.ZIndex = 86
    u554.Visible = false
    u554.Parent = u444
    v4 = Instance.new("UICorner")
    v4.CornerRadius = UDim.new(1, 0)
    v4.Parent = u554
    v4 = Instance.new("UIStroke")
    v4.Color = Color3.fromRGB(48, 20, 24)
    v4.Thickness = 1
    v4.Transparency = 0.2
    v4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v4.Parent = u554
    local u605 = Instance.new("Frame")
    u605.Name = "SpectatorJoystickKnob"
    u605.Size = UDim2.new(0, 48, 0, 48)
    u605.AnchorPoint = Vector2.new(0.5, 0.5)
    u605.Position = UDim2.new(0.5, 0, 0.5, 0)
    u605.BackgroundColor3 = Color3.fromRGB(26, 16, 18)
    u605.BackgroundTransparency = 0.2
    u605.BorderSizePixel = 0
    u605.ZIndex = 87
    u605.Parent = u554
    local UICorner_3 = Instance.new("UICorner")
    UICorner_3.CornerRadius = UDim.new(1, 0)
    UICorner_3.Parent = u605
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(85, 24, 28)
    UIStroke.Thickness = 1.2
    UIStroke.Transparency = 0.1
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = u605
    local u649 = nil
    local u650 = 0
    local u651 = 0

    local function XD(a1) -- Line: 4; upvalues: u554 (val), u605 (val), u650 (ref), u651 (ref)
        local v1 = u554.AbsolutePosition + u554.AbsoluteSize * 0.5
        local v2 = a1.X - v1.X
        local v3 = a1.Y - v1.Y
        v1 = math.sqrt(v2 * v2 + v3 * v3)
        local v4 = math.min(v1, 46)
        local v5 = math.atan2(v3, v2)
        local v6 = math.cos(v5) * 

--- SOURCE BYTES 316093-320746 ---
stChild("fn")

        if v1 then
            success_2, err_2 = pcall(require, v1)

            if success_2 and err_2 and err_2.IsCursorUnlocked and err_2.IsCursorUnlocked() then
                return true
            end
        end

        return false
    end

    local function yU()
        -- Line: 4
        -- upvalues: u821 (ref), CurrentCamera (val), u823 (ref), u825 (ref), u824 (ref), u827 (ref)
        u821 = "Freecam"

        if not CurrentCamera
            or not CurrentCamera.CFrame
            or not (0.1 < CurrentCamera.CFrame.Position.Magnitude) then
            u823 = Vector3.new(-176.97900390625, 919.27197265625, -556.0170288085938)
            u824 = 0.816290491157748
            u825 = -0.7374714221376839
        else
            u823 = CurrentCamera.CFrame.Position
            local v1, v2 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
            u825 = math.clamp(v1, -1.45, 1.45)
            u824 = v2
        end

        u827 = true
    end

    local function yP()
        -- Line: 4
        -- upvalues: u821 (ref), CurrentCamera (val), u823 (ref), u825 (ref), u824 (ref), u827 (ref)
        u821 = "Freecam"

        if not CurrentCamera
            or not CurrentCamera.CFrame
            or not (0.1 < CurrentCamera.CFrame.Position.Magnitude) then
            u823 = Vector3.new(-176.97900390625, 919.27197265625, -556.0170288085938)
            u824 = 0.816290491157748
            u825 = -0.7374714221376839
        else
            u823 = CurrentCamera.CFrame.Position
            local v1, v2 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
            u825 = math.clamp(v1, -1.45, 1.45)
            u824 = v2
        end

        u827 = true
    end

    local function yx() -- Line: 4; upvalues: u1 (val), LocalPlayer (val)
        local v1, v2, v3
        local v4 = {}

        for i, j in u1:GetPlayers() do
            if j ~= LocalPlayer then
                v1 = j:GetAttribute("Team")
                v2 = j:GetAttribute("Health") or 100
                v3 = true

                if j:GetAttribute("IsDead") ~= true then
                    v3 = v2 <= 0
                end

                if v1 == "CT" then
                    if not v3 then
                        table.insert(v4, j)
                    end
                elseif v1 == "T" and not v3 then
                    table.insert(v4, j)
                end
            end
        end

        return v4
    end

    TextButton.MouseButton1Click:Connect(function()
        -- Line: 4
        -- upvalues: yx (val), u821 (ref), CurrentCamera (val), u823 (ref), u825 (ref), u824 (ref), u827 (ref)
        -- upvalues: u819 (ref), u820 (ref), u815 (ref), u816 (ref), u817 (ref), u818 (ref)
        local v1 = yx()

        if #v1 ~= 0 then
            u821 = "ThirdPerson"
            u820 = u820 - 1

            if u820 < 1 then
                u820 = #v1
            end

            u819 = v1[u820]
            u815 = nil
            u816 = nil
            u817 = nil
            u818 = nil

            return
        end

        if u821 ~= "Freecam" then
            u821 = "Freecam"

            if not CurrentCamera
                or not CurrentCamera.CFrame
                or not (0.1 < CurrentCamera.CFrame.Position.Magnitude) then
                u823 = Vector3.new(-176.97900390625, 919.27197265625, -556.0170288085938)
                u824 = 0.816290491157748
                u825 = -0.7374714221376839
            else
                u823 = CurrentCamera.CFrame.Position
                local v2, v3 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
                u825 = math.clamp(v2, -1.45, 1.45)
                u824 = v3
            end

            u827 = true
        end

        u819 = nil
    end)

    TextButton_2.MouseButton1Click:Connect(function()
        -- Line: 4
        -- upvalues: yx (val), u821 (ref), CurrentCamera (val), u823 (ref), u825 (ref), u824 (ref), u827 (ref)
        -- upvalues: u819 (ref), u820 (ref), u815 (ref), u816 (ref), u817 (ref), u818 (ref)
        local v1 = yx()

        if #v1 ~= 0 then
            u821 = "ThirdPerson"
            u820 = u820 % #v1 + 1
            u819 = v1[u820]
            u815 = nil
            u816 = nil
            u817 = nil
            u818 = nil

            return
        end

        if u821 ~= "Freecam" then
            u821 = "Freecam"

            if not CurrentCamera
                or not CurrentCamera.CFrame
                or not (0.1 < CurrentCamera.CFrame.Position.Magnitude) then
                u823 = Vector3.new(-176.97900390625, 919.27197265625, -556.0170288085938)
                u824 = 0.816290491157748
                u825 = -0.

--- SOURCE BYTES 351186-353204 ---
= false
                    u249.Visible = false
                    u275.Visible = false
                    u222.BackgroundColor3 = u70

                    if #v5 ~= 0 then
                        u305.Text = "FREECAM MODE"
                        u305.TextColor3 = u70
                        u411.Text = if not TouchEnabled then
                            "[Space] Spectate Players  |  [WASD] Fly  |  [E/Ctrl] Up/Down  |  [M] Menu"
                        else
                            "Joystick to fly, ▲/▼ for altitude, tap 'View: 3P' to spectate"
                    else
                        u305.Text = "FREECAM (Waiting for next round...)"
                        u305.TextColor3 = u70
                        u411.Text = if not TouchEnabled then
                            "[WASD] Fly  [E/Ctrl] Up/Down  [Shift] Boost  [M] Menu"
                        else
                            "Joystick to fly, ▲/▼ for altitude, swipe to look"
                    end

                    v7 = CFrame.fromEulerAnglesYXZ(u825, u824, 0)
                    v8 = Vector3.new(0, 0, 0)

                    if not (u11:GetFocusedTextBox() ~= nil) and not v6 then
                        if u11:IsKeyDown(Enum.KeyCode.W) or u831.g then
                            v8 = v8 + v7.LookVector
                        end

                        if u11:IsKeyDown(Enum.KeyCode.S) or u831.e then
                            v8 = v8 - v7.LookVector
                        end

                        if u11:IsKeyDown(Enum.KeyCode.A) or u831.c then
                            v8 = v8 - v7.RightVector
                        end

                        if u11:IsKeyDown(Enum.KeyCode.D) or u831.d then
                            v8 = v8 + v7.RightVector
                        end

                        if u11:IsKeyDown(Enum.KeyCode.E) or u831.b then
                            v8 = v8 + Vector3.new(0, 1, 0)
                        end

                        if u11:IsKeyDown(Enum.KeyCode.LeftControl)

--- SOURCE BYTES 358170-361569 ---
= "Freecam" then
                            local v1 = fv.GetPlayerMedal(u506)
                            fv.ApplyToVisual(u275, v1)
                            u282:SetMedal(v1)
                        end
                    end)
                end

                u411.Text = if not TouchEnabled then
                    "[< / >] Prev / Next Player  |  [Space] Freecam  |  [M] Menu"
                else
                    "Tap [< / >] to cycle, 'View: Freecam' to fly"
                local Character = u32 and u32:FindFirstChild(u506.Name) or u506.Character

                if Character then
                    local v12, v13, v14
                    v9 = Character:FindFirstChild("Collide")
                    v8 = if not v9 then
                        nil
                    else
                        if not u52.GetVisualRig then nil else u52.GetVisualRig(v9)
                    local Parent = v8 and v8.Parent
                    local PrimaryPart = v8
                        or Character:FindFirstChild("HumanoidRootPart") or v9 or Character.PrimaryPart
                    local v15 = true

                    if u506:GetAttribute("IsDead") ~= true then
                        v15 = (u506:GetAttribute("Health") or 0) <= 0
                    end

                    if PrimaryPart and not v15 then
                        local Position = PrimaryPart.Position
                        v12 = Position + Vector3.new(0, 1.399999976158142, 0)

                        if PrimaryPart == v8 then
                            v12 = Position + Vector3.new(0, 0.8999999761581421, 0)
                        end

                        if not u815 or u506 ~= u817 or 20 < (u815 - v12).Magnitude then
                            u815 = v12
                            u817 = u506
                        elseif PrimaryPart ~= v8 then
                            v9 = 1 - math.exp(-35 * a1)
                            u815 = u815:Lerp(v12, v9)
                        else
                            u815 = v12
                        end

                        v13 = u815
                        v14 = CFrame.fromEulerAnglesYXZ(u829, u828, 0)
                        local v16 = u830
                        v12 = -v14.LookVector * v16
                        u108[1] = Character
                        u108[2] = CurrentCamera

                        if not Parent then
                            u108[3] = nil
                        else
                            u108[3] = Parent
                            u108[4] = nil
                        end

                        u101.FilterDescendantsInstances = u108
                        local v17 = workspace.Raycast(workspace, v13, v12, u101)
                        local v18 = v16

                        if v17 then
                            v18 = math.clamp(v17.Distance - 0.25, 0.5, v16)
                        end

                        if not u816 then
                            u816 = v18
                            u818 = u506
                        elseif u506 == u818 then
                            v17 = if not (v18 < u816) then
                                1 - math.exp(-15 * a1)
                            else
                                1 - math.exp(-30 * a1)
                            u816 = u816 + (v18 - u816) * v17
                        else
                            u816 

--- SOURCE BYTES 398785-400397 ---
u642 (val)
        -- upvalues: Xj (val), u1 (val), XB (val), u566 (val), XO (val)
        local Attribute, v1, v2, v3

        if u640 then
            return
        end

        u640 = true
        Xn(false)

        local v4 = not u11.TouchEnabled
        u182.Visible = v4
        u182.Modal = v4

        LocalPlayer:SetAttribute("IsMatchEndOpen", true)

        u11.MouseBehavior = Enum.MouseBehavior.Default
        u11.MouseIconEnabled = true

        if v4 then
            local u25 = u17.RenderStepped:Connect(function() -- Line: 4; upvalues: u640 (upval), u11 (upval)
                if not u640 then
                    return
                end

                u11.MouseBehavior = Enum.MouseBehavior.Default
                u11.MouseIconEnabled = true
            end)
            table.insert(
                u641,
                function() -- Line: 4; upvalues: u25 (val)
                    u25:Disconnect()
                end
            )
        end

        u168.Visible = true
        u334.GroupTransparency = 1
        u334.Size = UDim2.fromScale(0.75, 0.15)
        local v5 = u24 and u24:GetAttribute("WinningTeam") or "CT"
        local v6 = LocalPlayer:GetAttribute("Team") or ""
        local v7 = u24 and u24:GetAttribute("CTWins") or 0
        local v8 = u24 and u24:GetAttribute("TWins") or 0
        local v9 = u24 and u24:GetAttribute("Round") or 1
        v4 = string.upper(u24 and u24:GetAttribute("Map") or "Mirage")
        u278.Text = "MAP: "
            .. (if v4 == "DUSTII" then
                "DUST II"
            else
                if v4 == "DUST2" then "DUST 

--- SOURCE BYTES 421753-423365 ---
      u9:Create(
            u101,
            TweenInfo.new(u685),
            {GroupColor3 = u53}
        ):Play()

        u9:Create(
            u431,
            TweenInfo.new(u685),
            {GroupColor3 = u53}
        ):Play()

        u9:Create(
            UIGradient_2,
            TweenInfo.new(u685),
            {Rotation = 0}
        ):Play()

        u9:Create(
            UIGradient,
            TweenInfo.new(u685),
            {Rotation = -180}
        ):Play()
    end

    v3.RenderStepped:Connect(function()
        -- Line: 4
        -- upvalues: u684 (ref), LocalPlayer (val), u23 (val), u35 (val), CanvasGroup (val), Position (val), u9 (val)
        -- upvalues: UIGradient_2 (val), UIGradient (val), u101 (val), u47 (val), u431 (val), u686 (ref), u685 (ref)
        -- upvalues: u662 (val), u48 (upval), u69 (val)
        local v1

        if not u684 then
            return
        end

        local v2 = LocalPlayer:GetAttribute("IsDefusing") == true

        if v2 then
            v2 = os.clock() - u686
            v1 = math.max(0, u685 - v2)
            u662.Text = string.format("00:%02d:%03d", math.floor(v1), (math.floor(v1 % 1 * 1000)))

            if v1 <= 0 then
                u684 = false
                u48.tween(
                    CanvasGroup,
                    u69,
                    {GroupTransparency = 1}
                )

                task.delay(
                    0.25,
                    function()
                        -- Line: 4
                        -- upvalues: CanvasGroup (upval), UIGradient_2 (upval), UIGradient (upval), u101 (upv

SOURCE: PlayerScripts/Players.ink_lov2.PlayerScripts.dg | matched terms: 11
TERM: Ping
TERM: CFrame
TERM: HumanoidRootPart
TERM: Tick
TERM: Stepped
TERM: FireServer
TERM: Position
TERM: Character
TERM: RootPart
TERM: ServerTime
TERM: RenderStepped

--- SOURCE BYTES 1238-2865 ---
rChild("fh"))
local u69 = require(SharedEngine:WaitForChild("da"))
local u76 = require(SharedEngine:WaitForChild("en"))
local u83 = require(SharedEngine:WaitForChild("df"))
local u90 = require(SharedEngine:WaitForChild("eh"))

require((SharedEngine:WaitForChild("ft")))

local u104 = require(SharedEngine:WaitForChild("fl"))
local fv = require(SharedEngine:WaitForChild("fv"))
local SV_BACKPACK_SYNC = u83.Opcodes.SV_BACKPACK_SYNC

u83.GetUnreliableEvent()

local u117 = u83.GetReliableEvent()
local FireServer = u117.FireServer
local u124 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local u130 = Font.new("rbxassetid://12187375422", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
local u136 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u142 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u143 = {
    Knife = "rbxassetid://70960871195271",
    Karambit = "rbxassetid://120751722413293",
    Butterfly = "rbxassetid://111124636691005",
    Balisong = "rbxassetid://111124636691005",
    Deagle = "rbxassetid://130484320728025",
    ["Desert Eagle"] = "rbxassetid://130484320728025",
    Scout = "rbxassetid://96142540919110",
    ["SSG 08"] = "rbxassetid://96142540919110",
    AK47 = "rbxassetid://128350364872474",
    AWP = "rbxassetid://113148917969890",
    G3SG1 = "rbxassetid://100763505178142",
    Tec9 = "rbxassetid://131664116590709",
    ["Tec-9"] = "rbxassetid://131664116590709",
    ["TEC-9"] = "rbxassetid://131664116590709",
    R8 = "rbxassetid://130484320728025"

--- SOURCE BYTES 7073-18079 ---
Enum.EasingDirection.Out)
local u315 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u319 = u48.create(
    "ScreenGui",
    {
        Name = "KontraHUD",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 105,
        Parent = u37,
    }
)
local u336 = u48.create(
    "Frame",
    {
        Name = "Down",
        Visible = false,
        Active = false,
        Selectable = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.965),
        Size = UDim2.fromScale(0.65, 0.06),
        Parent = u319,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "DownRatio", AspectRatio = 15, Parent = u336}
)

local v1 = u48.create(
    "Frame",
    {
        Name = "Circle",
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.4),
        Size = UDim2.fromScale(0.9, 0.9),
        Corner = UDim.new(1, 0),
        Parent = u336,
    }
)
local u367 = u48.create(
    "UIStroke",
    {
        Name = "CircleStroke",
        Thickness = 0.04,
        Color = u267,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        Parent = v1,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "CircleRatio", DominantAxis = Enum.DominantAxis.Height, Parent = v1}
)

u48.create(
    "ImageLabel",
    {
        Name = "CircleBlur",
        Image = "rbxassetid://108060254555731",
        ImageTransparency = 0.74,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)

local u416 = u48.create(
    "ImageButton",
    {
        Name = "TeamIcon",
        Active = false,
        Image = "rbxassetid://80131603188765",
        ZIndex = 12,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.8, 0.8),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)
local v2 = u48.create(
    "Frame",
    {
        Name = "LeftLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(0, -4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)

u48.create(
    "UIGradient",
    {
        Name = "LeftGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))}),
        Parent = v2,
    }
)

v2 = u48.create(
    "Frame",
    {
        Name = "RightLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(1, 4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)
u48.create(
    "UIGradient",
    {
        Name = "RightGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 1))}),
        Parent = v2,
    }
)

local u487 = nil
local u488 = nil
local u489 = false
local u490 = nil
local u491 = nil
local u492 = nil
local u493 = nil
local u494 = 0
local u495 = 0
local u496 = 0
local u497 = 0
local u498 = nil
local u499 = nil
local u500 = nil
local u501 = nil
local u502 = nil
local u503 = false
local u504 = nil
local u505 = nil
local u506 = nil
local u507 = nil
local u508 = nil
local u509 = nil

;(function()
    -- Line: 4
    -- upvalues: u48 (val), u319 (val), u488 (ref), LocalPlayer (val), u124 (val), u279 (val), u291 (val), u501 (ref)
    -- upvalues: u336 (val), u284 (val), u23 (val), u26 (val), u69 (val), u55 (val), u83 (val), u22 (val), u315 (val)
    -- upvalues: u309 (val), u498 (ref), u499 (ref), u500 (ref), u143 (val), u196 (val), u90 (val), u62 (val)
    -- upvalues: u491 (ref), u117 (val), SV_BACKPACK_SYNC (val), u493 (ref), u494 (ref), u495 (ref), u496 (ref)
    -- upvalues: u497 (ref), u492 (ref), u37 (val), u487 (ref), u416 (val), u367 (val), u273 (val), u267 (val)
    -- upvalues: u502 (ref), u142 (val)
    local Button_2
    local u17 = u48.create(
        "Frame",
        {
            Name = "Money",
            AutoLocalize = false,
            ZIndex = 9,
            Visible = false,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0.015, 0.98),
            Size = UDim2.fromScale(0.8, 0.04),
            Parent = u319,
        }
    )

    u48.create(
        "UIAspectRatioConstraint",
        {
            Name = "UIAspectRatioConstraint",
            AspectRatio = 2.5,
            AspectType = Enum.AspectType.ScaleWithParentSize,
            DominantAxis = Enum.DominantAxis.Height,
            Parent = u17,
        }
    )

    u488 = u48.create(
        "ImageLabel",
        {
            Name = "BuyZone",
            AutoLocalize = false,
            BackgroundTransparency = 0,
            Image = "rbxassetid://76451012510004",
            ZIndex = 18,
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundColor3 = Color3.fromRGB(124, 204, 129),
            ImageColor3 = Color3.fromRGB(50, 50, 50),
            Position = UDim2.fromScale(1.4, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromScale(0.75, 0.75),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Visible = LocalPlayer:GetAttribute("InBuyZone") == true,
            Corner = UDim.new(0.1, 0),
            Parent = u17,
        },
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local create_5 = u48.create
    local v1 = {
        Name = "PlantZone",
        AutoLocalize = false,
        BackgroundTransparency = 0,
        Image = "rbxassetid://137019640976200",
        ZIndex = 18,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = Color3.fromRGB(220, 80, 50),
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.fromScale(1.8, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.75, 0.75),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
    }
    local v2 = false

    if LocalPlayer:GetAttribute("InPlantZone") == true then
        v2 = LocalPlayer:GetAttribute("Team") == "T"
    end

    v1.Visible = v2
    v1.Corner = UDim.new(0.1, 0)
    v1.Parent = u17
    local u135 = create_5(
        "ImageLabel",
        v1,
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local v3 = u48.create(
        "Frame",
        {
            Name = "Frame",
            Size = UDim2.fromScale(1, 1),
            List = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            },
            Parent = u17,
        }
    )
    local u148 = {}

    local function Jj(a1, a2) -- Line: 4; upvalues: u124 (upval), u279 (upval)
        local TextLabel
        local Frame = Instance.new("Frame")
        Frame.Name = tostring(a2)
        Frame.AnchorPoint = Vector2.new(1, 0)
        Frame.AutoLocalize = false
        Frame.BackgroundTransparency = 1
        Frame.ClipsDescendants = true
        Frame.Position = UDim2.fromScale(1, 0)
        Frame.Size = UDim2.fromScale(0.167, 1)
        Frame.ZIndex = 9
        local UIPageLayout = Instance.new("UIPageLayout")
        UIPageLayout.Name = "UIPageLayout"
        UIPageLayout.Circular = true
        UIPageLayout.FillDirection = Enum.FillDirection.Vertical
        UIPageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        UIPageLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIPageLayout.TouchInputEnabled = false
        UIPageLayout.ScrollWheelInputEnabled = false
        UIPageLayout.GamepadInputEnabled = false
        UIPageLayout.Parent = Frame
        local v1 = {}

        for i, j in {"1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "$", " "} do
            TextLabel = Instance.new("TextLabel")
            TextLabel.Name = j
            TextLabel.AnchorPoint = Vector2.new(1, 0)
            TextLabel.AutoLocalize = false
            TextLabel.BackgroundTransparency = 1
            TextLabel.FontFace = u124
            TextLabel.Position = UDim2.fromScale(1, 0)
            TextLabel.Size = UDim2.fromScale(6, 1)
            TextLabel.Text = j
            TextLabel.TextColor3 = u279
            TextLabel.TextScaled = true
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right
            TextLabel.ZIndex = 9
            TextLabel.Parent = Frame
            v1[j] = TextLabel
        end

        Frame.Parent = a1

        return {Frame = Frame, Layout = UIPageLayout, Labels = v1}
    end

    for i = 1, 6 do
        u148[i] = (Jj(v3, i))
    end

    function u501(a1) -- Line: 4; upvalues: u148 (val), u291 (upval)
        local v1, v2
        local v3 = "$" .. tostring(a1)
        local v4 = #v3

        if v4 < 6 then
            v3 = (string.rep(" ", 6 - v4)) .. v3
        end

        for i = 1, 6 do
            v4 = u148[i]

            if v4 then
                v1 = string.sub(v3, i, i)

                if v1 == "" then
                    v1 = " "
                end

                v2 = v4.Labels[v1]

                if v2 then
                    v4.Layout:JumpTo(v2)
                end

                v2 = u291[v1] or 0.166667
                v4.Frame.Size = UDim2.new(v2, 0, 1, 0)
            end
        end
    end

    local Frame_7 = Instance.new("Frame")
    Frame_7.Name = "Health"
    Frame_7.AnchorPoint = Vector2.new(0, 0.5)
    Frame_7.BackgroundTransparency = 1
    Frame_7.Position = UDim2.fromScale(0.125, 0.5)
    Frame_7.Size = UDim2.fromScale(0.065, 0.9)
    Frame_7.Parent = u336
    local u190 = Instance.new("ImageLabel")
    u190.Name = "HPBlur"
    u190.AnchorPoint = Vector2.new(0, 0.5)
    u190.BackgroundTransparency = 1
    u190.Image = "rbxassetid://6430908053"
    u190.ImageColor3 = Color3.fromRGB(255, 75, 75)
    u190.ImageTransparency = 1
    u190.Position = UDim2.fromScale(-0.2, 0.5)
    u190.Size = UDim2.fromScale(1.4, 1.4)
    u190.ScaleType = Enum.ScaleType.Fit
    u190.ZIndex = 1
    u190.Parent = Frame_7
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "DropHP"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u124
    TextLabel.Position = UDim2.fromScale(0.5, 0.45)
    TextLabel.Size = UDim2.fromScale(1, 0.8)
    TextLabel.Text = "100"
    TextLabel.TextColor3 = u284
    TextLabel.TextScaled = true
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 8
    TextLabel.Parent = Frame_7
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name

--- SOURCE BYTES 59210-60818 ---
       end

        if u499 then
            u499(0, false, false)
        end
    end

    function u69.OnDeathCamEnded() -- Line: 4; upvalues: u493 (upval)
        if u493 then
            u493()
        end
    end

    function u69.OnMoneyChanged(a1) -- Line: 4; upvalues: u501 (upval)
        if u501 then
            u501(a1)
        end
    end

    function u69.OnBuyZoneChanged(a1) -- Line: 4; upvalues: u488 (upval)
        u488.Visible = a1
    end

    local v5 = workspace:WaitForChild("Characters")

    local function XQ() -- Line: 4; upvalues: LocalPlayer (upval), u37 (upval)
        if LocalPlayer:GetAttribute("IsMainMenuOpen") == true then
            return true
        end

        local PenabloxMainMenu = u37:FindFirstChild("PenabloxMainMenu")

        if PenabloxMainMenu and PenabloxMainMenu.Enabled then
            local CursorModal
            local MainCanvas = PenabloxMainMenu:FindFirstChild("MainCanvas")
                or PenabloxMainMenu:FindFirstChild("Canvas")

            if MainCanvas and MainCanvas.Visible then
                if MainCanvas:IsA("CanvasGroup") and not (MainCanvas.GroupTransparency < 0.95) then
                    CursorModal = PenabloxMainMenu:FindFirstChild("CursorModal")

                    if CursorModal and CursorModal.Visible then
                        return true
                    end

                    return false
                end

                return true
            end

            CursorModal = PenabloxMainMenu:FindFirstChild("CursorModal")

            if CursorModal and CursorModal.Visible then
                re

--- SOURCE BYTES 182924-184527 ---
       FontFace = u142,
                Text = a1,
                TextColor3 = Color3.fromRGB(170, 175, 185),
                TextXAlignment = a4 or Enum.TextXAlignment.Center,
                Parent = u238,
            }
        )
    end

    JH("PLAYER", 0.01, 0.27, Enum.TextXAlignment.Left)
    JH("MONEY", 0.29, 0.09)
    JH("KILLS", 0.39, 0.07)
    JH("TOTAL", 0.47, 0.09)
    JH("ASSISTS", 0.57, 0.07)
    JH("DEATHS", 0.65, 0.07)
    JH("HS%", 0.73, 0.07)
    JH("DMG", 0.81, 0.09)
    JH("PING", 0.91, 0.08)

    local Frame = Instance.new("Frame")
    Frame.Name = "CT_Container"
    Frame.Position = UDim2.new(0, 0, 0, 22)
    Frame.Size = UDim2.new(1, 0, 0.435, 0)
    Frame.BackgroundTransparency = 1
    Frame.ZIndex = 143
    Frame.Parent = v2
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Banner"
    Frame_2.Size = UDim2.new(1, 0, 0, 20)
    Frame_2.BackgroundColor3 = Color3.fromRGB(24, 38, 54)
    Frame_2.BorderSizePixel = 0
    Frame_2.ZIndex = 144
    Frame_2.Parent = Frame
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 4)
    UICorner.Parent = Frame_2
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "bv"
    TextLabel.Position = UDim2.new(0, 8, 0, 0)
    TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u124
    TextLabel.Text = "COUNTER-TERRORISTS"
    TextLabel.TextColor3 = u267
    TextLabel.TextSize = 11
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.ZIndex = 145
    TextLabel.Parent = Frame_2
    local Scrolli
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.ClickToMoveController | matched terms: 10
TERM: Ping
TERM: CFrame
TERM: RootPart
TERM: MoveDirection
TERM: Tick
TERM: Position
TERM: Character
TERM: Stepped
TERM: Velocity
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ce.w | matched terms: 9
TERM: Ping
TERM: Interpolate
TERM: Network
TERM: CFrame
TERM: Character
TERM: Position
TERM: Timestamp
TERM: Tick
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: StarterScripts/StarterPlayer.StarterPlayerScripts.RbxCharacterSounds | matched terms: 9
TERM: Ping
TERM: Velocity
TERM: HumanoidRootPart
TERM: AssemblyLinearVelocity
TERM: MoveDirection
TERM: Position
TERM: Character
TERM: Stepped
TERM: RootPart
[OUTPUT LIMIT REACHED]

SOURCE: PlayerScripts/Players.ink_lov2.PlayerScripts.RbxCharacterSounds | matched terms: 9
TERM: Ping
TERM: Velocity
TERM: HumanoidRootPart
TERM: AssemblyLinearVelocity
TERM: MoveDirection
TERM: Position
TERM: Character
TERM: Stepped
TERM: RootPart
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ce.bt | matched terms: 8
TERM: Ping
TERM: Character
TERM: Tick
TERM: Position
TERM: Velocity
TERM: CFrame
TERM: ServerTime
TERM: AssemblyLinearVelocity
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.bq | matched terms: 8
TERM: Ping
TERM: Stepped
TERM: Character
TERM: Position
TERM: RootPart
TERM: CFrame
TERM: HumanoidRootPart
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.av.cv | matched terms: 7
TERM: AssemblyAngularVelocity
TERM: RootPart
TERM: Position
TERM: Velocity
TERM: CFrame
TERM: HumanoidRootPart
TERM: AssemblyLinearVelocity
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.BaseCamera | matched terms: 7
TERM: Character
TERM: Tick
TERM: Position
TERM: RootPart
TERM: CFrame
TERM: HumanoidRootPart
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ds.dt | matched terms: 7
TERM: Stepped
TERM: Character
TERM: Position
TERM: RootPart
TERM: CFrame
TERM: HumanoidRootPart
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule | matched terms: 7
TERM: Ping
TERM: Character
TERM: Position
TERM: Tick
TERM: CFrame
TERM: RootPart
TERM: Replication
[OUTPUT LIMIT REACHED]

SOURCE: StarterScripts/StarterPlayer.StarterPlayerScripts.cz | matched terms: 6
TERM: Stepped
TERM: Position
TERM: Tick
TERM: CFrame
TERM: Character
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.VRCamera | matched terms: 6
TERM: Character
TERM: Position
TERM: Tick
TERM: CFrame
TERM: HumanoidRootPart
TERM: RootPart
[OUTPUT LIMIT REACHED]

SOURCE: PlayerScripts/Players.ink_lov2.PlayerScripts.cz | matched terms: 6
TERM: Stepped
TERM: Position
TERM: Tick
TERM: CFrame
TERM: Character
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ed | matched terms: 6
TERM: Ping
TERM: MoveDirection
TERM: Position
TERM: CFrame
TERM: HumanoidRootPart
TERM: RootPart
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.az | matched terms: 6
TERM: Ping
TERM: Network
TERM: Position
TERM: Heartbeat
TERM: Tick
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.Invisicam | matched terms: 6
TERM: Character
TERM: Position
TERM: RootPart
TERM: CFrame
TERM: HumanoidRootPart
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.VehicleCamera | matched terms: 6
TERM: Stepped
TERM: Position
TERM: Tick
TERM: CFrame
TERM: Character
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ds.d | matched terms: 5
TERM: Stepped
TERM: Position
TERM: CFrame
TERM: Velocity
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.VRVehicleCamera | matched terms: 5
TERM: Stepped
TERM: Position
TERM: CFrame
TERM: Character
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.b | matched terms: 5
TERM: Character
TERM: Position
TERM: CFrame
TERM: HumanoidRootPart
TERM: RootPart
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.av.fe | matched terms: 5
TERM: Stepped
TERM: Position
TERM: CFrame
TERM: Tick
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ap | matched terms: 5
TERM: Ping
TERM: Interpolate
TERM: Network
TERM: Position
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.bi | matched terms: 5
TERM: Ping
TERM: Stepped
TERM: Velocity
TERM: Interpolate
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.DynamicThumbstick | matched terms: 5
TERM: Ping
TERM: Stepped
TERM: Position
TERM: Tick
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.ClassicCamera | matched terms: 5
TERM: Position
TERM: Tick
TERM: CFrame
TERM: HumanoidRootPart
TERM: RootPart
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.VRBaseCamera | matched terms: 4
TERM: CFrame
TERM: Stepped
TERM: Position
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ea.y | matched terms: 4
TERM: Ping
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.Poppercam | matched terms: 4
TERM: Character
TERM: CFrame
TERM: Velocity
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.m | matched terms: 4
TERM: Ping
TERM: Heartbeat
TERM: Network
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.co | matched terms: 4
TERM: UpdatePosition
TERM: Stepped
TERM: Position
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ew | matched terms: 4
TERM: Tick
TERM: Stepped
TERM: Position
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ea | matched terms: 4
TERM: Ping
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ce.cu | matched terms: 4
TERM: UnreliableRemoteEvent
TERM: RemoteEvent
TERM: Character
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ce.cd | matched terms: 4
TERM: Tick
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ff | matched terms: 4
TERM: Velocity
TERM: Stepped
TERM: Position
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.ZoomController.Popper | matched terms: 4
TERM: Character
TERM: Velocity
TERM: RootPart
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.f | matched terms: 4
TERM: Velocity
TERM: Heartbeat
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.PlayerModuleInternal | matched terms: 4
TERM: Ping
TERM: Stepped
TERM: Character
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.LegacyCamera | matched terms: 4
TERM: Tick
TERM: CFrame
TERM: RootPart
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bb.er | matched terms: 4
TERM: Tick
TERM: CFrame
TERM: RemotePrevPositions
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.fn.cb | matched terms: 4
TERM: Position
TERM: Heartbeat
TERM: Stepped
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.cy | matched terms: 4
TERM: Tick
TERM: Heartbeat
TERM: Stepped
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.bp | matched terms: 4
TERM: Tick
TERM: Character
TERM: Interpolate
TERM: Interpolation
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ez.an | matched terms: 4
TERM: Character
TERM: Velocity
TERM: ServerTime
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.da | matched terms: 3
TERM: Tick
TERM: RemoteRenderAlpha
TERM: RemoteRenderTick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.s.aj | matched terms: 3
TERM: Ping
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.cs | matched terms: 3
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.em.cm | matched terms: 3
TERM: Ping
TERM: Network
TERM: FireServer
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.ck | matched terms: 3
TERM: Stepped
TERM: Position
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ez | matched terms: 3
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.e | matched terms: 3
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.dd.u | matched terms: 3
TERM: Ping
TERM: Tick
TERM: FireServer
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.s.dq | matched terms: 3
TERM: Ping
TERM: Velocity
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.cx | matched terms: 3
TERM: CFrame
TERM: HumanoidRootPart
TERM: RootPart
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.ci | matched terms: 3
TERM: RemoteEvent
TERM: Position
TERM: FireServer
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.q | matched terms: 3
TERM: CFrame
TERM: Velocity
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule | matched terms: 3
TERM: Ping
TERM: CFrame
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.ClassicThumbstick | matched terms: 3
TERM: Ping
TERM: Tick
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.df | matched terms: 3
TERM: Ping
TERM: Network
TERM: FireServer
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ad | matched terms: 3
TERM: CFrame
TERM: RootPart
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.cp | matched terms: 3
TERM: UpdatePosition
TERM: Tick
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: PlayerScripts/Players.ink_lov2.PlayerScripts.bx | matched terms: 3
TERM: Stepped
TERM: CFrame
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.fj | matched terms: 3
TERM: Ping
TERM: Tick
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ServerAuthority | matched terms: 3
TERM: Character
TERM: RootPart
TERM: HumanoidRootPart
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bl.n | matched terms: 3
TERM: Character
TERM: RootPart
TERM: HumanoidRootPart
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bl.bh | matched terms: 3
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.InputSampler | matched terms: 3
TERM: Ping
TERM: CFrame
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.db | matched terms: 3
TERM: Ping
TERM: Network
TERM: FireServer
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.dv | matched terms: 3
TERM: Ping
TERM: Network
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.ClickToMoveDisplay | matched terms: 3
TERM: CFrame
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: StarterScripts/StarterPlayer.StarterPlayerScripts.bx | matched terms: 3
TERM: Stepped
TERM: CFrame
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.fi | matched terms: 3
TERM: Stepped
TERM: Position
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ed.eq | matched terms: 3
TERM: Ping
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.OrbitalCamera | matched terms: 3
TERM: CFrame
TERM: Tick
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.TouchJump | matched terms: 3
TERM: Ping
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bb.bu | matched terms: 2
TERM: Tick
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.fs | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bb.c | matched terms: 2
TERM: Tick
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.be | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ae | matched terms: 2
TERM: CFrame
TERM: FireServer
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ds.aw | matched terms: 2
TERM: Stepped
TERM: RenderStepped
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.VehicleController | matched terms: 2
TERM: RootPart
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.VehicleCamera.VehicleCameraCore | matched terms: 2
TERM: Ping
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.ActionController | matched terms: 2
TERM: Ping
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ez.fm | matched terms: 2
TERM: ServerTime
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.CameraInput | matched terms: 2
TERM: Tick
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.bc | matched terms: 2
TERM: Network
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.CameraToggleStateController | matched terms: 2
TERM: Tick
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.s.fx | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.s.fa | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.fv | matched terms: 2
TERM: Position
TERM: Heartbeat
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.ec | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.by | matched terms: 2
TERM: Position
TERM: FireServer
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bj | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ep.ek | matched terms: 2
TERM: Ping
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ay | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ab | matched terms: 2
TERM: Tick
TERM: Heartbeat
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ea.au | matched terms: 2
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ea.ba | matched terms: 2
TERM: Character
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.dw | matched terms: 2
TERM: Tick
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bo | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.ca | matched terms: 2
TERM: UpdatePosition
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dn | matched terms: 2
TERM: Ping
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ft | matched terms: 2
TERM: CFrame
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.o | matched terms: 2
TERM: UpdatePosition
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.fk | matched terms: 2
TERM: UpdatePosition
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.g | matched terms: 2
TERM: Position
TERM: Heartbeat
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ce | matched terms: 2
TERM: Tick
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ep.c | matched terms: 2
TERM: Ping
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.ce.ag | matched terms: 2
TERM: Tick
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.af | matched terms: 2
TERM: UnreliableRemoteEvent
TERM: RemoteEvent
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et | matched terms: 2
TERM: Network
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.cq | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.ZoomController | matched terms: 1
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.ak | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.x | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.TransparencyController | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.fc | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.EngineInterface | matched terms: 1
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.am | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.fp | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.av.fy | matched terms: 1
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.eb | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.i | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.VehicleCamera.VehicleCameraConfig | matched terms: 1
TERM: Ping

--- SOURCE BYTES 61-717 ---
e.CameraModule.VehicleCamera.VehicleCameraConfig
-- Decompile time: 0.14 ms

return {
    pitchStiffness = 0.5,
    yawStiffness = 2.5,
    autocorrectDelay = 1,
    autocorrectMinCarSpeed = 16,
    autocorrectMaxCarSpeed = 32,
    autocorrectResponse = 0.5,
    cutoffMinAngularVelYaw = 60,
    cutoffMaxAngularVelYaw = 180,
    cutoffMinAngularVelPitch = 15,
    cutoffMaxAngularVelPitch = 60,
    pitchBaseAngle = 18,
    pitchDeadzoneAngle = 12,
    firstPersonResponseMul = 10,
    yawReponseDampingRising = 1,
    yawResponseDampingFalling = 3,
    pitchReponseDampingRising = 1,
    pitchResponseDampingFalling = 3,
    verticalCenterOffset = 0.33,
}

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bb.fr | matched terms: 1
TERM: Ping
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.CameraUtils | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.ao | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CameraModule.BaseOcclusion | matched terms: 1
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dm | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.dy | matched terms: 1
TERM: Ping
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.fz | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.j | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.ej | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.ei | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bb | matched terms: 1
TERM: Ping
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.bv | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.dj.dl | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ed.eg | matched terms: 1
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ed.ai | matched terms: 1
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.ControlModule.AvatarAbilitiesInterface | matched terms: 1
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.s.dr | matched terms: 1
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.s.ah | matched terms: 1
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.eh | matched terms: 1
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.dp.bm | matched terms: 1
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.dp.cl | matched terms: 1
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.dd.dh | matched terms: 1
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.s.al | matched terms: 1
TERM: Velocity
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.cr | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.fn.ch | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bf | matched terms: 1
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.p.fn | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ev.ef | matched terms: 1
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ez.au | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.fh | matched terms: 1
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.em.bn | matched terms: 1
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ep | matched terms: 1
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: StarterScripts/StarterPlayer.StarterPlayerScripts.RbxCharacterSounds.AtomicBinding | matched terms: 1
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.di | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ed.k | matched terms: 1
TERM: CFrame
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.em.fq | matched terms: 1
TERM: Tick
[OUTPUT LIMIT REACHED]

SOURCE: PlayerScripts/Players.ink_lov2.PlayerScripts.RbxCharacterSounds.AtomicBinding | matched terms: 1
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.ep.z | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.fl | matched terms: 1
TERM: Heartbeat
[OUTPUT LIMIT REACHED]

SOURCE: LoadedModules/StarterPlayer.PlayerModule.CommonUtils.CharacterUtil | matched terms: 1
TERM: Character
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.em.bd | matched terms: 1
TERM: Ping
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.et.eo | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]

SOURCE: SharedEngine/ReplicatedStorage.SharedEngine.bs.ey | matched terms: 1
TERM: Position
[OUTPUT LIMIT REACHED]
