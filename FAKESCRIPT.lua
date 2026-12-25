PB WALLSHOT TARGETED CLIENT DUMP v2
Timestamp: 20261225_040451_UTC
PlaceId: 122764594952227
LocalPlayer: ink_lov2
Target: Players.ink_lov2.PlayerScripts.cf
Class: LocalScript
SourceLength: 871616
PreviousDumpLimit: 260000
MatchesAfterPreviousLimit: 53
MergedRanges: 6
--- MATCH INDEX ---
ReadMissNotify @ byte 299190
ReadMissNotify @ byte 299500
SV_ADMIN_SYNC @ byte 306789
SV_ADMIN_SYNC @ byte 306816
AdminSync @ byte 306848
AdminSync @ byte 306881
SV_ADMIN_SYNC @ byte 312553
AdminSync @ byte 312657
AdminSync @ byte 312846
InfWallbang @ byte 313183
InfWallbang @ byte 313358
InfWallbang @ byte 313376
SendWeaponAction @ byte 318367
WeaponAction @ byte 318371
SendWeaponAction @ byte 318392
WeaponAction @ byte 318396
SendWeaponAction @ byte 322818
WeaponAction @ byte 322822
SendWeaponAction @ byte 325239
WeaponAction @ byte 325243
SendWeaponAction @ byte 335222
WeaponAction @ byte 335226
SendWeaponAction @ byte 346167
WeaponAction @ byte 346171
SendWeaponAction @ byte 350469
WeaponAction @ byte 350473
InfWallbang @ byte 452500
SendWeaponAction @ byte 475255
WeaponAction @ byte 475259
SendWeaponAction @ byte 492298
WeaponAction @ byte 492302
SendWeaponAction @ byte 496898
WeaponAction @ byte 496902
SendWeaponAction @ byte 499317
WeaponAction @ byte 499321
SendWeaponAction @ byte 499684
WeaponAction @ byte 499688
SendWeaponAction @ byte 500105
WeaponAction @ byte 500109
SendWeaponAction @ byte 506612
WeaponAction @ byte 506616
SendWeaponAction @ byte 506982
WeaponAction @ byte 506986
SendWeaponAction @ byte 507362
WeaponAction @ byte 507366
SendWeaponAction @ byte 509174
WeaponAction @ byte 509178
SendWeaponAction @ byte 661466
WeaponAction @ byte 661470
SendWeaponAction @ byte 871145
WeaponAction @ byte 871149
SendWeaponAction @ byte 871504
WeaponAction @ byte 871508
--- SOURCE CONTEXTS ---

===== BYTES 294190-361473 | MATCHES: ReadMissNotify@299190, ReadMissNotify@299500, SV_ADMIN_SYNC@306789, SV_ADMIN_SYNC@306816, AdminSync@306848, AdminSync@306881, SV_ADMIN_SYNC@312553, AdminSync@312657, AdminSync@312846, InfWallbang@313183, InfWallbang@313358, InfWallbang@313376, SendWeaponAction@318367, WeaponAction@318371, SendWeaponAction@318392, WeaponAction@318396, SendWeaponAction@322818, WeaponAction@322822, SendWeaponAction@325239, WeaponAction@325243, SendWeaponAction@335222, WeaponAction@335226, SendWeaponAction@346167, WeaponAction@346171, SendWeaponAction@350469, WeaponAction@350473 =====

else
                                    dispatch = if v31 ~= u2010.HITBOX_LEFT_LEG then 241 else 240
                                end
                            elseif dispatch < 241 then
                                v16 = v6:FindFirstChild("Left Leg")
                                dispatch = 241
                            else
                                dispatch = if not v16 then 243 else 242
                            end
                        elseif dispatch < 246 then
                            if dispatch < 244 then
                                if dispatch < 243 then
                                    Position_3 = v16.Position
                                    dispatch = 249
                                else
                                    dispatch = if not v10 then 245 else 244
                                end
                            elseif dispatch < 245 then
                                Position_3 = v10.Position + Vector3.new(0, 1.5, 0)
                                dispatch = 249
                            else
                                dispatch = if not u3134 then 248 else 246
                            end
                        elseif dispatch < 248 then
                            if dispatch < 247 then
                                dispatch = if not v15 then 248 else 247
                            else
                                Position_3 = u3134.Position + Vector3.new(0, 1.5, 0)
                                dispatch = 249
                            end
                        elseif dispatch < 249 then
                            Position_3 = Vector3.new(0, 0, 0)
                            dispatch = 249
                        elseif dispatch < 250 then
                            dispatch = if not v14 then 251 else 250
                        else
                            Position_4 = Vector3.new(u1286, u1287, u1288)
                            dispatch = 254
                        end
                    elseif dispatch < 259 then
                        if dispatch < 255 then
                            if dispatch < 253 then
                                if dispatch < 252 then
                                    dispatch = if not v12 then 253 else 252
                                else
                                    Position_4 = v12.Position
                                    dispatch = 254
                                end
                            elseif dispatch < 254 then
                                Position_4 = nil
                                dispatch = 254
                            else
                                dispatch = if not Position_4 then 258 else 255
                            end
                        elseif dispatch < 257 then
                            if dispatch < 256 then
                                v9 = Position_3 - Position_4
                                dispatch = if not (0.01 < (v9:Dot(v9))) then 257 else 256
                            else
                                Unit = v9.Unit
                                dispatch = 261
                            end
                        elseif dispatch < 258 then
                            Unit = Vector3.new(0, 0, -1)
                            dispatch = 261
                        else
                            dispatch = if not v10 then 260 else 259
                        end
                    elseif dispatch < 263 then
                        if dispatch < 261 then
                            Unit = if dispatch < 260 then
                                v10.CFrame.LookVector
                            else
                                Vector3.new(0, 0, -1)
                            dispatch = 261
                        elseif dispatch < 262 then
                            u2016.OnPlayerHit(Position_3, -Unit, v7 and v2)

                            dispatch = 262
                        else
                            dispatch = if not v15 then 267 else 263
                        end
                    elseif dispatch < 265 then
                        if dispatch < 264 then
                            v25 = u1313
                            dispatch = if not v32 then 265 else 264
                        else
                            v26 = 4
                            dispatch = 266
                        end
                    elseif dispatch < 266 then
                        v26 = 2
                        dispatch = 266
                    else
                        if not (dispatch < 267) then
                            return
                        end

                        u1313 = math.clamp(v25 - v26, -10, 10)
                        dispatch = 267
                    end
                end
            end
        )

        u1452.RegisterHandler(
            SV_MISS_NOTIFY,
            function(a1, a2)
                -- Line: 4
                -- upvalues: ReadMissNotify (val), u2109 (upval), da (upval), LocalPlayer (upval), u2061 (upval)
                -- upvalues: u3189 (upval), u1647 (upval)
                local Character, Collide

                if a2 < 4 then
                    return
                end

                local v1, v2, v3, v4, v5, v6 = ReadMissNotify(a1)
                u2109.OnServerMiss(v1, v4)

                local v7 = if not v4 then
                    nil
                else
                    if not (v4 > 0) then
                        nil
                    else
                        if not da.RecentShots then nil else da.RecentShots[v4 % 512]
                local inacc = if not v6 then
                    v7 and v7.inacc or nil
                else
                    if not (v6 > 0) then
                        v7 and v7.inacc or nil
                    else
                        if v3 ~= 1 then v7 and v7.inacc or nil else v6 / 100000
                local hitchance = if not v5 then
                    v7 and v7.hitchance or nil
                else
                    if not (v5 > 0) then v7 and v7.hitchance or nil else v5
                v7 = "unknown"

                if v3 == 1 then
                    v7 = if not inacc then
                        if not inacc then
                            if not hitchance then
                                "spread"
                            else
                                if not (hitchance > 0) then
                                    "spread"
                                else
                                    string.format("spread [hc: %d%%]", (math.round(hitchance)))
                        else
                            string.format("spread [inacc: %.4f]", inacc)
                    else
                        if not hitchance then
                            if not inacc then
                                if not hitchance then
                                    "spread"
                                else
                                    if not (hitchance > 0) then
                                        "spread"
                                    else
                                        string.format("spread [hc: %d%%]", (math.round(hitchance)))
                            else
                                string.format("spread [inacc: %.4f]", inacc)
                        else
                            if not (hitchance > 0) then
                                if not inacc then
                                    if not hitchance then
                                        "spread"
                                    else
                                        if not (hitchance > 0) then
                                            "spread"
                                        else
                                            string.format("spread [hc: %d%%]", (math.round(hitchance)))
                                else
                                    string.format("spread [inacc: %.4f]", inacc)
                            else
                                string.format("spread [inacc: %.4f | hc: %d%%]", inacc, (math.round(hitchance)))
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
                    end
                else
                    Name = v9.Parent.Name
                    v3 = u1647:FindFirstChild(Name)
                end

                if da.OnMisslog and da.HitlogsEnabled ~= false then
                    da.OnMisslog(Name, v8, v7)
                end

                if u2061 and u2061.FireAimbotEvent then
                    v9 = if not u2061.GetLastShotId then 0 else u2061.GetLastShotId(v1)
                    v6 = if not u2061.GetLastShotData then nil else u2061.GetLastShotData(v1)
                    local FireAimbotEvent = u2061.FireAimbotEvent
                    local v10 = {damage = 0, id = v9}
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
                end

                local v1, v2, v3 = ReadConfigResponse(a1)
                local _Window = bs or Window and Window.Library

                if v1 and v3 ~= "" then
                    local v4 = hy(v2)

                    if _Window and _Window.LoadConfig then
                        _Window:LoadConfig(v3)

                        if _Window.Notification then
                            _Window:Notification({
                                Title = "Cloud Config Loaded",
                                Duration = 3,
                                Text = string.format("Config '%s' imported!", v4),
                            })
                            return
                        end
                    end

                    return
                end

                if _Window and _Window.Notification then
                    _Window:Notification({Title = "Import Failed", Text = "Config not found on cloud!", Duration = 3})
                end
            end
        )

        u1452.RegisterHandler(
            SV_USER_CONFIGS,
            function(a1, a2) -- Line: 4; upvalues: ReadUserConfigs (val), bs (val), hy (val)
                if a2 < 2 then
                    return
                end

                local v1, v2 = ReadUserConfigs(a1)
                local _Window = bs or Window and Window.Library

                if _Window and _Window.LoadedConfigs then
                    local v3 = nil

                    for i, j in v1, v3 do
                        _Window.LoadedConfigs[hy(i)] = j
                    end

                    if _Window.ConfigIds and v2 then
                        for k, n in v2 do
                            _Window.ConfigIds[hy(k)] = n
                        end
                    end

                    if _Window.PendingSavedConfigName then
                        local PendingSavedConfigName = _Window.PendingSavedConfigName
                        v3 = hy(PendingSavedConfigName)
                        _Window.PendingSavedConfigName = nil
                        local ConfigIds = _Window.ConfigIds
                            and (_Window.ConfigIds[v3]
                                or _Window.ConfigIds[PendingSavedConfigName])

                        if not ConfigIds or not (ConfigIds > 0) then
                            _Window.PendingCopyCodeConfigName = nil

                            if _Window.LoadedConfigs then
                                _Window.LoadedConfigs[v3] = nil
                                _Window.LoadedConfigs[PendingSavedConfigName] = nil
                            end

                            _Window:Notification({
                                Title = "Config Limit",
                                Duration = 4,
                                Text = string.format("Cannot save '%s': limit of 10 configs reached!", v3),
                            })
                        elseif _Window.PendingCopyCodeConfigName == PendingSavedConfigName
                            or _Window.PendingCopyCodeConfigName == v3 then
                            _Window.PendingCopyCodeConfigName = nil

                            if _Window.IdToBase62 then
                                local v4 = _Window:IdToBase62(ConfigIds)
                                _Window:Notification({
                                    Title = "Code Ready",
                                    Duration = 3,
                                    Text = "Code: " .. v4 .. " (copied to box)",
                                })

                                if _Window.OnShareCodeUpdated then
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

            local v1 = buffer.len(a1)

            if v1 < 1 then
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

            u3198[a1] = v1

            return v1
        end

        u1345()

        u1675.InputChanged:Connect(function(a1, a2)
            -- Line: 4
            -- upvalues: LocalPlayer (upval), u63 (upval), u64 (upval), u3132 (upval), da (upval), u1344 (upval)
            -- upvalues: u2610 (upval), u1272 (upval), u2658 (upval), CurrentCamera (upval), u1310 (upval)
            -- upvalues: u1311 (upval), u2586 (upval)
            if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end

            local Attribute = LocalPlayer:GetAttribute("Team")
            local Attribute_2 = LocalPlayer:GetAttribute("Health")
            local v1 = true

            if LocalPlayer:GetAttribute("IsDead") ~= true then
                v1 = false

                if Attribute_2 ~= nil then
                    v1 = Attribute_2 <= 0
                end
            end

            local v2 = Attribute == "Spectator"

            if u63 and not u64 then
                if u3132 and da.IsDead[u3132] then
                    return
                end

                if not v1 and not v2 and not u1344() then
                    local Delta = a1.Delta
                    v2 = 0.01 < u2610()
                    local v3 = 1

                    if not v2 and u1272 > 0 then
                        local v4 = u2658()

                        if v4 > 0 then
                            v3 = math.clamp(CurrentCamera.FieldOfView / v4, 0.05, 1)
                        end
                    end

                    v2 = v3 * 0.003
                    u1310 = u1310 - Delta.X * v2
                    u1311 = math.clamp(u1311 - Delta.Y * v2, -u2586, u2586)
                end
            end
        end)

        local KeyToSlot = u2958.KeyToSlot

        local function hW(a1, a2)
            -- Line: 4
            -- upvalues: u1267 (upval), u1272 (upval), u1273 (upval), u1274 (upval), u1268 (upval), u1269 (upval)
            -- upvalues: u1270 (upval), u1586 (upval), u68 (upval), StopDeploy (val), u3134 (upval), u1286 (upval)
            -- upvalues: u1287 (upval), u1288 (upval), eh (upval), PlaySequence (val), u1934 (upval), u1322 (upval)
            -- upvalues: u1310 (upval), u1311 (upval)
            if u1267 then
                return
            end

            local v1 = os.clock()
            u1267 = true
            u1272 = 0
            u1273 = false
            u1274 = 0
            u1268 = v1 + (a2.ReloadTime or 2.2)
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
                    local v2 = eh.Weapons[EquippedItem.Id]
                    local FireRate = v2 and v2.FireRate or 1.25

                    if v1 - u1430 < FireRate then
                        return
                    end

                    local DelayBetweenSwitch = v2
                        and v2.AltFunction and v2.AltFunction.DelayBetweenSwitch
                        or 0.225

                    if v1 - u46 < DelayBetweenSwitch then
                        return
                    end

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
                v1 = false

                if Attribute_2 ~= nil then
                    v1 = Attribute_2 <= 0
                end
            end

            local v2 = Attribute == "Spectator"

            if u63 and not u64 then
                if u3132 and da.IsDead[u3132] then
                    return
                end

                if not v1 and not v2 then
                    local EquippedSlot = u67:GetEquippedSlot()

                    if EquippedSlot == 3 and a1 ~= 3 then
                        v2 = u67:GetItem(3)
                        local v3 = u67:GetItem(7)

                        if v2 and v2.Id == "Zeus" and v3 and v3.Id == "Knife" then
                            u67:SetItem(3, v3)
                            u67:SetItem(7, v2)
                        end
                    end

                    local v4 = false
                    local v5 = false

                    if a1 == 4 then
                        local Item = u67:GetItem(4)
                        local Item_2 = u67:GetItem(6)

                        if Item then
                            if EquippedSlot == 4 and Item and Item_2 then
                                u67:SetItem(4, Item_2)
                                u67:SetItem(6, Item)

                                v4 = true
                            end
                        elseif Item_2 then
                            u67:SetItem(4, Item_2)
                            u67:SetItem(6, nil)
                        elseif EquippedSlot == 4 and Item and Item_2 then
                            u67:SetItem(4, Item_2)
                            u67:SetItem(6, Item)

                            v4 = true
                        end
                    elseif a1 == 3 then
                        local Item_3 = u67:GetItem(3)
                        local Item_4 = u67:GetItem(7)

                        if EquippedSlot == 3 then
                            if Item_3 and Item_4 then
                                u67:SetItem(3, Item_4)
                                u67:SetItem(7, Item_3)

                                v5 = true
                            end
                        elseif not Item_4 or Item_4.Id ~= "Knife" or not Item_3 then
                            if not Item_3 and Item_4 then
                                u67:SetItem(3, Item_4)
                                u67:SetItem(7, nil)
                            end
                        elseif Item_3.Id == "Zeus" then
                            u67:SetItem(3, Item_4)
                            u67:SetItem(7, Item_3)
                        elseif not Item_3 and Item_4 then
                            u67:SetItem(3, Item_4)
                            u67:SetItem(7, nil)
                        end
                    end

                    if EquippedSlot == a1 and not v4 and not v5 then
                        if u1675.TouchEnabled
                            and not u1675.KeyboardEnabled
                            and hg
                            and u2414.TriggerInspect then
                            u2414.TriggerInspect()
                        end

                        return
                    end

                    if not u67:EquipSlot(a1, v4 or v5) then
                        return
                    end

                    u1429 = 0
                    u1428 = 0
                    u1272 = 0
                    u1273 = false
                    u1274 = 0
                    da.LocalScopeLevel = 0
                    u1267 = false
                    u1268 = 0
                    u1269 = 0
                    u1270 = false
                    local EquippedItem = u67:GetEquippedItem()
                    v4 = EquippedItem and u1958.Weapons[EquippedItem.Id]
                    local DeployTime = v4 and v4.DeployTime or 0.65
                    u1271 = os.clock() + DeployTime

                    u1934.SendEquip(a1)
                end
            end
        end

        u17.TriggerReload = hW
        u17.RequestReload = YR
        u17.ToggleScope = hP
        u17.ResetScope = Ya
        u17.EquipSlot = Yh
        da.ResetScope = Ya
        da.EquipSlot = Yh
        local u60 = u1619[7]
        local u65 = CFrame.new(0, 1.5, 0)
        local u70 = CFrame.new(1.5, 0, 0)
        local u75 = CFrame.new(-1.5, 0, 0)
        local u80 = CFrame.new(0.5, -2, 0)
        local u85 = CFrame.new(-0.5, -2, 0)
        local u88 = table.create(7)
        local u89 = 0
        local u90 = nil

        u2061.InitSolver({
            camYaw = function() -- Line: 4; upvalues: u1310 (upval)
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
                and v5 <= v4
                and not v6
                and DoubleTapRechargeCooldownTicks <= 0 then
                u2316.QueueDTRelease()

                v1.DoubleTapChargedTicks = 0
                v1.DoubleTapIsCharging = false
                v1.DoubleTapRechargeCooldownTicks = u2224.DT_COOLDOWN_TICKS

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
            local dispatch = 0

            while true do
                if dispatch < 300 then
                    if dispatch < 114 then
                        if dispatch < 53 then
                            if dispatch < 26 then
                                if dispatch < 13 then
                                    if dispatch < 6 then
                                        if dispatch < 3 then
                                            if dispatch < 1 then
                                                Attribute = u1773
                                                dispatch = if not Attribute then 2 else 1
                                            elseif dispatch < 2 then
                                                Attribute = u1773:GetAttribute("State")
                                                dispatch = 2
                                            else
                                                dispatch = if Attribute == "Preparation" then 4 else 3
                                            end
                                        elseif dispatch < 4 then
                                            dispatch = if Attribute ~= "MatchEnded" then 5 else 4
                                        elseif dispatch < 5 then
                                            return false
                                        else
                                            dispatch = if not u17 then 8 else 6
                                        end
                                    elseif dispatch < 9 then
                                        if dispatch < 7 then
                                            dispatch = if not u17.DoubleTapIsCharging then 8 else 7
                                        elseif dispatch < 8 then
                                            return false
                                        else
                                            EquippedItem = u67:GetEquippedItem()
                                            dispatch = if EquippedItem then 10 else 9
                                        end
                                    elseif dispatch < 11 then
                                        if dispatch < 10 then
                                            return false
                                        else
                                            Id = EquippedItem.Id
                                            dispatch = if not u17.SyncActiveCombatConfig then 12 else 11
                                        end
                                    elseif dispatch < 12 then
                                        u17.SyncActiveCombatConfig(Id)

                                        dispatch = 12
                                    else
                                        v44 = os.clock()
                                        dispatch = if not (v44 < u1271) then 14 else 13
                                    end
                                elseif dispatch < 19 then
                                    if dispatch < 16 then
                                        if dispatch < 14 then
                                            return false
                                        else
                                            dispatch = if dispatch < 15 then
                                                if not u1267 then 18 else 15
                                            else
                                                if not (v44 < u1268) then 17 else 16
                                        end
                                    elseif dispatch < 17 then
                                        return false
                                    elseif dispatch < 18 then
                                        u1267 = false
                                        dispatch = 18
                                    else
                                        v55 = u1958.Weapons[EquippedItem.Id]
                                        dispatch = if not v55 then 20 else 19
                                    end
                                elseif dispatch < 22 then
                                    if dispatch < 20 then
                                        v58 = true
                                        dispatch = if v55.Category == "Grenade" then 25 else 20
                                    elseif dispatch < 21 then
                                        v58 = true
                                        dispatch = if EquippedItem.Category == "Grenade" then 25 else 21
                                    else
                                        v58 = true
                                        dispatch = if EquippedItem.Id == "HE" then 25 else 22
                                    end
                                elseif dispatch < 24 then
                                    if dispatch < 23 then
                                        dispatch = if EquippedItem.Id == "Molotov" then 24 else 23
                                    else
                                        v58 = false
                                        dispatch = 25
                                    end
                                elseif dispatch < 25 then
                                    v58 = true
                                    dispatch = 25
                                else
                                    dispatch = if not v58 then 27 else 26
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

                                            dispatch = 56
                                        end
                                    elseif dispatch < 57 then
                                        v59 = a2
                                        dispatch = if v59 then 58 else 57
                                    elseif dispatch < 58 then
                                        v59 = u1310
                                        dispatch = 58
                                    else
                                        v60 = a1
                                        dispatch = if v60 then 60 else 59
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
                                        dispatch = if dispatch < 68 then
                                            if not v59 then 70 else 68
                                        else
                                            if v59.Id ~= EquippedItem.Id then 70 else 69
                                    end
                                elseif dispatch < 71 then
                                    v2 = if dispatch < 70 then EquippedSlot else 0
                                    dispatch = 71
                                elseif dispatch < 72 then
                                    dispatch = if not (v2 > 0) then 73 else 72
                                else
                                    u67:SetItem(v2, nil)

                                    dispatch = 78
                                end
                            elseif dispatch < 80 then
                                if dispatch < 78 then
                                    v3 = {4, 6}
                                    v4 = nil
                                    v5 = nil
                                    local dispatchExit = nil

                                    for i8, i9 in v3, v4, v5 do
                                        local dispatch2 = 74

                                        while true do
                                            if dispatch2 < 75 then
                                                v60 = u67:GetItem(i9)

                                                if not v60 then
                                                    break
                                                else
                                                    dispatch2 = 75
                                                end
                                            else
                                                if not (dispatch2 < 76) then
                                                    u67:SetItem(i9, nil)

                                                    v2 = i9
                                                    dispatchExit = 78
                                                    break
                                                end

                                                if v60.Id ~= EquippedItem.Id then
                                                    break
                                                else
                                                    dispatch2 = 76
                                                end
                                            end
                                        end

                                        if dispatchExit then
                                            break
                                        end
                                    end

                                    if not dispatchExit then end

                                    dispatch = 78
                                elseif dispatch < 79 then
                                    v59 = 0
                                    v3 = false
                                    Item = u67:GetItem(4)
                                    Item_2 = u67:GetItem(6)
                                    dispatch = if Item then 81 else 79
                                else
                                    dispatch = if not Item_2 then 81 else 80
                                end
                            elseif dispatch < 82 then
                                if dispatch < 81 then
                                    u67:SetItem(4, Item_2)
                                    u67:SetItem(6, nil)

                                    v59 = 4
                                    v3 = true
                                    dispatch = 83
                                else
                                    dispatch = if not Item then 83 else 82
                                end
                            elseif dispatch < 83 then
                                v59 = 4
                                v3 = true
                                dispatch = 83
                            else
                                dispatch = if v59 ~= 0 then 92 else 84
                            end
                        elseif dispatch < 100 then
                            if dispatch < 90 then
                                if not (dispatch < 87) then
                                    dispatch = if dispatch < 88 then
                                        if v5 == 4 then 91 else 88
                                    else
                                        if dispatch < 89 then
                                            if v5 == 6 then 91 else 89
                                        else
                                            if not u67:GetItem(v5) then 91 else 90
                                elseif dispatch < 85 then
                                    dispatch = if not (#u1266 > 0) then 92 else 85
                                elseif dispatch < 86 then
                                    v5 = table.remove(u1266)
                                    dispatch = if not v5 then 91 else 86
                                else
                                    dispatch = if v5 == v2 then 91 else 87
                                end
                            elseif dispatch < 93 then
                                if dispatch < 91 then
                                    v59 = v5
                                    dispatch = 92
                                else
                                    dispatch = if dispatch < 92 then 84 else if v59 ~= 0 then 97 else 93
                                end
                            elseif dispatch < 98 then
                                if dispatch < 97 then
                                    v6 = {1, 2, 3}
                                    v7 = nil
                                    v8 = nil
                                    local dispatchExit2 = nil

                                    for i10, i11 in v6, v7, v8 do
                                        local dispatch3 = 94

                                        while true do
                                            if not (dispatch3 < 95) then
                                                v59 = i11
                                                dispatchExit2 = 97
                                                break
                                            end

                                            if not u67:GetItem(i11) then
                                                break
                                            else
                                                dispatch3 = 95
                                            end
                                        end

                                        if dispatchExit2 then
                                            break
                                        end
                                    end

                                    if not dispatchExit2 then end

                                    dispatch = 97
                                else
                                    dispatch = if v59 ~= 3 then 106 else 98
                                end
                            elseif dispatch < 99 then
                                v4 = u67:GetItem(3)
                                v2 = u67:GetItem(7)
                                dispatch = if not v2 then 103 else 99
                            else
                                dispatch = if v2.Id ~= "Knife" then 103 else 100
                            end
                        elseif dispatch < 107 then
                            if dispatch < 103 then
                                if dispatch < 101 then
                                    dispatch = if not v4 then 103 else 101
                                elseif dispatch < 102 then
                                    dispatch = if v4.Id ~= "Zeus" then 103 else 102
                                else
                                    u67:SetItem(3, v2)
                                    u67:SetItem(7, v4)

                                    dispatch = 106
                                end
                            elseif dispatch < 105 then
                                dispatch = if dispatch < 104 then
                                    if v4 then 106 else 104
                                else
                                    if not v2 then 106 else 105
                            elseif dispatch < 106 then
                                u67:SetItem(3, v2)
                                u67:SetItem(7, nil)

                                dispatch = 106
                            else
                                dispatch = if not (v59 > 0) then 112 else 107
                            end
                        elseif dispatch < 110 then
                            if dispatch < 108 then
                                u67:EquipSlot(v59, v3)

                                dispatch = 112
                            elseif dispatch < 109 then
                                u4607 = EquippedItem.Id .. "Hold"
                                u4610 = EquippedItem.Id .. "Equip"
                                dispatch = if not v55 then 110 else 109
                            else
                                DeployTime = v55.DeployTime
                                dispatch = if DeployTime then 111 else 110
                            end
                        elseif dispatch < 112 then
                            if dispatch < 111 then
                                DeployTime = 0.65
                                dispatch = 111
                            else
                                u1271 = v44 + math.max(0.45, DeployTime)
                            

===== BYTES 447500-463500 | MATCHES: InfWallbang@452500 =====

                                           break
                                        else
                                            dispatch6 = 435
                                        end
                                    else
                                        if not (dispatch6 < 436) then
                                            v17 = v42
                                            break
                                        end

                                        if not (v42 < v17) then
                                            break
                                        else
                                            dispatch6 = 436
                                        end
                                    end
                                end

                                if dispatchExit5 then
                                    break
                                end
                            end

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
                                        v21 = Vector3.new(-v14 * v18, v17, -v15 * v18)
                                        v22 = Vector3.new(v15, 0, -v14)
                                        v24 = Vector3.new(-v14 * -v17, v18, -v15 * -v17)
                                        Unit_3 = (v21 + v22 * v19 + v24 * v20).Unit
                                        dispatch = if not v16 then 452 else 446
                                    end
                                elseif dispatch < 447 then
                                    dispatch = if not u2061 then 452 else 447
                                elseif dispatch < 448 then
                                    dispatch = if not u2061.FireAimbotEvent then 452 else 448
                                else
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
                                else
                                    EvaluateAndPredictGunShot = u2109.EvaluateAndPredictGunShot
                                    Id_2 = EquippedItem.Id
                                    v35 = u3134
                                    v36 = u3189
                                    v37 = u3176
                                    v38 = u3179
                                    v39 = u3184
                                    v40 = at
                                    v41 = ho
                                    dispatch = if u3070.FriendlyFire == true then 460 else 459
                                end
                            elseif dispatch < 461 then
                                v42 = not (dispatch < 460)
                                dispatch = 461
                            elseif dispatch < 462 then
                                v25, v26, v27 = EvaluateAndPredictGunShot(v13, Unit_3, v9, maxReach, v20, v19, v55, Id_2, v7, v35, v36, v37, v38, v39, v40, v41, v42)
                                v16 = v25
                                v2 = v26
                                v3 = v27
                                dispatch = if not v16 then 463 else 462
                            else
                                v25 = v16
                                dispatch = 468
                            end
                        elseif dispatch < 466 then
                            if dispatch < 464 then
                                dispatch = if not v20 then 465 else 464
                            elseif dispatch < 465 then
                                v25 = v13 + Unit_3 * v9
                                dispatch = 468
                            else
                                dispatch = if not (v19.maxReach < v9 - 5) then 467 else 466
                            end
                        elseif dispatch < 468 then
                            v25 = if dispatch < 467 then
                                v13 + Unit_3 * v19.maxReach
                            else
                                v13 + Unit_3 * v9
                            dispatch = 468
                        else
                            dispatch = if dispatch < 469 then
                                if not v19.walls then 486 else 469
                            else
                                if not (#v19.walls > 0) then 486 else 470
                        end
                    elseif dispatch < 498 then
                        if dispatch < 491 then
                            if dispatch < 488 then
                                if dispatch < 486 then
                                    walls = v19.walls
                                    v27 = nil
                                    v28 = nil
                                    local dispatchExit6 = nil

                                    for i18, i19 in walls, v27, v28 do
                                        local dispatch7 = 471

                                        while true do
                                            if dispatch7 < 478 then
                                                if dispatch7 < 474 then
                                                    if dispatch7 < 472 then
                                                        v17 = u2486(i19.entryPos - Unit_3 * 0.1, Unit_3 * 0.3)
                                                        dispatch7 = if not v17 then 478 else 472
                                                    elseif dispatch7 < 473 then
                                                        dispatch7 = if u2510(v17.Instance) then 478 else 473
                                                    else
                                                        CreateBulletHole = u1982.CreateBulletHole
                                                        Position_3 = v17.Position
                                                        Normal_2 = v17.Normal
                                                        Material_2 = v17.Material
                                                        dispatch7 = if not v17.Instance then 476 else 474
                                                    end
                                                elseif dispatch7 < 476 then
                                                    if dispatch7 < 475 then
                                                        dispatch7 = if not v17.Instance:IsA("BasePart") then
                                                            476
                                                        else
                                                            475
                                                    else
                                                        Color_2 = v17.Instance.Color
                                                        dispatch7 = if Color_2 then 477 else 476
                                                    end
                                                elseif dispatch7 < 477 then
                                                    Color_2 = nil
                                                    dispatch7 = 477
                                                else
                                                    CreateBulletHole(Position_3, Normal_2, Material_2, Color_2, v17.Instance)

                                                    dispatch7 = 478
                                                end
                                            elseif dispatch7 < 481 then
                                                if dispatch7 < 479 then
                                                    v17 = u2486(i19.exitPos + Unit_3 * 0.1, -Unit_3 * 0.3)

                                                    if not v17 then
                                                        break
                                                    else
                                                        dispatch7 = 479
                                                    end
                                                elseif not (dispatch7 < 480) then
                                                    CreateBulletHole_2 = u1982.CreateBulletHole
                                                    Position_4 = v17.Position
                                                    Normal_3 = v17.Normal
                                                    Material_3 = v17.Material
                                                    dispatch7 = if not v17.Instance then 483 else 481
                                                elseif u2510(v17.Instance) then
                                                    break
                                                else
                                                    dispatch7 = 480
                                                end
                                            elseif not (dispatch7 < 483) then
                                                if not (dispatch7 < 484) then
                                                    CreateBulletHole_2(Position_4, Normal_3, Material_3, Color_3, v17.Instance)
                                                    break
                                                end

                                                Color_3 = nil
                                                dispatch7 = 484
                                            elseif dispatch7 < 482 then
                                                dispatch7 = if not v17.Instance:IsA("BasePart") then
                                                    483
                                                else
                                                    482
                                            else
                                                Color_3 = v17.Instance.Color
                                                dispatch7 = if Color_3 then 484 else 483
                                            end
                                        end

                                        if dispatchExit6 then
                                            break
                                        end
                                    end

                                    if not dispatchExit6 then end

                                    dispatch = 486
                                else
                                    dispatch = if dispatch < 487 then
                                        if v16 then 496 else 487
                                    else
                                        if v20 then 496 else 488
                                end
                            elseif dispatch < 489 then
                                dispatch = if not (v19.maxReach < v9 - 5) then 496 else 489
                            elseif dispatch < 490 then
                                v15 = u2486(v25 - Unit_3 * 0.5, Unit_3 * 1.5)
                                dispatch = if not v15 then 496 else 490
                            else
                                dispatch = if u2510(v15.Instance) then 496 else 491
                            end
                        elseif dispatch < 494 then
                            if dispatch < 492 then
                                CreateBulletHole_3 = u1982.CreateBulletHole
                                Position_5 = v15.Position
                                Normal_4 = v15.Normal
                                Material_4 = v15.Material
                                dispatch = if not v15.Instance then 494 else 492
                            elseif dispatch < 493 then
                                dispatch = if not v15.Instance:IsA("BasePart") then 494 else 493
                            else
                                Color_4 = v15.Instance.Color
                                dispatch = if Color_4 then 495 else 494
       

===== BYTES 470255-486259 | MATCHES: SendWeaponAction@475255, WeaponAction@475259 =====

                            dispatch = if u17.NoRecoil then 529 else 528
                            end
                        elseif dispatch < 530 then
                            if dispatch < 529 then
                                u1319 = v27
                                u1320 = v28
                                u1313 = v29
                                u1314 = v30
                            else
                                u1319 = 0
                                u1320 = 0
                                u1313 = 0
                                u1314 = 0
                            end

                            dispatch = 530
                        elseif dispatch < 531 then
                            u1429 = u1429 + 1
                            dispatch = 531
                        else
                            u17.PendingShotYaw = v60
                            u17.PendingShotPitch = v44
                            u17.PendingShot = true
                            dispatch = if not u17.UnchokeFakeLag then 533 else 532
                        end
                    elseif dispatch < 535 then
                        if dispatch < 533 then
                            u17.UnchokeFakeLag()

                            dispatch = 533
                        elseif dispatch < 534 then
                            target_2 = v12
                            dispatch = if target_2 then 537 else 534
                        else
                            dispatch = if not rageShotData then 536 else 535
                        end
                    elseif dispatch < 537 then
                        if dispatch < 536 then
                            target_2 = rageShotData.target
                            dispatch = if target_2 then 537 else 536
                        else
                            target_2 = v2
                            dispatch = 537
                        end
                    elseif dispatch < 538 then
                        hitbox_id = v23
                        dispatch = if hitbox_id then 541 else 538
                    else
                        dispatch = if not rageShotData then 540 else 539
                    end
                elseif dispatch < 552 then
                    if dispatch < 545 then
                        if dispatch < 542 then
                            if dispatch < 540 then
                                hitbox_id = rageShotData.hitbox_id
                                dispatch = if hitbox_id then 541 else 540
                            elseif dispatch < 541 then
                                hitbox_id = v3
                                dispatch = 541
                            else
                                dispatch = if u17.Backtrack == true then 543 else 542
                            end
                        elseif dispatch < 543 then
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
            -- upvalues: u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval), u68 (upval), u1773 (upval)
            -- upvalues: u1286 (upval), u1287 (upval), u1288 (upval), ReplicatedStorage (upval), u28 (ref), u29 (ref)
            local Attribute, Attribute_2, Attribute_3, EquippedItem, ToggleTeamSelect, WeaponDropSwap, v1, v2, v3, v4,
                v5, v6, v7, v8
            local dispatch = 0

            while true do
                if dispatch < 61 then
                    if dispatch < 30 then
                        if dispatch < 15 then
                            if dispatch < 7 then
                                if dispatch < 3 then
                                    if dispatch < 1 then
                                        dispatch = if u60:GetFocusedTextBox() ~= nil then 2 else 1
                                    else
                                        v1 = not (dispatch < 2)
                                        dispatch = 3
                                    end
                                elseif dispatch < 5 then
                                    dispatch = if dispatch < 4 then
                                        if v1 then 12 else 4
                                    else
                                        if a1.KeyCode ~= Enum.KeyCode.F8 then 12 else 5
                                elseif dispatch < 6 then
                                    v2 = u60:IsKeyDown(Enum.KeyCode.LeftControl)
                                    dispatch = if v2 then 7 else 6
                                else
                                    v2 = u60:IsKeyDown(Enum.KeyCode.RightControl)
                                    dispatch = 7
                                end
                            elseif dispatch < 11 then
                                if not (dispatch < 9) then
                                    dispatch = if dispatch < 10 then
                                        if not v2 then 12 else 10
                                    else
                                        if not v3 then 12 else 11
                                elseif dispatch < 8 then
                                    v3 = u60:IsKeyDown(Enum.KeyCode.LeftShift)
                                    dispatch = if v3 then 9 else 8
                                else
                                    v3 = u60:IsKeyDown(Enum.KeyCode.RightShift)
                                    dispatch = 9
                                end
                            elseif dispatch < 13 then
                                if dispatch < 12 then
                                    u1400()
                                    return
                                else
                                    dispatch = if v1 then 17 else 13
                                end
                            elseif dispatch < 14 then
                                dispatch = if a1.KeyCode ~= Enum.KeyCode.M then 17 else 14
                            else
                                ToggleTeamSelect = da.ToggleTeamSelect
                                dispatch = if not ToggleTeamSelect then 16 else 15
                            end
                        elseif dispatch < 22 then
                            if dispatch < 18 then
                                if dispatch < 16 then
                                    ToggleTeamSelect()
                                    u1345()

                                    dispatch = 16
                                elseif dispatch < 17 then
                                    return
                                else
                                    v2 = u1344()
                                    Attribute = LocalPlayer:GetAttribute("Team")
                                    dispatch = if Attribute then 21 else 18
                                end
                            elseif dispatch < 20 then
                                if dispatch < 19 then
                                    dispatch = if not LocalPlayer.Team then 20 else 19
                                else
                                    Attribute = LocalPlayer.Team.Name
                                    dispatch = if Attribute then 21 else 20
                                end
                            elseif dispatch < 21 then
                                Attribute = ""
                                dispatch = 21
                            else
                                Attribute_2 = LocalPlayer:GetAttribute("Health")
                                v5 = true
                                dispatch = if LocalPlayer:GetAttribute("IsDead") == true then 26 else 22
                            end
                        elseif dispatch < 26 then
                            if dispatch < 24 then
                                if dispatch < 23 then
                                    v5 = false
                                    dispatch = if Attribute_2 == nil then 26 else 23
                                else
                                    dispatch = if Attribute_2 <= 0 then 25 else 24
                                end
                            else
                                v5 = not (dispatch < 25)
                                dispatch = 26
                            end
                        elseif dispatch < 28 then
                            if dispatch < 27 then
                                dispatch = if Attribute == "Spectator" then 28 else 27
                            else
                                v4 = false
                                dispatch = 29
                            end
                        elseif dispatch < 29 then
                            v4 = true
                            dispatch = 29
                        else
                            v6 = u64
                            dispatch = if v6 then 34 else 30
                        end
                    elseif dispatch < 45 then
                        if dispatch < 37 then
                            if dispatch < 33 then
                                if dispatch < 31 then
                                    dispatch = if not u3132 then 32 else 31
                                elseif dispatch < 32 then
                                    v6 = da.IsDead[u3132]
                                    dispatch = if v6 then 34 else 32
                                else
                                    v6 = v5
                                    dispatch = if v6 then 34 else 33
                                end
                            elseif not (dispatch < 35) then
                                dispatch = if dispatch < 36 then
                                    if a1.UserInputType ~= u2958.SecondaryAttack then 44 else 36
                                else
                                    if not u63 then 40 else 37
                            elseif dispatch < 34 then
                                v6 = v4
                                dispatch = 34
                            else
                                dispatch = if a1.UserInputType == u2958.PrimaryAttack then 36 else 35
                            end
                        elseif dispatch < 41 then
                            if dispatch < 39 then
                                dispatch = if dispatch < 38 then
                                    if v2 then 40 else 38
                                else
                                    if v6 then 40 else 39
                            elseif dispatch < 40 then
                                u60.MouseBehavior = Enum.MouseBehavior.LockCenter
                                u60.MouseIconEnabled = false
                                dispatch = 40
                            else
                                dispatch = if a2 then 43 else 41
                            end
                        elseif dispatch < 43 then
                            dispatch = if dispatch < 42 then
                                if not u63 then 43 else 42
                            else
                                if not v2 then 44 else 43
                        elseif dispatch < 44 then
                            return
                        else
                            dispatch = if v1 then 49 else 45
                        end
                    elseif dispatch < 53 then
                        if dispatch < 49 then
          

===== BYTES 487298-520178 | MATCHES: SendWeaponAction@492298, WeaponAction@492302, SendWeaponAction@496898, WeaponAction@496902, SendWeaponAction@499317, WeaponAction@499321, SendWeaponAction@499684, WeaponAction@499688, SendWeaponAction@500105, WeaponAction@500109, SendWeaponAction@506612, WeaponAction@506616, SendWeaponAction@506982, WeaponAction@506986, SendWeaponAction@507362, WeaponAction@507366, SendWeaponAction@509174, WeaponAction@509178 =====

    if dispatch < 54 then
                                u1323 = true
                                dispatch = 54
                            else
                                v6 = KeyToSlot[a1.KeyCode]
                                dispatch = if not v6 then 56 else 55
                            end
                        elseif dispatch < 56 then
                            Yh(v6)
                            return
                        else
                            dispatch = if a1.UserInputType ~= u2958.SecondaryAttack then 58 else 57
                        end
                    elseif dispatch < 59 then
                        if dispatch < 58 then
                            hP()
                            return
                        else
                            dispatch = if a1.UserInputType ~= u2958.PrimaryAttack then 60 else 59
                        end
                    elseif dispatch < 60 then
                        YI()
                        return
                    else
                        dispatch = if a1.KeyCode ~= u2958.Reload then 62 else 61
                    end
                elseif dispatch < 92 then
                    if dispatch < 76 then
                        if dispatch < 68 then
                            if dispatch < 64 then
                                if dispatch < 62 then
                                    YR()
                                    return
                                else
                                    dispatch = if dispatch < 63 then
                                        if a1.KeyCode ~= u2958.Inspect then 66 else 63
                                    else
                                        if not u2414.TriggerInspect then 65 else 64
                                end
                            elseif dispatch < 66 then
                                if not (dispatch < 65) then
                                    return
                                end

                                u2414.TriggerInspect()

                                dispatch = 65
                            elseif dispatch < 67 then
                                dispatch = if a1.KeyCode ~= Enum.KeyCode.E then 122 else 67
                            else
                                v6 = string.upper(Attribute)
                                v5 = true
                                dispatch = if string.find(v6, "CT") ~= nil then 71 else 68
                            end
                        elseif dispatch < 72 then
                            if dispatch < 70 then
                                if dispatch < 69 then
                                    dispatch = if string.find(v6, "COUNTER") ~= nil then 70 else 69
                                else
                                    v5 = false
                                    dispatch = 71
                                end
                            elseif dispatch < 71 then
                                v5 = true
                                dispatch = 71
                            else
                                v4 = true
                                dispatch = if string.find(v6, "TERROR") ~= nil then 75 else 72
                            end
                        elseif dispatch < 74 then
                            if dispatch < 73 then
                                dispatch = if v6 == "T" then 74 else 73
                            else
                                v4 = false
                                dispatch = 75
                            end
                        elseif dispatch < 75 then
                            v4 = true
                            dispatch = 75
                        else
                            dispatch = if not v4 then 84 else 76
                        end
                    elseif dispatch < 84 then
                        if dispatch < 79 then
                            if dispatch < 77 then
                                EquippedItem = u67:GetEquippedItem()
                                dispatch = if not EquippedItem then 110 else 77
                            else
                                dispatch = if dispatch < 78 then
                                    if EquippedItem.Id ~= "C4" then 110 else 78
                                else
                                    if LocalPlayer:GetAttribute("CanPlant") == true then 80 else 79
                            end
                        elseif not (dispatch < 81) then
                            if not (dispatch < 82) then
                                return
                            end

                            u68:PlayAnim("C4Plant", true)

                            dispatch = 82
                        elseif dispatch < 80 then
                            dispatch = if LocalPlayer:GetAttribute("InPlantZone") ~= true then 110 else 80
                        else
                            u1934.SendWeaponAction(5, "C4", u1322, u1310, u1311)

                            dispatch = if not u68 then 82 else 81
                        end
                    elseif dispatch < 88 then
                        if dispatch < 86 then
                            if dispatch < 85 then
                                dispatch = if not v5 then 110 else 85
                            else
                                v2 = workspace:FindFirstChild("Characters")
                                dispatch = if not v2 then 87 else 86
                            end
                        elseif dispatch < 87 then
                            v1 = v2:FindFirstChild("PlantedBomb")
                            dispatch = if v1 then 88 else 87
                        else
                            v1 = workspace:FindFirstChild("PlantedBomb")
                            dispatch = 88
                        end
                    elseif dispatch < 90 then
                        if dispatch < 89 then
                            dispatch = if not u1773 then 90 else 89
                        else
                            v2 = true
                            dispatch = if u1773:GetAttribute("BombPlanted") == true then 94 else 90
                        end
                    elseif dispatch < 91 then
                        v2 = false
                        dispatch = if v1 == nil then 94 else 91
                    else
                        dispatch = if v1.Parent ~= nil then 93 else 92
                    end
                elseif dispatch < 107 then
                    if dispatch < 99 then
                        if dispatch < 95 then
                            if dispatch < 93 then
                                v2 = false
                                dispatch = 94
                            elseif dispatch < 94 then
                                v2 = true
                                dispatch = 94
                            else
                                Attribute_3 = u1773
                                dispatch = if not Attribute_3 then 96 else 95
                            end
                        elseif not (dispatch < 97) then
                            dispatch = if dispatch < 98 then
                                if not v1 then 100 else 98
                            else
                                if not v1.PrimaryPart then 100 else 99
                        elseif dispatch < 96 then
                            Attribute_3 = u1773:GetAttribute("PlantedBombPos")
                            dispatch = 96
                        else
                            dispatch = if Attribute_3 then 100 else 97
                        end
                    elseif dispatch < 103 then
                        if dispatch < 101 then
                            if dispatch < 100 then
                                Attribute_3 = v1.PrimaryPart.Position
                                dispatch = 100
                            else
                                v1 = Vector3.new(u1286, u1287, u1288)
                                v8 = Attribute_3
                                dispatch = if not v8 then 104 else 101
                            end
                        elseif dispatch < 102 then
                            dispatch = if (v1 - Attribute_3).Magnitude <= 16 then 103 else 102
                        else
                            v8 = false
                            dispatch = 104
                        end
                    elseif dispatch < 105 then
                        if dispatch < 104 then
                            v8 = true
                            dispatch = 104
                        else
                            v7 = true
                            dispatch = if LocalPlayer:GetAttribute("CanDefuse") == true then 106 else 105
                        end
                    elseif dispatch < 106 then
                        v7 = v8
                        dispatch = 106
                    else
                        dispatch = if not v2 then 110 else 107
                    end
                elseif dispatch < 115 then
                    if dispatch < 111 then
                        if dispatch < 109 then
                            dispatch = if dispatch < 108 then
                                if not v7 then 110 else 108
                            else
                                if LocalPlayer:GetAttribute("IsDefusing") == true then 110 else 109
                        elseif dispatch < 110 then
                            u1934.SendWeaponAction(8, "Defuse", u1322, u1310, u1311)
                            return
                        else
                            v5 = LocalPlayer:GetAttribute("HoveredDropId")
                            dispatch = if not v5 then 122 else 111
                        end
                    elseif dispatch < 113 then
                        dispatch = if dispatch < 112 then
                            if v5 == "" then 122 else 112
                        else
                            if LocalPlayer:GetAttribute("IsDead") == true then 122 else 113
                    elseif dispatch < 114 then
                        v4 = ReplicatedStorage:FindFirstChild("ex")
                        WeaponDropSwap = v4
                        dispatch = if not WeaponDropSwap then 115 else 114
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
                if LocalPlayer:GetAttribute("IsDefusing") == true
                    or LocalPlayer:GetAttribute("CanDefuse") == true then
                    u1934.SendWeaponAction(9, "Defuse", u1322, u1310, u1311)
                end
            end
        end)

        ;(LocalPlayer:GetAttributeChangedSignal("IsPlanting")):Connect(function()
            -- Line: 4
            -- upvalues: LocalPlayer (upval), u68 (upval), u67 (upval)
            local v1 = LocalPlayer:GetAttribute("IsPlanting") == true

            if u68 then
                if not v1 then
                    u68:StopAnim("C4Plant")

                    local EquippedItem_2 = u67 and u67:GetEquippedItem()

                    if EquippedItem_2 and EquippedItem_2.Id == "C4" then
                        u68:PlayAnim("C4Hold", true)
                    end
                else
                    local EquippedItem = u67 and u67:GetEquippedItem()

                    if EquippedItem and EquippedItem.Id == "C4" then
                        u68:PlayAnim("C4Plant", true)
                    end
                end
            end
        end)

        task.spawn(function()
            -- Line: 4
            -- upvalues: u1773 (upval), LocalPlayer (upval), u1286 (upval), u1287 (upval), u1288 (upval), u1934 (upval)
            -- upvalues: u1322 (upval), u1310 (upval), u1311 (upval), u60 (val)
            local Attribute_2, Attribute_3, Characters, CurrentCamera, LookVector, Magnitude, Position, v1, v2, v3,
                v4, v5, v6
            local v7 = nil
            local v8 = false
            local v9 = RaycastParams.new()
            v9.FilterType = Enum.RaycastFilterType.Exclude

            while true do
                task.wait(0.12)

                if not v7 or not v7.Parent then
                    Characters = workspace:FindFirstChild("Characters")
                    v7 = Characters and Characters:FindFirstChild("PlantedBomb")
                        or workspace:FindFirstChild("PlantedBomb")
                end

                if not u1773 then
                    v1 = false

                    if v7 ~= nil then
                        v1 = v7.Parent ~= nil
                    end
                else
                    v1 = true

                    if u1773:GetAttribute("BombPlanted") ~= true then
                        v1 = false

                        if v7 ~= nil then
                            v1 = v7.Parent ~= nil
                        end
                    end
                end

                if v1 then
                    v2 = string.upper(LocalPlayer:GetAttribute("Team") or LocalPlayer.Team and LocalPlayer.Team.Name or "")
                    v1 = true

                    if string.find(v2, "CT") == nil then
                        v1 = string.find(v2, "COUNTER") ~= nil
                    end

                    Attribute_2 = LocalPlayer:GetAttribute("Health")
                    v3 = true

                    if LocalPlayer:GetAttribute("IsDead") ~= true then
                        v3 = false

                        if Attribute_2 ~= nil then
                            v3 = Attribute_2 <= 0
                        end
                    end

                    if not v1 then
                        if v8 then
                            v8 = false
                            LocalPlayer:SetAttribute("CanDefuse", false)
                        end
                    elseif not v3 then
                        Attribute_3 = u1773 and u1773:GetAttribute("PlantedBombPos")

                        if not Attribute_3 and v7 and v7.PrimaryPart then
                            Attribute_3 = v7.PrimaryPart.Position
                        end

                        if Attribute_3 then
                            v4 = u1286
                            v5 = u1287
                            v6 = u1288

                            if not (16 < (Vector3.new(v4, v5, v6) - Attribute_3).Magnitude) then
                                CurrentCamera = workspace.CurrentCamera
                                v1 = false

                                if CurrentCamera then
                                    Position = CurrentCamera.CFrame.Position
                                    LookVector = CurrentCamera.CFrame.LookVector
                                    v5 = Attribute_3 + Vector3.new(0, 0.25, 0)

                                    if 0.2 < (LookVector:Dot((v5 - Position).Unit)) then
                                        v6 = {}

                                        if LocalPlayer.Character then
                                            table.insert(v6, LocalPlayer.Character)
                                        end

                                        v4 = workspace:FindFirstChild("Characters")

                                        if v4 then
                                            table.insert(v6, v4)
                                        end

                                        if CurrentCamera then
                                            table.insert(v6, CurrentCamera)
                                        end

                                        v9.FilterDescendantsInstances = v6
                                        v6 = (v5 - Position) * 0.95
                                        v4 = workspace.Raycast(workspace, Position, v6, v9)

                                        if not v4 then
                                            v1 = true
                                        else
                                            Magnitude = (v4.Position - Attribute_3).Magnitude

                                            if not v4.Instance.CanCollide then
                                                v1 = true
                                            elseif not v7 then
                                                if Magnitude < 3 then
                                                    v1 = true
                                                end
                                            elseif v4.Instance:IsDescendantOf(v7) or Magnitude < 3 then
                                                v1 = true
                                            end
                                        end
                                    end
                                end

                                if v1 ~= v8 then
                                    v8 = v1
                                    LocalPlayer:SetAttribute("CanDefuse", v1)

                                    if not v1 and LocalPlayer:GetAttribute("IsDefusing") == true then
                                        u1934.SendWeaponAction(9, "Defuse", u1322, u1310, u1311)
                                    end
                                end

                                if v1
                                    and LocalPlayer:GetAttribute("IsDefusing") ~= true
                                    and u60:IsKeyDown(Enum.KeyCode.E) then
                                    u1934.SendWeaponAction(8, "Defuse", u1322, u1310, u1311)
                                end
                            elseif v8 then
                                v8 = false
                                LocalPlayer:SetAttribute("CanDefuse", false)

                                if LocalPlayer:GetAttribute("IsDefusing") == true then
                                    u1934.SendWeaponAction(9, "Defuse", u1322, u1310, u1311)
                                end
                            end
                        elseif v8 then
                            v8 = false
                            LocalPlayer:SetAttribute("CanDefuse", false)
                        end
                    elseif v8 then
                        v8 = false
                        LocalPlayer:SetAttribute("CanDefuse", false)
                    end
                else
                    v7 = nil

                    if v8 then
                        v8 = false
                        LocalPlayer:SetAttribute("CanDefuse", false)
                    end
                end
            end
        end)

        local u152 = nil

        function u17.InvalidateCombatConfig() -- Line: 4; upvalues: u152 (ref)
            u152 = nil
        end

        local function YM(a1, a2, a3)
            -- Line: 4
            -- upvalues: u1272 (upval), u1275 (upval), u1273 (upval), u1274 (upval), u68 (upval), PlaySpatial (val)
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
                CurrentRagebotTargetSlot_2, EquippedItem, Hitchance, Hitchance_2, Id, LookVector, Magnitude, Parent,
                Unit, Unit_2, Unit_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18,
                v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38,
                v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58,
                v59, v60, v61
            local dispatch = 0

            while true do
                if dispatch < 209 then
                    if dispatch < 136 then
                        if dispatch < 36 then
                            if dispatch < 18 then
                                if dispatch < 9 then
                                    if dispatch < 4 then
                                        if dispatch < 2 then
                                            if dispatch < 1 then
                                                Attribute = LocalPlayer:GetAttribute("Team")
                                                v2 = true
                                                dispatch = if LocalPlayer:GetAttribute("IsDead") == true then
                                                    4
                                                else
                                                    1
                                            else
                                                dispatch = if (LocalPlayer:GetAttribute("Health") or 0) <= 0 then
                                                    3
                                                else
                                                    2
                                            end
                                        else
                                            v2 = not (dispatch < 3)
                                            dispatch = 4
                                        end
                                    elseif dispatch < 6 then
                                        if dispatch < 5 then
                                            dispatch = if Attribute == "Spectator" then 6 else 5
                                        else
                                            v13 = false
                                            dispatch = 7
                                        end
                                    elseif dispatch < 7 then
                                        v13 = true
                                        dispatch = 7
                                    else
                                        dispatch = if dispatch < 8 then
                                            if u64 then 13 else 8
                                        else
                                            if not u3132 then 10 else 9
                                    end
                                elseif dispatch < 13 then
                                    dispatch = if dispatch < 11 then
                                        if dispatch < 10 then
                                            if da.IsDead[u3132] then 13 else 10
                                        else
                                            if v2 then 13 else 11
                                    else
                                        if dispatch < 12 then
                                            if v13 then 13 else 12
                                        else
                                            if not u17.DoubleTapIsCharging then 14 else 13
                                elseif dispatch < 15 then
                                    if dispatch < 14 then
                                        u17.RagebotWantsAutoStop = false
                                        u17.CurrentRagebotTargetSlot = nil

                                        return
                                    else
                                        EquippedItem = u67:GetEquippedItem()
                                        dispatch = if EquippedItem then 16 else 15
                                    end
                                elseif dispatch < 16 then
                                    u17.RagebotWantsAutoStop = false
                                    u17.CurrentRagebotTargetSlot = nil

                                    return
                                else
                                    dispatch = if dispatch < 17 then
                                        if EquippedItem.Id == "Knife" then 18 else 17
                                    else
                                        if EquippedItem.Id ~= "Zeus" then 126 else 18
                                end
                            elseif dispatch < 27 then
                                if dispatch < 22 then
                                    if dispatch < 20 then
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

                                    dispatch = if not ((EquippedItem.Ammo or 0) <= 0) then 31 else 30
                                end
                            elseif dispatch < 33 then
                                if not (dispatch < 32) then
                                    return
                                end

                                v1 = os.clock()
                                dispatch = if not (v1 < u1271) then 33 else 32
                            elseif dispatch < 34 then
                                dispatch = if not u3070.RapidFire then 35 else 34
                            elseif dispatch < 35 then
                                v24 = 0.04
                                dispatch = 38
                            else
                                dispatch = if not v2 then 37 else 36
                            end
                        elseif dispatch < 118 then
                            if dispatch < 45 then
                                if dispatch < 40 then
                                    if not (dispatch < 38) then
                                        if not (dispatch < 39) then
                                            return
                                        end

                                        dispatch = if not (v1 - u1430 < v24) then 40 else 39
                                    else
                                        v24 = if dispatch < 37 then 1 else 0.4
                                        dispatch = 38
                                    end
                                elseif dispatch < 42 then
                                    if dispatch < 41 then
                                        dispatch = if not v2 then 42 else 41
                                    else
                                        v24 = 13
                                        dispatch = 43
                                    end
                                elseif dispatch < 43 then
                                    v24 = 5.5
                                    dispatch = 43
                                elseif dispatch < 44 then
                                    dispatch = if not u1302 then 45 else 44
                                else
                                    v1 = u1287 + 3.3
                                    dispatch = if v1 then 46 else 45
                                end
                            elseif dispatch < 113 then
                                if not (dispatch < 111) then
                                    dispatch = if dispatch < 112 then
                              

===== BYTES 656466-672470 | MATCHES: SendWeaponAction@661466, WeaponAction@661470 =====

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

                                                    if u68 then
                                                        u68:StopLayer(4)
                                                    end

                                                    v2 = PlaySpatial
                                                    local v12 = u3134

                                                    if not v12 then
                                                        v12 = Vector3.new(u1286, u1287, u1288)
                                                    end

                                                    v2("scope", v12, 0.9)

                                                    if v5 then
                                                        if v5.Inaccuracy then
                                                            if not u1302 then
                                                                v2 = v5.Inaccuracy.Stand[2]
                                                            else
                                                                v2 = v5.Inaccuracy.Duck[2]

                                                                if not v2 then
                                                                    v2 = v5.Inaccuracy.Stand[2]
                                                                end
                                                            end

                                                            if v2 < u1428 then
                                                                u1428 = v2
                                                            end
                                                        end
                                                    end

                                                    u1934.SendWeaponAction(4, EquippedItem_4.Id, u1322, u1310, u1311, u1272)
                                                end
                                            end
                                        else
                                            u1273 = false
                                            u1274 = 0
                                        end
                                    end
                                end

                                if u17.AutoReload then
                                    if not u1267 then
                                        local EquippedItem_5 = u67:GetEquippedItem()

                                        if EquippedItem_5 then
                                            v5 = os.clock()

                                            if u1271 <= v5 then
                                                v5 = u1958.Weapons[EquippedItem_5.Id]

                                                if v5 then
                                                    if 0 < (v5.ClipSize or 0) then
                                                        if (EquippedItem_5.Ammo or 0) <= 0 then
                                                            if 0 < (EquippedItem_5.Reserve or 0) then
                                                                if u17.RequestReload then
                                                                    u17.RequestReload()
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end

                                if not u2058.State.IsFakeLagChoking then
                                    LaggedFeetYaw = u3165

                                    if not LaggedFeetYaw then
                                        LaggedFeetYaw = u2058.State.LaggedFeetYaw

                                        if not LaggedFeetYaw then
                                            LaggedFeetYaw = 0
                                        end
                                    end
                                else
                                    LaggedFeetYaw = u2058.State.LaggedFeetYaw

                                    if not LaggedFeetYaw then
                                        LaggedFeetYaw = u17.LaggedFeetYaw

                                        if not LaggedFeetYaw then
                                            LaggedFeetYaw = u3165

                                            if not LaggedFeetYaw then
                                                LaggedFeetYaw = 0
                                            end
                                        end
                                    end
                                end

                                if not u2058.State.IsFakeLagChoking then
                                    LaggedPitch = u2058.GetDisplayPitch(u1311)
                                else
                                    LaggedPitch = u2058.State.LaggedPitch

                                    if not LaggedPitch then
                                        LaggedPitch = u17.LaggedPitch

                                        if not LaggedPitch then
                                            LaggedPitch = 0
                                        end
                                    end
                                end

                                v6 = u2058.GetDisplayTargetYaw(u2058.GetTargetYaw(u1310))

                                if not u2058.IsBodyYawActive() then
                                    v2 = ((v6 - LaggedFeetYaw + 3.141592653589793) % 6.283185307179586
                                        + 6.283185307179586)
                                        % 6.283185307179586
                                        - 3.141592653589793
                                else
                                    v2 = u3171
                                end

                                if not u2058.State.IsFakeLagChoking then
                                    LaggedRealTwist = v2
                                else
                                    LaggedRealTwist = u2058.State.LaggedRealTwist

                                    if not LaggedRealTwist then
                                        LaggedRealTwist = u17.LaggedRealTwist

                                        if not LaggedRealTwist then
                                            LaggedRealTwist = 0
                                        end
                                    end
                                end

                                u1451.q(LaggedFeetYaw, LaggedPitch, LaggedRealTwist)
                            end
                        ) then
                            u11 = Jump
                            u1323 = false

                            if u743 then
                                u1451.n(u119)
                            end
                        end

                        return
                    end
                end

                u12 = true
                u1296 = 0
                u1297 = 0
                u1298 = 0
                u1323 = false
                u1273 = false
                u1272 = 0
                u1274 = 0
                u1267 = false

                if u17 and u17.ResetPeekAssist then
                    u17.ResetPeekAssist()
                end

                if u17 then
                    u17.DoubleTapChargedTicks = 0
                    u17.DoubleTapIsCharging = false
                    u17.DoubleTapRechargeCooldownTicks = 0
                end

                u1451.a = 0
                da.LocalVel = Vector3.new(0, 0, 0)
                da.LocalState = "Standing"
            end
        end)
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u17 (ref), u2058 (val), u1286 (ref), u1287 (ref), u1288 (ref), u1302 (ref), u1310 (ref)
        -- upvalues: u1311 (ref), u1305 (ref), u1451 (val), u2296 (val), u3171 (ref), u3174 (ref)
        function u1451.o(a1, a2, a3, a4)
            -- Line: 4
            -- upvalues: u17 (upval), u2058 (upval), u1286 (upval), u1287 (upval), u1288 (upval), u1302 (upval)
            -- upvalues: u1310 (upval), u1311 (upval), u1305 (upval), u1451 (upval), u2296 (upval), u3171 (upval)
            -- upvalues: u3174 (upval)
            local v1, v2
            local v3 = nil
            local v4 = nil
            local v5 = true

            if u17.BodyYawFreestanding ~= true then
                v5 = if u17.BodyYaw == true then
                    (u17.BodyYawFreestandingMode or "Off") ~= "Off"
                else
                    u2058.IsBodyYawActive() and (u17.BodyYawFreestandingMode or "Off") ~= "Off"
            end

            if v5 and u17.CalculateFreestanding then
                local err, success
                v1 = u1310
                success, err, v2 = pcall(u17.CalculateFreestanding, u1286, u1287, u1288, u1302, v1)

                if success then
                    v3 = err
                    v4 = v2
                end
            end

            u17.FreestandingInverter = v4
            u17.FreestandingYaw = v3
            u2058.State.FreestandingInverter = v4
            u2058.State.FreestandingYaw = v3
            v5 = u2058.EvaluateYaw(u1310, u1286, u1288, u17.GetAtTargetsYaw)
            u17.CurrentLocalAntiAimYaw = v5
            v4 = u2058.EvaluatePitch(u1311)
            u17.CurrentLocalAntiAimPitch = v4
            v3 = false
            local PendingShotYaw = u17.PendingShotYaw
            local PendingShotPitch = u17.PendingShotPitch

            if u17.PendingShot then
                v3 = true
                u17.PendingShot = false
                u17.PendingShotYaw = nil
                u17.PendingShotPitch = nil
            end

            local CurrentLocalAntiAimYaw = u2058
                and u2058.IsYawActive and u2058.IsYawActive() and u17.CurrentLocalAntiAimYaw
                or u1310
            local v6 = v4

            if v3 and PendingShotYaw and PendingShotPitch then
                CurrentLocalAntiAimYaw = PendingShotYaw
                v6 = PendingShotPitch
            end

            if u1305 then
                CurrentLocalAntiAimYaw = a1
                v6 = a2
            end

            local v7 = u2058.IsFakeLagActive() and not a4
            local v8 = if not a4 then u2058.GetFakeLagLimit() else 0
            local j = u1451.j
            local e = (math.floor(CurrentLocalAntiAimYaw % 6.283185307179586 * 0.15915494309189535 * 65535))
            local c = (math.clamp(math.round(v6 * 0.6366197723675814 * 127), -127, 127))
            local v9 = false
            v6 = true

            if u17.RagebotWantsAutoStop ~= true then
                v6 = a3
            end

            if not v3 and not j and v7 and v8 > 0 and not u1305 and not a4 and not v6 then
                if u1451.b <= 0 then
                    u1451.b = u1451.h()
                end

                v2 = u2296.ToEffectiveTicks(v8)
                u1451.b = math.min(u1451.b, (math.max(1, v2)))

                if u1451.a < u1451.b and 0 <= u1451.e then
                    v9 = true
                    e = u1451.e

                    if -127 <= u1451.c and u1451.c <= 127 then
                        c = u1451.c
                    end
                end
            end

            v6 = math.clamp(math.round(u3171 * 0.3183098861837907 * 127), -127, 127)
            local v10 = math.clamp(math.round(u3174 * 0.3183098861837907 * 127), -127, 127)
            local d = v6
            v6 = u2058.IsBodyYawActive()
            local f = if not v6 then nil else v10
            u1451.j = v3
            v10 = Vector3.new(u1286, u1287, u1288)

            if v3 or j then
                u1451.a = 0
                u1451.b = u1451.h()
                u2058.State.ChokedTicks = 0
                u1451.e = e
                u1451.c = c
                u1451.d = d
                u1451.f = f

                u1451.g(e * 9.587526218325454e-05, c * 0.012368475014133044, d * 0.024736950028266088, (f or d) * 0.024736950028266088, v10, false, true)
            elseif not v7 or not (v8 > 0) or u1305 or a4 then
                u1451.a = 0
                u2058.State.ChokedTicks = 0
                u1451.e = e
                u1451.c = c
                u1451.d = d
                u1451.f = f

                u1451.g(e * 9.587526218325454e-05, c * 0.012368475014133044, d * 0.024736950028266088, (f or d) * 0.024736950028266088, v10, false, false)
            elseif not v9 then
                u1451.a = 0
                u2058.State.ChokedTic

===== BYTES 866145-871616 | MATCHES: SendWeaponAction@871145, WeaponAction@871149, SendWeaponAction@871504, WeaponAction@871508 =====

ef), u17 (ref), u2414 (val), LocalPlayer (val), u64 (ref)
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
                    u17.ExecutePrimaryFire(a1, a2)
                end
            end,
            ToggleScope = function() -- Line: 4; upvalues: u17 (upval)
                if u17 and u17.ToggleScope then
                    u17.ToggleScope()
                end
            end,
            RequestReload = function() -- Line: 4; upvalues: u17 (upval)
                if u17 and u17.RequestReload then
                    u17.RequestReload()
                end
            end,
            TriggerInspect = function() -- Line: 4; upvalues: u2414 (upval)
                if u2414 and u2414.TriggerInspect then
                    u2414.TriggerInspect()
                end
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
            IsSpawned = function() -- Line: 4; upvalues: u63 (upval)
                return u63
            end,
            GetEquippedItem = function() -- Line: 4; upvalues: u67 (upval)
                if u67 then
                    return (u67:GetEquippedItem())
                end

                return nil
            end,
            GetScopeLevel = function() -- Line: 4; upvalues: u1272 (upval)
                return u1272
            end,
            SetScopeLevel = function(a1) -- Line: 4; upvalues: u1272 (upval), u1273 (upval), u1274 (upval), da (upval)
                u1272 = a1
                u1273 = false
                u1274 = 0
                da.LocalScopeLevel = a1
            end,
            GetThirdpersonDistance = function() -- Line: 4; upvalues: u2610 (upval)
                if u2610 then
                    return (u2610())
                end

                return 0
            end,
            GetBaseFOV = function() -- Line: 4; upvalues: u2658 (upval)
                if u2658 then
                    return (u2658())
                end

                return 90
            end,
            OnJump = function() -- Line: 4; upvalues: u1323 (upval)
                u1323 = true
            end,
            ToggleScoreboard = function() -- Line: 4; upvalues: da (upval)
                if ToggleScoreboard then
                    ToggleScoreboard()
                    return
                end

                if da.ToggleScoreboard then
                    da.ToggleScoreboard()
                end
            end,
            ToggleTeamSelect = function() -- Line: 4; upvalues: da (upval)
                if da.ToggleTeamSelect then
                    da.ToggleTeamSelect()
                end
            end,
            ToggleChat = function() -- Line: 4; upvalues: da (upval)
                if ToggleChat then
                    ToggleChat()
                    return
                end

                if da.OpenChat then
                    da.OpenChat("ALL")
                end
            end,
            ToggleBuymenu = function() -- Line: 4; upvalues: da (upval)
                if ToggleBuymenu then
                    ToggleBuymenu()
                    return
                end

                if da.ToggleBuymenu then
                    da.ToggleBuymenu()
                end
            end,
            OnDefuseStart = function()
                -- Line: 4
                -- upvalues: LocalPlayer (upval), u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval)
                if LocalPlayer:GetAttribute("CanDefuse") == true
                    and LocalPlayer:GetAttribute("IsDefusing") ~= true then
                    u1934.SendWeaponAction(8, "Defuse", u1322, u1310, u1311)
                end
            end,
            OnDefuseStop = function()
                -- Line: 4
                -- upvalues: LocalPlayer (upval), u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval)
                if LocalPlayer:GetAttribute("IsDefusing") == true then
                    u1934.SendWeaponAction(9, "Defuse", u1322, u1310, u1311)
                end
            end,
        })
    end)()
end
