13:24:07 -- [PB ADMIN MOD V5] ========== START ==========
13:24:07 -- [PB ADMIN MOD V5] placeId=122764594952227 jobId=22f86bbb-8225-485c-a62e-10a1e0b3a841 isClient=true player=ink_lov2
13:24:07 -- [PB ADMIN MOD V5] targets=184 skippedByTargetCap=0
13:24:07 -- [PB ADMIN MOD V5] PROGRESS 1/184 Players.ink_lov2.PlayerScripts.ac label=live-client-ac
13:24:07 -- [PB ADMIN MOD V5] PROGRESS 2/184 Players.ink_lov2.PlayerScripts.ax label=live-client-ax
13:24:07 -- [PB ADMIN MOD V5] PROGRESS 3/184 Players.ink_lov2.PlayerScripts.bx label=live-client-bx
13:24:07 -- [PB ADMIN MOD V5] PROGRESS 4/184 Players.ink_lov2.PlayerScripts.cf label=live-client-cf
13:24:08 -- [PB ADMIN MOD V5] SOURCE_HITS Players.ink_lov2.PlayerScripts.cf bytes=871616 hits=220
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #1 keys=Bhop,Reload,Hitchance range=12482-16388 ---
13:24:08 -- [PB ADMIN MOD V5]         return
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

function u2514.GetFastStopEnabled() -- Line: 4; upvalues: u3024 (ref)
    return u3024
end

function u2514.SetFastStopInAirEnabled(a1)
    -- Line: 4
    -- upvalues: u3046 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3068 (ref), u2795 (ref)
    u3046 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.SetFastLadderEnabled(a1)
    -- Line: 4
    -- upvalues: u3068 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3046 (ref), u2795 (ref)
    u3068 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

u17 = (function() -- Line: 4; upvalues: u2058 (val), u2061 (val)
    local v1 = {
        Ragebot = false,
        SilentAim = true,
        AutoScope = false,
        AutoStop = false,
        AutoReload = false,
        RagebotWantsAutoStop = false,
        AutoStopOptions = {Early = false, IfAir = false, FullStop = false, MoveBetweenShoots = false},
        PeekAssist = false,
        PeekAssistActive = false,
        PeekAssistRetreatMode = "On shot",
        PeekAssistOrigin = nil,
        PeekAssistIsRetreating = false,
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
      
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #2 keys=NoSpread,RapidFire,UnhitableHitboxes,AlwaysResolve,InfWallbang,InfAmmo,X2Bhop,AdminModifiers,Hitchance range=21323-23595 ---
13:24:08 -- [PB ADMIN MOD V5] end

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
                Head = true,
                UpperTorso = true,
                LowerTorso = true,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            Multipoints = {
                Head = false,
                UpperTorso = false,
 
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #3 keys=Hitchance range=30581-32563 ---
13:24:08 -- [PB ADMIN MOD V5]        v7.TargetSelection or Global.TargetSelection or "Highest damage"
        else
            if not u2061.Overrides then
                v7.TargetSelection or Global.TargetSelection or "Highest damage"
            else
                if u2061.Overrides.TargetSelection == nil then
                    v7.TargetSelection or Global.TargetSelection or "Highest damage"
                else
                    u2061.Overrides.TargetSelection
        v3.TargetSelection = TargetSelection
        v3 = u17
        local Hitchance = if not u2061 then
            v7.Hitchance or Global.Hitchance or 50
        else
            if not u2061.Overrides then
                v7.Hitchance or Global.Hitchance or 50
            else
                if u2061.Overrides.Hitchance == nil then
                    v7.Hitchance or Global.Hitchance or 50
                else
                    u2061.Overrides.Hitchance
        v3.Hitchance = Hitchance
        u17.MinDmg = if not u2061 then
            if v7.MinDmg == nil then Global.MinDmg else v7.MinDmg
        else
            if not u2061.Overrides then
                if v7.MinDmg == nil then Global.MinDmg else v7.MinDmg
            else
                if u2061.Overrides.MinDmg == nil then
                    if v7.MinDmg == nil then Global.MinDmg else v7.MinDmg
                else
                    "Custom"
        v3 = u17
        local MinDmg_2 = if not u2061 then
            v7.MinDmgValue or Global.MinDmgValue or 10
        else
            if not u2061.Overrides then
                v7.MinDmgValue or Global.MinDmgValue or 10
            else
                if u2061.Overrides.MinDmg == nil then
                    v7.MinDmgValue or Global.MinDmgValue or 10
                else
                    u2061.Overrides.MinDmg
        v3.MinDmgValue = MinDmg_2
        u17.OverrideMinDmg = v7.OverrideMinDmg or false
        u17.OverrideMinDmgActive = v7.OverrideMinDmgActive or false
        v3 = u17
        local Over
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #4 keys=SetResolverEnabled,GetResolverEnabled range=49696-51609 ---
13:24:08 -- [PB ADMIN MOD V5]     end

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

function u17.SetResolverBaimAfterMisses(a1) -- Line: 4; up
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #5 keys=Ammo,Hitbox range=51880-54625 ---
13:24:08 -- [PB ADMIN MOD V5] sses() -- Line: 4; upvalues: u2061 (val), u17 (ref)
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
            elseif j:IsA("Model") then
                for m, i5 in j:GetDescendants() do
                    if i5:IsA("BasePart") then
                        i5.CanCollide = false
                        i5.CanQuery = false
                        i5.CanTouch = false
                    end
                end
            end
        end
    end

    v6(v17)
    v8(v17)
    v11(v17)
    u2016.SetIgnoreList(v17)
end

u17.FsRaycastParams.FilterDescendantsInstances = v9()
local u3132 = 0

do
    local function Rg(a1) -- Line: 4; upvalues: u3132 (ref)

13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #6 keys=u3070.,FriendlyFire range=56763-58339 ---
13:24:08 -- [PB ADMIN MOD V5]  local u3205 = nil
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

                    return v1
                end

                local Attribute_2 = a1:GetAttribute("Team")

                if not Attribute_2 and a1.Parent then
                    Attribute_2 = a1.Parent:GetAttribute("Team")
                end

                if not Attribute_2 and a1.Parent then
                    v1 = u1647:FindFirstChild(a1.Parent.Name)

                    if v1 then
                        Attribute_2 = v1:GetAttribute("Team")
                    end
                end

                v1 = false

           
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #7 keys=Reload range=60275-62531 ---
13:24:08 -- [PB ADMIN MOD V5]  "ZeusShoot",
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
        end

        return nil
    end

    function da.GetScopeLevel() -- Line: 4; upvalues: u1272 (ref)
        return u1272
    end

    function da.GetLocalFeetYaw() -- Line: 4; upvalues: u3165 (ref)
        return u3165
    end

    function da.GetIsReloading() -- Line: 4; upvalues: u1267 (ref)
        return u1267
    end

    function da.GetSpreadSalt() -- Line: 4; upvalues: u2775 (ref)
        return u2775
    end

    function da.GetLocalTick() -- Line: 4
        return clientTick
    end

    local u1286 = 0
    local u1287 = 10
    local u1288 = 0
    local u1289 = 0
    local u1290 = 10
    local u1291 = 0
    local u1292 = 0
    local u1293 = 0
    local u1294 = 0
    local u1295 = 0
    local u1296 = 0
    local u1297 = 0
    local u1298 = 0

    local function ao(a1) -- Line: 4; upvalues: u2316 (val), u1296 (ref), u1298 (ref)
        u2316.ApplyDamageTag(a1)

        u1296 = u1296 * a1
        u1298 = u1298 * a1
    end

    local u1301 = false
    local u1302 = false
    local u1303 = 0
    local u1304 = 0
    local u1305 = false
    local u1306 = 0
    local u1307 = 0
    local u1308 = 0
    local u1309 = 0
    local u1310 = 0
    local u1311 = 0
    local u1313 = 0
    local u1314 = 0
    local u1315 = 0
    local u1316 = 0
    local u1317 = 0
    local u1318 = 0
    
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #8 keys=Hitbox range=275149-276719 ---
13:24:08 -- [PB ADMIN MOD V5] se
                                        dispatch = if not Name_3 then 144 else 143
                                    end
                                elseif dispatch < 147 then
                                    if dispatch < 145 then
                                        v34 = if dispatch < 144 then u1647:FindFirstChild(Name_3) else nil
                                        dispatch = 145
                                    elseif dispatch < 146 then
                                        v1 = u2061.HitboxIndexToName(v31)
                                        dispatch = if not u2061.GetLastShotId then 147 else 146
                                    else
                                        v23 = u2061.GetLastShotId(v22)
                                        dispatch = 148
                                    end
                                elseif dispatch < 149 then
                                    if dispatch < 148 then
                                        v23 = 0
                                        dispatch = 148
                                    else
                                        dispatch = if not u2061.GetLastShotData then 150 else 149
                                    end
                                else
                                    v24 = if dispatch < 150 then u2061.GetLastShotData(v22) else nil
                                    dispatch = 151
                                end
                            elseif dispatch < 159 then
                                if dispatch <
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #9 keys=Hitbox range=302736-304306 ---
13:24:08 -- [PB ADMIN MOD V5] dt | rewind: %dt | ~%dms rtt]", (v6 or 32768) - 32768, v5 or 0, (math.round((LocalPlayer:GetNetworkPing()) * 2000)))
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
                
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #10 keys=SV_ADMIN_SYNC,ReadAdminSync range=306269-307927 ---
13:24:08 -- [PB ADMIN MOD V5] b"))
        local di = require(u1748:WaitForChild("di"))
        local es = require(u1748:WaitForChild("es"))
        local SV_CONFIG_RESPONSE = db.Opcodes.SV_CONFIG_RESPONSE
        local ReadConfigResponse = db.Packets.Config.ReadConfigResponse
        local SV_USER_CONFIGS = db.Opcodes.SV_USER_CONFIGS
        local ReadUserConfigs = db.Packets.Config.ReadUserConfigs
        local SV_SYNC_CROSSHAIR = db.Opcodes.SV_SYNC_CROSSHAIR
        local ReadSyncCrosshair = db.Packets.Config.ReadSyncCrosshair
        local SV_ADMIN_SYNC = db.Opcodes.SV_ADMIN_SYNC
        local ReadAdminSync = db.Packets.Admin.ReadAdminSync
        local SV_ANNOUNCE = db.Opcodes.SV_ANNOUNCE
        local ReadServerAnnounce = db.Packets.ReadServerAnnounce
        local u52 = nil

        local function hy(a1) -- Line: 4; upvalues: u52 (ref), u1748 (upval)
            local v1 = tostring(a1 or ""):sub(1, 16)

            if v1 == "" then
                return "config"
            end

            if not u52 then
                local p = u1748:FindFirstChild("p")
                local de = p and p:FindFirstChild("de")

                if de and de:IsA("ModuleScript") then
                    local success, err = pcall(require, de)

                    if success then
                        u52 = err
                    end
                end
            end

            if u52 and u52.SanitizeProfanity then
                return u52.SanitizeProfanity(v1)
            end

            return v1
        end

        u1452.RegisterHandler(
            SV_CONFIG_RESPONSE,
            function(a1, a2) -- Line: 4; upvalues: ReadConfigResponse (val), bs (val), hy 
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #11 keys=SV_ADMIN_SYNC,ReadAdminSync,u3070.,NoSpread,FriendlyFire,RapidFire,UnhitableHitboxes,AlwaysResolve,InfWallbang,InfAmmo,X2Bhop range=312033-314429 ---
13:24:08 -- [PB ADMIN MOD V5]       SV_SYNC_CROSSHAIR,
            function(a1, a2) -- Line: 4; upvalues: ReadSyncCrosshair (val), es (val), u2818 (upval)
                if a2 < 3 then
                    return
                end

                local v1 = ReadSyncCrosshair(a1)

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
              
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #12 keys=ClipSize range=317674-319244 ---
13:24:08 -- [PB ADMIN MOD V5]  u1314 (ref), u1315 (ref)
        -- upvalues: u1316 (ref), u1317 (ref), u1318 (ref), u2775 (ref), u2085 (val), u1319 (ref), u1320 (ref)
        -- upvalues: u1400 (ref), u1323 (ref), ReplicatedStorage (val), u1703 (val)
        local PlaySpatial = ft.PlaySpatial
        local PlaySequence = ft.PlaySequence
        local StopDeploy = ft.StopDeploy
        local PlayDeploy = ft.PlayDeploy
        local PlayLocalShoot = ft.PlayLocalShoot
        local u10 = {}

        for i, j in eh.Weapons do
            if 0 < (j.ClipSize or 0) and j.Recoil then
                u10[i] = (table.freeze(u1958.GenerateRecoilTable(j)))
            end
        end

        table.freeze(u10)

        local SendWeaponAction = u1934.SendWeaponAction
        local u28 = nil
        local u29 = nil

        local function hg() -- Line: 4; upvalues: u2414 (upval)
            if u2414.TriggerInspect then
                u2414.TriggerInspect()
            end
        end

        local function hm(a1) -- Line: 4; upvalues: u17 (upval)
            if u17.SyncActiveCombatConfig then
                u17.SyncActiveCombatConfig(a1)
            end
        end

        local function ho(a1) -- Line: 4; upvalues: u3198 (upval), u1647 (upval)
            local v1 = u3198[a1]

            if v1 ~= nil then
                return v1
            end

            v1 = false
            local Parent = a1.Parent

            if Parent then
                if Parent:GetAttribute("Protected") ~= true then
                    local v2 = u1647:FindFirstChild(Parent.Name)

                    
13:24:08 -- [PB ADMIN MOD V5] CONTEXTS_OMITTED Players.ink_lov2.PlayerScripts.cf count=34
13:24:08 -- [PB ADMIN MOD V5] PROGRESS 5/184 Players.ink_lov2.PlayerScripts.cn label=live-client-cn
13:24:08 -- [PB ADMIN MOD V5] SOURCE_HITS Players.ink_lov2.PlayerScripts.cn bytes=2725 hits=1
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cn #1 keys=Bhop range=1064-2634 ---
13:24:08 -- [PB ADMIN MOD V5] fier = HvHCombat and HvHCombat.AntiAimYawModifier
        local v3 = 0

        if AntiAimYawModifier == "Center" then
            v3 = 1
        elseif AntiAimYawModifier == "Offset" then
            v3 = 2
        elseif AntiAimYawModifier == "Random" then
            v3 = 3
        elseif AntiAimYawModifier == "Spin" then
            v3 = 4
        elseif AntiAimYawModifier == "3-Way" then
            v3 = 5
        elseif AntiAimYawModifier == "5-Way" then
            v3 = 6
        end

        local v4 = u33.Bhop == true
        local v5 = u33.WasdStrafe == true
        local v6 = u33.FastStop == true

        if not HvHCombat then
            v1 = false
        else
            v1 = true

            if HvHCombat.AntiAimYaw ~= true then
                v1 = false
            end
        end

        local AntiAimYawOffset = HvHCombat and HvHCombat.AntiAimYawOffset or 0
        local v7 = u33.FastStopInAir == true

        if not HvHCombat then
            v2 = false
        else
            v2 = true

            if HvHCombat.AntiAimAtTargets ~= true then
                v2 = false
            end
        end

        local v8 = v3

        if not HvHCombat then
            return v4, v5, v6, v1, AntiAimYawOffset, v7, v2, v8, 0
        end

        local AntiAimYawModifierOffset = HvHCombat.AntiAimYawModifierOffset

        if not AntiAimYawModifierOffset then
            return v4, v5, v6, v1, AntiAimYawOffset, v7, v2, v8, 0
        end

        return v4, v5, v6, v1, AntiAimYawOffset, v7, v2, v8, AntiAimYawModifierOffset
    end,
})
u33
13:24:08 -- [PB ADMIN MOD V5] PROGRESS 6/184 Players.ink_lov2.PlayerScripts.cz label=live-client-cz
13:24:08 -- [PB ADMIN MOD V5] SOURCE_HITS Players.ink_lov2.PlayerScripts.cz bytes=181065 hits=14
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #1 keys=Hitbox range=34104-38963 ---
13:24:08 -- [PB ADMIN MOD V5] te("AdminMinify") == true then
                        return true
                    end

                    v3 = u15:FindFirstChild(j.Name)

                    if v3 and v3:GetAttribute("AdminMinify") == true then
                        return true
                    end

                    return false
                end
            end
        end

        return false
    end

    local function Or() -- Line: 4; upvalues: u2 (ref), u3 (ref)
        if not u2 or not u2.Parent then
            local LocalHitboxVisualizers = workspace:FindFirstChild("LocalHitboxVisualizers")

            if not LocalHitboxVisualizers then
                LocalHitboxVisualizers = Instance.new("Folder")
                LocalHitboxVisualizers.Name = "LocalHitboxVisualizers"
                LocalHitboxVisualizers.Parent = workspace
            end

            u2 = LocalHitboxVisualizers
        end

        if not u3 or not u3.Parent then
            local LocalBulletVisualizers = workspace:FindFirstChild("LocalBulletVisualizers")

            if not LocalBulletVisualizers then
                LocalBulletVisualizers = Instance.new("Folder")
                LocalBulletVisualizers.Name = "LocalBulletVisualizers"
                LocalBulletVisualizers.Parent = workspace
            end

            u3 = LocalBulletVisualizers
        end

        return u2, u3
    end

    local function OL(a1) -- Line: 4; upvalues: u0 (val), Or (val), u20 (val), u40 (val), u19 (val)
        local v1, v2, v3
        local v4 = u0[a1]

        if not v4 then
            if not v4 then
                v1 = a1
            else
                for i = 1, 6 do
                    if v4[i] then
                        v4[i]:Destroy()
                    end
                end
            end

            v2 = Or()
            v4 = table.create(6)

            for j = 1, 6 do
                v3 = Instance.new("Part")
                v3.Name = string.format("Hitbox_%d_%d", v1, j)
                v3.Size = u20[j]
                v3.Color = u40[j]
                v3.Material = Enum.Material.Neon
                v3.Transparency = 0.65
                v3.CanCollide = false
                v3.CanTouch = false
                v3.CanQuery = false
                v3.Anchored = true
                v3.CastShadow = false
                v3.CFrame = u19
                v3.Parent = v2
                v4[j] = v3
            end

            u0[v1] = v4
        elseif not v4[1] then
            if not v4 then
                v1 = a1
            else
                for k = 1, 6 do
                    if v4[k] then
                        v4[k]:Destroy()
                    end
                end
            end

            v2 = Or()
            v4 = table.create(6)

            for n = 1, 6 do
                v3 = Instance.new("Part")
                v3.Name = string.format("Hitbox_%d_%d", v1, n)
                v3.Size = u20[n]
                v3.Color = u40[n]
                v3.Material = Enum.Material.Neon
                v3.Transparency = 0.65
                v3.CanCollide = false
                v3.CanTouch = false
                v3.CanQuery = false
                v3.Anchored = true
                v3.CastShadow = false
                v3.CFrame = u19
                v3.Parent = v2
                v4[n] = v3
            end

            u0[v1] = v4
        elseif not v4[1].Parent then
            if not v4 then
                v1 = a1
            else
                for m = 1, 6 do
                    if v4[m] then
                        v4[m]:Destroy()
                    end
                end
            end

            v2 = Or()
            v4 = table.create(6)

            for i5 = 1, 6 do
                v3 = Instance.new("Part")
                v3.Name = string.format("Hitbox_%d_%d", v1, i5)
                v3.Size = u20[i5]
                v3.Color = u40[i5]
                v3.Material = Enum.Material.Neon
                v3.Transparency = 0.65
                v3.CanCollide = false
                v3.CanTouch = false
                v3.CanQuery = false
                v3.Anchored = true
                v3.CastShadow = false
                v3.CFrame = u19
                v3.Parent = v2
                v4[i5] = v3
            end

            u0[v1] = v4
        end

        return v4
    end

    local u114 = nil
    local u115 = {}
    local u116 = {}
    local u117 = {}
    local u118 = {}
    local u119 = {}
    local v6 = Color3.fromRGB(80, 220, 255)
    local v7 = Color3.fromRGB(110, 140, 255)
    local v8 = Color3.fromRGB(110, 140, 255)
    local v9 = Color3.fromRGB(110, 140, 255)
    local v10 = Color3.fromRGB(110, 140, 255)
    u119[1] = v6
    u119[2] = v7
    u119[3] = v8
    u119[4] = v9
    u119[5] = v10
    u119[6] = Color3.fromRGB(110, 140, 255)

    local function Oh() -- Line: 4; upv
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #2 keys=Hitbox range=39590-43080 ---
13:24:08 -- [PB ADMIN MOD V5] u20 (val), u119 (val), u19 (val)
        local Part, v1, v2
        local v3 = u115[a1]

        if not v3 then
            if not v3 then
                v1 = a1
            else
                for i = 1, 6 do
                    if v3[i] then
                        v3[i]:Destroy()
                    end
                end
            end

            v2 = Oh()
            v3 = table.create(6)

            for j = 1, 6 do
                Part = Instance.new("Part")
                Part.Name = string.format("LCHitbox_%d_%d", v1, j)
                Part.Size = u20[j]
                Part.Color = u119[j]
                Part.Material = Enum.Material.Neon
                Part.Transparency = 0.72
                Part.CanCollide = false
                Part.CanTouch = false
                Part.CanQuery = false
                Part.Anchored = true
                Part.CastShadow = false
                Part.CFrame = u19
                Part.Parent = v2
                v3[j] = Part
            end

            u115[v1] = v3
        elseif not v3[1] then
            if not v3 then
                v1 = a1
            else
                for k = 1, 6 do
                    if v3[k] then
                        v3[k]:Destroy()
                    end
                end
            end

            v2 = Oh()
            v3 = table.create(6)

            for n = 1, 6 do
                Part = Instance.new("Part")
                Part.Name = string.format("LCHitbox_%d_%d", v1, n)
                Part.Size = u20[n]
                Part.Color = u119[n]
                Part.Material = Enum.Material.Neon
                Part.Transparency = 0.72
                Part.CanCollide = false
                Part.CanTouch = false
                Part.CanQuery = false
                Part.Anchored = true
                Part.CastShadow = false
                Part.CFrame = u19
                Part.Parent = v2
                v3[n] = Part
            end

            u115[v1] = v3
        elseif not v3[1].Parent then
            if not v3 then
                v1 = a1
            else
                for m = 1, 6 do
                    if v3[m] then
                        v3[m]:Destroy()
                    end
                end
            end

            v2 = Oh()
            v3 = table.create(6)

            for i5 = 1, 6 do
                Part = Instance.new("Part")
                Part.Name = string.format("LCHitbox_%d_%d", v1, i5)
                Part.Size = u20[i5]
                Part.Color = u119[i5]
                Part.Material = Enum.Material.Neon
                Part.Transparency = 0.72
                Part.CanCollide = false
                Part.CanTouch = false
                Part.CanQuery = false
                Part.Anchored = true
                Part.CastShadow = false
                Part.CFrame = u19
                Part.Parent = v2
                v3[i5] = Part
            end

            u115[v1] = v3
        end

        return v3
    end

    function u107() -- Line: 4; upvalues: u115 (val), u116 (val), u114 (ref)
        local v1 = nil
        local v2 = nil

        for i, j in u115, v1, v2 do
            for k = 1, 6 do
                if j[k] then
                    j[k]:Destroy()
                end
            end
        end

        table.clear(u115)
        table.clear(u116)

        if u114 then
            u114:Destroy()

            u114 = nil
        end
    end

    function u178() -- Line: 4; upvalues: 
13:24:08 -- [PB ADMIN MOD V5] PROGRESS 7/184 Players.ink_lov2.PlayerScripts.dg label=live-client-dg
13:24:08 -- [PB ADMIN MOD V5] SOURCE_HITS Players.ink_lov2.PlayerScripts.dg bytes=454028 hits=43
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #1 keys=Ammo range=21364-25376 ---
13:24:08 -- [PB ADMIN MOD V5] .5)
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.Image = "rbxassetid://110203604577722"
    ImageLabel_2.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_2.ScaleType = Enum.ScaleType.Fit
    ImageLabel_2.Size = UDim2.fromScale(1, 0.8)
    ImageLabel_2.ZIndex = 3
    ImageLabel_2.Visible = false
    local UIScale_3 = Instance.new("UIScale")
    UIScale_3.Scale = 1.35
    UIScale_3.Parent = ImageLabel_2
    ImageLabel_2.Parent = Frame_2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Ammo"
    Frame_3.AnchorPoint = Vector2.new(0, 0.5)
    Frame_3.BackgroundTransparency = 1
    Frame_3.Position = UDim2.fromScale(0.775, 0.5)
    Frame_3.Size = UDim2.fromScale(0.2, 0.9)
    Frame_3.Parent = u336
    local TextLabel_3 = Instance.new("TextLabel")
    TextLabel_3.Name = "AmmoLeftText"
    TextLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_3.BackgroundTransparency = 1
    TextLabel_3.FontFace = u124
    TextLabel_3.Position = UDim2.fromScale(0, 0.5)
    TextLabel_3.Size = UDim2.fromScale(0.5, 1)
    TextLabel_3.Text = "10"
    TextLabel_3.TextColor3 = u279
    TextLabel_3.TextScaled = true
    TextLabel_3.ZIndex = 9
    TextLabel_3.Parent = Frame_3
    local ImageLabel_3 = Instance.new("ImageLabel")
    ImageLabel_3.Name = "AMBlur"
    ImageLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_3.BackgroundTransparency = 1
    ImageLabel_3.Image = "rbxassetid://6430908053"
    ImageLabel_3.ImageColor3 = Color3.fromRGB(255, 75, 75)
    ImageLabel_3.ImageTransparency = 0.2
    ImageLabel_3.Position = UDim2.fromScale(-0.25, 0.5)
    ImageLabel_3.Size = UDim2.fromScale(1, 1)
    ImageLabel_3.ScaleType = Enum.ScaleType.Fit
    ImageLabel_3.Visible = false
    ImageLabel_3.ZIndex = 1
    ImageLabel_3.Parent = Frame_3
    local Frame_9 = Instance.new("Frame")
    Frame_9.Name = "StoredAmmo"
    Frame_9.AnchorPoint = Vector2.new(1, 0.5)
    Frame_9.BackgroundTransparency = 1
    Frame_9.Position = UDim2.fromScale(1, 0.5)
    Frame_9.Size = UDim2.fromScale(0.5, 0.9)
    Frame_9.Parent = Frame_3
    local Frame_10 = Instance.new("Frame")
    Frame_10.Name = "AmmoLine"
    Frame_10.AnchorPoint = Vector2.new(1, 0.5)
    Frame_10.BackgroundColor3 = u279
    Frame_10.BackgroundTransparency = 0.6
    Frame_10.BorderSizePixel = 0
    Frame_10.Position = UDim2.fromScale(0, 0.5)
    Frame_10.Size = UDim2.fromScale(0.025, 0.5)
    Frame_10.Parent = Frame_9
    local TextLabel_4 = Instance.new("TextLabel")
    TextLabel_4.Name = "AmmoRightText"
    TextLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_4.BackgroundTransparency = 1
    TextLabel_4.FontFace = u124
    TextLabel_4.Position = UDim2.fromScale(0, 0.5)
    TextLabel_4.Size = UDim2.fromScale(0.4, 0.5)
    TextLabel_4.Text = "90"
    TextLabel_4.TextColor3 = u279
    TextLabel_4.TextScaled = true
    TextLabel_4.ZIndex = 9
    TextLabel_4.Parent = Frame_9
    local ImageLabel_4 = Instance.new("ImageLabel")
    ImageLabel_4.Name = "AmmoIcon"
    ImageLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_4.BackgroundTransparency = 1
    ImageLabel_4.Image = "rbxassetid://98690031947493"
    ImageLabel_4.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_4.ScaleType = Enum.ScaleType.Fit
    ImageLabel_4.Size = UDim2.fromScale(0.3, 0.5)
    ImageLabel_4.ZIndex = 2
    ImageLabel_4.Parent = Frame_9
    local TouchEnabled_2 = u23.TouchEnabled
        and (not u23.KeyboardEnabled or not u23.MouseEnabled)
    local Frame_4 = Instance.new("Frame")
    Frame_4.Name = "Inventory"
    Frame_4.AnchorPoint = Vector2.new(1, 1)
    Frame_4.BackgroundTransparency = 1
    local u608 = Instance.new("UIAspectRatioConstraint")
    u608.AspectRatio = 1.3
    u608.Parent = if not TouchEnabled_2 then Frame_4 else nil

    if not TouchEnabled_2 then
        Frame_4.Position = UDim2.fromScale(0.985, 0.985)
        Frame_4.Size = UDim2.fromScale(0.24, 0.28)
    else
        local success, v4
        local X = 14
        success, _, v4 = pcall(function() -- Line: 4; upvalues: u26 (upva
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #2 keys=ClipSize,Ammo range=54891-58602 ---
13:24:08 -- [PB ADMIN MOD V5] ventory (val), XC (val), u62 (upval), u500 (upval), Frame_3 (val)
        local EquippedSlot = LocalInventory:GetEquippedSlot()
        XC(1, EquippedSlot == 1)
        XC(2, EquippedSlot == 2)
        XC(3, EquippedSlot == 3)
        XC(4, EquippedSlot == 4)
        XC(5, EquippedSlot == 5)

        local EquippedItem = LocalInventory:GetEquippedItem()

        if not EquippedItem then
            Frame_3.Visible = false
            return
        end

        local v1 = u62.Weapons[EquippedItem.Id]
        local ClipSize = v1 and v1.ClipSize or 0

        u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(u491)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(u491)

    LocalInventory:AddSlotListener(function(a1, a2)
        -- Line: 4
        -- upvalues: XC (val), LocalInventory (val), u62 (upval), u500 (upval)
        local v1
        XC(v1, (if a1 ~= 7 then if a1 ~= 6 then a1 else 4 else 3) == LocalInventory:GetEquippedSlot())

        local EquippedItem = LocalInventory:GetEquippedItem()

        if EquippedItem then
            local ClipSize, v2

            if EquippedItem.Slot == v1 then
                v2 = u62.Weapons[EquippedItem.Id]
                ClipSize = v2 and v2.ClipSize or 0

                u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
            elseif v1 ~= 3 then
                if v1 == 4 and EquippedItem.Slot == 6 then
                    v2 = u62.Weapons[EquippedItem.Id]
                    ClipSize = v2 and v2.ClipSize or 0

                    u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
                end
            elseif EquippedItem.Slot == 7 or v1 == 4 and EquippedItem.Slot == 6 then
                v2 = u62.Weapons[EquippedItem.Id]
                ClipSize = v2 and v2.ClipSize or 0

                u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
            end
        end
    end)

    LocalInventory:AddEquippedListener(function(a1, a2, a3)
        -- Line: 4
        -- upvalues: XC (val), u62 (upval), u500 (upval), Frame_3 (val)
        local v1 = if a2 ~= 7 then if a2 ~= 6 then a2 else 4 else 3
        local v2 = if a1 ~= 7 then if a1 ~= 6 then a1 else 4 else 3

        if v1 > 0 and v1 ~= v2 then
            XC(v1, false)
        end

        if v2 > 0 then
            XC(v2, true)
        end

        if not a3 then
            Frame_3.Visible = false
            return
        end

        v2 = u62.Weapons[a3.Id]
        local ClipSize = v2 and v2.ClipSize or 0

        u500(a3.Ammo or 0, a3.Reserve or 0, ClipSize)
    end)

    u491()

    u69.OnLocalInventorySynced = u491
    u117.OnClientEvent:Connect(function(a1) -- Line: 4; upvalues: SV_BACKPACK_SYNC (upval), u491 (upval)
        if typeof(a1) == "buffer" and not ((buffer.len(a1)) < 1) then
            if (buffer.readu8(a1, 0)) == SV_BACKPACK_SYNC and 3 <= (buffer.len(a1)) then
                u491()
            end
        end
    end)

    function u69.OnLocalVitalsChanged(a1, a2, a3, a4) -- Line: 4; upvalues: u498 (upval), u499 (upval)
        if (gameStats and gameStats:GetAttribute("State")) == "MatchEnded" then
            return
        end

        u498(a1)
        u499(a2, a3, a4)
    end

    function u69.OnLocalDeath(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 4
        -- upvalues: LocalPlayer (upval), u493 (upval), u494 (upval), u495 (upval), u496 (upval), u497 (upval)
        -- upvalues: u492 (upval)
        local _gameStats = gameStats and gameStats:GetAttribute("State")
        local Attribute = LocalPlayer:GetAttribute("Team")

        if _gameStats == "MatchEnde
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #3 keys=Ammo range=72466-74036 ---
13:24:08 -- [PB ADMIN MOD V5] nventory (val), u491 (upval), Xb (val)
        local v1 = LocalPlayer:GetAttribute("HasBomb") == true

        if not v1 then
            if not v1 and LocalInventory:GetItem(5) then
                LocalInventory:SetItem(5, nil)
            end
        elseif not LocalInventory:GetItem(5) then
            LocalInventory:SetItem(
                5,
                {
                    Id = "C4",
                    Name = "C4",
                    Slot = 5,
                    Category = "C4",
                    Ammo = 1,
                    Reserve = 0,
                }
            )
        elseif not v1 and LocalInventory:GetItem(5) then
            LocalInventory:SetItem(5, nil)
        end

        u491()
        Xb()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("InPlantZone")):Connect(Xb)
    ;(LocalPlayer:GetAttributeChangedSignal("Team")):Connect(Xb)
    ;(LocalPlayer:GetAttributeChangedSignal("CanPlant")):Connect(Xb)
    ;(LocalPlayer:GetAttributeChangedSignal("HasBomb")):Connect(XV)
    ;(LocalPlayer:GetAttributeChangedSignal("IsPlanting")):Connect(XE)
    ;(LocalPlayer:GetAttributeChangedSignal("PlantProgress")):Connect(XE)
    Xb()
    XE()
    XV()

    local TextLabel_7 = Instance.new("TextLabel")
    TextLabel_7.Name = "DropHint"
    TextLabel_7.AnchorPoint = Vector2.new(0.5, 1)
    TextLabel_7.Position = UDim2.fromScale(0.5, 0.87)
    TextLabel_7.Size = UDim2.fromScale(0.32, 0.035)
    TextLabel_7.BackgroundTransparency = 1
    TextLabel_7.FontFace = u142
    TextLabel_7.Text = ""
    TextLabel_7.TextColor3 = u279
    
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #4 keys=Wallbang range=132092-133662 ---
13:24:08 -- [PB ADMIN MOD V5]    {
                    Name = "NoScope",
                    LayoutOrder = 51,
                    Image = "rbxassetid://95859249899866",
                    Visible = false,
                    ZIndex = 10,
                    ScaleType = Enum.ScaleType.Fit,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Size = UDim2.new(0.85, 0, 0.85, 0),
                }
            ),
            u48.create(
                "ImageLabel",
                {
                    Name = "Wallbang",
                    LayoutOrder = 52,
                    Image = "rbxassetid://106657340976013",
                    Visible = false,
                    ZIndex = 10,
                    ScaleType = Enum.ScaleType.Fit,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Size = UDim2.new(0.85, 0, 0.85, 0),
                }
            ),
            u48.create(
                "ImageLabel",
                {
                    Name = "Headshot",
                    LayoutOrder = 53,
                    Image = "rbxassetid://118453876716328",
                    Visible = false,
                    ZIndex = 10,
                    ScaleType = Enum.ScaleType.Fit,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Size = UDim2.new(0.85, 0, 0.85, 0),
                }
            ),
            u48.create(
                "ImageLabel",
                {
                    Name = "SelfKill",
                    LayoutOrder = 54,
                    Imag
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #5 keys=Wallbang range=139428-140998 ---
13:24:08 -- [PB ADMIN MOD V5] val), u177 (upval), LocalPlayer (upval), u189 (upval), u195 (upval), u181 (ref), u24 (val)
        -- upvalues: u48 (upval), u200 (val), u206 (val), u212 (val), u180 (val), u182 (ref), Jp (val)
        local u564 = u178:Clone()
        local v1 = u564:FindFirstChild("UIStroke")
        local v2 = u564:FindFirstChild("UIScale")
        local u29 = u564:FindFirstChild("Killer")
        local u34 = u564:FindFirstChild("Victim")
        local u39 = u564:FindFirstChild("Weapon")
        local u44 = u564:FindFirstChild("Wallbang")
        local u49 = u564:FindFirstChild("Headshot")
        local u54 = u564:FindFirstChild("SelfKill")
        local u59 = u564:FindFirstChild("Freefall")
        local NoScope = u564:FindFirstChild("NoScope")

        if u29
            and u34
            and u39
            and u44
            and u49
            and u54
            and v2
            and v1
            and u59
            and NoScope then
            local v3, v4, v5
            local u74 = math.clamp(math.round(workspace.CurrentCamera.ViewportSize.Y * 0.028), 22, 34)
            local u82 = math.clamp(math.round(u74 * 0.52), 11, 16)
            local u86 = true

            if a1 ~= a2 then
                u86 = true

                if a1 ~= "" then
                    u86 = a3 == "World"
                end
            end

            if not u86 then
                v5 = a6
            elseif a1 == "" then
                a1 = a2
                v5 = a7
            elseif a1 ~= "World" then
                v5 = a6
            else
                a1
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #6 keys=Penetration,Wallbang range=151389-153008 ---
13:24:08 -- [PB ADMIN MOD V5]          v2 = tostring(a2 or "")
            v3 = tostring(a3 or "Knife")
            v4 = a4 == true
            v5 = a5 == true
            v6 = a9 == true
            v7 = a10 == true
            KillerTeam = a6
            VictimTeam = a7
            v8 = a8
        else
            v1 = tostring(a1.Killer or "")
            v2 = tostring(a1.Victim or "")
            v3 = tostring(a1.Weapon or a1.WeaponId or a1.WeaponEnum or "Knife")
            v4 = a1.Headshot == true
            v9 = true

            if a1.Penetration ~= true then
                v9 = a1.Wallbang == true
            end

            v5 = v9
            v6 = a1.NoScope == true
            v9 = true

            if a1.Freefall ~= true then
                v9 = true

                if a1.Airborne ~= true then
                    v9 = a1.Jump == true
                end
            end

            v7 = v9
            KillerTeam = a1.KillerTeam
            VictimTeam = a1.VictimTeam
            v8 = a1.Assist or a1.AssistName
        end

        v9 = os.clock()
        local v10 = nil
        local v11 = nil
        local v12 = nil
        local v13 = nil

        for i, j in u212, v12, v13 do
            if j.killer == v1
                and j.victim == v2
                and j.card
                and j.card.Parent
                and v9 - j.createdAt <= 3 then
                if not v11 or j.createdAt < v11.createdAt then
                    v10 = i
                    v11 = j
                end
            end
        end

        if v10 and v11 then
            u212[v10] = nil
            v11.updateVisuals(v3, v4, 
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #7 keys=NoSpread range=447932-450698 ---
13:24:08 -- [PB ADMIN MOD V5] ") == true
                    end
                end
            end

            if not v1 then
                u11.MouseBehavior = Enum.MouseBehavior.LockCenter
                u11.MouseIconEnabled = false
            end
        end
    end

    local function XN(a1)
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u73 (val), u67 (val), u335 (val), u79 (val)
        -- upvalues: Xf (val)
        if u111.Visible and u354 ~= a1 then
            u354 = a1
            u37.SendNoSpreadVote(a1)

            u315.TextColor3 = if not a1 then u67 else u73
            u335.TextColor3 = if not a1 then u79 else u67

            Xf()
        end
    end

    u315.Activated:Connect(function()
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u73 (val), u335 (val), u67 (val), Xf (val)
        if u111.Visible then
            if u354 == true then
                return
            end

            u354 = true
            u37.SendNoSpreadVote(true)

            u315.TextColor3 = u73
            u335.TextColor3 = u67

            Xf()
        end
    end)

    u335.Activated:Connect(function()
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u67 (val), u335 (val), u79 (val), Xf (val)
        if u111.Visible then
            if u354 == false then
                return
            end

            u354 = false
            u37.SendNoSpreadVote(false)

            u315.TextColor3 = u67
            u335.TextColor3 = u79

            Xf()
        end
    end)

    local function XI() -- Line: 4; upvalues: u25 (val), u13 (val), u271 (val), u295 (val)
        local v1 = u25 and u25:GetAttribute("NoSpreadVote")
        local v2 = 0
        local v3 = 0

        if v1 and #v1 > 0 then
            local success, err = pcall(u13.JSONDecode, u13, v1)

            if success and typeof(err) == "table" then
                v2 = err.yes or 0
                v3 = err.no or 0
            end
        end

        u271.Text = "YES: " .. tostring(v2)
        u295.Text = "NO: " .. tostring(v3)
    end

    local function XF()
        -- Line: 4
        -- upvalues: u354 (ref), u271 (val), u295 (val), u315 (val), u55 (val), u335 (val), XI (val), u11 (val)
        -- upvalues: u353 (val), LocalPlayer (val), u111 (val), u48 (upval), u43 (val)
        u354 = nil
        u271.Text = "YES: 0"
        u295.Text = "NO: 0"
        u315.TextColor3 = u55
        u335.TextColor3 = u55

        XI()

        if u11.KeyboardEnabled and u11.MouseEnabled then
            u353.Visible = true
            u353.Modal = true
            u315.Modal = true
            u335.Modal = true

            LocalPlayer:SetAttribute("IsRoundVoteOpen", true)

            u1
13:24:08 -- [PB ADMIN MOD V5] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #8 keys=NoSpread range=450846-454028 ---
13:24:08 -- [PB ADMIN MOD V5]  = UDim2.fromScale(-0.25, 0.5)

        u48.tween(
            u111,
            u43,
            {Position = UDim2.fromScale(0.015, 0.5)}
        )
    end

    local function Xe() -- Line: 4; upvalues: Xf (val), u48 (upval), u111 (val), u49 (val), u25 (val)
        Xf()

        ;(u48.tween(
            u111,
            u49,
            {Position = UDim2.fromScale(-0.25, 0.5)}
        )).Completed:Connect(function() -- Line: 4; upvalues: u25 (upval), u111 (upval)
            if not u25 or u25:GetAttribute("RoundNoSpreadVoteActive") ~= true then
                u111.Visible = false
            end
        end)
    end

    u11.InputBegan:Connect(function(a1, a2)
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u73 (val), u335 (val), u67 (val), Xf (val)
        -- upvalues: u79 (val)
        if not a2 and u111.Visible then
            if a1.KeyCode == Enum.KeyCode.F1 then
                if not u111.Visible or u354 == true then
                    return
                end

                u354 = true
                u37.SendNoSpreadVote(true)

                u315.TextColor3 = u73
                u335.TextColor3 = u67

                Xf()

                return
            end

            if a1.KeyCode == Enum.KeyCode.F2 and u111.Visible then
                if u354 == false then
                    return
                end

                u354 = false
                u37.SendNoSpreadVote(false)

                u315.TextColor3 = u67
                u335.TextColor3 = u79

                Xf()
            end
        end
    end)

    u315.MouseEnter:Connect(function() -- Line: 4; upvalues: u354 (ref), u315 (val), u73 (val)
        if u354 == nil then
            u315.TextColor3 = u73
        end
    end)

    u315.MouseLeave:Connect(function() -- Line: 4; upvalues: u354 (ref), u315 (val), u55 (val)
        if u354 == nil then
            u315.TextColor3 = u55
        end
    end)

    u335.MouseEnter:Connect(function() -- Line: 4; upvalues: u354 (ref), u335 (val), u79 (val)
        if u354 == nil then
            u335.TextColor3 = u79
        end
    end)

    u335.MouseLeave:Connect(function() -- Line: 4; upvalues: u354 (ref), u335 (val), u55 (val)
        if u354 == nil then
            u335.TextColor3 = u55
        end
    end)

    if u25 then
        (u25:GetAttributeChangedSignal("RoundNoSpreadVoteActive")):Connect(function()
            -- Line: 4
            -- upvalues: u25 (val), XF (val), Xe (val)
            if u25:GetAttribute("RoundNoSpreadVoteActive") == true then
                XF()
                return
            end

            Xe()
        end)

        ;(u25:GetAttributeChangedSignal("NoSpreadVote")):Connect(XI)

        ;(u25:GetAttributeChangedSignal("State")):Connect(function()
            -- Line: 4
            -- upvalues: u25 (val), u111 (val), Xe (val)
            if u25:GetAttribute("State") ~= "Preparation" and u111.Visible then
                Xe()
            end
        end)

        if u25:GetAttribute("RoundNoSpreadVoteActive") == true
            and u25:GetAttribute("State") == "Preparation" then
            XF()
        end
    end
end)()
13:24:08 -- [PB ADMIN MOD V5] PROGRESS 8/184 StarterPlayer.StarterPlayerScripts.ac label=starter-client-ac
13:24:08 -- [PB ADMIN MOD V5] PROGRESS 9/184 StarterPlayer.StarterPlayerScripts.ax label=starter-client-ax
13:24:08 -- [PB ADMIN MOD V5] PROGRESS 10/184 StarterPlayer.StarterPlayerScripts.bx label=starter-client-bx
13:24:08 -- [PB ADMIN MOD V5] PROGRESS 11/184 StarterPlayer.StarterPlayerScripts.cf label=starter-client-cf
13:24:09 -- [PB ADMIN MOD V5] SOURCE_HITS StarterPlayer.StarterPlayerScripts.cf bytes=871620 hits=220
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #1 keys=Bhop,Reload,Hitchance range=12486-16392 ---
13:24:09 -- [PB ADMIN MOD V5]         return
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

function u2514.GetFastStopEnabled() -- Line: 4; upvalues: u3024 (ref)
    return u3024
end

function u2514.SetFastStopInAirEnabled(a1)
    -- Line: 4
    -- upvalues: u3046 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3068 (ref), u2795 (ref)
    u3046 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.SetFastLadderEnabled(a1)
    -- Line: 4
    -- upvalues: u3068 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3046 (ref), u2795 (ref)
    u3068 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

u17 = (function() -- Line: 4; upvalues: u2058 (val), u2061 (val)
    local v1 = {
        Ragebot = false,
        SilentAim = true,
        AutoScope = false,
        AutoStop = false,
        AutoReload = false,
        RagebotWantsAutoStop = false,
        AutoStopOptions = {Early = false, IfAir = false, FullStop = false, MoveBetweenShoots = false},
        PeekAssist = false,
        PeekAssistActive = false,
        PeekAssistRetreatMode = "On shot",
        PeekAssistOrigin = nil,
        PeekAssistIsRetreating = false,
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
      
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #2 keys=NoSpread,RapidFire,UnhitableHitboxes,AlwaysResolve,InfWallbang,InfAmmo,X2Bhop,AdminModifiers,Hitchance range=21327-23599 ---
13:24:09 -- [PB ADMIN MOD V5] end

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
                Head = true,
                UpperTorso = true,
                LowerTorso = true,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            Multipoints = {
                Head = false,
                UpperTorso = false,
 
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #3 keys=Hitchance range=30585-32567 ---
13:24:09 -- [PB ADMIN MOD V5]        v7.TargetSelection or Global.TargetSelection or "Highest damage"
        else
            if not u2061.Overrides then
                v7.TargetSelection or Global.TargetSelection or "Highest damage"
            else
                if u2061.Overrides.TargetSelection == nil then
                    v7.TargetSelection or Global.TargetSelection or "Highest damage"
                else
                    u2061.Overrides.TargetSelection
        v3.TargetSelection = TargetSelection
        v3 = u17
        local Hitchance = if not u2061 then
            v7.Hitchance or Global.Hitchance or 50
        else
            if not u2061.Overrides then
                v7.Hitchance or Global.Hitchance or 50
            else
                if u2061.Overrides.Hitchance == nil then
                    v7.Hitchance or Global.Hitchance or 50
                else
                    u2061.Overrides.Hitchance
        v3.Hitchance = Hitchance
        u17.MinDmg = if not u2061 then
            if v7.MinDmg == nil then Global.MinDmg else v7.MinDmg
        else
            if not u2061.Overrides then
                if v7.MinDmg == nil then Global.MinDmg else v7.MinDmg
            else
                if u2061.Overrides.MinDmg == nil then
                    if v7.MinDmg == nil then Global.MinDmg else v7.MinDmg
                else
                    "Custom"
        v3 = u17
        local MinDmg_2 = if not u2061 then
            v7.MinDmgValue or Global.MinDmgValue or 10
        else
            if not u2061.Overrides then
                v7.MinDmgValue or Global.MinDmgValue or 10
            else
                if u2061.Overrides.MinDmg == nil then
                    v7.MinDmgValue or Global.MinDmgValue or 10
                else
                    u2061.Overrides.MinDmg
        v3.MinDmgValue = MinDmg_2
        u17.OverrideMinDmg = v7.OverrideMinDmg or false
        u17.OverrideMinDmgActive = v7.OverrideMinDmgActive or false
        v3 = u17
        local Over
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #4 keys=SetResolverEnabled,GetResolverEnabled range=49700-51613 ---
13:24:09 -- [PB ADMIN MOD V5]     end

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

function u17.SetResolverBaimAfterMisses(a1) -- Line: 4; up
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #5 keys=Ammo,Hitbox range=51884-54629 ---
13:24:09 -- [PB ADMIN MOD V5] sses() -- Line: 4; upvalues: u2061 (val), u17 (ref)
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
            elseif j:IsA("Model") then
                for m, i5 in j:GetDescendants() do
                    if i5:IsA("BasePart") then
                        i5.CanCollide = false
                        i5.CanQuery = false
                        i5.CanTouch = false
                    end
                end
            end
        end
    end

    v6(v17)
    v8(v17)
    v11(v17)
    u2016.SetIgnoreList(v17)
end

u17.FsRaycastParams.FilterDescendantsInstances = v9()
local u3132 = 0

do
    local function Rg(a1) -- Line: 4; upvalues: u3132 (ref)

13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #6 keys=u3070.,FriendlyFire range=56767-58343 ---
13:24:09 -- [PB ADMIN MOD V5]  local u3205 = nil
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

                    return v1
                end

                local Attribute_2 = a1:GetAttribute("Team")

                if not Attribute_2 and a1.Parent then
                    Attribute_2 = a1.Parent:GetAttribute("Team")
                end

                if not Attribute_2 and a1.Parent then
                    v1 = u1647:FindFirstChild(a1.Parent.Name)

                    if v1 then
                        Attribute_2 = v1:GetAttribute("Team")
                    end
                end

                v1 = false

           
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #7 keys=Reload range=60279-62535 ---
13:24:09 -- [PB ADMIN MOD V5]  "ZeusShoot",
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
        end

        return nil
    end

    function da.GetScopeLevel() -- Line: 4; upvalues: u1272 (ref)
        return u1272
    end

    function da.GetLocalFeetYaw() -- Line: 4; upvalues: u3165 (ref)
        return u3165
    end

    function da.GetIsReloading() -- Line: 4; upvalues: u1267 (ref)
        return u1267
    end

    function da.GetSpreadSalt() -- Line: 4; upvalues: u2775 (ref)
        return u2775
    end

    function da.GetLocalTick() -- Line: 4
        return clientTick
    end

    local u1286 = 0
    local u1287 = 10
    local u1288 = 0
    local u1289 = 0
    local u1290 = 10
    local u1291 = 0
    local u1292 = 0
    local u1293 = 0
    local u1294 = 0
    local u1295 = 0
    local u1296 = 0
    local u1297 = 0
    local u1298 = 0

    local function ao(a1) -- Line: 4; upvalues: u2316 (val), u1296 (ref), u1298 (ref)
        u2316.ApplyDamageTag(a1)

        u1296 = u1296 * a1
        u1298 = u1298 * a1
    end

    local u1301 = false
    local u1302 = false
    local u1303 = 0
    local u1304 = 0
    local u1305 = false
    local u1306 = 0
    local u1307 = 0
    local u1308 = 0
    local u1309 = 0
    local u1310 = 0
    local u1311 = 0
    local u1313 = 0
    local u1314 = 0
    local u1315 = 0
    local u1316 = 0
    local u1317 = 0
    local u1318 = 0
    
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #8 keys=Hitbox range=275153-276723 ---
13:24:09 -- [PB ADMIN MOD V5] se
                                        dispatch = if not Name_3 then 144 else 143
                                    end
                                elseif dispatch < 147 then
                                    if dispatch < 145 then
                                        v34 = if dispatch < 144 then u1647:FindFirstChild(Name_3) else nil
                                        dispatch = 145
                                    elseif dispatch < 146 then
                                        v1 = u2061.HitboxIndexToName(v31)
                                        dispatch = if not u2061.GetLastShotId then 147 else 146
                                    else
                                        v23 = u2061.GetLastShotId(v22)
                                        dispatch = 148
                                    end
                                elseif dispatch < 149 then
                                    if dispatch < 148 then
                                        v23 = 0
                                        dispatch = 148
                                    else
                                        dispatch = if not u2061.GetLastShotData then 150 else 149
                                    end
                                else
                                    v24 = if dispatch < 150 then u2061.GetLastShotData(v22) else nil
                                    dispatch = 151
                                end
                            elseif dispatch < 159 then
                                if dispatch <
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #9 keys=Hitbox range=302740-304310 ---
13:24:09 -- [PB ADMIN MOD V5] dt | rewind: %dt | ~%dms rtt]", (v6 or 32768) - 32768, v5 or 0, (math.round((LocalPlayer:GetNetworkPing()) * 2000)))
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
                
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #10 keys=SV_ADMIN_SYNC,ReadAdminSync range=306273-307931 ---
13:24:09 -- [PB ADMIN MOD V5] b"))
        local di = require(u1748:WaitForChild("di"))
        local es = require(u1748:WaitForChild("es"))
        local SV_CONFIG_RESPONSE = db.Opcodes.SV_CONFIG_RESPONSE
        local ReadConfigResponse = db.Packets.Config.ReadConfigResponse
        local SV_USER_CONFIGS = db.Opcodes.SV_USER_CONFIGS
        local ReadUserConfigs = db.Packets.Config.ReadUserConfigs
        local SV_SYNC_CROSSHAIR = db.Opcodes.SV_SYNC_CROSSHAIR
        local ReadSyncCrosshair = db.Packets.Config.ReadSyncCrosshair
        local SV_ADMIN_SYNC = db.Opcodes.SV_ADMIN_SYNC
        local ReadAdminSync = db.Packets.Admin.ReadAdminSync
        local SV_ANNOUNCE = db.Opcodes.SV_ANNOUNCE
        local ReadServerAnnounce = db.Packets.ReadServerAnnounce
        local u52 = nil

        local function hy(a1) -- Line: 4; upvalues: u52 (ref), u1748 (upval)
            local v1 = tostring(a1 or ""):sub(1, 16)

            if v1 == "" then
                return "config"
            end

            if not u52 then
                local p = u1748:FindFirstChild("p")
                local de = p and p:FindFirstChild("de")

                if de and de:IsA("ModuleScript") then
                    local success, err = pcall(require, de)

                    if success then
                        u52 = err
                    end
                end
            end

            if u52 and u52.SanitizeProfanity then
                return u52.SanitizeProfanity(v1)
            end

            return v1
        end

        u1452.RegisterHandler(
            SV_CONFIG_RESPONSE,
            function(a1, a2) -- Line: 4; upvalues: ReadConfigResponse (val), bs (val), hy 
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #11 keys=SV_ADMIN_SYNC,ReadAdminSync,u3070.,NoSpread,FriendlyFire,RapidFire,UnhitableHitboxes,AlwaysResolve,InfWallbang,InfAmmo,X2Bhop range=312037-314433 ---
13:24:09 -- [PB ADMIN MOD V5]       SV_SYNC_CROSSHAIR,
            function(a1, a2) -- Line: 4; upvalues: ReadSyncCrosshair (val), es (val), u2818 (upval)
                if a2 < 3 then
                    return
                end

                local v1 = ReadSyncCrosshair(a1)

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
              
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #12 keys=ClipSize range=317678-319248 ---
13:24:09 -- [PB ADMIN MOD V5]  u1314 (ref), u1315 (ref)
        -- upvalues: u1316 (ref), u1317 (ref), u1318 (ref), u2775 (ref), u2085 (val), u1319 (ref), u1320 (ref)
        -- upvalues: u1400 (ref), u1323 (ref), ReplicatedStorage (val), u1703 (val)
        local PlaySpatial = ft.PlaySpatial
        local PlaySequence = ft.PlaySequence
        local StopDeploy = ft.StopDeploy
        local PlayDeploy = ft.PlayDeploy
        local PlayLocalShoot = ft.PlayLocalShoot
        local u10 = {}

        for i, j in eh.Weapons do
            if 0 < (j.ClipSize or 0) and j.Recoil then
                u10[i] = (table.freeze(u1958.GenerateRecoilTable(j)))
            end
        end

        table.freeze(u10)

        local SendWeaponAction = u1934.SendWeaponAction
        local u28 = nil
        local u29 = nil

        local function hg() -- Line: 4; upvalues: u2414 (upval)
            if u2414.TriggerInspect then
                u2414.TriggerInspect()
            end
        end

        local function hm(a1) -- Line: 4; upvalues: u17 (upval)
            if u17.SyncActiveCombatConfig then
                u17.SyncActiveCombatConfig(a1)
            end
        end

        local function ho(a1) -- Line: 4; upvalues: u3198 (upval), u1647 (upval)
            local v1 = u3198[a1]

            if v1 ~= nil then
                return v1
            end

            v1 = false
            local Parent = a1.Parent

            if Parent then
                if Parent:GetAttribute("Protected") ~= true then
                    local v2 = u1647:FindFirstChild(Parent.Name)

                    
13:24:09 -- [PB ADMIN MOD V5] CONTEXTS_OMITTED StarterPlayer.StarterPlayerScripts.cf count=34
13:24:09 -- [PB ADMIN MOD V5] PROGRESS 12/184 StarterPlayer.StarterPlayerScripts.cn label=starter-client-cn
13:24:09 -- [PB ADMIN MOD V5] SOURCE_HITS StarterPlayer.StarterPlayerScripts.cn bytes=2729 hits=1
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cn #1 keys=Bhop range=1068-2638 ---
13:24:09 -- [PB ADMIN MOD V5] fier = HvHCombat and HvHCombat.AntiAimYawModifier
        local v3 = 0

        if AntiAimYawModifier == "Center" then
            v3 = 1
        elseif AntiAimYawModifier == "Offset" then
            v3 = 2
        elseif AntiAimYawModifier == "Random" then
            v3 = 3
        elseif AntiAimYawModifier == "Spin" then
            v3 = 4
        elseif AntiAimYawModifier == "3-Way" then
            v3 = 5
        elseif AntiAimYawModifier == "5-Way" then
            v3 = 6
        end

        local v4 = u33.Bhop == true
        local v5 = u33.WasdStrafe == true
        local v6 = u33.FastStop == true

        if not HvHCombat then
            v1 = false
        else
            v1 = true

            if HvHCombat.AntiAimYaw ~= true then
                v1 = false
            end
        end

        local AntiAimYawOffset = HvHCombat and HvHCombat.AntiAimYawOffset or 0
        local v7 = u33.FastStopInAir == true

        if not HvHCombat then
            v2 = false
        else
            v2 = true

            if HvHCombat.AntiAimAtTargets ~= true then
                v2 = false
            end
        end

        local v8 = v3

        if not HvHCombat then
            return v4, v5, v6, v1, AntiAimYawOffset, v7, v2, v8, 0
        end

        local AntiAimYawModifierOffset = HvHCombat.AntiAimYawModifierOffset

        if not AntiAimYawModifierOffset then
            return v4, v5, v6, v1, AntiAimYawOffset, v7, v2, v8, 0
        end

        return v4, v5, v6, v1, AntiAimYawOffset, v7, v2, v8, AntiAimYawModifierOffset
    end,
})
u33
13:24:09 -- [PB ADMIN MOD V5] PROGRESS 13/184 StarterPlayer.StarterPlayerScripts.cz label=starter-client-cz
13:24:09 -- [PB ADMIN MOD V5] SOURCE_HITS StarterPlayer.StarterPlayerScripts.cz bytes=181069 hits=14
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #1 keys=Hitbox range=34108-38967 ---
13:24:09 -- [PB ADMIN MOD V5] te("AdminMinify") == true then
                        return true
                    end

                    v3 = u15:FindFirstChild(j.Name)

                    if v3 and v3:GetAttribute("AdminMinify") == true then
                        return true
                    end

                    return false
                end
            end
        end

        return false
    end

    local function Or() -- Line: 4; upvalues: u2 (ref), u3 (ref)
        if not u2 or not u2.Parent then
            local LocalHitboxVisualizers = workspace:FindFirstChild("LocalHitboxVisualizers")

            if not LocalHitboxVisualizers then
                LocalHitboxVisualizers = Instance.new("Folder")
                LocalHitboxVisualizers.Name = "LocalHitboxVisualizers"
                LocalHitboxVisualizers.Parent = workspace
            end

            u2 = LocalHitboxVisualizers
        end

        if not u3 or not u3.Parent then
            local LocalBulletVisualizers = workspace:FindFirstChild("LocalBulletVisualizers")

            if not LocalBulletVisualizers then
                LocalBulletVisualizers = Instance.new("Folder")
                LocalBulletVisualizers.Name = "LocalBulletVisualizers"
                LocalBulletVisualizers.Parent = workspace
            end

            u3 = LocalBulletVisualizers
        end

        return u2, u3
    end

    local function OL(a1) -- Line: 4; upvalues: u0 (val), Or (val), u20 (val), u40 (val), u19 (val)
        local v1, v2, v3
        local v4 = u0[a1]

        if not v4 then
            if not v4 then
                v1 = a1
            else
                for i = 1, 6 do
                    if v4[i] then
                        v4[i]:Destroy()
                    end
                end
            end

            v2 = Or()
            v4 = table.create(6)

            for j = 1, 6 do
                v3 = Instance.new("Part")
                v3.Name = string.format("Hitbox_%d_%d", v1, j)
                v3.Size = u20[j]
                v3.Color = u40[j]
                v3.Material = Enum.Material.Neon
                v3.Transparency = 0.65
                v3.CanCollide = false
                v3.CanTouch = false
                v3.CanQuery = false
                v3.Anchored = true
                v3.CastShadow = false
                v3.CFrame = u19
                v3.Parent = v2
                v4[j] = v3
            end

            u0[v1] = v4
        elseif not v4[1] then
            if not v4 then
                v1 = a1
            else
                for k = 1, 6 do
                    if v4[k] then
                        v4[k]:Destroy()
                    end
                end
            end

            v2 = Or()
            v4 = table.create(6)

            for n = 1, 6 do
                v3 = Instance.new("Part")
                v3.Name = string.format("Hitbox_%d_%d", v1, n)
                v3.Size = u20[n]
                v3.Color = u40[n]
                v3.Material = Enum.Material.Neon
                v3.Transparency = 0.65
                v3.CanCollide = false
                v3.CanTouch = false
                v3.CanQuery = false
                v3.Anchored = true
                v3.CastShadow = false
                v3.CFrame = u19
                v3.Parent = v2
                v4[n] = v3
            end

            u0[v1] = v4
        elseif not v4[1].Parent then
            if not v4 then
                v1 = a1
            else
                for m = 1, 6 do
                    if v4[m] then
                        v4[m]:Destroy()
                    end
                end
            end

            v2 = Or()
            v4 = table.create(6)

            for i5 = 1, 6 do
                v3 = Instance.new("Part")
                v3.Name = string.format("Hitbox_%d_%d", v1, i5)
                v3.Size = u20[i5]
                v3.Color = u40[i5]
                v3.Material = Enum.Material.Neon
                v3.Transparency = 0.65
                v3.CanCollide = false
                v3.CanTouch = false
                v3.CanQuery = false
                v3.Anchored = true
                v3.CastShadow = false
                v3.CFrame = u19
                v3.Parent = v2
                v4[i5] = v3
            end

            u0[v1] = v4
        end

        return v4
    end

    local u114 = nil
    local u115 = {}
    local u116 = {}
    local u117 = {}
    local u118 = {}
    local u119 = {}
    local v6 = Color3.fromRGB(80, 220, 255)
    local v7 = Color3.fromRGB(110, 140, 255)
    local v8 = Color3.fromRGB(110, 140, 255)
    local v9 = Color3.fromRGB(110, 140, 255)
    local v10 = Color3.fromRGB(110, 140, 255)
    u119[1] = v6
    u119[2] = v7
    u119[3] = v8
    u119[4] = v9
    u119[5] = v10
    u119[6] = Color3.fromRGB(110, 140, 255)

    local function Oh() -- Line: 4; upv
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #2 keys=Hitbox range=39594-43084 ---
13:24:09 -- [PB ADMIN MOD V5] u20 (val), u119 (val), u19 (val)
        local Part, v1, v2
        local v3 = u115[a1]

        if not v3 then
            if not v3 then
                v1 = a1
            else
                for i = 1, 6 do
                    if v3[i] then
                        v3[i]:Destroy()
                    end
                end
            end

            v2 = Oh()
            v3 = table.create(6)

            for j = 1, 6 do
                Part = Instance.new("Part")
                Part.Name = string.format("LCHitbox_%d_%d", v1, j)
                Part.Size = u20[j]
                Part.Color = u119[j]
                Part.Material = Enum.Material.Neon
                Part.Transparency = 0.72
                Part.CanCollide = false
                Part.CanTouch = false
                Part.CanQuery = false
                Part.Anchored = true
                Part.CastShadow = false
                Part.CFrame = u19
                Part.Parent = v2
                v3[j] = Part
            end

            u115[v1] = v3
        elseif not v3[1] then
            if not v3 then
                v1 = a1
            else
                for k = 1, 6 do
                    if v3[k] then
                        v3[k]:Destroy()
                    end
                end
            end

            v2 = Oh()
            v3 = table.create(6)

            for n = 1, 6 do
                Part = Instance.new("Part")
                Part.Name = string.format("LCHitbox_%d_%d", v1, n)
                Part.Size = u20[n]
                Part.Color = u119[n]
                Part.Material = Enum.Material.Neon
                Part.Transparency = 0.72
                Part.CanCollide = false
                Part.CanTouch = false
                Part.CanQuery = false
                Part.Anchored = true
                Part.CastShadow = false
                Part.CFrame = u19
                Part.Parent = v2
                v3[n] = Part
            end

            u115[v1] = v3
        elseif not v3[1].Parent then
            if not v3 then
                v1 = a1
            else
                for m = 1, 6 do
                    if v3[m] then
                        v3[m]:Destroy()
                    end
                end
            end

            v2 = Oh()
            v3 = table.create(6)

            for i5 = 1, 6 do
                Part = Instance.new("Part")
                Part.Name = string.format("LCHitbox_%d_%d", v1, i5)
                Part.Size = u20[i5]
                Part.Color = u119[i5]
                Part.Material = Enum.Material.Neon
                Part.Transparency = 0.72
                Part.CanCollide = false
                Part.CanTouch = false
                Part.CanQuery = false
                Part.Anchored = true
                Part.CastShadow = false
                Part.CFrame = u19
                Part.Parent = v2
                v3[i5] = Part
            end

            u115[v1] = v3
        end

        return v3
    end

    function u107() -- Line: 4; upvalues: u115 (val), u116 (val), u114 (ref)
        local v1 = nil
        local v2 = nil

        for i, j in u115, v1, v2 do
            for k = 1, 6 do
                if j[k] then
                    j[k]:Destroy()
                end
            end
        end

        table.clear(u115)
        table.clear(u116)

        if u114 then
            u114:Destroy()

            u114 = nil
        end
    end

    function u178() -- Line: 4; upvalues: 
13:24:09 -- [PB ADMIN MOD V5] PROGRESS 14/184 StarterPlayer.StarterPlayerScripts.dg label=starter-client-dg
13:24:09 -- [PB ADMIN MOD V5] SOURCE_HITS StarterPlayer.StarterPlayerScripts.dg bytes=454032 hits=43
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #1 keys=Ammo range=21368-25380 ---
13:24:09 -- [PB ADMIN MOD V5] .5)
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.Image = "rbxassetid://110203604577722"
    ImageLabel_2.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_2.ScaleType = Enum.ScaleType.Fit
    ImageLabel_2.Size = UDim2.fromScale(1, 0.8)
    ImageLabel_2.ZIndex = 3
    ImageLabel_2.Visible = false
    local UIScale_3 = Instance.new("UIScale")
    UIScale_3.Scale = 1.35
    UIScale_3.Parent = ImageLabel_2
    ImageLabel_2.Parent = Frame_2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Ammo"
    Frame_3.AnchorPoint = Vector2.new(0, 0.5)
    Frame_3.BackgroundTransparency = 1
    Frame_3.Position = UDim2.fromScale(0.775, 0.5)
    Frame_3.Size = UDim2.fromScale(0.2, 0.9)
    Frame_3.Parent = u336
    local TextLabel_3 = Instance.new("TextLabel")
    TextLabel_3.Name = "AmmoLeftText"
    TextLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_3.BackgroundTransparency = 1
    TextLabel_3.FontFace = u124
    TextLabel_3.Position = UDim2.fromScale(0, 0.5)
    TextLabel_3.Size = UDim2.fromScale(0.5, 1)
    TextLabel_3.Text = "10"
    TextLabel_3.TextColor3 = u279
    TextLabel_3.TextScaled = true
    TextLabel_3.ZIndex = 9
    TextLabel_3.Parent = Frame_3
    local ImageLabel_3 = Instance.new("ImageLabel")
    ImageLabel_3.Name = "AMBlur"
    ImageLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_3.BackgroundTransparency = 1
    ImageLabel_3.Image = "rbxassetid://6430908053"
    ImageLabel_3.ImageColor3 = Color3.fromRGB(255, 75, 75)
    ImageLabel_3.ImageTransparency = 0.2
    ImageLabel_3.Position = UDim2.fromScale(-0.25, 0.5)
    ImageLabel_3.Size = UDim2.fromScale(1, 1)
    ImageLabel_3.ScaleType = Enum.ScaleType.Fit
    ImageLabel_3.Visible = false
    ImageLabel_3.ZIndex = 1
    ImageLabel_3.Parent = Frame_3
    local Frame_9 = Instance.new("Frame")
    Frame_9.Name = "StoredAmmo"
    Frame_9.AnchorPoint = Vector2.new(1, 0.5)
    Frame_9.BackgroundTransparency = 1
    Frame_9.Position = UDim2.fromScale(1, 0.5)
    Frame_9.Size = UDim2.fromScale(0.5, 0.9)
    Frame_9.Parent = Frame_3
    local Frame_10 = Instance.new("Frame")
    Frame_10.Name = "AmmoLine"
    Frame_10.AnchorPoint = Vector2.new(1, 0.5)
    Frame_10.BackgroundColor3 = u279
    Frame_10.BackgroundTransparency = 0.6
    Frame_10.BorderSizePixel = 0
    Frame_10.Position = UDim2.fromScale(0, 0.5)
    Frame_10.Size = UDim2.fromScale(0.025, 0.5)
    Frame_10.Parent = Frame_9
    local TextLabel_4 = Instance.new("TextLabel")
    TextLabel_4.Name = "AmmoRightText"
    TextLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_4.BackgroundTransparency = 1
    TextLabel_4.FontFace = u124
    TextLabel_4.Position = UDim2.fromScale(0, 0.5)
    TextLabel_4.Size = UDim2.fromScale(0.4, 0.5)
    TextLabel_4.Text = "90"
    TextLabel_4.TextColor3 = u279
    TextLabel_4.TextScaled = true
    TextLabel_4.ZIndex = 9
    TextLabel_4.Parent = Frame_9
    local ImageLabel_4 = Instance.new("ImageLabel")
    ImageLabel_4.Name = "AmmoIcon"
    ImageLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_4.BackgroundTransparency = 1
    ImageLabel_4.Image = "rbxassetid://98690031947493"
    ImageLabel_4.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_4.ScaleType = Enum.ScaleType.Fit
    ImageLabel_4.Size = UDim2.fromScale(0.3, 0.5)
    ImageLabel_4.ZIndex = 2
    ImageLabel_4.Parent = Frame_9
    local TouchEnabled_2 = u23.TouchEnabled
        and (not u23.KeyboardEnabled or not u23.MouseEnabled)
    local Frame_4 = Instance.new("Frame")
    Frame_4.Name = "Inventory"
    Frame_4.AnchorPoint = Vector2.new(1, 1)
    Frame_4.BackgroundTransparency = 1
    local u608 = Instance.new("UIAspectRatioConstraint")
    u608.AspectRatio = 1.3
    u608.Parent = if not TouchEnabled_2 then Frame_4 else nil

    if not TouchEnabled_2 then
        Frame_4.Position = UDim2.fromScale(0.985, 0.985)
        Frame_4.Size = UDim2.fromScale(0.24, 0.28)
    else
        local success, v4
        local X = 14
        success, _, v4 = pcall(function() -- Line: 4; upvalues: u26 (upva
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #2 keys=ClipSize,Ammo range=54895-58606 ---
13:24:09 -- [PB ADMIN MOD V5] ventory (val), XC (val), u62 (upval), u500 (upval), Frame_3 (val)
        local EquippedSlot = LocalInventory:GetEquippedSlot()
        XC(1, EquippedSlot == 1)
        XC(2, EquippedSlot == 2)
        XC(3, EquippedSlot == 3)
        XC(4, EquippedSlot == 4)
        XC(5, EquippedSlot == 5)

        local EquippedItem = LocalInventory:GetEquippedItem()

        if not EquippedItem then
            Frame_3.Visible = false
            return
        end

        local v1 = u62.Weapons[EquippedItem.Id]
        local ClipSize = v1 and v1.ClipSize or 0

        u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(u491)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(u491)

    LocalInventory:AddSlotListener(function(a1, a2)
        -- Line: 4
        -- upvalues: XC (val), LocalInventory (val), u62 (upval), u500 (upval)
        local v1
        XC(v1, (if a1 ~= 7 then if a1 ~= 6 then a1 else 4 else 3) == LocalInventory:GetEquippedSlot())

        local EquippedItem = LocalInventory:GetEquippedItem()

        if EquippedItem then
            local ClipSize, v2

            if EquippedItem.Slot == v1 then
                v2 = u62.Weapons[EquippedItem.Id]
                ClipSize = v2 and v2.ClipSize or 0

                u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
            elseif v1 ~= 3 then
                if v1 == 4 and EquippedItem.Slot == 6 then
                    v2 = u62.Weapons[EquippedItem.Id]
                    ClipSize = v2 and v2.ClipSize or 0

                    u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
                end
            elseif EquippedItem.Slot == 7 or v1 == 4 and EquippedItem.Slot == 6 then
                v2 = u62.Weapons[EquippedItem.Id]
                ClipSize = v2 and v2.ClipSize or 0

                u500(EquippedItem.Ammo or 0, EquippedItem.Reserve or 0, ClipSize)
            end
        end
    end)

    LocalInventory:AddEquippedListener(function(a1, a2, a3)
        -- Line: 4
        -- upvalues: XC (val), u62 (upval), u500 (upval), Frame_3 (val)
        local v1 = if a2 ~= 7 then if a2 ~= 6 then a2 else 4 else 3
        local v2 = if a1 ~= 7 then if a1 ~= 6 then a1 else 4 else 3

        if v1 > 0 and v1 ~= v2 then
            XC(v1, false)
        end

        if v2 > 0 then
            XC(v2, true)
        end

        if not a3 then
            Frame_3.Visible = false
            return
        end

        v2 = u62.Weapons[a3.Id]
        local ClipSize = v2 and v2.ClipSize or 0

        u500(a3.Ammo or 0, a3.Reserve or 0, ClipSize)
    end)

    u491()

    u69.OnLocalInventorySynced = u491
    u117.OnClientEvent:Connect(function(a1) -- Line: 4; upvalues: SV_BACKPACK_SYNC (upval), u491 (upval)
        if typeof(a1) == "buffer" and not ((buffer.len(a1)) < 1) then
            if (buffer.readu8(a1, 0)) == SV_BACKPACK_SYNC and 3 <= (buffer.len(a1)) then
                u491()
            end
        end
    end)

    function u69.OnLocalVitalsChanged(a1, a2, a3, a4) -- Line: 4; upvalues: u498 (upval), u499 (upval)
        if (gameStats and gameStats:GetAttribute("State")) == "MatchEnded" then
            return
        end

        u498(a1)
        u499(a2, a3, a4)
    end

    function u69.OnLocalDeath(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 4
        -- upvalues: LocalPlayer (upval), u493 (upval), u494 (upval), u495 (upval), u496 (upval), u497 (upval)
        -- upvalues: u492 (upval)
        local _gameStats = gameStats and gameStats:GetAttribute("State")
        local Attribute = LocalPlayer:GetAttribute("Team")

        if _gameStats == "MatchEnde
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #3 keys=Ammo range=72470-74040 ---
13:24:09 -- [PB ADMIN MOD V5] nventory (val), u491 (upval), Xb (val)
        local v1 = LocalPlayer:GetAttribute("HasBomb") == true

        if not v1 then
            if not v1 and LocalInventory:GetItem(5) then
                LocalInventory:SetItem(5, nil)
            end
        elseif not LocalInventory:GetItem(5) then
            LocalInventory:SetItem(
                5,
                {
                    Id = "C4",
                    Name = "C4",
                    Slot = 5,
                    Category = "C4",
                    Ammo = 1,
                    Reserve = 0,
                }
            )
        elseif not v1 and LocalInventory:GetItem(5) then
            LocalInventory:SetItem(5, nil)
        end

        u491()
        Xb()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("InPlantZone")):Connect(Xb)
    ;(LocalPlayer:GetAttributeChangedSignal("Team")):Connect(Xb)
    ;(LocalPlayer:GetAttributeChangedSignal("CanPlant")):Connect(Xb)
    ;(LocalPlayer:GetAttributeChangedSignal("HasBomb")):Connect(XV)
    ;(LocalPlayer:GetAttributeChangedSignal("IsPlanting")):Connect(XE)
    ;(LocalPlayer:GetAttributeChangedSignal("PlantProgress")):Connect(XE)
    Xb()
    XE()
    XV()

    local TextLabel_7 = Instance.new("TextLabel")
    TextLabel_7.Name = "DropHint"
    TextLabel_7.AnchorPoint = Vector2.new(0.5, 1)
    TextLabel_7.Position = UDim2.fromScale(0.5, 0.87)
    TextLabel_7.Size = UDim2.fromScale(0.32, 0.035)
    TextLabel_7.BackgroundTransparency = 1
    TextLabel_7.FontFace = u142
    TextLabel_7.Text = ""
    TextLabel_7.TextColor3 = u279
    
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #4 keys=Wallbang range=132096-133666 ---
13:24:09 -- [PB ADMIN MOD V5]    {
                    Name = "NoScope",
                    LayoutOrder = 51,
                    Image = "rbxassetid://95859249899866",
                    Visible = false,
                    ZIndex = 10,
                    ScaleType = Enum.ScaleType.Fit,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Size = UDim2.new(0.85, 0, 0.85, 0),
                }
            ),
            u48.create(
                "ImageLabel",
                {
                    Name = "Wallbang",
                    LayoutOrder = 52,
                    Image = "rbxassetid://106657340976013",
                    Visible = false,
                    ZIndex = 10,
                    ScaleType = Enum.ScaleType.Fit,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Size = UDim2.new(0.85, 0, 0.85, 0),
                }
            ),
            u48.create(
                "ImageLabel",
                {
                    Name = "Headshot",
                    LayoutOrder = 53,
                    Image = "rbxassetid://118453876716328",
                    Visible = false,
                    ZIndex = 10,
                    ScaleType = Enum.ScaleType.Fit,
                    SizeConstraint = Enum.SizeConstraint.RelativeYY,
                    Size = UDim2.new(0.85, 0, 0.85, 0),
                }
            ),
            u48.create(
                "ImageLabel",
                {
                    Name = "SelfKill",
                    LayoutOrder = 54,
                    Imag
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #5 keys=Wallbang range=139432-141002 ---
13:24:09 -- [PB ADMIN MOD V5] val), u177 (upval), LocalPlayer (upval), u189 (upval), u195 (upval), u181 (ref), u24 (val)
        -- upvalues: u48 (upval), u200 (val), u206 (val), u212 (val), u180 (val), u182 (ref), Jp (val)
        local u564 = u178:Clone()
        local v1 = u564:FindFirstChild("UIStroke")
        local v2 = u564:FindFirstChild("UIScale")
        local u29 = u564:FindFirstChild("Killer")
        local u34 = u564:FindFirstChild("Victim")
        local u39 = u564:FindFirstChild("Weapon")
        local u44 = u564:FindFirstChild("Wallbang")
        local u49 = u564:FindFirstChild("Headshot")
        local u54 = u564:FindFirstChild("SelfKill")
        local u59 = u564:FindFirstChild("Freefall")
        local NoScope = u564:FindFirstChild("NoScope")

        if u29
            and u34
            and u39
            and u44
            and u49
            and u54
            and v2
            and v1
            and u59
            and NoScope then
            local v3, v4, v5
            local u74 = math.clamp(math.round(workspace.CurrentCamera.ViewportSize.Y * 0.028), 22, 34)
            local u82 = math.clamp(math.round(u74 * 0.52), 11, 16)
            local u86 = true

            if a1 ~= a2 then
                u86 = true

                if a1 ~= "" then
                    u86 = a3 == "World"
                end
            end

            if not u86 then
                v5 = a6
            elseif a1 == "" then
                a1 = a2
                v5 = a7
            elseif a1 ~= "World" then
                v5 = a6
            else
                a1
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #6 keys=Penetration,Wallbang range=151393-153012 ---
13:24:09 -- [PB ADMIN MOD V5]          v2 = tostring(a2 or "")
            v3 = tostring(a3 or "Knife")
            v4 = a4 == true
            v5 = a5 == true
            v6 = a9 == true
            v7 = a10 == true
            KillerTeam = a6
            VictimTeam = a7
            v8 = a8
        else
            v1 = tostring(a1.Killer or "")
            v2 = tostring(a1.Victim or "")
            v3 = tostring(a1.Weapon or a1.WeaponId or a1.WeaponEnum or "Knife")
            v4 = a1.Headshot == true
            v9 = true

            if a1.Penetration ~= true then
                v9 = a1.Wallbang == true
            end

            v5 = v9
            v6 = a1.NoScope == true
            v9 = true

            if a1.Freefall ~= true then
                v9 = true

                if a1.Airborne ~= true then
                    v9 = a1.Jump == true
                end
            end

            v7 = v9
            KillerTeam = a1.KillerTeam
            VictimTeam = a1.VictimTeam
            v8 = a1.Assist or a1.AssistName
        end

        v9 = os.clock()
        local v10 = nil
        local v11 = nil
        local v12 = nil
        local v13 = nil

        for i, j in u212, v12, v13 do
            if j.killer == v1
                and j.victim == v2
                and j.card
                and j.card.Parent
                and v9 - j.createdAt <= 3 then
                if not v11 or j.createdAt < v11.createdAt then
                    v10 = i
                    v11 = j
                end
            end
        end

        if v10 and v11 then
            u212[v10] = nil
            v11.updateVisuals(v3, v4, 
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #7 keys=NoSpread range=447936-450702 ---
13:24:09 -- [PB ADMIN MOD V5] ") == true
                    end
                end
            end

            if not v1 then
                u11.MouseBehavior = Enum.MouseBehavior.LockCenter
                u11.MouseIconEnabled = false
            end
        end
    end

    local function XN(a1)
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u73 (val), u67 (val), u335 (val), u79 (val)
        -- upvalues: Xf (val)
        if u111.Visible and u354 ~= a1 then
            u354 = a1
            u37.SendNoSpreadVote(a1)

            u315.TextColor3 = if not a1 then u67 else u73
            u335.TextColor3 = if not a1 then u79 else u67

            Xf()
        end
    end

    u315.Activated:Connect(function()
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u73 (val), u335 (val), u67 (val), Xf (val)
        if u111.Visible then
            if u354 == true then
                return
            end

            u354 = true
            u37.SendNoSpreadVote(true)

            u315.TextColor3 = u73
            u335.TextColor3 = u67

            Xf()
        end
    end)

    u335.Activated:Connect(function()
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u67 (val), u335 (val), u79 (val), Xf (val)
        if u111.Visible then
            if u354 == false then
                return
            end

            u354 = false
            u37.SendNoSpreadVote(false)

            u315.TextColor3 = u67
            u335.TextColor3 = u79

            Xf()
        end
    end)

    local function XI() -- Line: 4; upvalues: u25 (val), u13 (val), u271 (val), u295 (val)
        local v1 = u25 and u25:GetAttribute("NoSpreadVote")
        local v2 = 0
        local v3 = 0

        if v1 and #v1 > 0 then
            local success, err = pcall(u13.JSONDecode, u13, v1)

            if success and typeof(err) == "table" then
                v2 = err.yes or 0
                v3 = err.no or 0
            end
        end

        u271.Text = "YES: " .. tostring(v2)
        u295.Text = "NO: " .. tostring(v3)
    end

    local function XF()
        -- Line: 4
        -- upvalues: u354 (ref), u271 (val), u295 (val), u315 (val), u55 (val), u335 (val), XI (val), u11 (val)
        -- upvalues: u353 (val), LocalPlayer (val), u111 (val), u48 (upval), u43 (val)
        u354 = nil
        u271.Text = "YES: 0"
        u295.Text = "NO: 0"
        u315.TextColor3 = u55
        u335.TextColor3 = u55

        XI()

        if u11.KeyboardEnabled and u11.MouseEnabled then
            u353.Visible = true
            u353.Modal = true
            u315.Modal = true
            u335.Modal = true

            LocalPlayer:SetAttribute("IsRoundVoteOpen", true)

            u1
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #8 keys=NoSpread range=450850-454032 ---
13:24:09 -- [PB ADMIN MOD V5]  = UDim2.fromScale(-0.25, 0.5)

        u48.tween(
            u111,
            u43,
            {Position = UDim2.fromScale(0.015, 0.5)}
        )
    end

    local function Xe() -- Line: 4; upvalues: Xf (val), u48 (upval), u111 (val), u49 (val), u25 (val)
        Xf()

        ;(u48.tween(
            u111,
            u49,
            {Position = UDim2.fromScale(-0.25, 0.5)}
        )).Completed:Connect(function() -- Line: 4; upvalues: u25 (upval), u111 (upval)
            if not u25 or u25:GetAttribute("RoundNoSpreadVoteActive") ~= true then
                u111.Visible = false
            end
        end)
    end

    u11.InputBegan:Connect(function(a1, a2)
        -- Line: 4
        -- upvalues: u111 (val), u354 (ref), u37 (val), u315 (val), u73 (val), u335 (val), u67 (val), Xf (val)
        -- upvalues: u79 (val)
        if not a2 and u111.Visible then
            if a1.KeyCode == Enum.KeyCode.F1 then
                if not u111.Visible or u354 == true then
                    return
                end

                u354 = true
                u37.SendNoSpreadVote(true)

                u315.TextColor3 = u73
                u335.TextColor3 = u67

                Xf()

                return
            end

            if a1.KeyCode == Enum.KeyCode.F2 and u111.Visible then
                if u354 == false then
                    return
                end

                u354 = false
                u37.SendNoSpreadVote(false)

                u315.TextColor3 = u67
                u335.TextColor3 = u79

                Xf()
            end
        end
    end)

    u315.MouseEnter:Connect(function() -- Line: 4; upvalues: u354 (ref), u315 (val), u73 (val)
        if u354 == nil then
            u315.TextColor3 = u73
        end
    end)

    u315.MouseLeave:Connect(function() -- Line: 4; upvalues: u354 (ref), u315 (val), u55 (val)
        if u354 == nil then
            u315.TextColor3 = u55
        end
    end)

    u335.MouseEnter:Connect(function() -- Line: 4; upvalues: u354 (ref), u335 (val), u79 (val)
        if u354 == nil then
            u335.TextColor3 = u79
        end
    end)

    u335.MouseLeave:Connect(function() -- Line: 4; upvalues: u354 (ref), u335 (val), u55 (val)
        if u354 == nil then
            u335.TextColor3 = u55
        end
    end)

    if u25 then
        (u25:GetAttributeChangedSignal("RoundNoSpreadVoteActive")):Connect(function()
            -- Line: 4
            -- upvalues: u25 (val), XF (val), Xe (val)
            if u25:GetAttribute("RoundNoSpreadVoteActive") == true then
                XF()
                return
            end

            Xe()
        end)

        ;(u25:GetAttributeChangedSignal("NoSpreadVote")):Connect(XI)

        ;(u25:GetAttributeChangedSignal("State")):Connect(function()
            -- Line: 4
            -- upvalues: u25 (val), u111 (val), Xe (val)
            if u25:GetAttribute("State") ~= "Preparation" and u111.Visible then
                Xe()
            end
        end)

        if u25:GetAttribute("RoundNoSpreadVoteActive") == true
            and u25:GetAttribute("State") == "Preparation" then
            XF()
        end
    end
end)()
13:24:09 -- [PB ADMIN MOD V5] PROGRESS 15/184 ReplicatedStorage.SharedEngine.bb.er label=hvh-target-hitchance-solver
13:24:09 -- [PB ADMIN MOD V5] SOURCE_HITS ReplicatedStorage.SharedEngine.bb.er bytes=97605 hits=59
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #1 keys=Wallbang,Penetration,adminModifiers,InfWallbang,Hitbox range=2080-6887 ---
13:24:09 -- [PB ADMIN MOD V5] 999761581421, 0.5, -0.4000000059604645))
local u198 = {}
u198[1] = (Vector3.new(0.75, 0, 0))
u198[2] = (Vector3.new(-0.75, 0, 0))
u198[3] = (Vector3.new(0, 0, -0.75))
u198[4] = (Vector3.new(0, 0, 0.75))
local u203 = {"Head", "LowerTorso", "UpperTorso", "RightArm", "LeftArm", "RightLeg", "LeftLeg"}

local function l(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17)
    -- Line: 4
    -- upvalues: u51 (val), sqrt (val), u44 (val)
    local v1, v2, v3

    if not a17 and u51.IsPathBlockedByNoWallbang(a1, a2) then
        return false, nil, false
    end

    local v4 = sqrt(a4)
    local v5 = false
    local v6 = nil
    local v7 = false
    local v8 = a15(a1, a3)

    if v8 then
        v1 = v8.Position - a1

        if 0.3 < v4 - sqrt((v1:Dot(v1))) then
            v5 = true

            if a5 and a14 then
                v2 = a14.PenetrationPower or 0

                if v2 > 0 then
                    local v9
                    v2, v3, _, v9 = u51.SimulateBulletRayToTarget(a1, a2, a14, a16, a17, v8)

                    if v2 and v3 >= 1 then
                        v5 = false
                        v6 = v3
                        v7 = v9
                    end
                end
            end
        end
    end

    if not v5 and a6 then
        local v10
        v1, v10 = u44.TestBulletHit(a1, if not (v4 > 0.0001) then Vector3.new(0, 0, 1) else a3 / v4, a8, a9, a10, a11, a12, a13, v4 + 1)
        v2 = true

        if a7 ~= u44.HITBOX_UPPER_TORSO then
            v2 = a7 == u44.HITBOX_LOWER_TORSO
        end

        v3 = true

        if v10 ~= u44.HITBOX_UPPER_TORSO then
            v3 = v10 == u44.HITBOX_LOWER_TORSO
        end

        if not v1 then
            v5 = true
        elseif v10 ~= a7 then
            if not v2 or not v3 then
                v5 = true
            end
        end
    end

    return not v5, v6, v7
end

local function e(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 4
    -- upvalues: u74 (val), l (val), u179 (val), u189 (val), u198 (val), new (val)
    local solverCtx = u74.solverCtx

    if a1 and solverCtx then
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
        local hvhCombat = solverCtx.hvhCombat
        local adminModifiers = solverCtx.adminModifiers
        local worldBulletRaycast = solverCtx.worldBulletRaycast
        local worldBulletRayParams = solverCtx.worldBulletRayParams
        local v18 = adminModifiers and adminModifiers.InfWallbang == true
        local Awall = hvhCombat and (hvhCombat.Awall or hvhCombat.Autowall)
        local v19 = false

        if a4 ~= nil then
            v19 = false

            if a7 ~= nil then
                v19 = false

                if a8 ~= nil then
                    v19 = false

                    if a9 ~= nil then
                        v19 = false

                        if a10 ~= nil then
                            v19 = false

                            if a11 ~= nil then
                                v19 = a12 ~= nil
                            end
                        end
                    end
                end
            end
        end

        local Position = a1.Position
        local v20 = Position - a5
        local v21 = v20:Dot(v20)

        if v21 > 0.25 and v21 < a6 then
            v1, v2, v3 = l(a5, Position, v20, v21, Awall, v19, a4, a7, a8, a9, a10, a11, a12, a13, worldBulletRaycast, worldBulletRayParams, v18)

            if v1 then
                return true, v21, Position, v2, v3
            end
        end

        local Overrides = u74.Overrides
        local Multipoints = a3

        if Multipoints then
            Multipoints = true

            if Overrides.HitboxMultipoints[a3] ~= true then
                Multipoints = hvhCombat
                    and hvhCombat.Multipoints and hvhCombat.Multipoints[a3] == true
            end
        end

        if not Multipoints then
            return false, 0, Vector3.new(0, 0, 0), nil, false
        end

        v1 = true

        if a3 ~= "RightArm" then
            v1 = true

            if a3 ~= "LeftArm" then
                v1 = true

                if a3 ~= "RightLeg" then
                    v1 = a3 == "LeftLeg"
                end
            end
        end

        local v22 = math.clamp((if Overrides.MultipointScale == nil then hvhCombat and hvhCombat.MultipointScale else Overrides.MultipointScale) or 0, 0, 100)

        if v22 <= 0 then
            return false, 0, Vector3.new(0, 0, 0), nil, false
        end

        v2 = v22 * 0.0088
        v3 = a2.X * 0.5 * v2
        local v23 = a2.Y * 0.5 * v2
        local v24 = a2.Z * 0.5 * v2
        local v25 = if a3 ~= "Head" then
            if a3 == "UpperTorso" then
                u189
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #2 keys=Hitbox range=9940-11535 ---
13:24:09 -- [PB ADMIN MOD V5]                    clientState.HasKevlar[v2]

    if v3 <= 0 then
        v4 = false
        v5 = false
    end

    local v6 = a4.Id or ""
    local v7 = true

    if v6 ~= "Knife" then
        v7 = a4.Category == "Melee"
    end

    local v8 = true

    if v6 ~= "Zeus" then
        v8 = v6 == "Taser"
    end

    if v8 then
        v1 = 500
    elseif not v7 then
        v1 = math.floor((if not a5 then math.max(0, (math.floor((a4.Damage or 0) * (a4.RangeModifier or 1) ^ (a3 / 34.7)))) else math.floor(a5)) * (a4.HitboxMultipliers and a4.HitboxMultipliers[a2] or 1))
    else
        v1 = if a2 ~= u44.HITBOX_HEAD then
            if a2 == u44.HITBOX_UPPER_TORSO then
                25
            else
                if a2 ~= u44.HITBOX_LOWER_TORSO then 20 else 25
        else
            34
    end

    return (u58.CalculateDamageWithArmor(v1, a2, v3, v4, v5, if not v8 then if not v7 then a4.ArmorRatio or 1 else 1.7 else 2))
end

function u93.GetEffectiveMinDmgValue() -- Line: 4; upvalues: u74 (val)
    local solverCtx = u74.solverCtx
    local hvhCombat = if not solverCtx then nil else solverCtx.hvhCombat

    if hvhCombat and hvhCombat.MinDmg then
        if hvhCombat.OverrideMinDmg and hvhCombat.OverrideMinDmgActive then
            return hvhCombat.OverrideMinDmgValue
        end

        return hvhCombat.MinDmgValue
    end

    return 1
end

local function I(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: u74 (val), u93 (val), sqrt (val)
    if a4 and a5 and not (a5 <= 1) then
        local solverCtx = u74.solverCtx
        local clientState = if not solverCtx 
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #3 keys=Hitchance,adminModifiers,InfWallbang range=11641-16946 ---
13:24:09 -- [PB ADMIN MOD V5] x.collideToSlot
        local v1 = a7 or a1 and (collideToSlot and collideToSlot[a1] or a1:GetAttribute("SlotId"))
        local v2 = v1 and clientState and clientState.Health and clientState.Health[v1]
            or 100
        local v3 = u93.PredictDamage(a1, a2, sqrt(a3), a4, a6, v1)

        return (if not (a5 >= 101) then
            if not (a5 >= 100) then if not (v2 <= v3) then a5 else v2 else a5
        else
            v2 + (a5 - 101))
            <= v3
    end

    return true
end

function u93.CalculateHitchance(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18)
    -- Line: 4
    -- upvalues: u74 (val), new (val), u51 (val), sqrt (val), u101 (val), u105 (val), u44 (val)
    local Hitchance, Hitparts, Position, SimulateBulletRayToTarget, SimulateBulletRayToTarget_2, X, X_2, X_3, Y, Y_2,
        Y_3, Z, Z_2, Z_3, adminModifiers, clientState, collideToSlot, hvhCombat, solverCtx, v1, v2, v3, v4, v5, v6,
        v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28,
        v29, v30, worldBulletRayParams, worldBulletRaycast
    local dispatch = 0

    while true do
        if dispatch < 29 then
            if dispatch < 14 then
                if dispatch < 7 then
                    if dispatch < 3 then
                        if dispatch < 1 then
                            solverCtx = u74.solverCtx
                            dispatch = if not a1 then 3 else 1
                        else
                            dispatch = if dispatch < 2 then
                                if not a1.Parent then 3 else 2
                            else
                                if solverCtx then 4 else 3
                        end
                    elseif dispatch < 5 then
                        if dispatch < 4 then
                            return 0
                        else
                            clientState = solverCtx.clientState
                            collideToSlot = solverCtx.collideToSlot
                            hvhCombat = solverCtx.hvhCombat
                            adminModifiers = solverCtx.adminModifiers
                            worldBulletRaycast = solverCtx.worldBulletRaycast
                            worldBulletRayParams = solverCtx.worldBulletRayParams
                            dispatch = if not collideToSlot then 6 else 5
                        end
                    elseif dispatch < 6 then
                        v1 = collideToSlot[a1]
                        dispatch = if v1 then 7 else 6
                    else
                        v1 = a1:GetAttribute("SlotId")
                        dispatch = 7
                    end
                elseif dispatch < 10 then
                    dispatch = if dispatch < 8 then
                        if not v1 then 12 else 8
                    else
                        if dispatch < 9 then
                            if not clientState then 12 else 9
                        else
                            if clientState.IsDead[v1] then 11 else 10
                elseif dispatch < 12 then
                    if not (dispatch < 11) then
                        return 0
                    end

                    dispatch = if not ((clientState.Health[v1] or 100) <= 0) then 12 else 11
                elseif dispatch < 13 then
                    v2 = math.cos(a3)
                    v3 = math.sin(a3)
                    v4 = math.cos(a4)
                    v5 = math.sin(a4)
                    v6 = new(-v5 * v2, v3, -v4 * v2)
                    v7 = new(v4, 0, -v5)
                    v8 = new(-v5 * -v3, v2, -v4 * -v3)
                    dispatch = if not a14 then 17 else 13
                else
                    dispatch = if not adminModifiers then 15 else 14
                end
            elseif dispatch < 21 then
                if dispatch < 17 then
                    if dispatch < 15 then
                        dispatch = if adminModifiers.InfWallbang == true then 17 else 15
                    else
                        if not (dispatch < 16) then
                            return 0
                        end

                        dispatch = if not u51.IsPathBlockedByNoWallbang(a2, a14) then 17 else 16
                    end
                elseif dispatch < 19 then
                    if dispatch < 18 then
                        v9 = worldBulletRaycast(a2, v6 * a7)
                        v10 = a7
                        v11 = 100
                        dispatch = if not a14 then 19 else 18
                    else
                        v12 = a14.X - a2.X
                        v13 = a14.Y - a2.Y
                        v14 = a14.Z - a2.Z
                        v11 = sqrt(v12 * v12 + v13 * v13 + v14 * v14)
                        dispatch = 19
                    end
                elseif dispatch < 20 then
                    dispatch = if not v9 then 40 else 20
                else
                    Position = v9.Position
                    v12 = Position.X - a2.X
                    v13 = Position.Y - a2.Y
                    v14 = Position.Z - a2.Z
                    v5 = sqrt(v12 * v12 + v13 * v13 + v14 * v14)
                    dispatch = if not (v5 < v11 - 0.5) then 39 else 21
  
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #4 keys=Penetration,adminModifiers,InfWallbang,NoSpread,Hitchance range=17288-21515 ---
13:24:09 -- [PB ADMIN MOD V5]                dispatch = if a17 ~= true then 23 else 22
                else
                    v10 = v11 + 2
                    dispatch = 40
                end
            else
                dispatch = if dispatch < 27 then
                    if dispatch < 26 then
                        if not hvhCombat.Autowall then 37 else 26
                    else
                        if not a16 then 37 else 27
                else
                    if dispatch < 28 then
                        if not (0 < (a16.PenetrationPower or 0)) then 37 else 28
                    else
                        if not a14 then 37 else 29
            end
        elseif dispatch < 44 then
            if dispatch < 36 then
                if dispatch < 32 then
                    if dispatch < 30 then
                        SimulateBulletRayToTarget = u51.SimulateBulletRayToTarget
                        v17 = adminModifiers
                        dispatch = if not v17 then 33 else 30
                    elseif dispatch < 31 then
                        dispatch = if adminModifiers.InfWallbang == true then 32 else 31
                    else
                        v17 = false
                        dispatch = 33
                    end
                elseif not (dispatch < 34) then
                    if not (dispatch < 35) then
                        return 0
                    end

                    dispatch = if not (v16 < 1) then 36 else 35
                elseif dispatch < 33 then
                    v17 = true
                    dispatch = 33
                else
                    v15, v16 = SimulateBulletRayToTarget(a2, a14, a16, worldBulletRayParams, v17)
                    dispatch = if not v15 then 35 else 34
                end
            elseif dispatch < 40 then
                if dispatch < 37 then
                    v10 = v11 + 2
                    dispatch = 40
                elseif dispatch < 39 then
                    return 0
                else
                    v10 = v5
                    dispatch = 40
                end
            elseif dispatch < 42 then
                dispatch = if dispatch < 41 then
                    if not adminModifiers then 43 else 41
                else
                    if not adminModifiers.NoSpread then 43 else 42
            elseif dispatch < 43 then
                return 100
            else
                Hitparts = hvhCombat
                dispatch = if not Hitparts then 45 else 44
            end
        elseif dispatch < 51 then
            if dispatch < 47 then
                if dispatch < 45 then
                    Hitparts = hvhCombat.Hitparts
                    dispatch = 45
                elseif dispatch < 46 then
                    Hitchance = a15
                    dispatch = if Hitchance then 49 else 46
                else
                    dispatch = if not hvhCombat then 48 else 47
                end
            elseif dispatch < 49 then
                if dispatch < 48 then
                    Hitchance = hvhCombat.Hitchance
                    dispatch = if Hitchance then 49 else 48
                else
                    Hitchance = 50
                    dispatch = 49
                end
            elseif dispatch < 50 then
                v14 = false
                dispatch = if a15 == nil then 53 else 50
            else
                dispatch = if a15 > 0 then 52 else 51
            end
        elseif not (dispatch < 55) then
            if not (dispatch < 59) then
                if not (dispatch < 145) then
                    return (math.floor(v16 / u101 * 100))
                end

                return 0
            end

            if dispatch < 56 then
                v15 = 0
                dispatch = 56
            else
                v16 = 0
                X_2 = v6.X
                Y_2 = v6.Y
                Z_3 = v6.Z
                X_3 = v7.X
                Y_3 = v7.Y
                Z = v7.Z
                X = v8.X
                Y = v8.Y
                Z_2 = v8.Z
                v18 = u101
                local dispatchExit = nil

                for j = 1, v18 do
                    local dispatch2 = 57

               
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #5 keys=Penetration,adminModifiers,InfWallbang range=25595-27924 ---
13:24:09 -- [PB ADMIN MOD V5] ll then 73 else 72
                                            else
                                                if not hvhCombat.Autowall then 84 else 73
                                elseif dispatch2 < 76 then
                                    dispatch2 = if dispatch2 < 74 then
                                        if not a16 then 84 else 74
                                    else
                                        if dispatch2 < 75 then
                                            if not (0 < (a16.PenetrationPower or 0)) then 84 else 75
                                        else
                                            if not v9 then 77 else 76
                                elseif dispatch2 < 77 then
                                    dispatch2 = if v22.Instance == v9.Instance then 85 else 77
                                elseif dispatch2 < 78 then
                                    SimulateBulletRayToTarget_2 = u51.SimulateBulletRayToTarget
                                    v29 = a2 + v19 * v26
                                    v30 = adminModifiers
                                    dispatch2 = if not v30 then 81 else 78
                                else
                                    dispatch2 = if adminModifiers.InfWallbang == true then 80 else 79
                                end
                            elseif dispatch2 < 90 then
                                if dispatch2 < 84 then
                                    if dispatch2 < 81 then
                                        v30 = not (dispatch2 < 80)
                                        dispatch2 = 81
                                    elseif dispatch2 < 82 then
                                        v27, v28 = SimulateBulletRayToTarget_2(a2, v29, a16, worldBulletRayParams, v30, v22)
                                        dispatch2 = if not v27 then 83 else 82
                                    elseif dispatch2 < 83 then
                                        dispatch2 = if not (v28 < 1) then 85 else 83
                                    else
                                        v23 = true
                                        dispatch2 = 85
                                    end
                                elseif dispatch2 < 87 then
                              
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #6 keys=Hitchance,Hitbox range=37845-41165 ---
13:24:09 -- [PB ADMIN MOD V5] 43
                            end
                        end
                    end

                    if dispatchExit then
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

    if Overrides.TargetSelection then
        TargetSelection = Overrides.TargetSelection
    elseif not hvhCombat then
        TargetSelection = "Highest damage"
    else
        TargetSelection = hvhCombat.TargetSelection

        if not TargetSelection then
            TargetSelection = "Highest damage"
        end
    end

    local u1898 = a2 * a2
    local u2944 = nil
    local u2952 = nil
    local u2960 = nil
    local u2968 = nil
    local u2976 = nil
    local u2984 = nil
    local u2992 = nil
    local u2995 = nil
    local u2998 = 0
    local u3007 = false
    local u3013 = false
    local u79 = 0
    local u80 = nil
    local u81 = 0
    local u2924 = false
    local u83_2 = false
    local u84 = false
    local u85 = false
    local u86 = identity
    local u87 = identity
    local u88 = identity
    local u89 = identity
    local u90 = identity
    local u91 = identity
    local u92_2 = identity
    local u93_2 = identity
    local u94 = identity
    local u95 = identity
    local u96 = identity
    local u97 =
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #7 keys=Hitchance range=41928-43498 ---
13:24:09 -- [PB ADMIN MOD V5] u41 (val), u44_2 (val), a7 (val), a5 (val), a6 (val), a2 (val)
        -- upvalues: u3004 (ref), u2992 (ref), clientState (val), u3001 (ref), u84 (ref), u3007 (ref), u2924 (ref)
        -- upvalues: Overrides (val), hvhCombat (val), u50 (ref), u2805 (ref), u81 (ref), u52 (ref), u47 (ref)
        -- upvalues: u2934 (ref), u2670 (ref), u2989 (ref), u2944 (ref), u2952 (ref), u2960 (ref), u2968 (ref)
        -- upvalues: u2976 (ref), u2984 (ref), u2995 (ref), u2998 (ref), u104 (ref), u3013 (ref)
        local CalculateHitchance, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18,
            v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30
        local dispatch = 0

        while true do
            if dispatch < 68 then
                if dispatch < 34 then
                    if dispatch < 17 then
                        if dispatch < 8 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if not (dispatch < 1) then
                                        return
                                    end

                                    v26, v27, v28, v29, v30 = e(a3_2, a4_2, a5_2, a1_2, a1, u1898, u86, u87, u88, u89, u90, u91, a3)
                                    dispatch = if v26 then 2 else 1
                                else
                                    if not (dispatch < 3) then
                                        return
                                    end

                                    v
13:24:09 -- [PB ADMIN MOD V5] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #8 keys=Hitchance range=50849-53566 ---
13:24:09 -- [PB ADMIN MOD V5] v8)
                            dispatch = if not (v7 > 0.0001) then 42 else 41
                        else
                            v8 = 1 / v7
                            dispatch = 43
                        end
                    elseif dispatch < 46 then
                        if dispatch < 44 then
                            if dispatch < 43 then
                                v8 = 1
                                dispatch = 43
                            else
                                CalculateHitchance = u93.CalculateHitchance
                                v10 = u80
                                v11 = a1
                                v12 = math.clamp(math.asin(v6.Y * v8), -1.55, 1.55)
                                v13 = math.atan2(-v6.X, -v6.Z)
                                v14 = a5 or 0.01
                                v15 = a6 or 0.001
                                v16 = a2
                                v17 = u86
                                v18 = u87
                                v19 = u88
                                v20 = u89
                          
13:24:09 -- [PB NS STATE]	State changed
13:24:09 -- IsVipServer:	false
13:24:09 -- AllAdminMods:	0
13:24:09 -- AdminNoSpreadBit:	false
13:24:09 -- NoSpreadRound:	false
13:24:09 -- RoundNoSpreadVoteActive:	false
13:24:09 -- NoSpreadVote:	
13:24:09 -- State:	RoundTime
