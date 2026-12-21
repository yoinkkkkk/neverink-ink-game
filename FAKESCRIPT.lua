13:08:49 -- [PB MOD TRACE V3] ========== START ==========
13:08:49 -- [PB MOD TRACE V3] placeId=122764594952227 jobId=22f86bbb-8225-485c-a62e-10a1e0b3a841 isClient=true player=ink_lov2
13:08:49 -- [PB MOD TRACE V3] targets=10
13:08:49 -- [PB MOD TRACE V3] ServerScriptService visibleScriptDescendants=0
13:08:49 -- [PB MOD TRACE V3] ServerStorage visibleScriptDescendants=0
13:08:49 -- [PB MOD TRACE V3] PROGRESS 1/10 Players.ink_lov2.PlayerScripts.cf label=live-main-combat-client
13:08:49 -- [PB MOD TRACE V3] SOURCE_OK Players.ink_lov2.PlayerScripts.cf bytes=871616 matches=111
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #1 keys=AutoReload range=13944-15904 ---
13:08:49 -- [PB MOD TRACE V3] ne: 4; upvalues: u3024 (ref)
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
   
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #2 keys=GetSpread range=60793-62753 ---
13:08:49 -- [PB MOD TRACE V3] 1.Reload then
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
    local bs = require((u1748:WaitForChild
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #3 keys=SendWeaponAction range=72597-74557 ---
13:08:49 -- [PB MOD TRACE V3] 67:GetEquippedItem()

                    if not EquippedItem then
                        return
                    end

                    v1 = u3212[EquippedItem.Id]

                    if EquippedItem.Id == "Knife" then
                        if u17.Butterfly == true then
                            v1 = "ButterflyInspect"
                        elseif u17.Karambit == true then
                            v1 = "KarambitInspect"
                        end
                    end

                    if not v1 then
                        return
                    end

                    u1273 = false
                    u1274 = 0

                    if u68 then
                        u68:PlayAnim(v1, true)
                    end

                    u1934.SendWeaponAction(2, EquippedItem.Id, u1322 or 0, u1310 or 0, u1311 or 0, 0)
                end
            end
        end
    end

    da.TriggerInspect = u2414.TriggerInspect

    function u17.UpdatePeekMarker() -- Line: 4; upvalues: u17 (ref)
        if u17.PeekAssist and u17.PeekAssistActive and u17.PeekAssistOrigin then
            local PeekMarkerPart = u17.PeekMarkerPart
            local v1 = u17.PeekAssistSize or 3.5
            local v2 = u17.PeekAssistTransparency or 0.2
            local PeekAssistColorActive = if not u17.PeekAssistIsRetreating then
                u17.PeekAssistColorInactive or Color3.fromRGB(80, 160, 255)
            else
                u17.PeekAssistColorActive
                    or Color3.fromRGB(255, 120, 60)
                        or u17.PeekAssistColorInactive or Color3.fromRGB(80, 160, 255)

            if not PeekMarkerPart or not PeekMarkerPart.Parent then
                local Part = Instance.new("Part")
                Part.Name = "PeekAssistMarker"
                Part.Size = Vector3.new(v1, 0.05, v1)
                Part.Transparency = 1
                Part.CanCollide = false
                Part.CanTouch = false
  
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #4 keys=SV_ADMIN_SYNC range=306009-307996 ---
13:08:49 -- [PB MOD TRACE V3] f), u3070 (val), u2085 (val), LocalPlayer (val), u2752 (val)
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
            function(a1, a2) -- Line: 4; upvalues: ReadConfigResponse (val), bs (val), hy (val)
                if a2 < 3 then
                    return
     
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #5 keys=SV_ADMIN_SYNC,u3070.NoSpread,u3070.RapidFire,u3070.InfAmmo range=311773-314417 ---
13:08:49 -- [PB MOD TRACE V3]         end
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
  
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #6 keys=ClipSize,SendWeaponAction range=317414-319572 ---
13:08:49 -- [PB MOD TRACE V3] , u2224 (val), u3211 (val), u1266 (val), u69 (ref), u1887 (ref)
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

                    if v2 and v2:GetAttribute("Protected") == true then
                        v1 = true
                    end
                else
                    v1 = true
                end
            end

            if not v1 and a1:GetAttribute("Protected") == true then
                v1 = true
            end

            u3198[a
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #7 keys=SendWeaponAction range=322038-323998 ---
13:08:49 -- [PB MOD TRACE V3] ime or 2.2)
            local ReloadAmmoTime = a2.ReloadAmmoTime or (a2.ReloadTime or 2.2) * 0.5
            u1269 = v1 + ReloadAmmoTime
            u1270 = false
            v1 = u1586[a1.Id]

            if v1 and u68 then
                u68:PlayAnim(v1, true)
            end

            StopDeploy()

            v1 = u3134 or Vector3.new(u1286, u1287, u1288)
            local v2 = eh.Get(a1.Id)

            if v2 and v2.Sounds.Reload then
                PlaySequence(
                    v2.Sounds.Reload,
                    v1,
                    0.85,
                    function() -- Line: 4; upvalues: u1267 (upval)
                        return not u1267
                    end,
                    "LOCAL"
                )
            end

            u1934.SendWeaponAction(3, a1.Id, u1322, u1310, u1311, 0)
        end

        local u46 = 0

        local function hP()
            -- Line: 4
            -- upvalues: u1773 (upval), u1271 (upval), u1267 (upval), u1268 (upval), u67 (upval), u1645 (upval)
            -- upvalues: eh (upval), u1430 (upval), u46 (ref), u1272 (upval), u1275 (upval), u1273 (upval)
            -- upvalues: u1274 (upval), u68 (upval), PlaySpatial (val), u3134 (upval), u1286 (upval), u1287 (upval)
            -- upvalues: u1288 (upval), u1302 (upval), u1428 (upval), u1934 (upval), u1322 (upval), u1310 (upval)
            -- upvalues: u1311 (upval)
            local Attribute = u1773 and u1773:GetAttribute("State")

            if Attribute ~= "Preparation" and Attribute ~= "MatchEnded" then
                local v1 = os.clock()

                if v1 < u1271 then
                    return
                end

                if u1267 and u1268 <= v1 then
                    u1267 = false
                end

                local EquippedItem = u67:GetEquippedItem()

                if EquippedItem and u1645(EquippedItem.Id) and not u1267 then
                    local v2 = eh.Weapons[Equipp
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #8 keys=SendWeaponAction,ClipSize,EquippedItem.Ammo range=324459-327386 ---
13:08:49 -- [PB MOD TRACE V3] 
                    u46 = v1

                    if u1272 == 0 then
                        u1275 = v1 + 0.03
                    end

                    u1272 = (u1272 + 1) % 3
                    u1273 = false
                    u1274 = 0

                    if u68 then
                        u68:StopLayer(4)
                    end

                    PlaySpatial("scope", u3134 or Vector3.new(u1286, u1287, u1288), 0.9)

                    if u1272 > 0 and v2 and v2.Inaccuracy then
                        local v3 = u1302 and v2.Inaccuracy.Duck[2]
                            or v2.Inaccuracy.Stand[2]

                        if v3 < u1428 then
                            u1428 = v3
                        end
                    end

                    u1934.SendWeaponAction(4, EquippedItem.Id, u1322, u1310, u1311, u1272)
                end
            end
        end

        local function YR()
            -- Line: 4
            -- upvalues: u1773 (upval), u1271 (upval), u67 (upval), u1958 (upval), u1267 (upval), hW (val)
            local Attribute = u1773 and u1773:GetAttribute("State")

            if Attribute ~= "Preparation" and Attribute ~= "MatchEnded" then
                if os.clock() < u1271 then
                    return
                end

                local EquippedItem = u67:GetEquippedItem()

                if EquippedItem then
                    local v1 = u1958.Weapons[EquippedItem.Id]

                    if v1 then
                        local v2 = v1.ClipSize or 0

                        if v2 > 0 then
                            v2 = EquippedItem.Ammo or 0
                            local v3 = EquippedItem.Reserve or 0

                            if not u1267 and v2 < v1.ClipSize and v3 > 0 then
                                hW(EquippedItem, v1)
                            end
                        end
                    end
                end
            end
        end

        local function Ya() -- Line: 4; upvalues: u1272 (upval), u1273 (upval), u1274 (upval), da (upval)
            u1272 = 0
            u1273 = false
            u1274 = 0
            da.LocalScopeLevel = 0
        end

        local function Yh(a1)
            -- Line: 4
            -- upvalues: u67 (upval), LocalPlayer (upval), u63 (upval), u64 (upval), u3132 (upval), da (upval)
            -- upvalues: u1675 (upval), hg (val), u2414 (upval), u1429 (upval), u1428 (upval), u1272 (upval)
            -- upvalues: u1273 (upval), u1274 (upval), u1267 (upval), u1268 (upval), u1269 (upval), u1270 (upval)
            -- upvalues: u1958 (upval), u1271 (upval), u1934 (upval)
            if not u67 then
                return
            end

            local Attribute = LocalPlayer:GetAttribute("Team")
            local Attribute_2 = LocalPlayer:GetAttribute("Health")
            local v1 = true

            if LocalPlayer:GetAttribute("IsDead") ~= true then

13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #9 keys=SendWeaponAction,ClipSize range=334442-337727 ---
13:08:49 -- [PB MOD TRACE V3] u2224.DT_COOLDOWN_TICKS

                if a1 and a1.Id == "Deagle" and v1.ShiftWeaponTimersForDT then
                    v1.ShiftWeaponTimersForDT(v5, true)
                end

                return true
            end

            return false
        end

        u17.TryReleaseDoubleTap = Ye
        local u124 = 0
        local u125 = 0

        local function YI(a1, a2, a3, a4)
            -- Line: 4
            -- upvalues: u1773 (upval), u17 (upval), u67 (upval), u1271 (upval), u1267 (upval), u1268 (upval)
            -- upvalues: u1958 (upval), u3070 (upval), u1430 (upval), u1645 (upval), u1275 (upval), LocalPlayer (upval)
            -- upvalues: u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval), u68 (upval), u3211 (upval)
            -- upvalues: SendWeaponAction (val), u1286 (upval), u1287 (upval), u1288 (upval), Ye (val), u1266 (upval)
            -- upvalues: u69 (upval), u1887 (upval), eh (upval), PlayDeploy (val), u1273 (upval), u1274 (upval)
            -- upvalues: hW (val), u124 (ref), u125 (ref), u1302 (upval), u2010 (upval), u3189 (upval), u3134 (upval)
            -- upvalues: da (upval), u3176 (upval), u3179 (upval), u3184 (upval), u2061 (upval), u65 (val), u70 (val)
            -- upvalues: u75 (val), u80 (val), u85 (val), u2486 (upval), StopDeploy (val), at (upval), u2109 (upval)
            -- upvalues: ho (val), PlaySpatial (val), u2510 (upval), u1982 (upval), PlayLocalShoot (val), u1301 (upval)
            -- upvalues: u1305 (upval), u2958 (upval), u1303 (upval), CurrentCamera (upval), u2610 (upval)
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
                v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52,
                v53, v54, v55, v56, v57, v58, v59, v60, walls
            local
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #10 keys=u3070.RapidFire,SendWeaponAction,u3070.InfAmmo range=343456-349121 ---
13:08:49 -- [PB MOD TRACE V3]                           FireRate = 0.25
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
                                    dispatch = if dispatch < 38 then
                                        if EquippedItem.Id ~= "C4" then 43 else 38
                                    else
                                        if LocalPlayer:GetAttribute("CanPlant") == true then 40 else 39
                                end
                            elseif dispatch < 46 then
                                if dispatch < 42 then
                                    if dispatch < 40 then
                                        dispatch = if LocalPlayer:GetAttribute("InPlantZone") ~= true then
                                            42
                                        else
                                            40
                                    elseif dispatch < 41 then
                                        u1934.SendWeaponAction(5, "C4", u1322, u1310, u1311)

                                        dispatch = if not u68 then 42 else 41
                                    else
                                        u68:PlayAnim("C4Plant", true)

                                        dispatch = 42
                                    end
                                elseif not (dispatch < 44) then
                                    dispatch = if dispatch < 45 then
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
                                            dispatch = if v58 then 55 else 54
                                        elseif dispatch < 55 then
                                            u68:StopLayer(3)

                                            dispatch = 55
                                        else
                                            u68:PlayAnim(v59, true)

                                          
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #11 keys=SendWeaponAction range=349689-351649 ---
13:08:49 -- [PB MOD TRACE V3] 0 else 59
                                    end
                                elseif dispatch < 62 then
                                    if dispatch < 60 then
                                        v60 = u1311
                                        dispatch = 60
                                    elseif dispatch < 61 then
                                        dispatch = if not u17.UnchokeFakeLag then 62 else 61
                                    else
                                        u17.UnchokeFakeLag()

                                        dispatch = 62
                                    end
                                elseif dispatch < 64 then
                                    if dispatch < 63 then
                                        SendWeaponAction(1, EquippedItem.Id, u1322, v59, v60, 0, 0, nil, nil, u1286, u1287, u1288)
                                        Ye(EquippedItem)

                                        dispatch = if v58 then 108 else 63
                                    else
                                        EquippedSlot = u67:GetEquippedSlot()
                                        dispatch = if not EquippedSlot then 66 else 64
                                    end
                                elseif dispatch < 65 then
                                    dispatch = if not (EquippedSlot > 0) then 66 else 65
                                else
                                    v59 = u67:GetItem(EquippedSlot)
                                    dispatch = 67
                                end
                            elseif dispatch < 73 then
                                if dispatch < 69 then
                                    if dispatch < 67 then
                                        v59 = nil
                                        dispatch = 67
                                    else
                                        dispatch = if dispatch 
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #12 keys=ClipSize,EquippedItem.Ammo,u3070.InfAmmo range=365285-369534 ---
13:08:49 -- [PB MOD TRACE V3]              end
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
                                        dispatch = if not (0 < (EquippedItem.Reserve or 0)) then 123 else 121
                                    elseif dispatch < 122 then
                                        dispatch = if u1267 then 123 else 122
                                    else
                                        hW(EquippedItem, v55)

                                        dispatch = 123
                                    end
                                elseif dispatch < 125 then
                                    if dispatch < 124 then
                                        return false
                                    else
                                        dispatch = if not u3070 then 126 else 125
                                    end
                                elseif dispatch < 126 then
                                    dispatch = if u3070.InfAmmo == true then 127 else 126
                                else
                                    EquippedItem.Ammo = math.max(0, ClipSize - 1)
                                    u67:NotifySlotChanged(EquippedItem.Slot, EquippedItem)

                                    dispatch = 127
                                end
                            elseif dispatch < 133 then
                                if dispatch < 130 then
                                    if dispatch < 128 then
                                        u1430 = v44
                                        dispatch = if not u17.PeekAssist then 133 else 128
                                    else
                                        dispatch = if dispatch < 129 then
                                            if not u17.PeekAssistActive then 133 else 129
                                        else
                                            if not u17.PeekAssistOrigin then 133 else 130
                                    end
                                elseif dispatch < 131 then
                                    dispatch = if u17.PeekAssistRetreatMode ~= "On shot" then 133 else 131
                                elseif dispatch < 132 then
                                    u17.PeekAssistIsRetreating = true
 
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #13 keys=u3070.InfAmmo range=414979-416939 ---
13:08:49 -- [PB MOD TRACE V3]  v25, v26, v27) then
                                            306
                                        else
                                            305
                                    else
                                        v2 = v10
                                        v3 = HITBOX_UPPER_TORSO_2
                                        dispatch = 306
                                    end
                                elseif dispatch < 309 then
                                    if dispatch < 307 then
                                        v13 = u3070
                                        dispatch = if not v13 then 310 else 307
                                    elseif dispatch < 308 then
                                        dispatch = if u3070.InfAmmo == true then 309 else 308
                                    else
                                        v13 = false
                                        dispatch = 310
                                    end
                                elseif dispatch < 311 then
                                    if dispatch < 310 then
                                        v13 = true
                                        dispatch = 310
                                    else
                                        dispatch = if v13 then 316 else 311
                                    end
                                elseif dispatch < 312 then
                                    task.defer(function() -- Line: 4; upvalues: u67 (upval)
                                        local v1 = u67:GetItem(7)
                                            or {
                                                Id = "Knife",
                                                Name = "Knife",
                                                Slot = 3,
                                                Category = "Melee",
                                                Ammo =
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #14 keys=GetInaccuracy,u3070.NoSpread,GetSpread range=424629-427664 ---
13:08:49 -- [PB MOD TRACE V3]               dispatch = if v10 then 347 else 346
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
                                elseif dispatch < 
13:08:49 -- [PB MOD TRACE V3] CONTEXTS_OMITTED Players.ink_lov2.PlayerScripts.cf count=18
13:08:49 -- [PB MOD TRACE V3] PROGRESS 2/10 Players.ink_lov2.PlayerScripts.dg label=live-round-vote-ui
13:08:49 -- [PB MOD TRACE V3] SOURCE_OK Players.ink_lov2.PlayerScripts.dg bytes=454028 matches=29
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #1 keys=Preparation range=106829-108789 ---
13:08:49 -- [PB MOD TRACE V3] Alignment = Enum.TextXAlignment.Left
    TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel_2.ZIndex = 54
    TextLabel_2.Parent = v2
    local v8 = u90.GetShopCatalog()
    local GameStats = u21:FindFirstChild("GameStats")

    local function XX() -- Line: 4; upvalues: LocalPlayer (upval)
        return LocalPlayer:GetAttribute("InBuyZone") == true
    end

    local function Xy() -- Line: 4; upvalues: LocalPlayer (upval), GameStats (val)
        if not (LocalPlayer:GetAttribute("InBuyZone") == true) then
            return false
        end

        if not GameStats then
            return true
        end

        local v1 = GameStats:GetAttribute("State")
        local v2 = GameStats:GetAttribute("BuyTime") or 0

        if v1 ~= "Warmup" and v1 ~= "Preparation" then
            return v2 > 0
        end

        return true
    end

    local function Xd(a1, a2)
        -- Line: 4
        -- upvalues: LocalPlayer (upval), u279 (upval), u130 (upval), u290 (upval), TextLabel (val), TextLabel_2 (val)
        -- upvalues: u320 (val), GameStats (val), u69 (upval), u83 (upval)
        local Description, HorizontalIcon, ImageButton, ImageLabel, ShopIndex, TextLabel_3, TextLabel_4, u54, v1, v2

        if a2.Id ~= "G3SG1"
            and a2.Id ~= "Tec9"
            and a2.Id ~= "AWP"
            and a2.Id ~= "R8" then
            ShopIndex = a2.ShopIndex or a2.Index or 1
            Description = a2.Description

            if not Description then
                Description = a2.Desc

                if not Description then
                    Description = "(â—£_â—¢)"
                end
            end

            HorizontalIcon = a2.HorizontalIcon

            if not HorizontalIcon then
                HorizontalIcon = a2.Icon

                if not HorizontalIcon then
                    HorizontalIcon = ""
                end
            end

            ImageButton = Instance.new("ImageButton")
   
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #2 keys=Preparation range=112452-114412 ---
13:08:49 -- [PB MOD TRACE V3] (function() -- Line: 4; upvalues: ImageButton (val), u54 (val)
                ImageButton.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
                u54.Transparency = 0.8
            end)

            ImageButton.MouseButton1Click:Connect(function()
                -- Line: 4
                -- upvalues: LocalPlayer (upval), GameStats (upval), a2 (val), u69 (upval), u83 (upval)
                local v1
                local v2 = LocalPlayer:GetAttribute("InBuyZone") == true

                if not v2 then
                    v1 = false
                elseif GameStats then
                    v2 = GameStats:GetAttribute("State")
                    local v3 = GameStats:GetAttribute("BuyTime") or 0
                    v1 = if v2 == "Warmup" then true else if v2 ~= "Preparation" then v3 > 0 else true
                else
                    v1 = true
                end

                if not v1 then
                    return
                end

                v2 = a2.Id

                if v2 == "HE Grenade" then
                    v2 = "HE"
                end

                if v2 == "Zeus x27" then
                    v2 = "Zeus"
                end

                if v2 ~= "Zeus" and v2 ~= "HE" and v2 ~= "Molotov" then
                    if a2.Price <= (LocalPlayer:GetAttribute("Cash") or 16000) then
                        if v2 == "Zeus" or v2 == "HE" or v2 == "Molotov" then
                            if not u69.RoundPurchasedItems then
                                u69.RoundPurchasedItems = {}
                            end

                            u69.RoundPurchasedItems[v2] = true
                        end

                        u83.SendBuy(a2.Id)
                    end

                    return
                end

                if u69.RoundPurchasedItems and u69.RoundPurchasedItems[v2] == true then
                    return
                end

                if a2.Price <= (LocalPlayer
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #3 keys=Preparation range=118828-120788 ---
13:08:49 -- [PB MOD TRACE V3] rue
        end)

        ImageButton.MouseLeave:Connect(function() -- Line: 4; upvalues: ImageButton (val), u54 (val)
            ImageButton.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
            u54.Transparency = 0.8
        end)

        ImageButton.MouseButton1Click:Connect(function()
            -- Line: 4
            -- upvalues: LocalPlayer (upval), GameStats (upval), a2 (val), u69 (upval), u83 (upval)
            local v1
            local v2 = LocalPlayer:GetAttribute("InBuyZone") == true

            if not v2 then
                v1 = false
            elseif GameStats then
                v2 = GameStats:GetAttribute("State")
                local v3 = GameStats:GetAttribute("BuyTime") or 0
                v1 = if v2 == "Warmup" then true else if v2 ~= "Preparation" then v3 > 0 else true
            else
                v1 = true
            end

            if not v1 then
                return
            end

            v2 = a2.Id

            if v2 == "HE Grenade" then
                v2 = "HE"
            end

            if v2 == "Zeus x27" then
                v2 = "Zeus"
            end

            if v2 ~= "Zeus" and v2 ~= "HE" and v2 ~= "Molotov" then
                if a2.Price <= (LocalPlayer:GetAttribute("Cash") or 16000) then
                    if v2 == "Zeus" or v2 == "HE" or v2 == "Molotov" then
                        if not u69.RoundPurchasedItems then
                            u69.RoundPurchasedItems = {}
                        end

                        u69.RoundPurchasedItems[v2] = true
                    end

                    u83.SendBuy(a2.Id)
                end

                return
            end

            if u69.RoundPurchasedItems and u69.RoundPurchasedItems[v2] == true then
                return
            end

            if a2.Price <= (LocalPlayer:GetAttribute("Cash") or 16000) then
                if v2 == "Zeus" or v2 == "HE" or v2 == "Molotov" then
         
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #4 keys=Preparation range=121146-126934 ---
13:08:49 -- [PB MOD TRACE V3]     end

    for k, n in v8.Pistols do
        Xd(v4, n)
    end

    for m, i5 in v8.Rifles do
        Xd(v5, i5)
    end

    for i6, i7 in v8.Grenades do
        Xd(v6, i7)
    end

    local function Xf() -- Line: 4; upvalues: GameStats (val), u119 (val), u279 (upval), u489 (upval), u490 (upval)
        if not GameStats then
            u119.Text = "Buy Time Remaining <font transparency=\"0\" weight=\"Bold\">âˆž</font>"
            return
        end

        local v1 = GameStats:GetAttribute("State")
        local v2 = GameStats:GetAttribute("BuyTime") or 0

        if v1 == "Warmup" then
            u119.Text = "Warmup <font transparency=\"0\" weight=\"Bold\">BUY OPEN</font>"
            u119.TextColor3 = u279

            return
        end

        if v1 ~= "Preparation" and not (v2 > 0) then
            u119.Text = "Buy Time <font transparency=\"0\" weight=\"Bold\">EXPIRED</font>"
            u119.TextColor3 = Color3.fromRGB(255, 75, 75)

            if u489 and u490 then
                u490(false)
            end

            return
        end

        local v3 = math.max(0, (math.floor(v2)))
        u119.Text = string.format("Buy Time Remaining <font transparency=\"0\" weight=\"Bold\">%02d:%02d</font>", math.floor(v3 / 60), v3 % 60)
        u119.TextColor3 = if not (v3 <= 5) then u279 else Color3.fromRGB(255, 75, 75)
    end

    if GameStats then
        (GameStats:GetAttributeChangedSignal("BuyTime")):Connect(Xf)

        ;(GameStats:GetAttributeChangedSignal("State")):Connect(function()
            -- Line: 4
            -- upvalues: Xf (val), GameStats (val), u69 (upval)
            Xf()

            local Attribute = GameStats:GetAttribute("State")

            if Attribute == "Preparation" then
                if u69.RoundPurchasedItems then
                    table.clear(u69.RoundPurchasedItems)
                end
            elseif Attribute == "Warmup" and u69.RoundPurchasedItems then
                table.clear(u69.RoundPurchasedItems)
            end
        end)

        ;(GameStats:GetAttributeChangedSignal("Round")):Connect(function() -- Line: 4; upvalues: u69 (upval)
            if u69.RoundPurchasedItems then
                table.clear(u69.RoundPurchasedItems)
            end
        end)

        Xf()
    end

    u489 = false

    function u490(a1)
        -- Line: 4
        -- upvalues: u489 (upval), LocalPlayer (upval), GameStats (val), u99 (val), Xf (val), u23 (upval), u28 (val)
        -- upvalues: u45 (val), Frame (val), u48 (upval), u5 (val)
        local v1, v2, v3

        if a1 == true then
            v2 = LocalPlayer:GetAttribute("InBuyZone") == true

            if not v2 then
                v1 = false
            elseif GameStats then
                v2 = GameStats:GetAttribute("State")
                v3 = GameStats:GetAttribute("BuyTime") or 0
                v1 = if v2 == "Warmup" then true else if v2 ~= "Preparation" then v3 > 0 else true
            else
                v1 = true
            end

            if not v1 then
                return
            end

            u489 = if a1 ~= nil then a1 else not u489

            if u489 then
                u99.Text = "$" .. tostring(LocalPlayer:GetAttribute("Cash") or 16000)
                Xf()

                u23.MouseBehavior = Enum.MouseBehavior.Default
                u23.MouseIconEnabled = true
                u28.BackgroundTransparency = 1
                u45.Position = UDim2.fromScale(0.372, 0.557)
                Frame.Position = UDim2.fromScale(0.83, 0.5)
                u28.Visible = true

                u48.tween(
                    u28,
                    u5,
                    {BackgroundTransparency = 0.1}
                )

                u48.tween(
                    u45,
                    u5,
                    {Position = UDim2.fromScale(0.372, 0.527)}
                )

                u48.tween(
                    Frame,
                    u5,
                    {Position = UDim2.fromScale(0.8, 0.5)}
                )

                return
            end

            u28.Visible = false
            u23.MouseBehavior = Enum.MouseBehavior.LockCenter
            u23.MouseIconEnabled = false

            return
        end

        if a1 == nil and not u489 then
            v2 = LocalPlayer:GetAttribute("InBuyZone") == true

            if not v2 then
                v1 = false
            elseif GameStats then
                v2 = GameStats:GetAttribute("State")
                v3 = GameStats:GetAttribute("BuyTime") or 0
                v1 = if v2 == "Warmup" then true else if v2 ~= "Preparation" then v3 > 0 else true
            else
                v1 = true
            end

            if not v1 then
                return
            end
        end

        u489 = if a1 ~= nil then a1 else not u489

        if not u489 then
            u28.Visible = false
            u23.MouseBehavior = Enum.MouseBehavior.LockCenter
            u23.MouseIconEnabled = false

            return
        end

        u99.Text = "$" .. tostring(LocalPlayer:GetAttribute("Cash") or 16000)
        Xf()

        u23.MouseBehavior = Enum.MouseBehavior.Default
        u23.MouseIconEnabled = true
        u28.BackgroundTransparency = 1
        u45.Position = UDim2.fromScale(0.372, 0.557)
        Frame.Position = UDim2.fromScale(0.83, 0.5)
        u28.Visible = true

        u48.tween(
            u28,
            u5,
            {BackgroundTransparency = 0.1}
        )

        u48.tween(
            u45,
            u5,
            {Position = UDim2.fromScale(0.372, 0.527)}
        )

        u48.tween(
            Frame,
            u5,
            {Position = UDim2.fromScale(0.8, 0.5)}
        )
    end

    u69.ToggleBuymenu = u490

    ;(LocalPlayer:GetAttribute
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #5 keys=SendNoSpreadVote,RoundNoSpreadVoteActive,Preparation range=447668-454028 ---
13:08:49 -- [PB MOD TRACE V3]    v1 = true

                if LocalPlayer:GetAttribute("IsSynUIOpen") ~= true then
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

            u11.MouseBehavior = Enum.MouseBehavior.Default
            u11.MouseIconEnabled = true
        end

        u111.Visible = true
        u111.Position = UDim2.fromScale(-0.25, 0.5)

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
13:08:49 -- [PB MOD TRACE V3] PROGRESS 3/10 ReplicatedStorage.SharedEngine.db label=network-packet-codecs
13:08:49 -- [PB MOD TRACE V3] SOURCE_OK ReplicatedStorage.SharedEngine.db bytes=34373 matches=17
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.db #1 keys=SV_BACKPACK_SYNC,SV_FULL_PLAYER_STATE range=2229-4365 ---
13:08:49 -- [PB MOD TRACE V3]  OP_CL_LOAD_CONFIG = OP.OP_CL_LOAD_CONFIG
local OP_CL_FETCH_CONFIGS = OP.OP_CL_FETCH_CONFIGS
local OP_CL_DELETE_CONFIG = OP.OP_CL_DELETE_CONFIG
local OP_CL_SAVE_CROSSHAIR = OP.OP_CL_SAVE_CROSSHAIR
local OP_CL_FETCH_CROSSHAIR = OP.OP_CL_FETCH_CROSSHAIR
local OP_CL_ADMIN_HANDSHAKE = OP.OP_CL_ADMIN_HANDSHAKE
local OP_CL_ADMIN_COMMAND = OP.OP_CL_ADMIN_COMMAND
local OP_SV_ADMIN_SYNC = OP.OP_SV_ADMIN_SYNC
local OP_CL_ADMIN_ANNOUNCE = OP.OP_CL_ADMIN_ANNOUNCE
local OP_CL_PING_REPORT = OP.OP_CL_PING_REPORT
local OP_CL_SPECTATE_TARGET = OP.OP_CL_SPECTATE_TARGET
local OP_CL_MAP_VOTE = OP.OP_CL_MAP_VOTE
local OP_CL_SET_KARAMBIT = OP.OP_CL_SET_KARAMBIT
local OP_CL_SET_CLANTAG = OP.OP_CL_SET_CLANTAG
local OP_SV_SNAPSHOT = OP.OP_SV_SNAPSHOT
local OP_SV_SPAWN = OP.OP_SV_SPAWN
local OP_SV_BACKPACK_SYNC = OP.OP_SV_BACKPACK_SYNC
local OP_SV_WEAPON_ACTION = OP.OP_SV_WEAPON_ACTION
local OP_SV_HIT_NOTIFY = OP.OP_SV_HIT_NOTIFY
local OP_SV_FULL_PLAYER_STATE = OP.OP_SV_FULL_PLAYER_STATE
local OP_SV_PLAYER_RESPAWN = OP.OP_SV_PLAYER_RESPAWN
local OP_SV_CONFIG_RESPONSE = OP.OP_SV_CONFIG_RESPONSE
local OP_SV_USER_CONFIGS = OP.OP_SV_USER_CONFIGS
local OP_SV_MISS_NOTIFY = OP.OP_SV_MISS_NOTIFY
local OP_SV_BULLET_IMPACT = OP.OP_SV_BULLET_IMPACT
local OP_SV_ANNOUNCE = OP.OP_SV_ANNOUNCE
local OP_SV_VISUALIZER_HITBOXES = OP.OP_SV_VISUALIZER_HITBOXES
local OP_SV_VISUALIZER_BULLET = OP.OP_SV_VISUALIZER_BULLET
local OP_SV_SYNC_CROSSHAIR = OP.OP_SV_SYNC_CROSSHAIR
local OP_SV_VISUALIZER_LAGCOMP = OP.OP_SV_VISUALIZER_LAGCOMP

local function ce(a1, a2, a3, a4, a5) -- Line: 4; upvalues: dy (val), d (val)
    return dy.WriteWorldSyncRequest(d, a1, a2, a3, a4, a5)
end

local function cN(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 4; upvalues: dy (val), d (val)
    return dy.WriteClientReadyPacket(d, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
end

local function cl(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
    -- Line: 4
    -- upvalues: dy (val), d (val)
    return dy.WriteClientMoveConfig(d, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
end

local function cq(a1) -- Line: 4
   
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.db #2 keys=WriteClientWeaponAction range=5131-7091 ---
13:08:49 -- [PB MOD TRACE V3]   11 <= (buffer.len(a1)) and buffer.readi8(a1, 10) or 0,
        bit32.band(12 <= (buffer.len(a1)) and buffer.readu8(a1, 11) or 0, 1) ~= 0
end

local function co(a1) -- Line: 4; upvalues: OP_CL_EQUIP (val)
    local v1 = math.clamp(a1, 0, 9)
    local v2 = equipBufPool[v1]

    if not v2 then
        v2 = buffer.create(2)
        buffer.writeu8(v2, 0, OP_CL_EQUIP)
        buffer.writeu8(v2, 1, v1)

        equipBufPool[v1] = v2
    end

    return v2
end

local function cS(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
    -- Line: 4
    -- upvalues: ID_TO_WEAPON (val), dy (val), d (val)
    local v1 = 0

    if typeof(a2) == "number" then
        v1 = a2
    elseif typeof(a2) == "string" then
        v1 = ID_TO_WEAPON[a2] or 0
    end

    return dy.WriteClientWeaponAction(d, a1, v1, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
end

local function cM(a1) -- Line: 4
    local v1, v2, v3
    local v4 = buffer.len(a1)

    if v4 < 9 then
        return 0, 0, 0, 0, 0, 0, nil, nil, nil, nil, false, nil, 0
    end

    local v5 = buffer.readu16(a1, 1)
    local v6 = buffer.readu16(a1, 3)
    local v7 = buffer.readi16(a1, 5)
    local v8 = buffer.readu8(a1, 7)
    local v9 = bit32.band(v8, 127)
    local v10 = bit32.band(v8, 128) ~= 0
    local v11 = buffer.readu8(a1, 8)
    local v12 = v4 >= 10 and buffer.readu8(a1, 9) or 0
    local v13 = v4 >= 14 and buffer.readf32(a1, 10) or nil

    if v13 ~= nil then
        v1 = false

        if v13 == v13 then
            v1 = false

            if v13 ~= (1 / 0) then
                v1 = v13 ~= (-1 / 0)
            end
        end

        if not v1 then
            v13 = 0
        end
    end

    v8 = v4 >= 15 and buffer.readu8(a1, 14) or 255
    v1 = if v8 ~= 255 then v8 else nil
    local v14 = v4 >= 16 and buffer.readu8(a1, 15) or 0
    local v15 = if v14 ~= 0 then v14 else nil
    local v16 = v6 * 9.587526218325454e-05
    local v17 = v7 * 4.79383625841
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.db #3 keys=SV_FULL_PLAYER_STATE range=14792-16856 ---
13:08:49 -- [PB MOD TRACE V3] amp(math.round((a4 or 0) * 8), -32768, 32767)
    buffer.writei16(v1, 5, v2)

    v2 = math.clamp(math.round((a5 or 0) * 8), -32768, 32767)
    buffer.writei16(v1, 7, v2)

    v2 = math.floor((a6 or 0) % 6.283185307179586 * 10430.219195527361)
    buffer.writeu16(v1, 9, v2)

    return v1
end

local function cw(a1) -- Line: 4
    local v1 = buffer.readu8(a1, 1)
    local v2 = buffer.readu8(a1, 2)

    if 11 <= (buffer.len(a1)) then
        return v1, v2, buffer.readi16(a1, 3) * 0.125, buffer.readi16(a1, 5) * 0.125,
            buffer.readi16(a1, 7) * 0.125, buffer.readu16(a1, 9) * 9.587526218325454e-05
    end

    return v1, v2, nil, nil, nil, nil
end

local function cA(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 4
    -- upvalues: d (val), OP_SV_FULL_PLAYER_STATE (val)
    local v1, v2
    local v3 = d(2 + a1 * 16)

    buffer.writeu8(v3, 0, OP_SV_FULL_PLAYER_STATE)
    buffer.writeu8(v3, 1, a1)

    local v4 = 2

    for i = 1, a1 do
        v2 = a2[i]
        buffer.writeu8(v3, v4, v2)

        v1 = v4 + 1
        v2 = a3[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 2
        v2 = a4[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 3
        v2 = a5[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 4
        v2 = a6[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 5
        v2 = a7[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 6
        v2 = a8[i]

        buffer.writei16(v3, v1, v2)

        v1 = v4 + 8
        v2 = a9[i]

        buffer.writei16(v3, v1, v2)

        v1 = v4 + 10
        v2 = a10[i]

        buffer.writei16(v3, v1, v2)

        v1 = v4 + 12
        v2 = a11[i]

        buffer.writeu16(v3, v1, v2)

        v1 = v4 + 14
        v2 = a12[i]

        buffer.writei8(v3, v1, v2)

        v1 = v4 + 15
        v2 = a13[i]

        buffer.writei8(v3, v1, v2)

        v4 = v4 + 16
    end

    return v3
end

local u128 = {}

for i = 1, 4 do
    v1 = buffer.create(2)
    buffer.writeu8(v1, 0, OP_CL_SELECT_TEAM)
    buffer.writeu8(v1, 1, i)

   
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.db #4 keys=WriteClientWeaponAction,ReadClientWeaponAction,WriteServerWeaponAction,ReadServerWeaponAction range=18778-20863 ---
13:08:49 -- [PB MOD TRACE V3] "Network" and j.Name ~= "Net" and not j.Name:match("^Net_") then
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
            ReadMissNotify = cG,
            WriteBulletImpact = cI,
            ReadBulletImpact = cu,
            WriteEquip = co,
        },
        Movement = {WriteMoveConfig = cl, ReadMoveConfig = cq, WriteWorldSync = ce, WriteClientReady = cN},
        Player = {
            WriteSpawn = cg,
            ReadSpawn = ca,
            WritePlayerRespawn = cL,
            ReadPlayerRespawn = cw,
            WriteFullPlayerState = cA,
        },
        Shop = {
            WriteBuy = cB,
            ReadBuy = cP,
            WriteSelectTeam = function(a1) -- Line: 4; upvalues: u128 (val), OP_CL_SELECT_TEAM (val)
                local v1 = u128[a1]

                if v1 then
                    return v1
                end

                v1 = buffer.create(2)
                buffer.writeu8(v1, 0, OP_CL_SELECT_TEAM)
                buffer.writeu8(v1, 1, a1)

                return v1
            end,
            ReadSelectTeam = function(a1) -- Line: 4
           
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.db #5 keys=WriteAdminSync,ReadAdminSync range=27328-29754 ---
13:08:49 -- [PB MOD TRACE V3] r.readu16(a1, 1)

                if v1 == 0 then
                    return ""
                end

                return buffer.readstring(a1, 3, v1)
            end,
        },
        Admin = {
            WriteAdminHandshake = function() -- Line: 4; upvalues: OP_CL_ADMIN_HANDSHAKE (val)
                local v1 = buffer.create(1)
                buffer.writeu8(v1, 0, OP_CL_ADMIN_HANDSHAKE)

                return v1
            end,
            WriteAdminCommand = function(a1, a2) -- Line: 4; upvalues: d (val), OP_CL_ADMIN_COMMAND (val)
                local v1 = d(3)
                buffer.writeu8(v1, 0, OP_CL_ADMIN_COMMAND)
                buffer.writeu8(v1, 1, a1)
                buffer.writeu8(v1, 2, a2)

                return v1
            end,
            WriteAdminSync = function(a1, a2, a3, a4) -- Line: 4; upvalues: d (val), OP_SV_ADMIN_SYNC (val)
                local v1 = d(6)
                buffer.writeu8(v1, 0, OP_SV_ADMIN_SYNC)
                buffer.writeu8(v1, 1, a1)

                local v2 = if not a2 then 0 else 1
                buffer.writeu8(v1, 2, v2)
                buffer.writeu16(v1, 3, a3)
                buffer.writeu8(v1, 5, a4 or 0)

                return v1
            end,
            ReadAdminSync = function(a1) -- Line: 4
                local v1 = buffer.readu8(a1, 1)
                local v2 = buffer.readu8(a1, 2) ~= 0
                local v3 = buffer.readu16(a1, 3)

                if 6 <= (buffer.len(a1)) then
                    return v1, v2, v3, (buffer.readu8(a1, 5))
                end

                return v1, v2, v3, 0
            end,
            WriteAdminAnnounce = function(a1, a2, a3, a4) -- Line: 4; upvalues: dy (val)
                return dy.WriteAdminAnnounce(a1, a2, a3, a4)
            end,
            ReadAdminAnnounce = function(a1) -- Line: 4
                local v1 = buffer.len(a1)

                if v1 < 5 then
                    return 0, 10, 0, ""
                end

                local v2 = buffer.readu8(a1, 1)
                local v3 = buffer.readu8(a1, 2)
                local v4 = buffer.readu8(a1, 3)
                local v5 = buffer.readu8(a1, 4)

                if not (v5 < 1) and not (v1 < v5 + 5) then
                    return v2, v3, v4, (buffer.readstring(a1, 5, v5))
                end

                return v2, v3, v4, ""
            end,
            WriteServerAnnounce = Yn,
            R
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.db #6 keys=WriteServerWeaponAction,ReadServerWeaponAction,WriteClientWeaponAction,ReadClientWeaponAction range=30472-32545 ---
13:08:49 -- [PB MOD TRACE V3] 
                if v1 > 0 then
                    local v3
                    buffer.writestring(v2, 2, v3, v1)
                end

                return v2
            end,
            ReadClientSetClantag = function(a1) -- Line: 4
                local v1 = buffer.len(a1)

                if v1 < 2 then
                    return ""
                end

                local v2 = buffer.readu8(a1, 1)

                if v2 ~= 0 and not (v1 < v2 + 2) then
                    return buffer.readstring(a1, 2, v2)
                end

                return ""
            end,
        },
        WriteSpawnPacket = cg,
        ReadSpawnPacket = ca,
        WriteSpawn = cg,
        ReadSpawn = ca,
        WritePlayerRespawn = cL,
        ReadPlayerRespawn = cw,
        WriteServerWeaponAction = cm,
        ReadServerWeaponAction = ck,
        WriteClientWeaponAction = cS,
        ReadClientWeaponAction = cM,
        WriteHitNotify = cp,
        ReadHitNotify = cQ,
        WriteMissNotify = ci,
        ReadMissNotify = cG,
        WriteBulletImpact = cI,
        ReadBulletImpact = cu,
        WriteBuyPacket = cB,
        ReadBuyPacket = cP,
        WriteServerAnnounce = Yn,
        ReadServerAnnounce = YJ,
    },
    Client = {
        Send = function(a1, a2) -- Line: 4; upvalues: Ya (val), u228 (ref), u233 (ref), u227 (ref), u232 (ref)
            Ya()

            if a2 ~= false then
                if u227 and u232 then
                    u227(u232, a1)
                end

                return
            end

            if u228 and u233 then
                u228(u233, a1)
            end
        end,
        SendReliable = function(a1) -- Line: 4; upvalues: Ya (val), u227 (ref), u232 (ref)
            Ya()

            if u227 and u232 then
                u227(u232, a1)
            end
        end,
        SendUnreliable = function(a1) -- Line: 4; upvalues: Ya (val), u228 (ref), u233 (ref)
            Ya()

            if u228 and u233 then
                u228(u233, a1)
            end
        end,
    },
    Server = {
        
13:08:49 -- [PB MOD TRACE V3] PROGRESS 4/10 ReplicatedStorage.SharedEngine.df label=network-send-wrappers
13:08:49 -- [PB MOD TRACE V3] SOURCE_OK ReplicatedStorage.SharedEngine.df bytes=12255 matches=23
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.df #1 keys=FireServer_2,SendWeaponAction,WriteClientWeaponAction,SendNoSpreadVote range=1094-6769 ---
13:08:49 -- [PB MOD TRACE V3] P_VOTE
local OP_CL_SET_KARAMBIT = OP.OP_CL_SET_KARAMBIT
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
    writeu8(v2, 0, OP_CL_EQUIP)
    writeu8(v2, 1, k)

    u156[k] = v2
end

local u203 = {}

for n = 1, 4 do
    v3 = create(2)
    writeu8(v3, 0, OP_CL_SELECT_TEAM)
    writeu8(v3, 1, n)

    u203[n] = v3
end

local u247 = create(1)
writeu8(u247, 0, OP_CL_FETCH_CONFIGS)

local u270 = create(1)
writeu8(u270, 0, OP_CL_FETCH_CROSSHAIR)

local u289 = {}

function u289.SendWorldSync(a1, a2, a3, a4, a5)
    -- Line: 4
    -- upvalues: u301 (val), V (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteWorldSyncRequest(V, a1, a2, a3, a4, a5)))
end

function u289.SendReady(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 4
    -- upvalues: u301 (val), V (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientReadyPacket(V, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)))
end

function u289.SendMoveConfig(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
    -- Line: 4
    -- upvalues: u301 (val), V (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientMoveConfig(V, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)))
end

function u289.SendEquip(a1)
    -- Line: 4
    -- upvalues: u156 (val), create (val), OP_CL_EQUIP (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = math.clamp(a1, 0, 9)
    local v2 = u156[v1]

    if not v2 then
        v2 = create(2)
        writeu8(v2, 0, OP_CL_EQUIP)
        writeu8(v2, 1, v1)
    end

    FireServer_2(dx, v2)
end

function u289.SendWeaponAction(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
    -- Line: 4
    -- upvalues: u344 (val), u301 (val), V (val), FireServer_2 (val), dx (val)
    local v1 = 0

    if typeof(a2) == "number" then
        v1 = a2
    elseif typeof(a2) == "string" then
        v1 = u344.GetEnumById(a2)
    end

    FireServer_2(dx, (u301.WriteClientWeaponAction(V, a1, v1, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)))
end

function u289.SendBuy(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_BUY (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = #a1
    local v2 = create(v1 + 2)

    writeu8(v2, 0, OP_CL_BUY)
    writeu8(v2, 1, v1)
    buffer.writestring(v2, 2, a1, v1)
    FireServer_2(dx, v2)
end

local u361 = 0

function u289.SendSelectTeam(a1)
    -- Line: 4
    -- upvalues: u361 (ref), u203 (val), FireServer_2 (val), dx (val), create (val), OP_CL_SELECT_TEAM (val)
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
    -- upvalues: create (val), OP_CL_LOAD_CONFIG (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = math.clamp(#a1, 1, 32)
    local v2 = create(v1 + 2)

    writeu8(v2, 0, OP_CL_LOAD_CONFIG)
    writeu8(v2, 1, v1)
    buffer.writestring(v2, 2, a1, v1)
    FireServer_2(dx, v2)
end

function u289.SendDeleteConfig(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_DELETE_CONFIG (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = math.clamp(#a1, 1, 24)
    local v2 = create(v1 + 2)

    
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.df #2 keys=GetReliableEvent,GetUnreliableEvent range=9909-11952 ---
13:08:49 -- [PB MOD TRACE V3] : 4; upvalues: ex (val)
    local AdminModeration = ex

    if AdminModeration then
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
u289.OP_SV_ANNOUNCE = OP_SV_ANNOUNCE
u289.Net = db
u289.Opcodes = db.Opcodes
u289.Packets = db.Packets
u289.Pool = db.Pool
u289.SendReliable = db.Client.SendReliable
u289.SendUnreliable = db.Client.SendUnreliable

table.freeze(u289)

local u540 = debug.info(1, "s")
local v4 = {}
local v5 = {
    __metatable = "The metatable is locked",
    __index = function(a1, a2) -- Line: 4; upvalues: u554 (val), u540 (val), u289 (val)
        if not u554.IsTrusted(u540, true) then
            error("[SEC_VIOLATION] Access to NetworkClient." .. (tostring(a2)) .. " rejected: unau
13:08:49 -- [PB MOD TRACE V3] PROGRESS 5/10 ReplicatedStorage.SharedEngine.dy label=opcode-and-packet-layout
13:08:49 -- [PB MOD TRACE V3] SOURCE_OK ReplicatedStorage.SharedEngine.dy bytes=10269 matches=8
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.dy #1 keys=OP_CL_WEAPON_ACTION,SV_ADMIN_SYNC,SV_BACKPACK_SYNC,SV_WEAPON_ACTION range=1-3898 ---
13:08:49 -- [PB MOD TRACE V3] -- Script path: game:GetService("ReplicatedStorage").SharedEngine.dy
-- Decompile time: 4.24 ms

local round = math.round
local writei16 = buffer.writei16
local writeu8 = buffer.writeu8
local clamp = math.clamp
local v1 = {
    OP = {
        OP_CL_INPUT = 168,
        OP_CL_EQUIP = 126,
        OP_CL_WEAPON_ACTION = 167,
        OP_CL_WORLD_SYNC = 32,
        OP_CL_READY = 30,
        OP_CL_MOVE_CONFIG = 64,
        OP_CL_SELECT_TEAM = 211,
        OP_CL_BUY = 53,
        OP_CL_SAVE_CONFIG = 190,
        OP_CL_LOAD_CONFIG = 195,
        OP_CL_FETCH_CONFIGS = 187,
        OP_CL_DELETE_CONFIG = 122,
        OP_CL_SAVE_CROSSHAIR = 97,
        OP_CL_FETCH_CROSSHAIR = 163,
        OP_CL_ADMIN_HANDSHAKE = 43,
        OP_CL_ADMIN_COMMAND = 169,
        OP_SV_ADMIN_SYNC = 13,
        OP_CL_ADMIN_ANNOUNCE = 121,
        OP_CL_PING_REPORT = 238,
        OP_CL_SPECTATE_TARGET = 12,
        OP_CL_MAP_VOTE = 15,
        OP_CL_SET_KARAMBIT = 193,
        OP_CL_SET_CLANTAG = 38,
        OP_SV_SNAPSHOT = 217,
        OP_SV_SPAWN = 59,
        OP_SV_BACKPACK_SYNC = 153,
        OP_SV_WEAPON_ACTION = 125,
        OP_SV_HIT_NOTIFY = 71,
        OP_SV_FULL_PLAYER_STATE = 137,
        OP_SV_PLAYER_RESPAWN = 196,
        OP_SV_CONFIG_RESPONSE = 120,
        OP_SV_USER_CONFIGS = 60,
        OP_SV_MISS_NOTIFY = 91,
        OP_SV_BULLET_IMPACT = 113,
        OP_SV_ANNOUNCE = 164,
        OP_SV_VISUALIZER_HITBOXES = 62,
        OP_SV_VISUALIZER_BULLET = 180,
        OP_SV_SYNC_CROSSHAIR = 184,
        OP_SV_VISUALIZER_LAGCOMP = 17,
    },
    Opcodes = {
        CL_EQUIP = 126,
        CL_WEAPON_ACTION = 167,
        CL_WORLD_SYNC = 32,
        CL_READY = 30,
        CL_MOVE_CONFIG = 64,
        CL_SELECT_TEAM = 211,
        CL_BUY = 53,
        CL_SAVE_CONFIG = 190,
        CL_LOAD_CONFIG = 195,
        CL_FETCH_CONFIGS = 187,
        CL_DELETE_CONFIG = 122,
        CL_SAVE_CROSSHAIR = 97,
        CL_FETCH_CROSSHAIR = 163,
        CL_ADMIN_HANDSHAKE = 43,
        CL_ADMIN_COMMAND = 169,
        CL_ADMIN_ANNOUNCE = 121,
        CL_PING_REPORT = 238,
        CL_SPECTATE_TARGET = 12,
        CL_MAP_VOTE = 15,
        CL_SET_KARAMBIT = 193,
        CL_SET_CLANTAG = 38,
        CL_INPUT = 168,
        SV_SNAPSHOT = 217,
        SV_SPAWN = 59,
        SV_BACKPACK_SYNC = 153,
        SV_WEAPON_ACTION = 125,
        SV_HIT_NOTIFY = 71,
        SV_FULL_PLAYER_STATE = 137,
        SV_PLAYER_RESPAWN = 196,
        SV_CONFIG_RESPONSE = 120,
        SV_USER_CONFIGS = 60,
        SV_MISS_NOTIFY = 91,
        SV_BULLET_IMPACT = 113,
        SV_ANNOUNCE = 164,
        SV_VISUALIZER_HITBOXES = 62,
        SV_VISUALIZER_BULLET = 180,
        SV_SYNC_CROSSHAIR = 184,
        SV_VISUALIZER_LAGCOMP = 17,
        SV_ADMIN_SYNC = 13,
    },
    Enums = {
        WEAPON_NONE = 0,
        WEAPON_KNIFE = 1,
        WEAPON_DEAGLE = 2,
        WEAPON_SCOUT = 3,
        WEAPON_HE = 4,
        WEAPON_MOLOTOV = 5,
        WEAPON_ZEUS = 6,
        WEAPON_C4 = 7,
        WEAPON_G3SG1 = 8,
        WEAPON_TEC9 = 9,
        WEAPON_AWP = 10,
        WEAPON_R8 = 11,
        ID_TO_WEAPON = {
            Knife = 1,
            Deagle = 2,
            Scout = 3,
            HE = 4,
            Molotov = 5,
            Zeus = 6,
            C4 = 7,
            G3SG1 = 8,
            Tec9 = 9,
            AWP = 10,
            R8 = 11,
        },
        WEAPON_TO_ID = {"Knife", "Deagle", "Scout", "HE", "Molotov", "Zeus", "C4", "G3SG1", "Tec9", "AWP", "R8"},
        MAP_ID_TO_ENUM = {de_mirage = 1, de_dust2 = 2},
        MAP_ENUM_TO_ID = {"de_mirage", "de_dust2"},
    },
    WriteStr8 = function(a1, a2, a3, a4) -- Line: 4; upvalues: clamp (val), writeu8 (val)
        local v1 = clamp(#a3, 0, a4)
        local v2 = a1(v1 + 2)

        writeu8(v2, 0, a2)
        writeu8(v2, 1, v1)

        if v1 > 0 then
            buffer.writestring(v2, 2, a3, v1)
        end

        return v2
    end,
    R
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.dy #2 keys=WriteClientWeaponAction range=6339-8299 ---
13:08:49 -- [PB MOD TRACE V3] , (clamp(round(if typeof(a6) ~= "number" then 0 else a6), -180, 180)))
        writeu8(v1, 4, (clamp(round(if typeof(a9) ~= "number" then 0 else a9), 0, 6)))
        writei16(v1, 5, (clamp(round(if typeof(a10) ~= "number" then 0 else a10), -180, 180)))
        writeu8(v1, 7, (clamp(round(if typeof(a11) ~= "number" then 0 else a11), 0, 14)))

        local v2 = clamp(round(if typeof(a14) ~= "number" then 0 else a14), -100, 100)
        buffer.writei8(v1, 8, v2)

        v2 = clamp(round(if typeof(a15) ~= "number" then 0 else a15), -20, 20)
        buffer.writei8(v1, 9, v2)

        v2 = clamp(round(if typeof(a16) ~= "number" then 0 else a16), -15, 15)
        buffer.writei8(v1, 10, v2)
        writeu8(v1, 11, if a17 ~= true then 0 else 1)

        return v1
    end,
    WriteClientWeaponAction = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
        -- Line: 4
        -- upvalues: writeu8 (val), round (val), clamp (val), writei16 (val)
        local v1 = false

        if a11 ~= nil then
            v1 = false

            if a12 ~= nil then
                v1 = a13 ~= nil
            end
        end

        local v2 = v1 and a15 ~= nil
        local v3 = a1(if not v2 then if not v1 then 16 else 28 else 31)

        writeu8(v3, 0, 167)

        local v4 = (a4 or 0) % 65536
        buffer.writeu16(v3, 1, v4)

        local v5 = tonumber(a5) or 0
        local v6 = tonumber(a2) or 1

        if a14 == true then
            v6 = bit32.band(v6, 127) + 128
        end

        local v7 = round((v5 % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 * 10430.219195527361)
            % 65535
        local v8 = clamp(round((tonumber(a6) or 0) * 20860.120081168538), -32768, 32767)

        buffer.writeu16(v3, 3, v7)
        writei16(v3, 5, v8)
        writeu8(v3, 7, v6)
        writeu8(v3, 8, a3)
        writeu8(v3, 9, tonumber(a7) or 0)

        local v9 = tonumber(a8)
        buffer.writef32(v
13:08:49 -- [PB MOD TRACE V3] PROGRESS 6/10 ReplicatedStorage.SharedEngine.fh label=weapon-math-spread
13:08:49 -- [PB MOD TRACE V3] SOURCE_OK ReplicatedStorage.SharedEngine.fh bytes=15262 matches=10
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.fh #1 keys=SpreadSeed,IsTrusted,UniformRandomStream range=924-4151 ---
13:08:49 -- [PB MOD TRACE V3] , MaxThickness = 4, Solid = true},
    Metal = {PenetrationModifier = 0.35, MaxThickness = 0.8, Solid = true},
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
        local v4 = (clamp(math.round((clamp(a4, -1.5707963267948966, 1.5707963267948966)) * 20860.120081168538), -32768, 32767)
            + 32768)
            % 65536
        v4 = bxor(v2, v3 * 65536 + v4)
        v4 = bxor(v4, (rshift(v4, 16))) * u76 % 4294967296
        v4 = bxor(v4, (rshift(v4, 13))) * u80 % 4294967296
        v2 = bxor(v4, (rshift(v4, 16)))
    end

    return bit32.band(v2, 255) + 1
end

function u48.UniformRandomStream(a1)
    -- Line: 4
    -- upvalues: u40 (val), u104 (val), u88 (val), u84 (val), u92 (val), u96 (val), u100 (val), u62 (val)
    local u10

    if not u40.IsTrusted(u104, true) then
        return function(a1, a2) -- Line: 4
            return math.random() * (a2 - a1) + a1
        end
    end

    if not (a1 < 0) then
        u10 = -a1
    else
        u10 = a1

        if not u10 then
            u10 = -a1
        end
    end

    local u11 = 0
    local u15 = table.create(32, 0)

    local function V()
        -- Line: 4
        -- upvalues: u10 (ref), u11 (ref), u88 (upval), u84 (upval), u92 (upval), u96 (upval), u15 (val), u100 (upval)
        local v1

        if u10 <= 0 then
            u10 = if not (-u10 < 1) then -u10 else 1

            for i = 39, 0, -1 do
                v1 = u10 // u88
                u10 = u84 * (u10 - v1 * u88) - u92 * v1

                if u10 < 0 then
                    u10 = u10 + u96
                end

                if i < 32 then
                    u15[i + 1] = u10
                end
            end

            u11 = u15[1]
        elseif u11 == 0 then
            u10 = if not (-u10 < 1) then -u10 else 1

            for j = 39, 0, -1 do
                v1 = u10 // u88
                u10 = u84 * (u10 - v1 * u88) - u92 * v1

                if u10 < 0 then
            
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.fh #2 keys=GetSpread,CalculateSpreadOffset,IsTrusted range=4635-7070 ---
13:08:49 -- [PB MOD TRACE V3] , 0.99999988)

    local v2 = u62
    local u26 = buffer.readf32(v2, 0)

    return function(a1, a2) -- Line: 4; upvalues: V (val), u62 (upval), u26 (val)
        local v1 = (V()) * 4.656612875245797e-10
        local v2 = u62

        buffer.writef32(v2, 0, v1)

        v2 = u62
        local v3 = buffer.readf32(v2, 0)

        if v3 > 0.99999988 then
            v3 = u26
        end

        local v4 = a2 - a1
        local v5 = u62

        buffer.writef32(v5, 0, v4)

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
    -- upvalues: floor (val), clamp (val), max (val), u62 (val)
    local v1, v2, v3, v4
    local Inaccuracy = a3.Inaccuracy

    if a5 then
        v1 = Inaccuracy.Ladder[a4] or Inaccuracy.Ladder[1] or 0
    elseif not a6 then
        v2 = Inaccuracy.Stand[a4] or Inaccuracy.Stand[1] or 0
        v3 = Inaccuracy.Jump[a4] or Inaccuracy.Jump[1] or 0
        v1 = v2 + v3
    else
        v1 = if not a7 then
            Inaccuracy.Stand[a4] or Inaccuracy.Stand[1] or 0
        else
            Inaccuracy.Duck[a4] or Inaccuracy.Duck[1] or 0
    end

    local v5 = a1

    if v5 < v1 t
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.fh #3 keys=GetInaccuracy,UniformRandomStream range=8942-12684 ---
13:08:49 -- [PB MOD TRACE V3] tBullet), 0, 1)
                        Stand = v6 + (DuckFinal - v6) * v7
                    else
                        Stand = v6
                    end
                end
            end
        end

        v2 = a8 * -2.302585092994046 / (max(Stand, 0.05))
        v4 = v1 + (v5 - v1) * (math.exp(v2))

        buffer.writef32(u62, 0, v4)

        v5 = buffer.readf32(u62, 0)
    end

    v2 = a2
    v3 = a3.FireRate or 0.25

    if v2 > 0 then
        v4 = a10 - a9

        if v3 + 0.015625 < v4 then
            v4 = v2 * (math.exp(a8 * -4.605170185988092))
            buffer.writef32(u62, 0, v4)

            v2 = buffer.readf32(u62, 0)

            if v2 < 0.001 then
                v2 = 0
            end
        end
    end

    return v5, v2
end

function u48.GetInaccuracy(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 4; upvalues: max (val), clamp (val)
    local v1, v2
    local Inaccuracy = a2.Inaccuracy
    local v3 = a2.Speed[a3] or a2.Speed[1] or 15.962
    local v4 = a1
    local v5 = 0

    if a4 > 1 then
        if a7 then
            v5 = clamp(a4 / max(v3 * 0.34, 4), 0, 1) * 0.2
        elseif not a8 then
            v1 = v3 * 0.34

            if v1 < a4 then
                v2 = max(v3 * 0.95, v1 + 0.1)
                v5 = clamp((a4 - v1) / (v2 - v1), 0, 1) ^ 0.25
            end
        else
            v5 = clamp(a4 / max(v3 * 0.52, 6), 0, 1) * 0.5
        end

        v2 = Inaccuracy.Move[a3] or Inaccuracy.Move[1] or 0
        v4 = v4 + v5 * v2
    end

    if not a6 then
        v1 = if not Inaccuracy.JumpInitial then
            0
        else
            Inaccuracy.JumpInitial[a3] or Inaccuracy.JumpInitial[1] or 0
        v4 = v4
            + clamp((math.sqrt((math.abs(a5))) - 1.1445069899305989) / 3.4335209697917968 * v1, 0, 2 * v1)
    end

    v1 = math.min(1, v4)
    v2 = if not a7 then
        if not Inaccuracy.Stand then
            0.003
        else
            Inaccuracy.Stand[a3] or Inaccuracy.Stand[1] or 0.003
    else
        if not Inaccuracy.Duck then
            0.0015
        else
            Inaccuracy.Duck[a3] or Inaccuracy.Duck[1] or 0.0015

    if v2 < v1 then
        local v6 = clamp(a1 - v2, 0, v1 - v2)
        v1 = v2 + v6 * (if not a6 then 1.25 else 1.1) + (v1 - v2 - v6) * 1.25
    end

    return v1
end

function u48.GenerateRecoilTable(a1) -- Line: 4; upvalues: u48 (val), u62 (val)
    local Angle, AngleVariance, Magnitude, MagnitudeVariance, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = {}
    local v14 = a1

    for i = 1, 2 do
        v8 = u48.UniformRandomStream(v14.Recoil.Seed)
        Angle = v14.Recoil.Angle

        buffer.writef32(u62, 0, Angle)

        v9 = buffer.readf32(u62, 0)
        AngleVariance = v14.Recoil.AngleVariance

        buffer.writef32(u62, 0, AngleVariance)

        v10 = buffer.readf32(u62, 0)
        Magnitude = v14.Recoil.Magnitude

        buffer.writef32(u62, 0, Magnitude)

        v11 = buffer.readf32(u62, 0)
        MagnitudeVariance = v14.Recoil.MagnitudeVariance

        buffer.writef32(u62, 0, MagnitudeVariance)

        v12 = buffer.readf32(u62, 0)
        v1 = buffer.create(512)
        v2 = 0
        v3 = 0

        for j = 0, 63 do
            v6 = v9 + (v8(-v10, v10))
            buffer.writef32(u62, 0, v6)

            v4 = buffer.readf32(u62, 0)
            v6 = v11 + (v8(-v12, v12))

            buffer.writef32(u62, 0, v6)

            v5 = buffer.readf32(u62, 0)

            if not v14.Automatic or j <= 0 then
                v2 = v4
                v3 = v5
            else
                v6 = v2 + 0.55 * (v4 - v2)
                buffer.writef32(u62, 0, v6)

                v2 = buffer.readf32(u62, 0)
                v6 = v3 + 0.55 * (v5 - v3)

           
13:08:49 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.fh #4 keys=IsTrusted range=14065-15262 ---
13:08:49 -- [PB MOD TRACE V3]         end

            return (max(1, (floor(v5)))), (max(0, (floor(v2)))), true
        end

        if a2 ~= 6 and a2 ~= 7 then
            v3 = (a6 or 1) * 0.5
            v4 = (a1 - a1 * v3) * 0.5

            if not (v1 < v4) then
                v2 = v1 - (if not (v4 < 0) then v4 else 1)
                v5 = a1 * v3
            else
                v5 = a1 - v1 * 2
                v2 = 0
            end

            return (max(1, (floor(v5)))), (max(0, (floor(v2)))), true
        end

        return (floor(a1)), v1, false
    end

    return (floor(a1)), 0, false
end

table.freeze(u48)

local v5 = {}
local v6 = {
    __metatable = "The metatable is locked",
    __index = function(a1, a2) -- Line: 4; upvalues: u40 (val), u104 (val), u48 (val)
        if not u40.IsTrusted(u104, true) then
            error("[SEC_VIOLATION] Access to WeaponMath." .. (tostring(a2)) .. " rejected: unauthorized caller context")
        end

        return u48[a2]
    end,
    __newindex = function(a1, a2, a3) -- Line: 4
        error("[SEC_VIOLATION] WeaponMath is immutable")
    end,
    __tostring = function() -- Line: 4
        return "WeaponMath"
    end,
}

setmetatable(v5, v6)

return v5
13:08:49 -- [PB MOD TRACE V3] PROGRESS 7/10 ReplicatedStorage.SharedEngine.p.ce.w label=weapon-and-server-info-api
13:08:50 -- [PB MOD TRACE V3] SOURCE_OK ReplicatedStorage.SharedEngine.p.ce.w bytes=132091 matches=15
13:08:50 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.p.ce.w #1 keys=get_server_info,AdminModifiers,NoSpreadRound range=11975-14521 ---
13:08:50 -- [PB MOD TRACE V3] r = u16.LocalPlayer
    local Character = if not LocalPlayer then
        nil
    else
        getPlayerCharacter(LocalPlayer) or LocalPlayer.Character

    if Character then
        table.insert(v3, Character)
    end

    v2.FilterDescendantsInstances = v3
    v2.FilterType = Enum.RaycastFilterType.Exclude
    local v4 = workspace.Raycast(workspace, a1, v1, v2)

    if not v4 then
        return 1, nil, a2, (Vector3.new(0, 1, 0))
    end

    local v5 = math.clamp((v4.Position - a1).Magnitude / Magnitude, 0, 1)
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

function u122.is_typing() -- Line: 4; upvalues: u17 (val)
    return u17:GetFocusedTextBox() ~= nil
end

u122.is_chat_open = u122.is_typing
u122.is_focused = u122.is_typing

function u122.set_clantag(a1, a2, a3) -- Line: 4; upvalues: ClantagEngine (val)
    if ClantagEngine then
        ClantagEngine.Set(a1, a2, a3)
    end
end

function u122.reset_clantag() -- Line: 4; upvalues: ClantagEngine (val)
    if ClantagEngine then
        ClantagEngine.Reset()
    end
end

function u122.get_clantag() -- Line: 4; upvalues: ClantagEngine (val)
    if ClantagEngine then
        return (ClantagEngine.Get())
    end

    return ""
end

local u202 = table.freeze(u122)
local v6 = table.freeze(u188)
local v7 = {
    is_key_down 
13:08:50 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.p.ce.w #2 keys=FireRate,Ammo range=28399-31551 ---
13:08:50 -- [PB MOD TRACE V3] 
            true,
        }
    end

    if not v1.ClipSize or not (1 < v1.ClipSize) or not v1.PenetrationPower then
        v2 = true

        if id ~= "Desert Eagle" then
            v2 = true

            if id ~= "SSG 08" then
                v2 = id == "Scout"
            end
        end
    else
        v2 = true

        if not (0 < v1.PenetrationPower) then
            v2 = true

            if id ~= "Desert Eagle" then
                v2 = true

                if id ~= "SSG 08" then
                    v2 = id == "Scout"
                end
            end
        end
    end

    if id == "Knife" or id == "HE" or id == "Molotov" or id == "Zeus" then
        v2 = false
    end

    local v3 = v1.Damage or 0
    local v4 = v1.ArmorRatio or 1
    local v5 = v1.FireRate or 0

    return {
        name = v1.Name or id,
        id = id,
        damage = v3,
        armor_penetration = v4,
        armor_pen = v4,
        fire_rate = v5,
        can_double_tap = v2,
        clip_size = v1.ClipSize or 0,
        penetration_power = v1.PenetrationPower or 0,
        v3,
        v4,
        v5,
        v2,
    }
end

function u316.get_active(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), getLocalWeapon (val), getPlayerWeapon (val)
    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        return getPlayerWeapon(a1)
    end

    return getLocalWeapon()
end

u316.get_weapon = u316.get_active

function u316.get_ammo(a1)
    -- Line: 4
    -- upvalues: u316 (val), isLocalTarget (val), resolvePlayer (val), ClientState (val)
    local v1 = u316.get_active(a1)

    if v1 and v1.ammo ~= nil then
        return tonumber(v1.ammo) or 0
    end

    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        return 0
    end

    if ClientState and ClientState.GetEquippedItem then
        v1 = ClientState.GetEquippedItem()

        if v1 and v1.Ammo ~= nil then
            return tonumber(v1.Ammo) or 0
        end
    end

    return 0
end

function u316.get_max_ammo(a1) -- Line: 4; upvalues: u316 (val), WeaponRegistry (val)
    local v1 = u316.get_active(a1)
    local id = if not v1 then "" else v1.id
    local v2 = if not WeaponRegistry then nil else if id == "" then nil else WeaponRegistry.Get(id)

    if v2 and v2.ClipSize then
        return v2.ClipSize
    end

    if v1 and v1.ammo then
        return v1.ammo
    end

    return 0
end

u316.get_clip_size = u316.get_max_ammo

function u316.get_reserve(a1)
    -- Line: 4
    -- upvalues: u316 (val), isLocalTarget (val), resolvePlayer (val), ClientState (val)
    local v1 = u316.get_active(a1)

    if v1 and v1.reserve ~= nil then
        return tonumber(v1.reserve) or 0
    end

    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        return 0
    end

    if ClientState and ClientState.GetEquippedItem then
        v1 = ClientState.GetEquippedItem()

        if v1 and v1.Reserve ~= nil then
            return tonumber(v1.Reserve) or 0
        end
    end

    return 0
end

function u316.is_reloading(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), C
13:08:50 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.p.ce.w #3 keys=GetInaccuracy,get_seed,GetSpread,SpreadSeed range=33588-37238 ---
13:08:50 -- [PB MOD TRACE V3] v1 = if not WeaponRegistry then nil else if id == "" then nil else WeaponRegistry.Get(id)

    if v1 and v1.Inaccuracy then
        local v2 = if not (0 < u316.get_scope_level(a1)) then 1 else 2
        local v3 = true

        if a1 ~= nil then
            v3 = isLocalTarget(a1, resolvePlayer(a1))
        end

        local v4 = STATIC_ENTITY_API.is_crouching(if not v3 then a1 else nil)
        local v5 = if not v4 then
            if not v1.Inaccuracy.Stand then
                0
            else
                v1.Inaccuracy.Stand[v2] or v1.Inaccuracy.Stand[1] or 0
        else
            if not v1.Inaccuracy.Duck then
                0
            else
                v1.Inaccuracy.Duck[v2] or v1.Inaccuracy.Duck[1] or 0

        if v3 and WeaponMath and WeaponMath.GetInaccuracy then
            local v6 = getLocalVel()
            return WeaponMath.GetInaccuracy(v5, v1, v2, math.sqrt(v6.X * v6.X + v6.Z * v6.Z), v6.Y, if not ClientState then true else if ClientState.LocalOnGround == nil then true else ClientState.LocalOnGround, v4, false)
        end

        return v5
    end

    return 0
end

function u316.get_recoil(a1) -- Line: 4; upvalues: u316 (val), WeaponRegistry (val)
    local v1 = u316.get_active(a1)
    local id = if not v1 then "" else v1.id
    v1 = if not WeaponRegistry then nil else if id == "" then nil else WeaponRegistry.Get(id)

    if v1 and v1.Recoil then
        return {
            seed = v1.Recoil.Seed or 0,
            angle = v1.Recoil.Angle or 0,
            angle_variance = v1.Recoil.AngleVariance or 0,
            magnitude = v1.Recoil.Magnitude or 0,
            magnitude_variance = v1.Recoil.MagnitudeVariance or 0,
        }
    end

    return {
        seed = 0,
        angle = 0,
        angle_variance = 0,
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
    local v1 = u370.get_velocity(a1)

    if a2 == true then
        return v1.Magnitude
    end

    return (math.sqrt(v1.X * v1.X + v1.Z * v1.Z))
end

function u370.is_grounded(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), ClientState (val), getLocalVel (val), STATIC_ENTITY_API (val)
    -- upvalues: u122 (val)
    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        if 1 <= (math.abs((STATIC_ENTITY_API.get_player_velocity(a1)).Y)) then
            return 
13:08:50 -- [PB MOD TRACE V3] PROGRESS 8/10 ReplicatedStorage.SharedEngine.bb.er label=ragebot-hitchance-solver
13:08:50 -- [PB MOD TRACE V3] SOURCE_OK ReplicatedStorage.SharedEngine.bb.er bytes=97605 matches=23
13:08:50 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #1 keys=SimulateBulletRayToTarget range=2291-4251 ---
13:08:50 -- [PB MOD TRACE V3] 03 = {"Head", "LowerTorso", "UpperTorso", "RightArm", "LeftArm", "RightLeg", "LeftLeg"}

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
        local v1, v2, v3, v4, v5
13:08:50 -- [PB MOD TRACE V3] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #2 keys=CalculateHitchance,SimulateBulletRayToTarget range=11372-13611 ---
13:08:50 -- [PB MOD TRACE V3] lues: u74 (val), u93 (val), sqrt (val)
    if a4 and a5 and not (a5 <= 1) then
        local solverCtx = u74.solverCtx
        local clientState = if not solverCtx then nil else solverCtx.clientState
        local collideToSlot = if not solverCtx then nil else solverCtx.collideToSlot
        local v1 = a7 or a1 and (collideToSlot and collideToSlot[a1] or a1:GetAttribute("SlotId"))
        local v2 = v1 and clientState and clientState.Health and clientState.Health[v1]
            or 100
        local v3 = u93.PredictDamage(a1, a2, sqrt
13:08:56 -- [PB NS STATE]	State changed
13:08:56 -- IsVipServer:	false
13:08:56 -- AllAdminMods:	0
13:08:56 -- AdminNoSpreadBit:	false
13:08:56 -- NoSpreadRound:	false
13:08:56 -- RoundNoSpreadVoteActive:	false
13:08:56 -- NoSpreadVote:	
13:08:56 -- State:	RoundEnded
