12:33:30 -- [PB SPREAD STATE]	========== START ==========
12:33:30 -- [PB SPREAD STATE]	candidateScripts=246	loadedModulesOK=true	loadedModules=213
12:33:30 -- [PB SPREAD STATE]	targets: full cf state + all game-owned NoSpread / shot / remote callsites
12:33:30 -- [PB SPREAD STATE]	TARGET_CF	StarterPlayer.StarterPlayerScripts.cf	decompiling
12:33:31 -- [PB SPREAD STATE]	CF_SOURCE	bytes=871620
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=1 offset=21833 range=20733-22933 -----
12:33:31 -- [PB SPREAD STATE]	     if u1934 and u1934.SendSetKarambit then
            u1934.SendSetKarambit(v1)
        end

        if u67 and u68 then
            local EquippedItem = u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Knife" then
                if u69 and u1887 then
                    u1887(u69, "Knife")
                end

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
            BAimMode = "
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=3 offset=57208 range=56108-58308 -----
12:33:31 -- [PB SPREAD STATE]	Anim("Idle")

do
    local v19 = if not u17.Butterfly then
        if not u17.Karambit then "KnifeHold" else "KarambitHold"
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

    
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=5 offset=306017 range=304917-307117 -----
12:33:31 -- [PB SPREAD STATE]	cal v10 = {damage = 0, id = v9}
                    v10.tick = v4 or v6 and v6.tick or 0
                    v10.target = v1
                    v10.player = v3
                    v10.hitbox = v8
                    v10.hitbox_id = v2
                    v10.hitchance = v5 and v5 > 0 and v5 or v6 and v6.hitchance or 0
                    v10.reason = v7
                    v10.resolved_yaw = v6 and v6.resolved_yaw or 0

                    FireAimbotEvent("aim_miss", v10)
                end
            end
        )

        u1452.RegisterHandler(
            SV_BULLET_IMPACT,
            function(a1, a2) -- Line: 4; upvalues: ReadBulletImpact (val), u1982 (upval)
                if a2 < 15 then
                    return
                end

                local v1, v2, v3, v4, v5 = ReadBulletImpact(a1)

                if u1982 and u1982.CorrectBulletImpact then
                    u1982.CorrectBulletImpact(v1, v2, v3, v4, v5)
                end
            end
        )
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), u1452 (val), u2818 (ref), u3070 (val), u2085 (val), LocalPlayer (val), u2752 (val)
        -- upvalues: u2864 (ref), u1934 (val), u2887 (ref), u2980 (ref), u3002 (ref), u3024 (ref)
        local bs = require(u1748:WaitForChild("bs"))
        local db = require(u1748:WaitForChild("db"))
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
     
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=6 offset=312678 range=311578-313778 -----
12:33:31 -- [PB SPREAD STATE]	      if _Window.OnShareCodeUpdated then
                                    pcall(_Window.OnShareCodeUpdated, v4)
                                end
                            end
                        end
                    end

                    if _Window.OnConfigListUpdated then
                        pcall(_Window.OnConfigListUpdated)
                    end
                end
            end
        )

        u1452.RegisterHandler(
            SV_SYNC_CROSSHAIR,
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
            function(a1, a2) -- Line: 4; upvalues: Rea
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=16 offset=317361 range=316261-318461 -----
12:33:31 -- [PB SPREAD STATE]	34.SendPingReport then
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
        -- upvalues: u2316 (val), u1793 (ref), u2224 (val), u3211 (val), u1266 (val), u69 (ref), u1887 (ref)
        -- upvalues: u2010 (val), u2109 (val), u2510 (ref), u1982 (val), u1301 (ref), u1305 (ref), u1303 (ref)
        -- upvalues: u1296 (ref), u1297 (ref), u1298 (ref), u2538 (ref), u1313 (ref), u1314 (ref), u1315 (ref)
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


12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=17 offset=333049 range=331949-334149 -----
12:33:31 -- [PB SPREAD STATE]	 camYaw = function() -- Line: 4; upvalues: u1310 (upval)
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

        u17.GetEffectiveMinDmg = GetEffectiveMinDmgValue

        local function Ye(a1) -- Line: 4; upvalues: u17 (upval), u2316 (upval), u1793 (upval), u2224 (upval)
            local v1 = u17
            local v2 = v1 and v1.DoubleTap == true
            local v3 = v1 and v1.DoubleTapActive == true
            local v4, v5, v6 = u2316.GetDTStats()
            local DoubleTapRechargeCooldownTicks = v1 and v1.DoubleTapRechargeCooldownTicks or 0

            if u1793 then
                return false
            end

            if v1
                and v2
                and v3
     
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=19 offset=344240 range=343140-345340 -----
12:33:31 -- [PB SPREAD STATE]	dispatch = if not v58 then 27 else 26
                                end
                            elseif dispatch < 39 then
                                if dispatch < 32 then
                                    if dispatch < 29 then
                                        if dispatch < 27 then
                                            FireRate = 0.25
                                            dispatch = 30
                                        elseif dispatch < 28 then
                                            dispatch = if not v55 then 29 else 28
                                        else
                                            FireRate = v55.FireRate
                                            dispatch = if FireRate then 30 else 29
                                        end
                                    elseif dispatch < 30 then
                                        FireRate = 0.25
                                        dispatch = 30
                                    elseif dispatch < 31 then
                                        dispatch = if not u3070.RapidFire then 32 else 31
                                    else
                                        FireRate = FireRate * 0.1
                                        dispatch = 32
                                    end
                                elseif dispatch < 35 then
                                    if dispatch < 33 then
                                        dispatch = if not (v44 - u1430 < FireRate) then 34 else 33
                                    elseif dispatch < 34 then
                                        return false
                                    else
                                        dispatch = if not u1645(EquippedItem.Id) then 37 else 35
                                    end
                                elseif dispatch < 37 then
                                    if not (dispatch < 36) then
                                        return false
                                    end

                                    dispatch = if not (v44 < u1275) then 37 else 36
                                else
                       
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=20 offset=347671 range=346571-348771 -----
12:33:31 -- [PB SPREAD STATE]	                                dispatch = if dispatch < 45 then
                                        if v55.Category == "Grenade" then 48 else 45
                                    else
                                        if EquippedItem.Category == "Grenade" then 48 else 46
                                elseif dispatch < 43 then
                                    return true
                                else
                                    dispatch = if not v55 then 45 else 44
                                end
                            elseif dispatch < 49 then
                                if dispatch < 47 then
                                    dispatch = if EquippedItem.Id == "HE" then 48 else 47
                                elseif dispatch < 48 then
                                    dispatch = if EquippedItem.Id ~= "Molotov" then 113 else 48
                                else
                                    u1430 = v44
                                    v59 = u3211[EquippedItem.Id] or "GrenadeThrow"
                                    v58 = u3070
                                    dispatch = if not v58 then 52 else 49
                                end
                            elseif dispatch < 51 then
                                if dispatch < 50 then
                                    dispatch = if u3070.InfAmmo == true then 51 else 50
                                else
                                    v58 = false
                                    dispatch = 52
                                end
                            elseif dispatch < 52 then
                                v58 = true
                                dispatch = 52
                            else
                                dispatch = if not u68 then 56 else 53
                            end
                        elseif dispatch < 84 then
                            if dispatch < 66 then
                                if dispatch < 59 then
                                    if dispatch < 56 then
                                        if dispatch < 54 then
                                            dispatch = if v58 then
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=22 offset=366304 range=365204-367404 -----
12:33:31 -- [PB SPREAD STATE]	      end
                                            end
                                        end
                                    end
                                )

                                dispatch = 112
                            end
                        elseif dispatch < 113 then
                            return true
                        else
                            dispatch = if not v55 then 127 else 114
                        end
                    elseif dispatch < 207 then
                        if dispatch < 140 then
                            if dispatch < 127 then
                                if dispatch < 120 then
                                    if dispatch < 117 then
                                        if dispatch < 115 then
                                            dispatch = if not (0 < v55.ClipSize) then 127 else 115
                                        elseif dispatch < 116 then
                                            ClipSize = EquippedItem.Ammo or 0
                                            dispatch = if not u3070 then 119 else 116
                                        else
                                            dispatch = if u3070.InfAmmo ~= true then 119 else 117
                                        end
                                    elseif dispatch < 118 then
                                        dispatch = if not (ClipSize <= 0) then 119 else 118
                                    elseif dispatch < 119 then
                                        EquippedItem.Ammo = v55.ClipSize
                                        ClipSize = v55.ClipSize
                                        dispatch = 119
                                    else
                                        dispatch = if not (ClipSize <= 0) then 124 else 120
                                    end
                                elseif dispatch < 123 then
                                    if dispatch < 121 then
                                        u1273 = false
                                        u1274 = 0
                                        dispatch = if not (0 < (EquippedItem.Reserve 
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=26 offset=391208 range=390108-392308 -----
12:33:31 -- [PB SPREAD STATE]	atch = if Magnitude then 208 else 207
                        end
                    elseif dispatch < 234 then
                        if dispatch < 220 then
                            if dispatch < 213 then
                                if dispatch < 210 then
                                    if dispatch < 208 then
                                        Magnitude = 6.5
                                        dispatch = 208
                                    elseif dispatch < 209 then
                                        StopDeploy()

                                        dispatch = if not v8 then 222 else 209
                                    else
                                        dispatch = if not (v4 <= Magnitude) then 222 else 210
                                    end
                                elseif dispatch < 211 then
                                    v14 = not at(v8)
                                    dispatch = if v14 then 214 else 211
                                elseif dispatch < 212 then
                                    dispatch = if u3070.FriendlyFire == true then 213 else 212
                                else
                                    v14 = false
                                    dispatch = 214
                                end
                            elseif dispatch < 216 then
                                if dispatch < 214 then
                                    v14 = true
                                    dispatch = 214
                                elseif dispatch < 215 then
                                    dispatch = if not v7 then 216 else 215
                                else
                                    v15 = u2109.PredictMeleeHit(v7, "Knife", v10, HITBOX_UPPER_TORSO, v5 + v9 * v4, v5, v9, v8, u3176[v8], u1322 % 65536, ho(v8), v14)
                                    dispatch = 217
                                end
                            elseif dispatch < 218 then
                                if dispatch < 217 then
                                    v15 = false
                                    dispatch = 217
                                else
     
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=27 offset=401381 range=400281-402481 -----
12:33:31 -- [PB SPREAD STATE]	ak
                                                        else
                                                            dispatch5 = 251
                                                        end
                                                    elseif not (dispatch5 < 252) then
                                                        dispatch5 = if not at(i15) then 254 else 253
                                                    elseif not i15.Parent then
                                                        break
                                                    else
                                                        dispatch5 = 252
                                                    end
                                                elseif dispatch5 < 255 then
                                                    if not (dispatch5 < 254) then
                                                        v18 = da.IsDead[i14]
                                                        dispatch5 = if v18 then 258 else 255
                                                    elseif u3070.FriendlyFire ~= true then
                                                        break
                                                    else
                                                        dispatch5 = 254
                                                    end
                                                elseif dispatch5 < 256 then
                                                    dispatch5 = if (da.Health[i14] or 100) <= 0 then
                                                        257
                                                    else
                                                        256
                                                else
                                                    v18 = not (dispatch5 < 257)
                                                    dispatch5 = 258
                                                end
                                            elseif dispatch5 < 263 then
                                                if dispatch5 < 260 then
                                                    if not (dispatch5 <
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=28 offset=414353 range=413253-415453 -----
12:33:31 -- [PB SPREAD STATE]	              u1982.CreateTaserZap(v14, v13)

                        dispatch = if not v9 then 306 else 298
                    end
                elseif dispatch < 443 then
                    if dispatch < 353 then
                        if dispatch < 326 then
                            if dispatch < 313 then
                                if dispatch < 306 then
                                    if dispatch < 303 then
                                        if dispatch < 301 then
                                            PredictMeleeHit_2 = u2109.PredictMeleeHit
                                            v19 = v4 + LookVector_2 * v7
                                            v24 = u3176[v9]
                                            v25 = u1322 % 65536
                                            v26 = ho(v9)
                                            v27 = not at(v9)
                                            dispatch = if v27 then 304 else 301
                                        elseif dispatch < 302 then
                                            dispatch = if u3070.FriendlyFire == true then 303 else 302
                                        else
                                            v27 = false
                                            dispatch = 304
                                        end
                                    elseif dispatch < 304 then
                                        v27 = true
                                        dispatch = 304
                                    elseif dispatch < 305 then
                                        dispatch = if not PredictMeleeHit_2(v10, "Zeus", false, HITBOX_UPPER_TORSO_2, v19, v4, LookVector_2, v9, v24, v25, v26, v27) then
                                            306
                                        else
                                            305
                                    else
                                        v2 = v10
                                        v3 = HITBOX_UPPER_TORSO_2
                                        dispatch = 306
                                    end
                                elseif dispatch < 309 then
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=31 offset=425520 range=424420-426620 -----
12:33:31 -- [PB SPREAD STATE]	 v10 = v55.Inaccuracy.Stand[v5]
                                dispatch = if v10 then 347 else 345
                            else
                                v10 = v55.Inaccuracy.Stand[1]
                                dispatch = if v10 then 347 else 346
                            end
                        elseif dispatch < 349 then
                            if dispatch < 347 then
                                v10 = 0.003
                                dispatch = 347
                            elseif dispatch < 348 then
                                dispatch = if not (u1428 < v10) then 349 else 348
                            else
                                u1428 = v10
                                dispatch = 349
                            end
                        elseif dispatch < 351 then
                            if dispatch < 350 then
                                Walk = u2958.IsActionDown("Walk")
                                v15 = u1958.GetInaccuracy(u1428, v55, v5, v13, v9, v11, u1302, Walk)
                                dispatch = if not u3070.NoSpread then 351 else 350
                            else
                                v15 = 0
                                v6 = 0
                                dispatch = 352
                            end
                        elseif dispatch < 352 then
                            v6 = v15
                            dispatch = 352
                        else
                            dispatch = if not u3070.NoSpread then 354 else 353
                        end
                    elseif dispatch < 380 then
                        if dispatch < 366 then
                            if dispatch < 359 then
                                if dispatch < 356 then
                                    if dispatch < 354 then
                                        v14 = 0
                                        dispatch = 355
                                    elseif dispatch < 355 then
                                        v14 = u1958.GetSpread(v55, v5, v8, u1302)
                                        dispatch = 355
                                    else
       
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=33 offset=449540 range=448440-450640 -----
12:33:31 -- [PB SPREAD STATE]	                      end

                            dispatch = 438
                        else
                            dispatch = if not (v17 < 1) then 440 else 439
                        end
                    elseif dispatch < 441 then
                        if dispatch < 440 then
                            v17 = 1
                            dispatch = 440
                        else
                            v17 = Position_2 + LookVector_3 * v17 - v13
                            Magnitude_4 = v17.Magnitude
                            dispatch = if not (Magnitude_4 > 0.001) then 442 else 441
                        end
                    elseif dispatch < 442 then
                        v11 = v17 / Magnitude_4
                        v44 = math.asin((math.clamp(v11.Y, -1, 1)))
                        v60 = math.atan2(-v11.X, -v11.Z)
                        dispatch = 442
                    else
                        v17 = u1958.SpreadSeed(v7, u2775, v60, v44)
                        v18 = u1958.UniformRandomStream(v17)
                        dispatch = if not u3070.NoSpread then 444 else 443
                    end
                elseif dispatch < 512 then
                    if dispatch < 470 then
                        if dispatch < 456 then
                            if dispatch < 449 then
                                if dispatch < 446 then
                                    if dispatch < 444 then
                                        v19 = 0
                                        v20 = 0
                                        dispatch = 445
                                    elseif dispatch < 445 then
                                        v21, v22 = u1958.CalculateSpreadOffset(v18, v15, v14)
                                        v19 = v21
                                        v20 = v22
                                        dispatch = 445
                                    else
                                        v18 = math.cos(v44)
                                        v17 = math.sin(v44)
                                        v15 = math.cos(v60)
                                        v14 = math.sin(v60)
  
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=34 offset=452498 range=451398-453598 -----
12:33:31 -- [PB SPREAD STATE]	               else
                                    v16.origin = v13
                                    v16.direction = Unit_3
                                    v16.teleported = false
                                    dispatch = if v16.hitbox_id == 1 then 450 else 449
                                end
                            elseif dispatch < 452 then
                                if dispatch < 450 then
                                    v25 = false
                                    dispatch = 451
                                elseif dispatch < 451 then
                                    v25 = true
                                    dispatch = 451
                                else
                                    v16.high_priority = v25
                                    u2061.FireAimbotEvent("aim_fire", v16)

                                    dispatch = 452
                                end
                            elseif dispatch < 454 then
                                if dispatch < 453 then
                                    dispatch = if u3070.InfWallbang == true then 454 else 453
                                else
                                    v20 = false
                                    dispatch = 455
                                end
                            elseif dispatch < 455 then
                                v20 = true
                                dispatch = 455
                            else
                                v19 = u2085.TraceBulletPath(v13, Unit_3, v9, v55.Damage or 0, v55.RangeModifier or 1, v55.PenetrationPower or 0, u2462, v20)
                                dispatch = if not v20 then 457 else 456
                            end
                        elseif dispatch < 463 then
                            if dispatch < 459 then
                                if dispatch < 457 then
                                    maxReach = v9
                                    dispatch = 458
                                elseif dispatch < 458 then
                                    maxReach = v19.maxReach
                                    dispatch = 458
                  
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=36 offset=476719 range=475619-477819 -----
12:33:31 -- [PB SPREAD STATE]	a.RecentShots
                            v15 = u1322 % 512
                            v16 = {}
                            dispatch = if not rageShotData then 557 else 556
                        else
                            hitchance_2 = rageShotData.hitchance
                            dispatch = if hitchance_2 then 558 else 557
                        end
                    elseif dispatch < 558 then
                        hitchance_2 = nil
                        dispatch = 558
                    else
                        v16.hitchance = hitchance_2
                        v16.inacc = v6
                        RecentShots[v15] = v16
                        dispatch = 559
                    end
                elseif dispatch < 562 then
                    if dispatch < 560 then
                        Ye(EquippedItem)

                        dispatch = 560
                    else
                        dispatch = if dispatch < 561 then
                            if not u17.AutoReload then 565 else 561
                        else
                            if u3070.InfAmmo then 565 else 562
                    end
                elseif not (dispatch < 564) then
                    if not (dispatch < 565) then
                        return true
                    end

                    task.defer(YR)

                    dispatch = 565
                else
                    dispatch = if dispatch < 563 then
                        if not ((EquippedItem.Ammo or 0) <= 0) then 565 else 563
                    else
                        if not (0 < (EquippedItem.Reserve or 0)) then 565 else 564
                end
            end
        end

        u17.ExecutePrimaryFire = YI

        u60.InputBegan:Connect(function(a1, a2)
            -- Line: 4
            -- upvalues: u60 (val), u1400 (upval), da (upval), u1345 (upval), u1344 (upval), LocalPlayer (upval)
            -- upvalues: u64 (upval), u3132 (upval), u2958 (upval), u63 (upval), u17 (upval), u1323 (upval)
            -- upvalues: KeyToSlot (val), Yh (val), hP (val), YI (val), YR (val), u2414 (upval), u67 (upval)
            -- upvalues: u1934 (upval), u1322 (upval), u1310 (up
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=37 offset=509441 range=508341-510541 -----
12:33:31 -- [PB SPREAD STATE]	), u1273 (upval), u1274 (upval), u68 (upval), PlaySpatial (val)
            -- upvalues: u3134 (upval), u1286 (upval), u1287 (upval), u1288 (upval), u1302 (upval), u1428 (upval)
            -- upvalues: u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval)
            if u1272 > 0 then
                return
            end

            u1272 = 1
            u1275 = a3 + 0.03
            u1273 = false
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
            -- upvalues: u1275 (upval), CalculateHitchance (val), u89 (ref)
            local Ammo, Attribute, AutoStop, AutoStopOptions, AutoStop_2, CFrame_2, CurrentRagebotTargetSlot,
           
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=38 offset=516482 range=515382-517582 -----
12:33:31 -- [PB SPREAD STATE]	                             if dispatch < 20 then
                                        if not (dispatch < 19) then
                                            u17.CurrentRagebotTargetSlot = nil
                                            return
                                        end

                                        u17.RagebotWantsAutoStop = false
                                        dispatch = if u17.Knifebot then 20 else 19
                                    elseif dispatch < 21 then
                                        dispatch = if EquippedItem.Id == "Zeus" then 22 else 21
                                    else
                                        v2 = false
                                        dispatch = 23
                                    end
                                elseif dispatch < 24 then
                                    if dispatch < 23 then
                                        v2 = true
                                        dispatch = 23
                                    else
                                        v1 = u3070
                                        dispatch = if not v1 then 27 else 24
                                    end
                                elseif dispatch < 25 then
                                    dispatch = if u3070.InfAmmo == true then 26 else 25
                                else
                                    v1 = not (dispatch < 26)
                                    dispatch = 27
                                end
                            elseif dispatch < 31 then
                                if dispatch < 29 then
                                    dispatch = if dispatch < 28 then
                                        if not v2 then 31 else 28
                                    else
                                        if v1 then 31 else 29
                                else
                                    if not (dispatch < 30) then
                                        u17.CurrentRagebotTargetSlot = nil
                                        return
                                    end

                                    di
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=41 offset=552727 range=551627-553827 -----
12:33:31 -- [PB SPREAD STATE]	hen 141 else 139
                                        else
                                            if v35 then 141 else 140
                                    elseif dispatch < 137 then
                                        v35 = true
                                        dispatch = 137
                                    else
                                        dispatch = if not v24 then 141 else 138
                                    end
                                elseif dispatch < 142 then
                                    if not (dispatch < 141) then
                                        u17.RagebotWantsAutoStop = false
                                        u17.CurrentRagebotTargetSlot = nil

                                        return
                                    end

                                    dispatch = if not ((v24.ClipSize or 0) <= 0) then 142 else 141
                                elseif dispatch < 143 then
                                    Ammo = EquippedItem.Ammo or 0
                                    dispatch = if not u3070 then 146 else 143
                                else
                                    dispatch = if dispatch < 144 then
                                        if u3070.InfAmmo ~= true then 146 else 144
                                    else
                                        if not (Ammo <= 0) then 146 else 145
                                end
                            elseif dispatch < 149 then
                                if not (dispatch < 147) then
                                    if not (dispatch < 148) then
                                        u17.RagebotWantsAutoStop = false
                                        u17.CurrentRagebotTargetSlot = nil

                                        return
                                    end

                                    dispatch = if not u1267 then 149 else 148
                                elseif dispatch < 146 then
                                    EquippedItem.Ammo = v24.ClipSize or 10
                                    Ammo = EquippedItem.Ammo
                                    dispat
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=43 offset=557326 range=556226-558426 -----
12:33:31 -- [PB SPREAD STATE]	                                v4, v5, v6, v7 = u17.GetEffectiveVelocity()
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
                                    v7 = 0.1
                                    dispatch = 166
                                end
                            elseif dispatch < 166 then
                                v7 = 1
                                dispatch = 166
                            else
                                v5 = v6 * v7
                                AutoStopOptions = u17.AutoStopOptions
                                v7 = math.clamp(v4 / 300, 0.035, 0.075)
                                dispatch = if not u17.AutoStop then 170 else 167
                            end
                        elseif dispatch < 169 then
                            dispatch = if dispatch < 168 then
                                if not AutoStopOptions then 170 else 168
                            else
                                if not AutoStopOptions.Early then 170 else 169
                        elseif dispatch < 170 then
                            v8 = v7
                            dispatch = 
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=44 offset=564832 range=563732-565932 -----
12:33:31 -- [PB SPREAD STATE]	                                if v46 then 208 else 203
                                else
                                    if not u17.AutoScope then 208 else 204
                        elseif dispatch < 200 then
                            dispatch = if not (v9 < v10) then 208 else 200
                        else
                            v9 = v10
                            dispatch = 208
                        end
                    elseif dispatch < 206 then
                        if dispatch < 205 then
                            dispatch = if not u1302 then 206 else 205
                        else
                            v10 = v24.Inaccuracy.Duck[2]
                            dispatch = if v10 then 207 else 206
                        end
                    elseif dispatch < 207 then
                        v10 = v24.Inaccuracy.Stand[2]
                        dispatch = 207
                    elseif dispatch < 208 then
                        v9 = v10
                        dispatch = 208
                    else
                        dispatch = if not u3070.NoSpread then 210 else 209
                    end
                elseif dispatch < 282 then
                    if dispatch < 245 then
                        if dispatch < 227 then
                            if dispatch < 218 then
                                if dispatch < 213 then
                                    if dispatch < 211 then
                                        v10 = if dispatch < 210 then
                                            0
                                        else
                                            u1958.GetInaccuracy(v9, v24, v57, v4, v60, v3, u1302, v61)
                                        dispatch = 211
                                    elseif dispatch < 212 then
                                        dispatch = if not u3070.NoSpread then 213 else 212
                                    else
                                        v60 = 0
                                        dispatch = 214
                                    end
                                elseif dispatch < 215 then
                               
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=46 offset=576918 range=575818-578018 -----
12:33:31 -- [PB SPREAD STATE]	ot v32 then 263 else 259
                            else
                                v32 = v25
                                dispatch = if not v32 then 263 else 260
                            end
                        elseif dispatch < 261 then
                            dispatch = if v4 > 1.8 then 262 else 261
                        else
                            v32 = not (dispatch < 262)
                            dispatch = 263
                        end
                    elseif dispatch < 272 then
                        if dispatch < 267 then
                            dispatch = if dispatch < 265 then
                                if dispatch < 264 then
                                    if v7 then 277 else 264
                                else
                                    if not (u17.Hitchance <= v30) then 277 else 265
                            else
                                if dispatch < 266 then
                                    if v32 then 277 else 266
                                else
                                    if not u3070 then 268 else 267
                        elseif dispatch < 269 then
                            dispatch = if dispatch < 268 then
                                if u3070.InfAmmo == true then 269 else 268
                            else
                                if not (0 < (EquippedItem.Ammo or 0)) then 277 else 269
                        elseif dispatch < 270 then
                            dispatch = if not v25 then 272 else 270
                        elseif dispatch < 271 then
                            dispatch = if not (v4 <= 1.8) then 272 else 271
                        else
                            u17.RagebotWantsAutoStop = false
                            dispatch = 272
                        end
                    elseif dispatch < 277 then
                        if dispatch < 274 then
                            if dispatch < 273 then
                                dispatch = if not v23 then 274 else 273
                            else
                                u89 = v23
                                u17.LastRagebotSlotId = v23
         
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=49 offset=579766 range=578666-580866 -----
12:33:31 -- [PB SPREAD STATE]	23, v26)

                            dispatch = 293
                        end
                    elseif dispatch < 279 then
                        dispatch = if dispatch < 278 then
                            if not u17.AutoStop then 291 else 278
                        else
                            if not v25 then 291 else 279
                    elseif dispatch < 280 then
                        dispatch = if not u3070.NoSpread then 281 else 280
                    else
                        v27 = if dispatch < 281 then
                            0
                        else
                            u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                        dispatch = 282
                    end
                elseif dispatch < 318 then
                    if dispatch < 300 then
                        if dispatch < 291 then
                            if dispatch < 286 then
                                if dispatch < 284 then
                                    if dispatch < 283 then
                                        dispatch = if not u3070.NoSpread then 284 else 283
                                    else
                                        v33 = 0
                                        dispatch = 285
                                    end
                                elseif dispatch < 285 then
                                    v33 = u1958.GetSpread(v24, v57, true, u1302)
                                    dispatch = 285
                                else
                                    v34 = CalculateHitchance
                                    Hitchance_2 = u17.Hitchance
                                    dispatch = if v31 == true then 287 else 286
                                end
                            elseif dispatch < 288 then
                                v53 = not (dispatch < 287)
                                dispatch = 288
                            elseif dispatch < 289 then
                                v34 = v34(v16, v8, v29, v28, v27, v33, v12, v17, v18, v19, v20, v21, v22, v15, Hitchance_2, v24, v53, v26)
                                dispatch = if not (u17.Hitch
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=50 offset=587881 range=586781-588981 -----
12:33:31 -- [PB SPREAD STATE]	ch < 324 then
                            if dispatch < 323 then
                                dispatch = if v18.Distance < 0.5 then 325 else 323
                            else
                                v17 = Vector3.new(u1286 + v23 * v20, u1287, u1288 + v22 * v20)
                                v16 = u1958.GetBulletMuzzleOrigin(v17, v11)
                                CurrentRagebotTargetSlot = u17.CurrentRagebotTargetSlot
                                dispatch = if not u2061.GetTarget(v16, v12, v24, v14, 0.05, v60, true, CurrentRagebotTargetSlot) then
                                    325
                                else
                                    324
                            end
                        elseif dispatch < 325 then
                            YM(EquippedItem.Id, v24, v59)

                            dispatch = 325
                        else
                            dispatch = if dispatch < 326 then
                                if not v26 then 354 else 326
                            else
                                if not u3070.NoSpread then 328 else 327
                        end
                    elseif dispatch < 331 then
                        if dispatch < 329 then
                            v15 = if dispatch < 328 then
                                0
                            else
                                u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                            dispatch = 329
                        elseif dispatch < 330 then
                            dispatch = if not u3070.NoSpread then 331 else 330
                        else
                            v10 = 0
                            dispatch = 332
                        end
                    elseif dispatch < 333 then
                        if dispatch < 332 then
                            v10 = u1958.GetSpread(v24, v57, true, u1302)
                            dispatch = 332
                        else
                            v7 = u2486(Vector3.new(u1286, u1287 + 1, u1288), (Vector3.new(v23 * v21, 0, v22 * v21)))
                            dispatch = if not v7 then 335 else 333
  
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=52 offset=608068 range=606968-609168 -----
12:33:31 -- [PB SPREAD STATE]	5454e-05
            local c = u1451.c
            local d = u1451.d
            local v2 = (if not (d >= -127) then 0 else if not (d <= 127) then 0 else d)
                * 0.024736950028266088
            local f = u1451.f
            local v3 = if f == nil then v2 else f * 0.024736950028266088
            local g = u1451.g
            local v4 = Vector3.new(u1286, u1287, u1288)

            g(v1, (if not (c >= -127) then 0 else if not (c <= 127) then 0 else c) * 0.012368475014133044, nil, v3, v4, false, true)

            u17.LaggedRealTwist = v2
            u2058.State.LaggedRealTwist = v2
        end

        u17.UnchokeFakeLag = hs
        u17.FlushChokedPackets = hs
        u2058.UnchokeFakeLag = hs

        if da then
            da.UnchokeFakeLag = hs
        end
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
                    local PeekAssistOrigin = u17.PeekAssistOrigi
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=53 offset=611128 range=610028-612228 -----
12:33:31 -- [PB SPREAD STATE]	       return true
            end

            return false
        end

        function u17.ShiftWeaponTimersForDT(a1, a2)
            -- Line: 4
            -- upvalues: u2272 (upval), FIXED_DT (upval), u67 (upval), u1958 (upval), u1430 (upval), u1271 (upval)
            -- upvalues: u1269 (upval), u1268 (upval), u0 (ref), u1275 (upval)
            local v1 = (math.clamp(a1 or u2272.GetEffectiveTicks(), 1, 16)) * FIXED_DT
            local v2 = u67 and u67:GetEquippedItem()
            local v3 = v2 and u1958.Weapons[v2.Id]

            if v2 and v2.Id == "Deagle" then
                u1430 = u1430 - v1
                u1271 = u1271 - v1
                u1269 = u1269 - v1
                u1268 = u1268 - v1

                if a2 then
                    local FireRate = v3 and v3.FireRate or 0.25
                    u1430 = math.min(u1430, (os.clock()) - FireRate - 0.001)
                    u0 = true
                end
            end

            u1275 = u1275 - v1
        end

        function u1451.n(a1)
            -- Line: 4
            -- upvalues: u0 (ref), u67 (upval), u3070 (upval), u1267 (upval), u1271 (upval), u1958 (upval), u17 (upval)
            -- upvalues: u2316 (upval), u2958 (upval), u1428 (upval), u1302 (upval), u1303 (upval), u1286 (upval)
            -- upvalues: u1287 (upval), u1288 (upval), u1311 (upval), u1310 (upval)
            if not u0 then
                return
            end

            u0 = false
            local EquippedItem = u67 and u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Deagle" then
                local GetEffectiveMinDmg, GetRagebotTarget, Unit, X, Y, Z, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
                    v11, v12, v13, v14, v15, v16, v17
                local v18 = EquippedItem.Ammo or 0
                local v19 = u3070 and u3070.InfAmmo == true
                local v20 = os.clock()

                if v18 > 0 then
                    if not u1267 and u1271 <= v20 then
                        v14 = u1958.Weapons[EquippedItem.Id]
                        v15 = false

                        if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                           
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=57 offset=613336 range=612236-614436 -----
12:33:31 -- [PB SPREAD STATE]	ebotTarget = u17.GetRagebotTarget
                            GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                            v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                            v16 = u2316.GetVel()
                            X = v16.X
                            Y = v16.Y
                            Z = v16.Z
                            v3 = u2316.IsOnGround()
                            v4 = math.sqrt(X * X + Z * Z)
                            v2 = (if not v14.Speed then
                                15.962
                            else
                                v14.Speed[1] or v14.Speed[1] or 15.962)
                                * 0.34
                            v1 = v3 and v4 <= math.max(1.8, v2)
                            v2 = u2958.IsActionDown("Walk")
                            v5 = if not u3070.NoSpread then
                                u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                            else
                                0
                            v4 = if not u3070.NoSpread then
                                u1958.GetSpread(v14, 1, v1, u1302)
                            else
                                0
                            v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                            if GetRagebotTarget then
                                v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                                if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                    Unit = (v6 - v2).Unit
                                    u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                    v15 = true
                                end
                            end
                        end

                        if not v15
                            and u17.ExecutePrimaryFire
                            and u2958.IsActionDown("PrimaryAttack") then
                            u17.Execu
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=58 offset=615595 range=614495-616695 -----
12:33:31 -- [PB SPREAD STATE]	                  end
                elseif v19 and not u1267 and u1271 <= v20 then
                    v14 = u1958.Weapons[EquippedItem.Id]
                    v15 = false

                    if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                        GetRagebotTarget = u17.GetRagebotTarget
                        GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                        v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                        v16 = u2316.GetVel()
                        X = v16.X
                        Y = v16.Y
                        Z = v16.Z
                        v3 = u2316.IsOnGround()
                        v4 = math.sqrt(X * X + Z * Z)
                        v2 = (if not v14.Speed then
                            15.962
                        else
                            v14.Speed[1] or v14.Speed[1] or 15.962)
                            * 0.34
                        v1 = v3 and v4 <= math.max(1.8, v2)
                        v2 = u2958.IsActionDown("Walk")
                        v5 = if not u3070.NoSpread then
                            u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                        else
                            0
                        v4 = if not u3070.NoSpread then
                            u1958.GetSpread(v14, 1, v1, u1302)
                        else
                            0
                        v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                        if GetRagebotTarget then
                            v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                            if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                Unit = (v6 - v2).Unit
                                u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                v15 = true
                            end
                        end
                    end

                    if not v15 and u17.ExecutePrimar
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=61 offset=622344 range=621244-623444 -----
12:33:31 -- [PB SPREAD STATE]	6.25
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
            -- upvalues: u1322 (upval), u2224 (upval), FIXED_DT (upval), u2180 (upval), u17_2 (ref), u16 (ref)
            -- upvalues: u14 (ref), v (upval), u15 (ref), eh (upval), u3165 (upval), DUCK_BOX (upval), STAND_BOX (upval)
            -- upvalues: u3134 (upval), u1270 (upval), u1269 (upval), u1268 (upval), u1428 (upval), u1429 (upval)
            -- upvalues: u68 (upval), PlaySpatial (val), u1934 (upval), u2058 (upval), u3171 (upval)
            if u63 and u2316.IsInitialized() then
                local Attribute = LocalPlayer:GetAttribute("Team")
                local v1 = true

                if LocalPlayer:GetAttribute("IsDead") ~= true then
                    v1 = (LocalPlayer:GetAttribute("Health") or 0) <= 
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=62 offset=632783 range=631683-633883 -----
12:33:31 -- [PB SPREAD STATE]	                     if u17.AutoStop and not v15 and u17.Ragebot then
                            local EquippedItem = u67 and u67:GetEquippedItem()
                            v3 = EquippedItem and u1958.Weapons[EquippedItem.Id]

                            if v3
                                and v3.Type ~= "Melee"
                                and v3.Type ~= "Grenade"
                                and v3.Category ~= "Grenade" then
                                v4 = os.clock()

                                if 0 < (EquippedItem.Ammo or 0)
                                    and not u1267
                                    and u1271 <= v4
                                    and u17.RagebotWantsAutoStop then
                                    local v18
                                    local AutoStopOptions = u17.AutoStopOptions
                                    v5 = true

                                    if AutoStopOptions.MoveBetweenShoots then
                                        v6 = (v3.FireRate or 0.25)
                                            * (if not u3070.RapidFire then 1 else 0.1)
                                        v7 = math.sqrt(u1296 * u1296 + u1298 * u1298)
                                        v18 = AutoStopOptions.Early
                                            and math.clamp(v7 / 300, 0.035, 0.075)
                                            or 0.02

                                        if v4 - u1430 < v6 - v18 then
                                            v5 = false
                                        end
                                    end

                                    if not u1301 and not AutoStopOptions.IfAir then
                                        v5 = false
                                    end

                                    if v5 then
                                        v6 = math.sqrt(u1296 * u1296 + u1298 * u1298)

                                        if not AutoStopOptions.FullStop or not (v6 > 0.8) then
                                            v12 = false
                                            MoveBackward = false
                                          
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=63 offset=637458 range=636358-638558 -----
12:33:31 -- [PB SPREAD STATE]	             v3, v4 = u2316.GetDTStats()
                        local u649 = false

                        if u17.DoubleTap == true then
                            u649 = false

                            if u17.DoubleTapActive == true then
                                u649 = v4 <= v3
                            end
                        end

                        v4 = u1451.s(v1)
                        v3 = u1310
                        v2 = u1311
                        local u696 = u1310
                        v15 = u67 and u67:GetEquippedItem()
                        v1 = v15 and u1958.Weapons[v15.Id]
                        v6 = if not v15 then
                            1
                        else
                            if not u1645(v15.Id) then 1 else if not (u1272 > 0) then 1 else 2
                        v15 = v1
                            and v1.Speed
                                and v1.Speed[v6]
                                    and v1.Speed[1] and v1.Speed[v6] / v1.Speed[1]
                            or 1
                        v6 = if not u3070 then 1 else if not u3070.X2Bhop then 1 else 2
                        v1 = hg()
                        v7 = u2157.GetSharedParams()
                        local u743 = false
                        local v23 = u2729

                        if u2316.Step(
                            a1,
                            v21,
                            v13,
                            u238,
                            v10,
                            if not u133 then Crouch or v11 else false,
                            u157,
                            v4,
                            v15,
                            v6,
                            v9,
                            u89,
                            v1,
                            v3,
                            v2,
                            0,
                            nil,
                            v7,
                            v23,
                            CL_INPUT,
                            function(a1)
                                -- Line: 4
                                -- upvalues: u1289 (upval)
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=65 offset=639996 range=638896-641096 -----
12:33:31 -- [PB SPREAD STATE]	alues: u1305 (upval), u1306 (upval), u1307 (upval), u1308 (upval), u1309 (upval)
                                -- upvalues: u1322 (upval), u119 (val), u13 (upval), u237 (ref), u238 (ref), u470 (ref)
                                -- upvalues: u649 (val), u696 (ref), u17 (upval), u2224 (upval), u743 (ref), u89 (val)
                                -- upvalues: Crouch (val), FIXED_DT (upval), u2180 (upval), da (upval), u17_2 (upval)
                                -- upvalues: u16 (upval), u14 (upval), v (upval), u15 (upval), u157 (val), u1310 (upval)
                                -- upvalues: u1311 (upval), u67 (upval), eh (upval), u1272 (upval), u3165 (upval)
                                -- upvalues: LocalPlayer (upval), u133 (val), DUCK_BOX (upval), STAND_BOX (upval)
                                -- upvalues: u3134 (upval), u1267 (upval), u1270 (upval), u1269 (upval), u1958 (upval)
                                -- upvalues: u1268 (upval), u1645 (upval), u1428 (upval), u1429 (upval), u1430 (upval)
                                -- upvalues: u1273 (upval), u1274 (upval), u3070 (upval), u1271 (upval), u68 (upval)
                                -- upvalues: PlaySpatial (upval), u1934 (upval), u2058 (upval), u3171 (upval)
                                local EquippedItem, Id, LaggedFeetYaw, LaggedPitch, LaggedRealTwist, v1, v2, v3, v4,
                                    v5, v6
                                local v7 = u1287
                                local v8 = u1288
                                u1289 = u1286
                                u1290 = v7
                                u1291 = v8
                                u1451.p = u1303
                                u1292 = u1304
                                local X = a1.pos.X
                                local Y = a1.pos.Y
                                local Z = a1.pos.Z
                                u1286 = X
                                u1287 = Y
                                u1288 = Z
                                local X_2 = a1.vel.X
                                local Y_2 = a1.vel.Y
                                local Z_2 = a1.vel.Z
                           
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=66 offset=658579 range=657479-659679 -----
12:33:31 -- [PB SPREAD STATE]	 EquippedItem_4 = u67:GetEquippedItem()

                                    if not EquippedItem_4 or not u1645(EquippedItem_4.Id) or u1267 then
                                        u1273 = false
                                        u1274 = 0
                                    else
                                        v5 = EquippedItem_4.Ammo or 0

                                        if not (v5 <= 0) then
                                            local FireRate, v11
                                            v5 = eh.Weapons[EquippedItem_4.Id]

                                            if not v5 then
                                                FireRate = 1.25
                                            else
                                                FireRate = v5.FireRate

                                                if not FireRate then
                                                    FireRate = 1.25
                                                end
                                            end

                                            if not u3070.RapidFire then
                                                v11 = 1
                                            else
                                                v11 = 0.1
                                            end

                                            if FireRate * v11 <= v9 - u1430 then
                                                if u1271 <= v9 then
                                                    if not (u1274 > 0) then
                                                        v2 = 1
                                                    else
                                                        v2 = u1274

                                                        if not v2 then
                                                            v2 = 1
                                                        end
                                                    end

                                                    u1272 = v2
                                                    u1273 = false
                                                    u1274 = 0

        
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=67 offset=862959 range=861859-864059 -----
12:33:31 -- [PB SPREAD STATE]	 end
                    elseif dispatch < 687 then
                        v9 = u46
                        local dispatchExit11 = nil

                        for i12 = 1, v9 do
                            u42[i12] = nil
                            u45[i12] = nil
                        end

                        dispatch = 687
                    else
                        if not (dispatch < 688) then
                            return
                        end

                        u46 = 0
                        dispatch = 688
                    end
                end
            end
        )
    end)()

    ;(function() -- Line: 4; upvalues: u1748 (val), u2514 (val)
        require(u1748:WaitForChild("as")).Init(u2514)
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), u2818 (ref), u2841 (ref), u67 (ref), u1272 (ref), u2610 (ref), u2682 (ref)
        -- upvalues: u2658 (ref), u1428 (ref), u1296 (ref), u1297 (ref), u1298 (ref), u1301 (ref), u17 (ref)
        -- upvalues: u1302 (ref), LocalPlayer (val), u64 (ref), u3132 (ref), da (val), u3070 (val)
        local ff = require(u1748:WaitForChild("ff"))
        u2818 = ff.ApplyConfig
        u2841 = ff.GetConfig

        ff.Init({
            GetEquippedItem = function() -- Line: 4; upvalues: u67 (upval)
                if u67 then
                    return (u67:GetEquippedItem())
                end

                return nil
            end,
            GetScopeLevel = function() -- Line: 4; upvalues: u1272 (upval)
                return u1272
            end,
            GetThirdpersonDistance = function() -- Line: 4; upvalues: u2610 (upval)
                if u2610 then
                    return (u2610())
                end

                return 0
            end,
            GetScopeConfig = function() -- Line: 4; upvalues: u2682 (upval)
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
       
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:u3070 token=u3070 occurrence=68 offset=865832 range=864732-866932 -----
12:33:31 -- [PB SPREAD STATE]	 v8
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
                end

                return v3
            end,
            IsNoSpread = function() -- Line: 4; upvalues: u3070 (upval)
                return u3070 and u3070.NoSpread == true
            end,
            GetHvHCombat = function() -- Line: 4; upvalues: u17 (upval)
                return u17
            end,
        })
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), u1310 (ref), u1311 (ref), u17 (ref), u2414 (val), LocalPlayer (val), u64 (ref)
        -- upvalues: u3132 (ref), da (val), u63 (ref), u67 (ref), u1272 (ref), u1273 (ref), u1274 (ref), u2610 (ref)
        -- upvalues: u2658 (ref), u1323 (ref), u1934 (val), u1322 (ref)
        (require((u1748:WaitForChild("ew")))).Init({
            GetCamAngles = function() -- Line: 4; upvalues: u1310 (upval), u1311 (upval)
                return u1310, u1311
            end,
            SetCamAngles = function(a1, a2) -- Line: 4; upvalues: u1310 (upval), u1311 (upval)
                u1310 = a1
                u1311 = a2
            end,
            ExecutePrimaryFire = function(a1, a2) -- Line: 4; upvalues: u17 (upval)
                if u17 and u17.ExecutePrimaryFire then
                    u17.ExecutePrimar
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=1 offset=21847 range=20747-22947 -----
12:33:31 -- [PB SPREAD STATE]	and u1934.SendSetKarambit then
            u1934.SendSetKarambit(v1)
        end

        if u67 and u68 then
            local EquippedItem = u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Knife" then
                if u69 and u1887 then
                    u1887(u69, "Knife")
                end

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
     
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=2 offset=312886 range=311786-313986 -----
12:33:31 -- [PB SPREAD STATE]	nd
                    end

                    if _Window.OnConfigListUpdated then
                        pcall(_Window.OnConfigListUpdated)
                    end
                end
            end
        )

        u1452.RegisterHandler(
            SV_SYNC_CROSSHAIR,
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

                if v5 ~= "" an
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=3 offset=425526 range=424426-426626 -----
12:33:31 -- [PB SPREAD STATE]	 v55.Inaccuracy.Stand[v5]
                                dispatch = if v10 then 347 else 345
                            else
                                v10 = v55.Inaccuracy.Stand[1]
                                dispatch = if v10 then 347 else 346
                            end
                        elseif dispatch < 349 then
                            if dispatch < 347 then
                                v10 = 0.003
                                dispatch = 347
                            elseif dispatch < 348 then
                                dispatch = if not (u1428 < v10) then 349 else 348
                            else
                                u1428 = v10
                                dispatch = 349
                            end
                        elseif dispatch < 351 then
                            if dispatch < 350 then
                                Walk = u2958.IsActionDown("Walk")
                                v15 = u1958.GetInaccuracy(u1428, v55, v5, v13, v9, v11, u1302, Walk)
                                dispatch = if not u3070.NoSpread then 351 else 350
                            else
                                v15 = 0
                                v6 = 0
                                dispatch = 352
                            end
                        elseif dispatch < 352 then
                            v6 = v15
                            dispatch = 352
                        else
                            dispatch = if not u3070.NoSpread then 354 else 353
                        end
                    elseif dispatch < 380 then
                        if dispatch < 366 then
                            if dispatch < 359 then
                                if dispatch < 356 then
                                    if dispatch < 354 then
                                        v14 = 0
                                        dispatch = 355
                                    elseif dispatch < 355 then
                                        v14 = u1958.GetSpread(v55, v5, v8, u1302)
                                        dispatch = 355
                                    else
             
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=5 offset=449546 range=448446-450646 -----
12:33:31 -- [PB SPREAD STATE]	                end

                            dispatch = 438
                        else
                            dispatch = if not (v17 < 1) then 440 else 439
                        end
                    elseif dispatch < 441 then
                        if dispatch < 440 then
                            v17 = 1
                            dispatch = 440
                        else
                            v17 = Position_2 + LookVector_3 * v17 - v13
                            Magnitude_4 = v17.Magnitude
                            dispatch = if not (Magnitude_4 > 0.001) then 442 else 441
                        end
                    elseif dispatch < 442 then
                        v11 = v17 / Magnitude_4
                        v44 = math.asin((math.clamp(v11.Y, -1, 1)))
                        v60 = math.atan2(-v11.X, -v11.Z)
                        dispatch = 442
                    else
                        v17 = u1958.SpreadSeed(v7, u2775, v60, v44)
                        v18 = u1958.UniformRandomStream(v17)
                        dispatch = if not u3070.NoSpread then 444 else 443
                    end
                elseif dispatch < 512 then
                    if dispatch < 470 then
                        if dispatch < 456 then
                            if dispatch < 449 then
                                if dispatch < 446 then
                                    if dispatch < 444 then
                                        v19 = 0
                                        v20 = 0
                                        dispatch = 445
                                    elseif dispatch < 445 then
                                        v21, v22 = u1958.CalculateSpreadOffset(v18, v15, v14)
                                        v19 = v21
                                        v20 = v22
                                        dispatch = 445
                                    else
                                        v18 = math.cos(v44)
                                        v17 = math.sin(v44)
                                        v15 = math.cos(v60)
                                        v14 = math.sin(v60)
        
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=6 offset=564838 range=563738-565938 -----
12:33:31 -- [PB SPREAD STATE]	                          if v46 then 208 else 203
                                else
                                    if not u17.AutoScope then 208 else 204
                        elseif dispatch < 200 then
                            dispatch = if not (v9 < v10) then 208 else 200
                        else
                            v9 = v10
                            dispatch = 208
                        end
                    elseif dispatch < 206 then
                        if dispatch < 205 then
                            dispatch = if not u1302 then 206 else 205
                        else
                            v10 = v24.Inaccuracy.Duck[2]
                            dispatch = if v10 then 207 else 206
                        end
                    elseif dispatch < 207 then
                        v10 = v24.Inaccuracy.Stand[2]
                        dispatch = 207
                    elseif dispatch < 208 then
                        v9 = v10
                        dispatch = 208
                    else
                        dispatch = if not u3070.NoSpread then 210 else 209
                    end
                elseif dispatch < 282 then
                    if dispatch < 245 then
                        if dispatch < 227 then
                            if dispatch < 218 then
                                if dispatch < 213 then
                                    if dispatch < 211 then
                                        v10 = if dispatch < 210 then
                                            0
                                        else
                                            u1958.GetInaccuracy(v9, v24, v57, v4, v60, v3, u1302, v61)
                                        dispatch = 211
                                    elseif dispatch < 212 then
                                        dispatch = if not u3070.NoSpread then 213 else 212
                                    else
                                        v60 = 0
                                        dispatch = 214
                                    end
                                elseif dispatch < 215 then
                                    i
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=8 offset=579099 range=577999-580199 -----
12:33:31 -- [PB SPREAD STATE]	otId = v23
                                u17.CurrentRagebotTargetSlot = v23
                                dispatch = 274
                            end
                        elseif dispatch < 275 then
                            dispatch = if u17.SilentAim then 276 else 275
                        elseif dispatch < 276 then
                            u1311 = math.clamp(v29, -u2586, u2586)
                            CurrentCamera.CFrame = u2538(Vector3.new(u1286, u1287, u1288), u1311, v28, 0, v11, u1313, u1314, u1315, u1316, u1317, u1318)
                            dispatch = 276
                        else
                            YI(v29, v28, v23, v26)

                            dispatch = 293
                        end
                    elseif dispatch < 279 then
                        dispatch = if dispatch < 278 then
                            if not u17.AutoStop then 291 else 278
                        else
                            if not v25 then 291 else 279
                    elseif dispatch < 280 then
                        dispatch = if not u3070.NoSpread then 281 else 280
                    else
                        v27 = if dispatch < 281 then
                            0
                        else
                            u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                        dispatch = 282
                    end
                elseif dispatch < 318 then
                    if dispatch < 300 then
                        if dispatch < 291 then
                            if dispatch < 286 then
                                if dispatch < 284 then
                                    if dispatch < 283 then
                                        dispatch = if not u3070.NoSpread then 284 else 283
                                    else
                                        v33 = 0
                                        dispatch = 285
                                    end
                                elseif dispatch < 285 then
                                    v33 = u1958.GetSpread(v24, v57, true, u1302)
                                    dispatch = 285
                          
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=10 offset=587887 range=586787-588987 -----
12:33:31 -- [PB SPREAD STATE]	24 then
                            if dispatch < 323 then
                                dispatch = if v18.Distance < 0.5 then 325 else 323
                            else
                                v17 = Vector3.new(u1286 + v23 * v20, u1287, u1288 + v22 * v20)
                                v16 = u1958.GetBulletMuzzleOrigin(v17, v11)
                                CurrentRagebotTargetSlot = u17.CurrentRagebotTargetSlot
                                dispatch = if not u2061.GetTarget(v16, v12, v24, v14, 0.05, v60, true, CurrentRagebotTargetSlot) then
                                    325
                                else
                                    324
                            end
                        elseif dispatch < 325 then
                            YM(EquippedItem.Id, v24, v59)

                            dispatch = 325
                        else
                            dispatch = if dispatch < 326 then
                                if not v26 then 354 else 326
                            else
                                if not u3070.NoSpread then 328 else 327
                        end
                    elseif dispatch < 331 then
                        if dispatch < 329 then
                            v15 = if dispatch < 328 then
                                0
                            else
                                u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                            dispatch = 329
                        elseif dispatch < 330 then
                            dispatch = if not u3070.NoSpread then 331 else 330
                        else
                            v10 = 0
                            dispatch = 332
                        end
                    elseif dispatch < 333 then
                        if dispatch < 332 then
                            v10 = u1958.GetSpread(v24, v57, true, u1302)
                            dispatch = 332
                        else
                            v7 = u2486(Vector3.new(u1286, u1287 + 1, u1288), (Vector3.new(v23 * v21, 0, v22 * v21)))
                            dispatch = if not v7 then 335 else 333
        
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=12 offset=613126 range=612026-614226 -----
12:33:31 -- [PB SPREAD STATE]	                       v14 = u1958.Weapons[EquippedItem.Id]
                        v15 = false

                        if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                            GetRagebotTarget = u17.GetRagebotTarget
                            GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                            v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                            v16 = u2316.GetVel()
                            X = v16.X
                            Y = v16.Y
                            Z = v16.Z
                            v3 = u2316.IsOnGround()
                            v4 = math.sqrt(X * X + Z * Z)
                            v2 = (if not v14.Speed then
                                15.962
                            else
                                v14.Speed[1] or v14.Speed[1] or 15.962)
                                * 0.34
                            v1 = v3 and v4 <= math.max(1.8, v2)
                            v2 = u2958.IsActionDown("Walk")
                            v5 = if not u3070.NoSpread then
                                u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                            else
                                0
                            v4 = if not u3070.NoSpread then
                                u1958.GetSpread(v14, 1, v1, u1302)
                            else
                                0
                            v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                            if GetRagebotTarget then
                                v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                                if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                    Unit = (v6 - v2).Unit
                                    u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                    v15 = true
                                end
                            end
                   
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=14 offset=615601 range=614501-616701 -----
12:33:31 -- [PB SPREAD STATE]	            end
                elseif v19 and not u1267 and u1271 <= v20 then
                    v14 = u1958.Weapons[EquippedItem.Id]
                    v15 = false

                    if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                        GetRagebotTarget = u17.GetRagebotTarget
                        GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                        v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                        v16 = u2316.GetVel()
                        X = v16.X
                        Y = v16.Y
                        Z = v16.Z
                        v3 = u2316.IsOnGround()
                        v4 = math.sqrt(X * X + Z * Z)
                        v2 = (if not v14.Speed then
                            15.962
                        else
                            v14.Speed[1] or v14.Speed[1] or 15.962)
                            * 0.34
                        v1 = v3 and v4 <= math.max(1.8, v2)
                        v2 = u2958.IsActionDown("Walk")
                        v5 = if not u3070.NoSpread then
                            u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                        else
                            0
                        v4 = if not u3070.NoSpread then
                            u1958.GetSpread(v14, 1, v1, u1302)
                        else
                            0
                        v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                        if GetRagebotTarget then
                            v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                            if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                Unit = (v6 - v2).Unit
                                u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                v15 = true
                            end
                        end
                    end

                    if not v15 and u17.ExecutePrimaryFire 
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:NoSpread token=NoSpread occurrence=16 offset=865788 range=864688-866888 -----
12:33:31 -- [PB SPREAD STATE]	            v3 = v7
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
                end

                return v3
            end,
            IsNoSpread = function() -- Line: 4; upvalues: u3070 (upval)
                return u3070 and u3070.NoSpread == true
            end,
            GetHvHCombat = function() -- Line: 4; upvalues: u17 (upval)
                return u17
            end,
        })
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), u1310 (ref), u1311 (ref), u17 (ref), u2414 (val), LocalPlayer (val), u64 (ref)
        -- upvalues: u3132 (ref), da (val), u63 (ref), u67 (ref), u1272 (ref), u1273 (ref), u1274 (ref), u2610 (ref)
        -- upvalues: u2658 (ref), u1323 (ref), u1934 (val), u1322 (ref)
        (require((u1748:WaitForChild("ew")))).Init({
            GetCamAngles = function() -- Line: 4; upvalues: u1310 (upval), u1311 (upval)
                return u1310, u1311
            end,
            SetCamAngles = function(a1, a2) -- Line: 4; upvalues: u1310 (upval), u1311 (upval)
                u1310 = a1
                u1311 = a2
            end,
            ExecutePrimaryFire = function(a1, a2) -- Line: 4; upvalues: u17 (upval)
                if u17 and u17.ExecutePrimaryFir
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=CalculateSpreadOffset occurrence=1 offset=450166 range=448966-451366 -----
12:33:31 -- [PB SPREAD STATE]	tude
                            dispatch = if not (Magnitude_4 > 0.001) then 442 else 441
                        end
                    elseif dispatch < 442 then
                        v11 = v17 / Magnitude_4
                        v44 = math.asin((math.clamp(v11.Y, -1, 1)))
                        v60 = math.atan2(-v11.X, -v11.Z)
                        dispatch = 442
                    else
                        v17 = u1958.SpreadSeed(v7, u2775, v60, v44)
                        v18 = u1958.UniformRandomStream(v17)
                        dispatch = if not u3070.NoSpread then 444 else 443
                    end
                elseif dispatch < 512 then
                    if dispatch < 470 then
                        if dispatch < 456 then
                            if dispatch < 449 then
                                if dispatch < 446 then
                                    if dispatch < 444 then
                                        v19 = 0
                                        v20 = 0
                                        dispatch = 445
                                    elseif dispatch < 445 then
                                        v21, v22 = u1958.CalculateSpreadOffset(v18, v15, v14)
                                        v19 = v21
                                        v20 = v22
                                        dispatch = 445
                                    else
                                        v18 = math.cos(v44)
                                        v17 = math.sin(v44)
                                        v15 = math.cos(v60)
                                        v14 = math.sin(v60)
                                        v21 = Vector3.new(-v14 * v18, v17, -v15 * v18)
                                        v22 = Vector3.new(v15, 0, -v14)
                                        v24 = Vector3.new(-v14 * -v17, v18, -v15 * -v17)
                                        Unit_3 = (v21 + v22 * v19 + v24 * v20).Unit
                                        dispatch = if not v16 then 452 else 446
                                    end
                                elseif dispatch < 447 then
                                    dispatch = if not u2061 then 452 else 447
                                elseif dispatch < 448 then
                                    dispatch = if not u2061.FireAimbotEvent then
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=GetSpread occurrence=1 offset=61577 range=60377-62777 -----
12:33:31 -- [PB SPREAD STATE]	sInspect", C4 = "C4Inspect"}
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
    local u1319 = 0
    local u1320 = 0
    local u1321 = 0
    local u1322 = 0
    local u1323 = false
    u63 = false
    u64 = false
    local u1326 = false
    local u1327 = false
    local bs = require((u1748:WaitForChild("bs")))

    local 
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=GetSpread occurrence=2 offset=426488 range=425288-427688 -----
12:33:31 -- [PB SPREAD STATE]	tch < 350 then
                                Walk = u2958.IsActionDown("Walk")
                                v15 = u1958.GetInaccuracy(u1428, v55, v5, v13, v9, v11, u1302, Walk)
                                dispatch = if not u3070.NoSpread then 351 else 350
                            else
                                v15 = 0
                                v6 = 0
                                dispatch = 352
                            end
                        elseif dispatch < 352 then
                            v6 = v15
                            dispatch = 352
                        else
                            dispatch = if not u3070.NoSpread then 354 else 353
                        end
                    elseif dispatch < 380 then
                        if dispatch < 366 then
                            if dispatch < 359 then
                                if dispatch < 356 then
                                    if dispatch < 354 then
                                        v14 = 0
                                        dispatch = 355
                                    elseif dispatch < 355 then
                                        v14 = u1958.GetSpread(v55, v5, v8, u1302)
                                        dispatch = 355
                                    else
                                        v13 = false
                                        dispatch = if u17.FakeDuck ~= true then 360 else 356
                                    end
                                elseif dispatch < 357 then
                                    v13 = false
                                    dispatch = if u17.FakeDuckActive ~= true then 360 else 357
                                elseif dispatch < 358 then
                                    v13 = u1301
                                    dispatch = if not v13 then 360 else 358
                                else
                                    v13 = not u1305
                                    dispatch = if not v13 then 360 else 359
                                end
                            elseif dispatch < 362 then
                                if dispatch < 360 then
                                    v13 = not u2958.IsActionDown("Jump")
                                    dispatch = 360
                                elseif dispatch < 361 then
           
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=GetSpread occurrence=3 offset=566013 range=564813-567213 -----
12:33:31 -- [PB SPREAD STATE]	 dispatch = if not u3070.NoSpread then 210 else 209
                    end
                elseif dispatch < 282 then
                    if dispatch < 245 then
                        if dispatch < 227 then
                            if dispatch < 218 then
                                if dispatch < 213 then
                                    if dispatch < 211 then
                                        v10 = if dispatch < 210 then
                                            0
                                        else
                                            u1958.GetInaccuracy(v9, v24, v57, v4, v60, v3, u1302, v61)
                                        dispatch = 211
                                    elseif dispatch < 212 then
                                        dispatch = if not u3070.NoSpread then 213 else 212
                                    else
                                        v60 = 0
                                        dispatch = 214
                                    end
                                elseif dispatch < 215 then
                                    if dispatch < 214 then
                                        v60 = u1958.GetSpread(v24, v57, v8, u1302)
                                        dispatch = 214
                                    else
                                        v8 = false
                                        dispatch = if u17.FakeDuck ~= true then 219 else 215
                                    end
                                elseif dispatch < 216 then
                                    v8 = false
                                    dispatch = if u17.FakeDuckActive ~= true then 219 else 216
                                elseif dispatch < 217 then
                                    v8 = u1301
                                    dispatch = if not v8 then 219 else 217
                                else
                                    v8 = not u1305
                                    dispatch = if not v8 then 219 else 218
                                end
                            elseif dispatch < 222 then
                                if dispatch < 220 then
                                    if dispatch < 219 then
                                        v8 = not u2958.IsActionDown("Jump")
                                        dispatch = 219
         
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=GetSpread occurrence=4 offset=580090 range=578890-581290 -----
12:33:31 -- [PB SPREAD STATE]	.AutoStop then 291 else 278
                        else
                            if not v25 then 291 else 279
                    elseif dispatch < 280 then
                        dispatch = if not u3070.NoSpread then 281 else 280
                    else
                        v27 = if dispatch < 281 then
                            0
                        else
                            u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                        dispatch = 282
                    end
                elseif dispatch < 318 then
                    if dispatch < 300 then
                        if dispatch < 291 then
                            if dispatch < 286 then
                                if dispatch < 284 then
                                    if dispatch < 283 then
                                        dispatch = if not u3070.NoSpread then 284 else 283
                                    else
                                        v33 = 0
                                        dispatch = 285
                                    end
                                elseif dispatch < 285 then
                                    v33 = u1958.GetSpread(v24, v57, true, u1302)
                                    dispatch = 285
                                else
                                    v34 = CalculateHitchance
                                    Hitchance_2 = u17.Hitchance
                                    dispatch = if v31 == true then 287 else 286
                                end
                            elseif dispatch < 288 then
                                v53 = not (dispatch < 287)
                                dispatch = 288
                            elseif dispatch < 289 then
                                v34 = v34(v16, v8, v29, v28, v27, v33, v12, v17, v18, v19, v20, v21, v22, v15, Hitchance_2, v24, v53, v26)
                                dispatch = if not (u17.Hitchance <= v34) then 290 else 289
                            else
                                if dispatch < 290 then
                                    u17.RagebotWantsAutoStop = true
                                else
                                    u17.RagebotWantsAutoStop = false
                                end

                                dispatch = 293
                            end
               
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=GetSpread occurrence=5 offset=588691 range=587491-589891 -----
12:33:31 -- [PB SPREAD STATE]	         end
                        elseif dispatch < 325 then
                            YM(EquippedItem.Id, v24, v59)

                            dispatch = 325
                        else
                            dispatch = if dispatch < 326 then
                                if not v26 then 354 else 326
                            else
                                if not u3070.NoSpread then 328 else 327
                        end
                    elseif dispatch < 331 then
                        if dispatch < 329 then
                            v15 = if dispatch < 328 then
                                0
                            else
                                u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                            dispatch = 329
                        elseif dispatch < 330 then
                            dispatch = if not u3070.NoSpread then 331 else 330
                        else
                            v10 = 0
                            dispatch = 332
                        end
                    elseif dispatch < 333 then
                        if dispatch < 332 then
                            v10 = u1958.GetSpread(v24, v57, true, u1302)
                            dispatch = 332
                        else
                            v7 = u2486(Vector3.new(u1286, u1287 + 1, u1288), (Vector3.new(v23 * v21, 0, v22 * v21)))
                            dispatch = if not v7 then 335 else 333
                        end
                    elseif dispatch < 334 then
                        dispatch = if not (v7.Distance < v21) then 335 else 334
                    else
                        v35 = if dispatch < 335 then math.max(0, v7.Distance - 0.25) else v21
                        dispatch = 336
                    end
                elseif dispatch < 345 then
                    if not (dispatch < 340) then
                        dispatch = if dispatch < 342 then
                            if dispatch < 341 then
                                if not v37 then 354 else 341
                            else
                                if not v38 then 354 else 342
                        else
                            if dispatch < 343 then
                                if not v39 then 354 else 343
                            else
                                if dispatch <
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=GetSpread occurrence=6 offset=613394 range=612194-614594 -----
12:33:31 -- [PB SPREAD STATE]	14 then
                            GetRagebotTarget = u17.GetRagebotTarget
                            GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                            v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                            v16 = u2316.GetVel()
                            X = v16.X
                            Y = v16.Y
                            Z = v16.Z
                            v3 = u2316.IsOnGround()
                            v4 = math.sqrt(X * X + Z * Z)
                            v2 = (if not v14.Speed then
                                15.962
                            else
                                v14.Speed[1] or v14.Speed[1] or 15.962)
                                * 0.34
                            v1 = v3 and v4 <= math.max(1.8, v2)
                            v2 = u2958.IsActionDown("Walk")
                            v5 = if not u3070.NoSpread then
                                u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                            else
                                0
                            v4 = if not u3070.NoSpread then
                                u1958.GetSpread(v14, 1, v1, u1302)
                            else
                                0
                            v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                            if GetRagebotTarget then
                                v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                                if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                    Unit = (v6 - v2).Unit
                                    u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                    v15 = true
                                end
                            end
                        end

                        if not v15
                            and u17.ExecutePrimaryFire
                            and u2958.IsActionDown("PrimaryAttack") then
                            u17.ExecutePrimaryFire(u1311, u1310)
                        end
                    end
                elseif v19 and not u1267 and u1271 <= v20 then
               
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=GetSpread occurrence=7 offset=615849 range=614649-617049 -----
12:33:31 -- [PB SPREAD STATE]	        v15 = false

                    if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                        GetRagebotTarget = u17.GetRagebotTarget
                        GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                        v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                        v16 = u2316.GetVel()
                        X = v16.X
                        Y = v16.Y
                        Z = v16.Z
                        v3 = u2316.IsOnGround()
                        v4 = math.sqrt(X * X + Z * Z)
                        v2 = (if not v14.Speed then
                            15.962
                        else
                            v14.Speed[1] or v14.Speed[1] or 15.962)
                            * 0.34
                        v1 = v3 and v4 <= math.max(1.8, v2)
                        v2 = u2958.IsActionDown("Walk")
                        v5 = if not u3070.NoSpread then
                            u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                        else
                            0
                        v4 = if not u3070.NoSpread then
                            u1958.GetSpread(v14, 1, v1, u1302)
                        else
                            0
                        v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                        if GetRagebotTarget then
                            v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                            if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                Unit = (v6 - v2).Unit
                                u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                v15 = true
                            end
                        end
                    end

                    if not v15 and u17.ExecutePrimaryFire and u2958.IsActionDown("PrimaryAttack") then
                        u17.ExecutePrimaryFire(u1311, u1310)
                    end
                end
            end
        end
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), ft (val), u1451 (val), u2316 (val), LocalPlayer (val), u1703 (val), u63 (ref)
        --
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:shot-spread token=UpdateAccuracyPenalty occurrence=1 offset=657066 range=655866-658266 -----
12:33:31 -- [PB SPREAD STATE]	                      end

                                if u1267 then
                                    v9 = os.clock()

                                    if u1268 <= v9 then
                                        u1267 = false
                                        u1268 = 0
                                        u1269 = 0
                                        u1270 = false
                                    end
                                end

                                local EquippedItem_3 = u67:GetEquippedItem()

                                if not EquippedItem_3 then
                                    u1428 = 0
                                    u1429 = 0
                                else
                                    v10 = u1958.Weapons[EquippedItem_3.Id]

                                    if v10 then
                                        if not u1645(EquippedItem_3.Id) or not (u1272 > 0) then
                                            v5 = 1
                                        else
                                            v5 = 2
                                        end

                                        v6, v2 = u1958.UpdateAccuracyPenalty(u1428, u1429, v10, v5, u1305, u1301, u1302, FIXED_DT, u1430, os.clock())
                                        u1428 = v6
                                        u1429 = v2
                                    end
                                end

                                if u1273 then
                                    v9 = os.clock()
                                    local EquippedItem_4 = u67:GetEquippedItem()

                                    if not EquippedItem_4 or not u1645(EquippedItem_4.Id) or u1267 then
                                        u1273 = false
                                        u1274 = 0
                                    else
                                        v5 = EquippedItem_4.Ammo or 0

                                        if not (v5 <= 0) then
                                            local FireRate, v11
                                            v5 = eh.Weapons[EquippedItem_4.Id]

                                            if not v5 then
                                                FireRate = 1.25
                                            else
                                                F
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:network token=FireServer occurrence=1 offset=218693 range=217543-219843 -----
12:33:31 -- [PB SPREAD STATE]	                u3205(u3134.Parent, true)

                        if u3134.Parent:IsA("PVInstance") then
                            u3134.Parent:PivotTo(v4)
                        end
                    end
                end

                if u69 then
                    u3205(u69, true)
                    u69:PivotTo((CFrame.new(u1286, u1287 + 3, u1288)) * (CFrame.Angles(0, u1310, 0)))
                    u2414.ApplyArms()
                    u2414.ApplyWeapon()
                end

                if u17 then
                    if u17.ResetDeltaSentCache then
                        u17.ResetDeltaSentCache()
                    end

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
                local v1

                if a2 < 5 then
    
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:network token=FireServer occurrence=2 offset=498840 range=497690-499990 -----
12:33:31 -- [PB SPREAD STATE]	n 115 else 114
                    else
                        WeaponDropSwap = v4:FindFirstChild("WeaponDropSwap")
                        dispatch = 115
                    end
                elseif not (dispatch < 119) then
                    if not (dispatch < 121) then
                        if not (dispatch < 122) then
                            return
                        end

                        return
                    end

                    if dispatch < 120 then
                        dispatch = if not u29 then 121 else 120
                    else
                        u29(WeaponDropSwap, v5)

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
                if LocalPlayer:GetAttribute("IsD
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT cf:network token=GetReliableEvent occurrence=1 offset=7925 range=6775-9075 -----
12:33:31 -- [PB SPREAD STATE]	Camera then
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
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u2316 (val)
    -- upvalues: u2980 (ref), u3002 (ref), u3068 (ref), u420 (ref), u1934 (val)
    local v1, v2, v3
    u419 = false
    local v4 = if not u2058 or u2058.Overrides.Yaw == nil then
        u4
12:33:31 -- [PB SPREAD STATE]	PROGRESS	20/246	decompiled=21	failures=0	hits=0
12:33:31 -- [PB SPREAD STATE]	PROGRESS	40/246	decompiled=41	failures=0	hits=0
12:33:31 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.df bytes=12255 tokens=NoSpread,GetReliableEvent,GetUnreliableEvent,FireServer,InvokeServer
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.df token=NoSpread occurrence=1 offset=5593 range=4893-6293 -----
12:33:31 -- [PB SPREAD STATE]	ireServer_2 (val), dx (val), create (val), OP_CL_SELECT_TEAM (val)
    -- upvalues: writeu8 (val)
    local v1 = os.clock()

    if u361 > 0 and v1 - u361 < 1 then
        return
    end

    u361 = v1
    v1 = u203[a1]

    if v1 then
        FireServer_2(dx, v1)
        return
    end

    v1 = create(2)
    writeu8(v1, 0, OP_CL_SELECT_TEAM)
    writeu8(v1, 1, a1)
    FireServer_2(dx, v1)
end

local u365 = {
    de_mirage = 1,
    mirage = 1,
    de_dust2 = 2,
    dust2 = 2,
    dustii = 2,
}

function u289.SendMapVote(a1) -- Line: 4; upvalues: u365 (val), u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteMapVote(u365[string.lower(a1)] or 1)))
end

function u289.SendNoSpreadVote(a1) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteMapVote(if not a1 then 10 else 11)))
end

function u289.SendSetKarambit(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_SET_KARAMBIT (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(2)
    writeu8(v1, 0, OP_CL_SET_KARAMBIT)
    writeu8(v1, 1, if not a1 then 0 else 1)
    FireServer_2(dx, v1)
end

function u289.SendSaveConfig(a1, a2) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientSaveConfig(a1, a2)))
end

function u289.SendLoadConfig(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_LOAD_CONFI
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.df token=GetReliableEvent occurrence=1 offset=10689 range=9989-11389 -----
12:33:31 -- [PB SPREAD STATE]	hen
        AdminModeration = ex:FindFirstChild("AdminModeration")

        if not AdminModeration then
            AdminModeration = ex:WaitForChild("AdminModeration", 3)
        end
    end

    if not AdminModeration then
        return false, "Network remote AdminModeration not found"
    end

    local success, err = pcall(function() -- Line: 4; upvalues: AdminModeration (val), a1 (val)
        return AdminModeration:InvokeServer(a1)
    end)

    if not success then
        return false, (tostring(err))
    end

    if typeof(err) == "table" then
        return err.success == true, (tostring(err.message or ""))
    end

    return false, "Unexpected server response"
end

function u289.GetReliableEvent() -- Line: 4; upvalues: dx (val)
    return dx
end

function u289.GetUnreliableEvent() -- Line: 4; upvalues: u503 (val)
    return u503
end

u289.OP_CL_INPUT = OP_CL_INPUT
u289.OP_CL_EQUIP = OP_CL_EQUIP
u289.OP_CL_WEAPON_ACTION = OP_CL_WEAPON_ACTION
u289.OP_CL_WORLD_SYNC = OP_CL_WORLD_SYNC
u289.OP_CL_READY = OP_CL_READY
u289.OP_CL_MOVE_CONFIG = OP_CL_MOVE_CONFIG
u289.OP_CL_SELECT_TEAM = OP_CL_SELECT_TEAM
u289.OP_CL_BUY = OP_CL_BUY
u289.OP_CL_ADMIN_HANDSHAKE = OP_CL_ADMIN_HANDSHAKE
u289.OP_CL_ADMIN_COMMAND = OP_CL_ADMIN_COMMAND
u289.OP_CL_ADMIN_ANNOUNCE = OP_CL_ADMIN_ANNOUNCE
u289.OP_CL_PING_REPORT = OP_CL_PING_REPORT
u289.OP_CL_SPECTATE_TARGET = OP_CL_SPECTATE_TARGET
u289.OP_
12:33:31 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.df token=FireServer occurrence=1 offset=1839 range=1139-2539 -----
12:33:31 -- [PB SPREAD STATE]	T_KARAMBIT
local OP_CL_SET_CLANTAG = OP.OP_CL_SET_CLANTAG
local ex = ReplicatedStorage:FindFirstChild("ex")

if not ex then
    ex = ReplicatedStorage:WaitForChild("ex", 5)
end

if not ex then
    u503 = ex

    if u503 then
        u503 = ex:WaitForChild("aq", 5)
    end
else
    u503 = ex:FindFirstChild("aq")

    if not u503 then
        u503 = ex

        if u503 then
            u503 = ex:WaitForChild("aq", 5)
        end
    end
end

if not ex then
    dx = ex

    if dx then
        dx = ex:WaitForChild("dx", 5)
    end
else
    dx = ex:FindFirstChild("dx")

    if not dx then
        dx = ex

        if dx then
            dx = ex:WaitForChild("dx", 5)
        end
    end
end

local FireServer = u503.FireServer
local FireServer_2 = dx.FireServer

local function O(a1) -- Line: 4; upvalues: FireServer (val), u503 (val)
    FireServer(u503, a1)
end

local function L(a1) -- Line: 4; upvalues: FireServer_2 (val), dx (val)
    FireServer_2(dx, a1)
end

local u100 = {}
local u154 = 0

for i = 2, 32 do
    v1 = table.create(32)

    for j = 1, 32 do
        v1[j] = (create(i))
    end

    u100[i] = v1
end

local function V(a1) -- Line: 4; upvalues: u100 (val), u154 (ref), create (val)
    local v1 = u100[a1]

    if not v1 then
        return create(a1)
    end

    u154 = u154 % 32 + 1

    return v1[u154]
end

local u156 = {}

for k = 0, 9 do
    v2 = create(2)
    writeu8(v2
12:33:32 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.db bytes=34373 tokens=FireServer
12:33:32 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.db token=FireServer occurrence=1 offset=19205 range=18505-19905 -----
12:33:32 -- [PB SPREAD STATE]	ocal function Ya()
    -- Line: 4
    -- upvalues: u232 (ref), u233 (ref), u21 (val), u227 (ref), u229 (ref), u230 (ref), u228 (ref), u231 (ref)
    if u232 and u233 then
        return
    end

    local v1 = nil

    for i, j in u21:GetChildren() do
        if j.Name ~= "Network" and j.Name ~= "Net" and not j.Name:match("^Net_") then
            continue
        end

        v1 = j
        break
    end

    if not v1 then
        v1 = u21:WaitForChild("ex", 5)
    end

    if v1 then
        u232 = v1:FindFirstChild("Reliable") or v1:WaitForChild("Reliable", 5)
        u233 = v1:FindFirstChild("Unreliable") or v1:WaitForChild("Unreliable", 5)

        if u232 then
            u227 = u232.FireServer
            u229 = u232.FireClient
            u230 = u232.FireAllClients
        end

        if u233 then
            u228 = u233.FireServer
            u231 = u233.FireClient
        end
    end
end

v2 = {
    Opcodes = dy.Opcodes,
    Enums = dy.Enums,
    Pool = {Alloc = d, Acquire = d},
    Packets = {
        Combat = {
            WriteClientWeaponAction = cS,
            ReadClientWeaponAction = cM,
            WriteServerWeaponAction = cm,
            ReadServerWeaponAction = ck,
            WriteWeaponAction = cS,
            ReadWeaponAction = ck,
            WriteHitNotify = cp,
            ReadHitNotify = cQ,
            WriteMissNotify = ci,
            ReadMissNoti
12:33:32 -- [PB SPREAD STATE]	PROGRESS	60/246	decompiled=61	failures=0	hits=2
12:33:32 -- [PB SPREAD STATE]	PROGRESS	80/246	decompiled=81	failures=0	hits=2
12:33:32 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.ff bytes=23826 tokens=NoSpread
12:33:32 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.ff token=NoSpread occurrence=1 offset=18071 range=17371-18771 -----
12:33:32 -- [PB SPREAD STATE]	+ v12 * v12)
                v12 = u58.HasScope(v6.Id)
                v1 = 0.01 < a1.GetThirdpersonDistance()
                v6 = a1.GetScopeConfig()
                local v14 = a1.GetScopeLevel()
                local CurrentCamera = workspace.CurrentCamera

                if v5 and v14 > 0 and v12 and not v1 and not v6 and CurrentCamera then
                    if not u169.Visible then
                        u169.Visible = true
                        u439 = 1
                    end

                    if u23.Visible then
                        u23.Visible = false
                    end

                    local Walk = u44.IsActionDown("Walk")
                    local v15 = a1.IsNoSpread()
                    v8 = if not v15 then
                        u51.GetInaccuracy(a1.GetAccuracyPenalty(), Weapons, 2, v3, v2, v13, a1.IsCrouching(), Walk)
                    else
                        0
                    v7 = Weapons.Inaccuracy
                        and Weapons.Inaccuracy.Stand and Weapons.Inaccuracy.Stand[2]
                        or 0.003
                    local AltFunction = Weapons.AltFunction and Weapons.AltFunction.Zoom
                    v9 = math.max(if not (v14 > 1) then AltFunction and AltFunction.First or 40 else AltFunction and AltFunction.Second or 15, 25)
                    v10 = if not v15 then math.max(v8 - v7, 0) * 320 else 0
        
12:33:32 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.ff token=NoSpread occurrence=2 offset=22222 range=21522-22922 -----
12:33:32 -- [PB SPREAD STATE]	
                        u438 = Gap_2
                        v7 = u72.Length * 0.5
                        Top.Position = UDim2.new(0.5, 0, 0.5, -Gap_2 - v7)
                        Bottom.Position = UDim2.new(0.5, 0, 0.5, Gap_2 + v7)
                        Left.Position = UDim2.new(0.5, -Gap_2 - v7, 0.5, 0)
                        Right.Position = UDim2.new(0.5, Gap_2 + v7, 0.5, 0)

                        if u72.ImageId ~= "" then
                            ImageLabel.Size = UDim2.fromOffset(u72.ImageSize, u72.ImageSize)
                        end
                    end

                    return
                end

                local Gap_3 = u72.Gap

                if not a1.IsNoSpread() and CurrentCamera then
                    v8 = if not v12 then 1 else if not (v14 > 0) then 1 else 2
                    local Walk_2 = u44.IsActionDown("Walk")
                    v10 = u51.GetInaccuracy(a1.GetAccuracyPenalty(), Weapons, v8, v3, v2, v13, a1.IsCrouching(), Walk_2)
                    v9 = v13 and v3 <= 1.8
                    v9 = v10 + u51.GetSpread(Weapons, v8, v9, a1.IsCrouching())
                    v10 = CurrentCamera.ViewportSize.Y * 0.5
                    v11 = math.tan((math.rad(CurrentCamera.FieldOfView)) * 0.5)
                    Gap_3 = (math.clamp(v9 * v10 / v11, 0, v10))
                        + ((Weapons.CrosshairMinDistance or 4) - 4)
          
12:33:32 -- [PB SPREAD STATE]	PROGRESS	100/246	decompiled=101	failures=0	hits=3
12:33:32 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.p.ce.w bytes=132091 tokens=NoSpread,SpreadSeed
12:33:32 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.p.ce.w token=NoSpread occurrence=1 offset=13144 range=12444-13844 -----
12:33:32 -- [PB SPREAD STATE]	p((v4.Position - a1).Magnitude / Magnitude, 0, 1)
    local v6 = resolvePlayer(v4.Instance) or resolveSlot(v4.Instance)

    return v5, v6, v4.Position, v4.Normal
end

u188.trace_line = u188.line

function u122.trace_line(a1, a2) -- Line: 4; upvalues: u188 (val)
    return u188.line(a1, a2)
end

function u122.get_server_info() -- Line: 4; upvalues: u24 (val), ClientState (val), getEngineDelta (val)
    local v1
    local GameStats = u24:FindFirstChild("GameStats")
    local v2 = GameStats and GameStats:GetAttribute("Map") or "de_mirage"
    local v3 = false

    if not GameStats then
        if ClientState
            and ClientState.AdminModifiers
            and ClientState.AdminModifiers.NoSpread == true then
            v3 = true
        end
    elseif GameStats:GetAttribute("NoSpreadRound") == true
        or ClientState
            and ClientState.AdminModifiers and ClientState.AdminModifiers.NoSpread == true then
        v3 = true
    end

    local v4 = 64

    if getEngineDelta then
        v1 = getEngineDelta()

        if v1 and v1 > 0 then
            v4 = math.round(1 / v1)
        end
    end

    v1 = {}
    v1.tickrate = v4
    v1.spread = not v3
    v1.nospread = v3
    v1.no_spread = v3
    v1.map = v2
    v1.map_name = v2
    v1.state = GameStats and GameStats:GetAttribute("State") or "Warmup"

    return v1
end

function u122.is_typing() -- Line: 4; upvalues:
12:33:32 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.p.ce.w token=SpreadSeed occurrence=1 offset=36058 range=35358-36758 -----
12:33:32 -- [PB SPREAD STATE]	 = 0,
        magnitude = 0,
        magnitude_variance = 0,
    }
end

function u316.get_seed(a1)
    -- Line: 4
    -- upvalues: WeaponMath (val), isLocalTarget (val), resolvePlayer (val), getLocalTick (val), ClientState (val)
    -- upvalues: getLocalAngles (val), u316 (val)
    local v1

    if WeaponMath then
        if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
            v1 = u316.get_recoil(a1)
            return v1 and v1.seed or 0
        end

        v1 = getLocalTick()
        local v2 = ClientState and ClientState.GetSpreadSalt and ClientState.GetSpreadSalt()
            or 0
        local v3, v4 = getLocalAngles()
        local success, err = pcall(WeaponMath.SpreadSeed, v1, v2, v4, v3)

        if success and type(err) == "number" then
            return err
        end
    end

    v1 = u316.get_recoil(a1)

    return v1 and v1.seed or 0
end

if type(u316) == "table" and not table.isfrozen(u316) then
    table.freeze(u316)
end

local u370 = {}

function u370.get_velocity(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), getLocalVel (val), STATIC_ENTITY_API (val)
    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        return STATIC_ENTITY_API.get_player_velocity(a1)
    end

    return getLocalVel()
end

function u370.get_speed(a1, a2) -- Line: 4; upvalues: u370 (val)
    local v1 = u370.get_velocity
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.p.ce.ag bytes=38968 tokens=InvokeServer
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.p.ce.ag token=InvokeServer occurrence=1 offset=4366 range=3666-5066 -----
12:33:33 -- [PB SPREAD STATE]	       if not v3 then
                return {
                    Success = false,
                    StatusCode = 503,
                    StatusMessage = "Service Unavailable",
                    Body = "",
                    Error = "LuaHttpProxy RemoteFunction is unavailable on server",
                    Headers = {},
                }
            end

            local v4 = {Url = Url}
            local Method = a1.Method or a1.method or "GET"
            v4.Method = Method
            local Headers = a1.Headers or a1.headers
            v4.Headers = Headers
            local Body = a1.Body or a1.body or a1.data
            v4.Body = Body
            local success, err = pcall(v3.InvokeServer, v3, v4)

            if not success then
                return {
                    Success = false,
                    StatusCode = 500,
                    StatusMessage = "Internal Client Error",
                    Body = "",
                    Headers = {},
                    Error = tostring(err),
                }
            end

            if type(err) ~= "table" then
                return {
                    Success = false,
                    StatusCode = 502,
                    StatusMessage = "Bad Gateway",
                    Body = "",
                    Error = "Server returned invalid response structure",
                    Headers = {},
           
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.p.ae bytes=15876 tokens=FireServer,InvokeServer
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.p.ae token=FireServer occurrence=1 offset=230 range=1-930 -----
12:33:33 -- [PB SPREAD STATE]	-- Script path: game:GetService("ReplicatedStorage").SharedEngine.p.ae
-- Decompile time: 5.07 ms

local find = string.find
local v1 = {
    BLOCKED_METHODS = table.freeze({}),
    BLOCKED_REMOTE_METHODS = table.freeze({
        FireServer = true,
        fireServer = true,
        InvokeServer = true,
        invokeServer = true,
        Fire = true,
        fire = true,
        Invoke = true,
        invoke = true,
    }),
    BLOCKED_CLASSES = table.freeze({}),
    BLOCKED_SERVICES = table.freeze({}),
    AnalyzeTokens = function(a1) -- Line: 4
        return true, nil
    end,
    AnalyzeAst = function(a1) -- Line: 4
        return true, nil
    end,
    AnalyzeSource = function(a1) -- Line: 4
        return true, nil
    end,
}

local function m(a1) -- Line: 4; upvalues: find (val)
    if #a1 ~= 0 and not (#a1 > 262144) then
        local v1 = true

        if find(a1, "SoundId", 1, true) == nil then
           
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.p.de bytes=3917 tokens=InvokeServer
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.p.de token=InvokeServer occurrence=1 offset=3196 range=2496-3896 -----
12:33:33 -- [PB SPREAD STATE]	nabled == true) then
        if a2 then
            _pcall(a2, a1)
        end

        return
    end

    u26.FilterSync(a1)

    local v1 = u31[a1]

    if v1 ~= nil and v1 ~= a1 then
        a2(v1)
        return
    end

    v1 = u33[a1]

    if v1 then
        table.insert(v1, a2)
        return
    end

    local u31_2 = {a2}
    u33[a1] = u31_2

    spawn(function()
        -- Line: 4
        -- upvalues: L (upval), _pcall (upval), a1 (val), u32 (upval), u31 (upval), u33 (upval), u31_2 (val)
        local v1, v2
        local u1 = L()
        local v3 = nil

        if u1 then
            v1, v2 = _pcall(function() -- Line: 4; upvalues: u1 (val), a1 (upval)
                return u1:InvokeServer(a1)
            end)

            if v1 and type(v2) == "string" then
                v3 = v2
            end
        end

        v1 = v3 or a1

        if u32 < 10000 then
            u32 = u32 + 1
            u31[a1] = v1
        end

        u33[a1] = nil
        v2 = #u31_2

        for i = 1, v2 do
            v3 = u31_2[i]
            _pcall(v3, v1)
        end
    end)
end

function u26.SanitizeSync(a1, a2) -- Line: 4; upvalues: u26 (val), _pcall (val)
    if not (u26.Enabled == true) then
        if a2 then
            _pcall(a2, a1)
        end

        return a1
    end

    local v1 = u26.FilterSync(a1)

    if a2 then
        u26.FilterAsync(a1, a2)
    end

    retu
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.et bytes=37562 tokens=GetReliableEvent
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.et token=GetReliableEvent occurrence=1 offset=2746 range=2046-3446 -----
12:33:33 -- [PB SPREAD STATE]	 0.88),
        }
        v3[i] = v2
    end

    return v3
end

function u131.Init(a1)
    -- Line: 4
    -- upvalues: u17 (val), u52 (val), u75 (val), u24 (val), fromRGB (val), T (val), TAB_Y (val), GRADS (val)
    -- upvalues: COLORS (val), TAB_H (val), TWEENS (val), FONTS (val), ASSETS (val), u66 (val), u59 (val), u83 (val)
    -- upvalues: u91 (val), u99 (val), u107 (val), u115 (val), u123 (val), by (val), u131 (val), u25 (val), u16 (val)
    local Frame_6, v1, v2
    local LocalPlayer = u17.LocalPlayer

    if not LocalPlayer then
        LocalPlayer = u17.PlayerAdded:Wait()
    end

    local v3 = LocalPlayer:WaitForChild("PlayerGui")
    local reliableEvent = a1.reliableEvent or u52.GetReliableEvent()
    local PenabloxMainMenuGui = v3:FindFirstChild("PenabloxMainMenuGui")

    if PenabloxMainMenuGui then
        PenabloxMainMenuGui:Destroy()
    end

    local PenabloxMainMenuPreview = v3:FindFirstChild("PenabloxMainMenuPreview")

    if PenabloxMainMenuPreview then
        PenabloxMainMenuPreview:Destroy()
    end

    local u38 = u75.createBlurSystem()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "PenabloxMainMenuGui"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.DisplayOrder = 100
    ScreenGui.P
12:33:33 -- [PB SPREAD STATE]	PROGRESS	120/246	decompiled=121	failures=0	hits=8
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.et.ci bytes=42054 tokens=FireServer
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.et.ci token=FireServer occurrence=1 offset=10580 range=9880-11280 -----
12:33:33 -- [PB SPREAD STATE]	 Enum.FillDirection.Horizontal
        v3.VerticalAlignment = Enum.VerticalAlignment.Center
        v3.SortOrder = Enum.SortOrder.LayoutOrder
        v3.Padding = UDim.new(0, 6)
        v3.Parent = u433

        local function O(a1) -- Line: 4; upvalues: ReplicatedStorage (upval)
            local ex = ReplicatedStorage:FindFirstChild("ex")
            local InventoryPacketEvent = if not ex then nil else ex:FindFirstChild("InventoryPacketEvent")

            if InventoryPacketEvent and InventoryPacketEvent:IsA("RemoteEvent") then
                local v1 = buffer.create(2)
                buffer.writeu8(v1, 0, 6)
                buffer.writeu8(v1, 1, a1)
                InventoryPacketEvent.FireServer(InventoryPacketEvent, v1)
            end
        end

        local function Z()
            -- Line: 4
            -- upvalues: u34 (upval), localPlayer (val), ImageLabel_2 (val), u245 (val), u317 (val), u405 (val)
            -- upvalues: COLORS (val)
            local v1 = u34.GetPlayerMedal(localPlayer)
            u34.ApplyToVisual(ImageLabel_2, v1)
            u245.SetMedal(v1)

            local v2 = u34.Get(v1)

            if v2 then
                u317.Color = v2.RarityColor
                u317.Transparency = 0.25
                u405.TextColor3 = v2.RarityColor:Lerp(COLORS.WHITE, 0.48)

                return
            end

            u317.Color = COLORS.WHITE
    
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.et.ci token=FireServer occurrence=2 offset=39650 range=38950-40350 -----
12:33:33 -- [PB SPREAD STATE]	            else
                "CLIENT DAMAGE PREDICTION: ENABLED"
            MenuTheme.playTween(
                u1139,
                TWEENS.T02,
                {TextTransparency = if not v1 then 0.46 else 0.06}
            )

            local ex = ReplicatedStorage:FindFirstChild("ex")
            local InventoryPacketEvent = if not ex then nil else ex:FindFirstChild("InventoryPacketEvent")

            if InventoryPacketEvent and InventoryPacketEvent:IsA("RemoteEvent") then
                v1 = buffer.create(2)
                buffer.writeu8(v1, 0, 7)

                local v3 = if not v2 then 0 else 1
                buffer.writeu8(v1, 1, v3)
                InventoryPacketEvent.FireServer(InventoryPacketEvent, v1)
            end

            MenuTheme.showMenuNotify(Home, if not v2 then "Client Damage Prediction: DISABLED" else "Client Damage Prediction: ENABLED", if not v2 then COLORS.MUTED else COLORS.WHITE)
        end)

        ;(localPlayer:GetAttributeChangedSignal("ClientDamagePrediction")):Connect(function()
            -- Line: 4
            -- upvalues: localPlayer (val), u1139 (val), MenuTheme (val), TWEENS (val)
            local v1
            u1139.Text = if not (localPlayer:GetAttribute("ClientDamagePrediction") == true) then
                "CLIENT DAMAGE PREDICTION: DISABLED"
            else
                "CLIENT DAMAGE PREDICTION: ENABLED"

   
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.et.dv bytes=30090 tokens=noSpread
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.et.dv token=noSpread occurrence=1 offset=14379 range=13679-15079 -----
12:33:33 -- [PB SPREAD STATE]	         v6 = nil

                            for k, n in j.playerList, v5, v6 do
                                if type(n) == "table" and n.userId then
                                    v8 = {
                                        userId = tonumber(n.userId) or 0,
                                        name = tostring(n.name or "Player"),
                                        displayName = tostring(n.displayName or n.name or "Player"),
                                    }
                                    insert(v3, v8)
                                end
                            end
                        end

                        v4 = true

                        if j.noSpread ~= true then
                            v4 = v2 and v14
                        end

                        v5 = tostring(j.name or "Server #" .. i)
                        v1 = if not v4 then
                            v5
                        else
                            if string.find(v5, "^%[NS%]") then v5 else "[NS] " .. v5
                        v7 = {
                            maxPlayers = 20,
                            id = tostring(j.id or j.jobId),
                            name = v1,
                            map = if not v2 then tostring(j.map or "de_mirage") else v13,
                            ping = if not v2 then tonumber(j.ping) or 45 else v11,
    
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.et.by bytes=23930 tokens=FireServer
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.et.by token=FireServer occurrence=1 offset=21174 range=20474-21874 -----
12:33:33 -- [PB SPREAD STATE]	       TextButton_2.Text = if price ~= 0 then "BUY" else "CLAIM"
                TextButton.Visible = true
            end)
        end

        task.spawn(function()
            -- Line: 4
            -- upvalues: ReplicatedStorage (upval), u774 (ref), u775 (ref), userInventoryItems (val), i (val), a2 (val)
            -- upvalues: ITEM_DEFINITIONS (val), a1 (val), COLORS (val)
            local InventoryPacketEvent
            local ex = ReplicatedStorage:WaitForChild("ex", 10)

            if not (if not ex then nil else ex:WaitForChild("InventoryPacketEvent", 10)) then
                return
            end

            u774 = InventoryPacketEvent
            u775 = InventoryPacketEvent.FireServer

            InventoryPacketEvent.OnClientEvent:Connect(function(a1_2)
                -- Line: 4
                -- upvalues: userInventoryItems (upval), i (upval), a2 (upval), ITEM_DEFINITIONS (upval), a1 (upval)
                -- upvalues: COLORS (upval)
                local v1, v2, v3, v4, v5, v6, v7

                if typeof(a1_2) ~= "buffer" then
                    return
                end

                local v8 = buffer.len(a1_2)

                if v8 < 2 then
                    return
                end

                local v9 = buffer.readu8(a1_2, 0)

                if v9 ~= 1 then
                    if v9 == 2 then
                        if v8 < 7 then
  
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.bb.er bytes=97605 tokens=NoSpread
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.bb.er token=NoSpread occurrence=1 offset=19584 range=18884-20284 -----
12:33:33 -- [PB SPREAD STATE]	                 v15, v16 = SimulateBulletRayToTarget(a2, a14, a16, worldBulletRayParams, v17)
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
           
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.fh bytes=15262 tokens=CalculateSpreadOffset,SpreadSeed
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.fh token=CalculateSpreadOffset occurrence=1 offset=5797 range=5097-6497 -----
12:33:33 -- [PB SPREAD STATE]	2(v5, 0, v4)

        v5 = u62
        local v6 = v3 * (buffer.readf32(v5, 0))
        v4 = u62

        buffer.writef32(v4, 0, v6)

        v4 = u62
        local v7 = (buffer.readf32(v4, 0)) + a1
        v6 = u62

        buffer.writef32(v6, 0, v7)

        return (buffer.readf32(u62, 0))
    end
end

function u48.GetSpread(a1, a2, a3, a4) -- Line: 4
    if a1 and a1.Spread then
        local v1 = a1.Spread[a2] or a1.Spread[1] or 0.001

        if a3 then
            if a4 then
                return v1 * 0.55
            end

            return v1 * 0.75
        end

        if a4 then
            return v1 * 0.85
        end

        return v1
    end

    return 0.001
end

function u48.CalculateSpreadOffset(a1, a2, a3) -- Line: 4; upvalues: u40 (val), u104 (val)
    if not u40.IsTrusted(u104, true) then
        return 999999, 999999
    end

    local v1 = a1(0, 1) * a2
    local v2 = a1(0, 6.283185307179586)
    local v3 = a1(0, 6.283185307179586)
    local v4 = a1(0, 1) * a3

    return v1 * math.cos(v2) + v4 * math.cos(v3), v1 * math.sin(v2) + v4 * math.sin(v3)
end

local function g(a1, a2, a3, a4, a5) -- Line: 4; upvalues: clamp (val)
    if a3 == a2 then
        return a4
    end

    local v1 = clamp((a1 - a2) / (a3 - a2), 0, 1)

    return a4 + (a5 - a4) * v1
end

function u48.UpdateAccuracyPenalty(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 4
    -- upvalu
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.fh token=SpreadSeed occurrence=1 offset=1704 range=1004-2404 -----
12:33:33 -- [PB SPREAD STATE]	hickness = 0.8, Solid = true},
    Glass = {PenetrationModifier = 0.95, MaxThickness = 5, Solid = true},
    Default = {PenetrationModifier = 0.5, MaxThickness = 1.5, Solid = true},
}
u48.Weapons = v3.Weapons
local u62 = buffer.create(4)

function u48.f32(a1) -- Line: 4; upvalues: u62 (val)
    buffer.writef32(u62, 0, a1)
    return (buffer.readf32(u62, 0))
end

local v4 = os.clock()
v2 = v4 - v4
local u72 = floor(v2) + 2654435769
local u76 = floor(v2) + 34283
local u80 = floor(v2) + 49843
local u84 = floor(v2) + 16807
local u88 = floor(v2) + 127773
local u92 = floor(v2) + 2836
local u96 = floor(v2) + 2147483647
local u100 = floor(v2) + 67108864
local u104 = debug.info(1, "s")

function u48.SpreadSeed(a1, a2, a3, a4)
    -- Line: 4
    -- upvalues: u40 (val), u104 (val), floor (val), bxor (val), u72 (val), rshift (val), u76 (val), u80 (val)
    -- upvalues: clamp (val)
    if not u40.IsTrusted(u104, true) then
        return (math.random(1, 256))
    end

    local v1 = bxor(bxor(floor(a1 or 0) % 65536, a2 or 0), u72)
    local v2 = (bxor(v1, (rshift(v1, 16)))) * u76 % 4294967296
    v1 = (bxor(v2, (rshift(v2, 13)))) * u80 % 4294967296
    v2 = bxor(v1, (rshift(v1, 16)))

    if a3 ~= nil and a4 ~= nil then
        local v3 = math.round((a3 % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 * 10430.219195527361)
            % 65535
        local v4 = (clamp(math.round(
12:33:33 -- [PB SPREAD STATE]	PROGRESS	140/246	decompiled=141	failures=0	hits=13
12:33:33 -- [PB SPREAD STATE]	PROGRESS	160/246	decompiled=161	failures=0	hits=13
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.ev.dd.u bytes=22329 tokens=FireServer
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.ev.dd.u token=FireServer occurrence=1 offset=16060 range=15360-16760 -----
12:33:33 -- [PB SPREAD STATE]	 bit32.bor(v13, FLAG_SHIFT)
                end

                if v12.wantCharge then
                    v13 = bit32.bor(v13, FLAG_DT_CHARGE)
                end

                if v12.wantRelease then
                    v13 = bit32.bor(v13, FLAG_DT_RELEASE)
                end

                if v12.hasPitch then
                    v13 = bit32.bor(v13, FLAG_HAS_PITCH)
                end

                if v12.autoStopAir then
                    v13 = bit32.bor(v13, FLAG_AUTOSTOP_AIR)
                end

                u112[v7] = v13
                u117[v7] = v12.dirByte
                u122[v7] = v12.pitchByte
            end
        end

        if v7 > 0 then
            v42.FireServer(v42, (u16.PackInputCmd(v41, v7, u72, u112, u117, u122, SPAWN_POS_2, v38, v39, v40, fakeTwistRad)))
        end
    end

    return v35
end

local function xI(a1, a2)
    -- Line: 4
    -- upvalues: u73 (ref), u107 (val), HISTORY_SIZE (val), u79 (ref), u77 (ref), u78 (ref), u74 (ref), TICK_RATE (val)
    -- upvalues: u72 (ref), u76 (ref)
    local v1
    u73 = a1
    local v2 = u107[a1 % HISTORY_SIZE + 1]

    if v2 and v2.tick == a1 and 0 < v2.sentTime then
        v1 = math.clamp(os.clock() - v2.sentTime, 0.001, 1)

        if not u79 then
            u77 = v1
            u78 = v1
            u79 = true
        else
            u77 = u77 * 0.9 + v1 * 0.1
            u78 = u78 * 0.
12:33:33 -- [PB SPREAD STATE]	HIT ReplicatedStorage.SharedEngine.em.cm bytes=37297 tokens=FireServer
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.em.cm token=FireServer occurrence=1 offset=16303 range=15603-17003 -----
12:33:33 -- [PB SPREAD STATE]	turn
                    end
                end
            end
        end

        local function I(a1) -- Line: 4; upvalues: ReplicatedStorage (upval)
            local ex = ReplicatedStorage:FindFirstChild("ex")
            local InventoryPacketEvent = ex and ex:FindFirstChild("InventoryPacketEvent")

            if not InventoryPacketEvent then
                return
            end

            local v1 = math.min(#a1, 64)
            local v2 = buffer.create(v1 + 2)

            buffer.writeu8(v2, 0, 5)
            buffer.writeu8(v2, 1, v1)

            if v1 > 0 then
                buffer.writestring(v2, 2, (string.sub(a1, 1, v1)))
            end

            InventoryPacketEvent.FireServer(InventoryPacketEvent, v2)
        end

        v2:CreateButtonPair(
            {
                Name = "Set autoload",
                Callback = function() -- Line: 4; upvalues: u17 (ref), u16 (ref), u32 (upval), I (val), u26 (val)
                    local v1
                    local Text = u17 and u17.Input and u17.Input.Text or u16

                    if (Text and Text:match("^%s*(.-)%s*$") or "") == "" then
                        u32:Notification({Title = "Autoload", Text = "Select a config first!", Duration = 3})
                        return
                    end

                    I(v1)

                    if u26 and u26.SetItemBadge then
                        
12:33:33 -- [PB SPREAD STATE]	----- CONTEXT ReplicatedStorage.SharedEngine.em.cm token=FireServer occurrence=2 offset=17896 range=17196-18596 -----
12:33:33 -- [PB SPREAD STATE]	             Text = string.format("Set autoload to '%s'", v1),
                    })
                end,
            },
            {
                Name = "Clear autoload",
                Callback = function() -- Line: 4; upvalues: ReplicatedStorage (upval), u26 (val), u32 (upval)
                    local ex = ReplicatedStorage:FindFirstChild("ex")
                    local InventoryPacketEvent = ex and ex:FindFirstChild("InventoryPacketEvent")

                    if InventoryPacketEvent then
                        local v1 = buffer.create(2)
                        buffer.writeu8(v1, 0, 5)
                        buffer.writeu8(v1, 1, 0)
                        InventoryPacketEvent.FireServer(InventoryPacketEvent, v1)
                    end

                    if u26 and u26.SetItemBadge then
                        u26:SetItemBadge(nil, nil)
                    end

                    u32:Notification({Title = "Autoload", Text = "Cleared autoload config", Duration = 2})
                end,
            }
        )

        local u93 = v2:CreateTextBox({Name = "Config Code", Placeholder = "config_code"})

        function u32.OnShareCodeUpdated(a1) -- Line: 4
            if setclipboard then
                pcall(setclipboard, a1)
            end
        end

        local u96 = {
            ["й"] = "q",
            ["ц"] = "w",
            ["у"] = "e",
         
12:33:33 -- [PB SPREAD STATE]	PROGRESS	180/246	decompiled=181	failures=0	hits=15
12:33:34 -- [PB SPREAD STATE]	PROGRESS	200/246	decompiled=201	failures=0	hits=15
12:33:34 -- [PB SPREAD STATE]	PROGRESS	220/246	decompiled=219	failures=2	hits=15
12:33:34 -- [PB SPREAD STATE]	HIT StarterPlayer.StarterPlayerScripts.dg bytes=454032 tokens=NoSpread,GetReliableEvent,GetUnreliableEvent,FireServer
12:33:34 -- [PB SPREAD STATE]	----- CONTEXT StarterPlayer.StarterPlayerScripts.dg token=NoSpread occurrence=1 offset=448456 range=447756-449156 -----
12:33:34 -- [PB SPREAD STATE]	n
                    v1 = true

                    if LocalPlayer:GetAttribute("IsAdminPanelOpen") ~= true then
                        v1 = LocalPlayer:GetAttribute("IsTabCursor") == true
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
        -- upvalues: u111 (va
12:33:34 -- [PB SPREAD STATE]	----- CONTEXT StarterPlayer.StarterPlayerScripts.dg token=GetReliableEvent occurrence=1 offset=1717 range=1017-2417 -----
12:33:34 -- [PB SPREAD STATE]	WaitForChild("PlayerGui")
local SharedEngine = u21:WaitForChild("SharedEngine")
local u48 = require(SharedEngine:WaitForChild("at"))
local u55 = require(SharedEngine:WaitForChild("ax"))
local u62 = require(SharedEngine:WaitForChild("fh"))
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
 
12:33:34 -- [PB SPREAD STATE]	HIT StarterPlayer.StarterPlayerScripts.cz bytes=181069 tokens=InvokeServer
12:33:34 -- [PB SPREAD STATE]	----- CONTEXT StarterPlayer.StarterPlayerScripts.cz token=InvokeServer occurrence=1 offset=175433 range=174733-176133 -----
12:33:34 -- [PB SPREAD STATE]	   end

        local function Op(a1) -- Line: 4; upvalues: u22 (upval), u223 (val), OV (val)
            local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
            local u17 = if not MedalAdminAction then
                nil
            else
                if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

            if not u17 then
                u223.Text = "MedalAdminAction remote missing"
                return
            end

            u223.Text = "Loading..."
            task.spawn(function() -- Line: 4; upvalues: u17 (val), a1 (val), OV (upval), u223 (upval)
                local success, err = pcall(u17.InvokeServer, u17, "get", a1)

                if success then
                    OV(err)
                    return
                end

                u223.Text = "Invoke error"
            end)
        end

        v2.MouseButton1Click:Connect(function() -- Line: 4; upvalues: u57 (val), u22 (upval), u223 (val), OV (val)
            local v1 = tonumber(u57.Text)

            if v1 and v1 > 0 then
                local u7 = math.floor(v1)
                local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
                local u24 = if not MedalAdminAction then
                    nil
                else
                    if not MedalAdminAction
12:33:34 -- [PB SPREAD STATE]	----- CONTEXT StarterPlayer.StarterPlayerScripts.cz token=InvokeServer occurrence=3 offset=177519 range=176819-178219 -----
12:33:34 -- [PB SPREAD STATE]	= "Invalid UserId"
        end)

        u320.MouseButton1Click:Connect(function() -- Line: 4; upvalues: u1 (ref), u22 (upval), OV (val)
            if u1 <= 0 then
                return
            end

            local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
            local u18 = if not MedalAdminAction then
                nil
            else
                if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

            if not u18 then
                return
            end

            task.spawn(function() -- Line: 4; upvalues: u18 (val), u1 (upval), OV (upval)
                local success, err = pcall(u18.InvokeServer, u18, "give_star", u1)

                if success then
                    OV(err)
                end
            end)
        end)

        u348.MouseButton1Click:Connect(function() -- Line: 4; upvalues: u1 (ref), u22 (upval), OV (val)
            if u1 <= 0 then
                return
            end

            local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
            local u18 = if not MedalAdminAction then
                nil
            else
                if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

            if not u18 then
                return
            end

            task.spawn(
12:33:35 -- [PB SPREAD STATE]	HIT Players.ink_lov2.PlayerScripts.cf bytes=871616 tokens=NoSpread,CalculateSpreadOffset,SpreadSeed,GetReliableEvent,GetUnreliableEvent,FireServer
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=NoSpread occurrence=1 offset=21843 range=21143-22543 -----
12:33:35 -- [PB SPREAD STATE]	            if v1 then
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
           
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=NoSpread occurrence=2 offset=312882 range=312182-313582 -----
12:33:35 -- [PB SPREAD STATE]	3 then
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
        
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=NoSpread occurrence=3 offset=425522 range=424822-426222 -----
12:33:35 -- [PB SPREAD STATE]	                       v10 = 0.003
                                dispatch = 347
                            elseif dispatch < 348 then
                                dispatch = if not (u1428 < v10) then 349 else 348
                            else
                                u1428 = v10
                                dispatch = 349
                            end
                        elseif dispatch < 351 then
                            if dispatch < 350 then
                                Walk = u2958.IsActionDown("Walk")
                                v15 = u1958.GetInaccuracy(u1428, v55, v5, v13, v9, v11, u1302, Walk)
                                dispatch = if not u3070.NoSpread then 351 else 350
                            else
                                v15 = 0
                                v6 = 0
                                dispatch = 352
                            end
                        elseif dispatch < 352 then
                            v6 = v15
                            dispatch = 352
                        else
                            dispatch = if not u3070.NoSpread then 354 else 353
                        end
                    elseif dispatch < 380 then
                        if dispatch < 366 then
                            if dispatch < 359 then
                                if dispatch < 356 then
                
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=GetReliableEvent occurrence=1 offset=7921 range=7221-8621 -----
12:33:35 -- [PB SPREAD STATE]	s:FindFirstChild(LocalPlayer.Name)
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
local u
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=FireServer occurrence=1 offset=218689 range=217989-219389 -----
12:33:35 -- [PB SPREAD STATE]	       u2414.ApplyWeapon()
                end

                if u17 then
                    if u17.ResetDeltaSentCache then
                        u17.ResetDeltaSentCache()
                    end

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
                -- upvalues: ReadServerWeaponAction (val), EnumToId 
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=FireServer occurrence=2 offset=498836 range=498136-499536 -----
12:33:35 -- [PB SPREAD STATE]	
                    if dispatch < 120 then
                        dispatch = if not u29 then 121 else 120
                    else
                        u29(WeaponDropSwap, v5)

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
               
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=CalculateSpreadOffset occurrence=1 offset=450162 range=449462-450862 -----
12:33:35 -- [PB SPREAD STATE]	 u1958.UniformRandomStream(v17)
                        dispatch = if not u3070.NoSpread then 444 else 443
                    end
                elseif dispatch < 512 then
                    if dispatch < 470 then
                        if dispatch < 456 then
                            if dispatch < 449 then
                                if dispatch < 446 then
                                    if dispatch < 444 then
                                        v19 = 0
                                        v20 = 0
                                        dispatch = 445
                                    elseif dispatch < 445 then
                                        v21, v22 = u1958.CalculateSpreadOffset(v18, v15, v14)
                                        v19 = v21
                                        v20 = v22
                                        dispatch = 445
                                    else
                                        v18 = math.cos(v44)
                                        v17 = math.sin(v44)
                                        v15 = math.cos(v60)
                                        v14 = math.sin(v60)
                                        v21 = Vector3.new(-v14 * v18, v17, -v15 * v18)
                                        v22 = Vector3.new(v15, 0, -v14)
                                        v24 = Vector3.new(-v14 * -v17
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cf token=UpdateAccuracyPenalty occurrence=1 offset=657062 range=656362-657762 -----
12:33:35 -- [PB SPREAD STATE]	ocal EquippedItem_3 = u67:GetEquippedItem()

                                if not EquippedItem_3 then
                                    u1428 = 0
                                    u1429 = 0
                                else
                                    v10 = u1958.Weapons[EquippedItem_3.Id]

                                    if v10 then
                                        if not u1645(EquippedItem_3.Id) or not (u1272 > 0) then
                                            v5 = 1
                                        else
                                            v5 = 2
                                        end

                                        v6, v2 = u1958.UpdateAccuracyPenalty(u1428, u1429, v10, v5, u1305, u1301, u1302, FIXED_DT, u1430, os.clock())
                                        u1428 = v6
                                        u1429 = v2
                                    end
                                end

                                if u1273 then
                                    v9 = os.clock()
                                    local EquippedItem_4 = u67:GetEquippedItem()

                                    if not EquippedItem_4 or not u1645(EquippedItem_4.Id) or u1267 then
                                        u1273 = false
                                        u1274 = 0
                                    els
12:33:35 -- [PB SPREAD STATE]	HIT Players.ink_lov2.PlayerScripts.dg bytes=454028 tokens=NoSpread,GetReliableEvent,GetUnreliableEvent,FireServer
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.dg token=NoSpread occurrence=1 offset=448452 range=447752-449152 -----
12:33:35 -- [PB SPREAD STATE]	n
                    v1 = true

                    if LocalPlayer:GetAttribute("IsAdminPanelOpen") ~= true then
                        v1 = LocalPlayer:GetAttribute("IsTabCursor") == true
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
        -- upvalues: u111 (va
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.dg token=GetReliableEvent occurrence=1 offset=1713 range=1013-2413 -----
12:33:35 -- [PB SPREAD STATE]	WaitForChild("PlayerGui")
local SharedEngine = u21:WaitForChild("SharedEngine")
local u48 = require(SharedEngine:WaitForChild("at"))
local u55 = require(SharedEngine:WaitForChild("ax"))
local u62 = require(SharedEngine:WaitForChild("fh"))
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
 
12:33:35 -- [PB SPREAD STATE]	PROGRESS	240/246	decompiled=238	failures=2	hits=19
12:33:35 -- [PB SPREAD STATE]	HIT Players.ink_lov2.PlayerScripts.cz bytes=181065 tokens=InvokeServer
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cz token=InvokeServer occurrence=1 offset=175429 range=174729-176129 -----
12:33:35 -- [PB SPREAD STATE]	   end

        local function Op(a1) -- Line: 4; upvalues: u22 (upval), u223 (val), OV (val)
            local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
            local u17 = if not MedalAdminAction then
                nil
            else
                if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

            if not u17 then
                u223.Text = "MedalAdminAction remote missing"
                return
            end

            u223.Text = "Loading..."
            task.spawn(function() -- Line: 4; upvalues: u17 (val), a1 (val), OV (upval), u223 (upval)
                local success, err = pcall(u17.InvokeServer, u17, "get", a1)

                if success then
                    OV(err)
                    return
                end

                u223.Text = "Invoke error"
            end)
        end

        v2.MouseButton1Click:Connect(function() -- Line: 4; upvalues: u57 (val), u22 (upval), u223 (val), OV (val)
            local v1 = tonumber(u57.Text)

            if v1 and v1 > 0 then
                local u7 = math.floor(v1)
                local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
                local u24 = if not MedalAdminAction then
                    nil
                else
                    if not MedalAdminAction
12:33:35 -- [PB SPREAD STATE]	----- CONTEXT Players.ink_lov2.PlayerScripts.cz token=InvokeServer occurrence=3 offset=177515 range=176815-178215 -----
12:33:35 -- [PB SPREAD STATE]	= "Invalid UserId"
        end)

        u320.MouseButton1Click:Connect(function() -- Line: 4; upvalues: u1 (ref), u22 (upval), OV (val)
            if u1 <= 0 then
                return
            end

            local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
            local u18 = if not MedalAdminAction then
                nil
            else
                if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

            if not u18 then
                return
            end

            task.spawn(function() -- Line: 4; upvalues: u18 (val), u1 (upval), OV (upval)
                local success, err = pcall(u18.InvokeServer, u18, "give_star", u1)

                if success then
                    OV(err)
                end
            end)
        end)

        u348.MouseButton1Click:Connect(function() -- Line: 4; upvalues: u1 (ref), u22 (upval), OV (val)
            if u1 <= 0 then
                return
            end

            local MedalAdminAction = (u22:FindFirstChild("ex") or u22):FindFirstChild("MedalAdminAction")
            local u18 = if not MedalAdminAction then
                nil
            else
                if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

            if not u18 then
                return
            end

            task.spawn(
12:33:35 -- [PB SPREAD STATE]	SUMMARY	attempted=246	decompiled=244	failures=2	hitFiles=20
12:33:35 -- [PB SPREAD STATE]	SAVED_DIR	PB_SPREAD_STATE_TRACE
12:33:35 -- [PB SPREAD STATE]	========== DONE ==========
