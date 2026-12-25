AQUELIS REPLICATION PATH TRACE
PlaceId=122764594952227
Player=ink_lov2


SOURCE: Players.ink_lov2.PlayerScripts.cf | bytes=871616
MATCH: LocalVel
MATCH: LocalTick
MATCH: LocalPos
MATCH: u1451.g(
MATCH: FireServer
MATCH: u1451.o(
MATCH: RemotePrevPositions
MATCH: RemoteRenderTick

--- BYTES 60472-65280 ---
i6, i7 in eh.Weapons, v20, v21 do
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

    local function u1342() -- Line: 4; upvalues: LocalPlayer (val)
        local Attribute = LocalPlayer:GetAttribute("IsMainMenuOpen")

        if Attribute ~= nil then
            return Attribute == true
        end

        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

        if PlayerGui then
            local PenabloxMainMenu = PlayerGui:FindFirstChild("PenabloxMainMenu")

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
                    return true
                end
            end
        end

        return false
    end

    local function u1344() -- Line: 4; upvalues: LocalPlayer (val), u1342 (ref), bs (val), u1748 (val)
        local err, fn, p, success

        if LocalPlayer:GetAttribute("IsSynUIOpen") == true
            or LocalPlayer:GetAttribute("IsAdminPanelOpen") == true
            or LocalPlayer:GetAttribute("IsMatchEndOpen") == true
            or LocalPlayer:GetAttribute("IsRoundVoteOpen") == true
            or u1342() then
            return true
        end

        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

        if PlayerGui then
            local AdminPanelCore = PlayerGui:FindFirstChild("AdminPanelCore")
            local MainModal = AdminPanelCore and AdminPanelCore:FindFirstChild("MainModal")

            if MainModal and MainModal.Visible then
                return true
            end

            local SynUI_CursorUnlock = PlayerGui:FindFirstChild("SynUI_CursorUnlock")
            local v1 = SynUI_CursorUnlock and SynUI_CursorUnlock:FindFirstChild("CursorModal")

            if v1 and v1.Visible then
                return true
            end

            local KontraHUD = Player

--- BYTES 217489-222298 ---

                    if u3134.Parent then
                        u3205(u3134.Parent, true)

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
                    return
                end

                local u5, v2, v3, v4, v5, v6, v7 = ReadServerWeaponAction(a1)
                local v8 = EnumToId[v3] or ""
                local u16 = u3189[u5]
                local v9 = true

                if u16 ~= u3134 then
                    v9 = u5 == u3132
                end

                da.WeaponEnum[u5] = v3

                if not v9 then
                    da.ScopeLevel[u5] = v4
                end

                if v2 == 4 then
                    if not v9 then
                        if u16 and v4 > 0 then
                            PlaySpatial("scope", u16, 0.9)

                            v1 = u3179[u16]

                            if v1 then
                                v1:StopLayer(4)
                            end
                        end

                        return
                    end

                    if v4 == 0 and u1272 > 0 then
                        v3 = if not u67 then nil else u67:GetEquippedItem()

                        if not v3 or not u1645(v3.Id) then
                            u1272 = 0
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

        

--- BYTES 331266-336084 ---
= os.clock() + DeployTime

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
            -- upvalues: u1272 (upval), u1296 (upval), u1297 (upval), u1298 (u

--- BYTES 472443-477382 ---
 else 539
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

        u60.InputBegan:Connect(f

--- BYTES 497636-502445 ---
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


--- BYTES 603865-608672 ---
A
        u1451.r = hA

        function u17.ResetFakeLagQueue() -- Line: 4; upvalues: u1451 (upval), u2058 (upval), u17 (upval), da (upval)
            u1451.a = 0
            u2058.State.ChokedTicks = 0
            u2058.State.IsFakeLagChoking = false
            u17.FakeLagChoking = false

            if da then
                da.FakeLagChoking = false
            end
        end

        function u1451.h() -- Line: 4; upvalues: u2058 (upval), u2296 (upval)
            local v1 = if not u2058 then
                0
            else
                if not u2058.IsFakeLagActive() then 0 else u2058.GetFakeLagLimit()
            local v2 = u2296.ToEffectiveTicks(v1)

            if v2 <= 0 then
                u2058.State.ChokeTarget = 0
                return 0
            end

            v1 = if not u2058 then 0 else u2058.GetFakeLagVariability()
            local v3 = v2

            if v1 > 0 then
                local v4 = math.max(1, (math.floor(v2 * (1 - v1 * 0.01))))

                if v4 < v2 then
                    v3 = math.random(v4, v2)
                end
            end

            u2058.State.ChokeTarget = v3

            return v3
        end

        function u1451.g(a1, a2, a3, a4, a5, a6, a7)
            -- Line: 4
            -- upvalues: u3165 (upval), u17 (upval), u2058 (upval), da (upval)
            local v1 = ((a1 - a4 + 3.141592653589793) % 6.283185307179586 + 6.283185307179586)
                % 6.283185307179586
                - 3.141592653589793
            local v2 = if a3 == nil then
                u3165
            else
                ((a1 - a3 + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586
                    - 3.141592653589793
            u17.FakeLagChoking = a6
            u17.FakeLagUnchokeTriggered = a7
            u2058.State.IsFakeLagChoking = a6
            u2058.State.FakeLagUnchokeTriggered = a7

            if da then
                da.FakeLagChoking = a6
            end

            u17.LastSentPos = a5
            u17.LastSentYaw = a1
            u17.LastSentPitch = a2
            u17.LastSentFakeTwist = a4
            u17.LastSentFeetYaw = v2
            u17.LastSentFakeFeetYaw = v1
            u17.LaggedFeetYaw = v2
            u17.LaggedFakeFeetYaw = v1
            u17.LaggedFakeTwist = a4
            u17.LaggedPitch = a2
            u17.LaggedYaw = a1
            u2058.State.LaggedFeetYaw = v2
            u2058.State.LaggedFakeFeetYaw = v1
            u2058.State.LaggedFakeTwist = a4
            u2058.State.LaggedPitch = a2
            u2058.State.LaggedYaw = a1

            if a3 ~= nil then
                u17.LastSentTwist = a3
                u17.LaggedRealTwist = a3
                u2058.State.LaggedRealTwist = a3
            end
        end

        local function hs()
            -- Line: 4
            -- upvalues: u1451 (upval), u2058 (upval), u1286 (upval), u1287 (upval), u1288 (upval), u17 (upval)
            u1451.a = 0
            u2058.State.ChokedTicks = 0
            local v1 = (if not (0 <= u1451.e) then 0 else u1451.e) * 9.587526218325454e-05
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

        fun

--- BYTES 623131-627938 ---
(upval), u3171 (upval)
            if u63 and u2316.IsInitialized() then
                local Attribute = LocalPlayer:GetAttribute("Team")
                local v1 = true

                if LocalPlayer:GetAttribute("IsDead") ~= true then
                    v1 = (LocalPlayer:GetAttribute("Health") or 0) <= 0
                end

                if not u64 then
                    if u3132 and da.IsDead[u3132] == true then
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

                        return
                    end

                    if not v1 and Attribute ~= "Spectator" then
                        local v2, v3, v4, v5, v6, v7

                        if u12 then
                            u12 = false
                            u1451.r()

                            if u17 and u17.ResetPeekAssist then
                                u17.ResetPeekAssist()
                            end

                            if u17.SyncMoveConfig then
                                u17.SyncMoveConfig()
                            end
                        end

                        if u1675:GetFocusedTextBox() ~= nil then
                            u1323 = false
                        end

                        v1 = u1793
                        local v8 = false

                        if LocalPlayer ~= nil then
                            v8 = true

                            if LocalPlayer:GetAttribute("IsPlanting") ~= true then
                                v8 = LocalPlayer:GetAttribute("IsDefusing") == true
                            end
                        end

                        local v9 = v1 or v8 or LocalPlayer:GetAttribute("AdminFreeze") == true
                        local u89 = LocalPlayer:GetAttribute("AdminNoclip") == true
                        local Jump = u2958.IsActionDown("Jump")
                        local v10 = if u2980 then
                            Jump or u1323
                        else
                            if not u89 then Jump and not u11 or u1323 else Jump or u1323
                        local Crouch = u2958.IsActionDown("Crouch")
                        local u119 = false

                        if u17.FakeDuck == true then
                            u119 = false

                            if u17.FakeDuckActive == true then
                                u119 = u1301

                                if u119 then
                                    u119 = not u1305

                                    if u119 then
                                        u119 = not v10

                                        if u119 then
                                            u119 = not Jump
                                        end
                                    end
                                end
                            end
                        end

                        if not u119 then
                            u13 = 0
                        end

                        u1451.k = u13
                        local u133 = u119

                        if u133 then
                            u133 = false

                            if u13 >= 10 then
                                u133 = 12 <= u13 % 14
                            end
                        end

                        local v11 = u119 and not u133
                        u17.FakeDuckRollback = u133
                        u17.FakeDuckVisualCrouch = v11

                        if da then
                            da.FakeDuckRollback = u133
                        end

                        local u157 = u2958.IsActionDown("Walk")
                        local v12 = u2958.IsActionDown("MoveForward")
                        local MoveBackward = u2958.IsActionDown("MoveBackward")
                        local v13 = u2958.IsActionDown("MoveLeft")
                        local MoveRight = u2958.IsActionDown("MoveRight")
                        local v14 = math.floor(u1310 %

--- BYTES 640863-645670 ---
Y
                                u1288 = Z
                                local X_2 = a1.vel.X
                                local Y_2 = a1.vel.Y
                                local Z_2 = a1.vel.Z
                                u1296 = X_2
                                u1297 = Y_2
                                u1298 = Z_2
                                u1301 = a1.onGround
                                u1302 = a1.crouching
                                u1303 = a1.duckAmount
                                u1305 = a1.climbing
                                local X_3 = a1.ladderNormal.X
                                local Y_3 = a1.ladderNormal.Y
                                local Z_3 = a1.ladderNormal.Z
                                u1306 = X_3
                                u1307 = Y_3
                                u1308 = Z_3
                                u1309 = a1.animCode
                                u1322 = a1.tick

                                if u119 then
                                    u13 = u13 + 1
                                    u1451.k = u13
                                end

                                v1, v7, v8, v3, v4 = u1451.o(u237, u238, u470, u649)
                                a1.lookYawRad = v1
                                a1.lookPitchRad = v7
                                a1.twistRad = v8
                                a1.fakeTwistRad = v3
                                u696 = v4
                                u17.DoubleTapChargedTicks = a1.dtCharged
                                u17.DoubleTapIsCharging = a1.dtIsCharging
                                local v9 = u17.DoubleTapRechargeCooldownTicks or 0

                                if v9 > 0 then
                                    v9 = u17
                                    v9.DoubleTapRechargeCooldownTicks = v9.DoubleTapRechargeCooldownTicks - 1
                                end

                                if a1.didTeleport then
                                    u17.DoubleTapChargedTicks = 0
                                    u17.DoubleTapIsCharging = false
                                    u17.DoubleTapRechargeCooldownTicks = u2224.DT_COOLDOWN_TICKS
                                    u743 = true
                                end

                                if u119 then
                                    v4 = 0
                                elseif not u89 then
                                    if Crouch then
                                        v4 = 1
                                    elseif not u1302 then
                                        v4 = 0
                                    else
                                        v4 = 1
                                    end
                                else
                                    v4 = 0
                                end

                                if u1304 ~= v4 then
                                    u1304 = math.clamp(u1304 + (v4 - u1304) * (FIXED_DT * 14), 0, 1)
                                end

                                if a1.didJump then
                                    if not u2180 or not u2180.OnLocalPlayerJump then
                                        if da then
                                            if da.OnLocalJumped then
                                                pcall(da.OnLocalJumped, a1.pos)
                                            end
                                        end
                                    else
                                        pcall(u2180.OnLocalPlayerJump, a1.pos)
                                    end
                                end

                                if a1.didLand then
                                    if not a1.didJump or not u2180 or not u2180.JumpCirclesOnJump then
                                        if not u2180 or not u2180.OnLocalPlayerLand then
                                            if da then
                                                if da.OnLocalLanded then
                                                    pcall(da.OnLocalLanded, a1.pos)
                                                end
                                            end
                                        else
                                            pcall(u2180.OnLocalPlayerLand, a1.pos)
                                        end
                                    end
                                end

                                v4 = u1296 * u1296 + u1298 * u1298

                                if v4 > 1.44 then
                                    v3 = true
                                else
                                    v3 = false
                                

--- BYTES 650383-655734 ---
         if u1301 then
                                    if not u1302 then
                                        if v3 then
                                            if u157 then
                                                v1 = "Walk"
                                            elseif not (v4 < 200) then
                                                v1 = "Run"
                                            else
                                                v1 = "Walk"
                                            end
                                        else
                                            v1 = "Standing"
                                        end
                                    elseif not v3 then
                                        v1 = "Crouch"
                                    else
                                        v1 = "CrouchWalk"
                                    end
                                elseif not (u1297 > 2) then
                                    v1 = "Falling"
                                else
                                    v1 = "Jumping"
                                end

                                da.LocalPos = a1.pos
                                da.LocalVel = a1.vel
                                da.LocalYaw = u1310
                                da.LocalPitch = u1311
                                da.LocalRoll = 0
                                da.LocalOnGround = u1301
                                da.LocalCrouching = u1302
                                da.LocalDuckAmount = u1303
                                da.LocalAnimCode = u1309
                                da.LocalState = v1
                                da.LocalTick = a1.tick

                                if not u67 then
                                    EquippedItem = nil
                                else
                                    EquippedItem = u67:GetEquippedItem()
                                end

                                v9 = da

                                if not EquippedItem then
                                    Id = ""
                                else
                                    Id = EquippedItem.Id
                                end

                                v9.LocalWeaponId = Id
                                da.LocalWeaponEnum = EquippedItem
                                    and eh.GetEnumById(EquippedItem.Id)
                                    or 1
                                da.LocalScopeLevel = u1272
                                da.LocalFeetYaw = u3165

                                if LocalPlayer:GetAttribute("AdminMinify") == true then
                                    v4 = true
                                else
                                    v4 = false
                                end

                                if u1302 then
                                    v3 = DUCK_BOX

                                    if not v3 then
                                        v3 = STAND_BOX
                                    end
                                elseif not u119 or u133 then
                                    v3 = STAND_BOX
                                else
                                    v3 = DUCK_BOX

                                    if not v3 then
                                        v3 = STAND_BOX
                                    end
                                end

                                if not v4 then
                                    v1 = v3
                                else
                                    v1 = v3 * 0.5
                                end

                                if u3134 then
                                    u3134.Size = v1
                                    u3134.CFrame = (CFrame.new(u1286, u1287 + v1.Y * 0.5, u1288))
                                        * CFrame.Angles(0, u696, 0)
                                end

                                if u1267 then
                                    if not u1270 then
                                        v9 = os.clock()

                                        if u1269 <= v9 then
                                            u1270 = true
                                            local EquippedItem_2 = u67:GetEquippedItem()

                                            if EquippedItem_2 then
                                                v3 = u1958.Weapons[EquippedItem_2.Id]

                                                if v3 then
                                                    if 0 < v3.ClipSize then
                                                        v1 = math.min(v3.ClipSize - (EquippedItem_2.Ammo or 0), EquippedItem_2.Reserve or 0)
                                                        EquippedItem_2.Ammo = (EquippedItem_2.Ammo or 0) + v1
                                                        EquippedItem_2.Reserve = (EquippedItem_2.Reserve or 0)
                                                            - v1

                                                        u67:NotifySlotChanged(EquippedItem_2.Slot, EquippedItem_2)
                                                    end
                                                end
               

--- BYTES 666272-676740 ---
 = 0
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
                u2058.State.ChokedTicks = 0
                u1451.b = u1451.h()
                u1451.e = e
                u1451.c = c
                u1451.d = d
                u1451.f = f

                u1451.g(e * 9.587526218325454e-05, c * 0.012368475014133044, d * 0.024736950028266088, (f or d) * 0.024736950028266088, v10, false, true)
            else
                u1451.a = math.min(u1451.a + 1, u1451.b)
                u2058.State.ChokedTicks = u1451.a

                if -127 <= u1451.d and u1451.d <= 127 then
                    d = u1451.d
                end

                if v6 and u1451.f ~= nil then
                    f = u1451.f
                end

                u1451.g(e * 9.587526218325454e-05, c * 0.012368475014133044, d * 0.024736950028266088, (f or d) * 0.024736950028266088, v10, true, false)
            end

            v10 = e * 9.587526218325454e-05
            local v11 = c * 0.012368475014133044
            v1 = d * 0.024736950028266088

            return v10, v11, v1, if f == nil then nil else f * 0.024736950028266088, v5
        end
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), da (val), u1647 (val), u2056 (val), u1817 (ref), u2706 (ref), u1703 (val)
        -- upvalues: CurrentCamera (ref), u1345 (ref), LocalPlayer (val), u17 (ref), u1313 (ref), u1314 (ref)
        -- upvalues: u1315 (ref), u1316 (ref), u1317 (ref), u1318 (ref), u1319 (ref), u1320 (ref), u1321 (ref)
        -- upvalues: u2562 (ref), u2316 (val), u1286 (ref), u1287 (ref), u1288 (ref), u1301 (ref), u1305 (ref)
        -- upvalues: u2958 (val), u1304 (ref), u64 (ref), u1841 (ref), u1342 (ref), u63 (ref), u3132 (ref), u3189 (val)
        -- upvalues: u3176 (val), Characters (val), u2610 (ref), u2538 (ref), u1311 (ref), u1310 (ref), u2658 (ref)
        -- upvalues: u1272 (ref), u67 (ref), u1958 (val), u1273 (ref), u1274 (ref), u2682 (ref), u1296 (ref)
        -- upvalues: u1298 (ref), u2058 (val), u3165 (ref), u3171 (ref), u3174 (ref), u3138 (ref), u69 (ref)
        -- upvalues: u2414 (val), u68 (ref), u2634 (ref), u1397 (ref), u3142 (val), u3162 (ref), u3146 (ref)
        -- upvalues: u3154 (val), u1302 (ref), u1297 (ref), u2036 (val), u3134 (ref), u3179 (val), u1986 (val)
        -- upvalues: FIXED_DT (val), u3192 (val), u3205 (ref), u2204 (val), u1452 (val), dh (val), u2061 (val)
        -- upvalues: u3184 (val), u3195 (val), DUCK_BOX (val), STAND_BOX (val), u3187 (val), at (val), u3198 (val)
        -- upvalues: u3207 (ref), u3182 (val)
        local fs = require(u1748:WaitForChild("fs"))
        local u7 = 0
        local u8 = 0
        local u13 = CFrame.new(0, 0, 0)
        local u18 = CFrame.new(0, 0, 0)
        local u19 = nil
        local u20 = nil
        local u21 = false

        local function hz(a1, a2) -- Line: 4; upvalues: da (upval), u1647 (upval)
            if a1 and a1 > 0 then
                if da.IsDead and da.IsDead[a1] == true then
                    return true
                end

                if da.Health and da.Health[a1] ~= nil and da.Health[a1] <= 0 then
                    return true
                end
            end

            if a2 and a2 ~= "" then
                local v1 = u1647:FindFirstChild(a2)

                if v1 then
                    local v2 = true

                    if v1:GetAttribute("IsDead") ~= true then
                        v2 = (v1:GetAttribute("Health") or 0) <= 0
                    end

                    if v2 then
                        return true
                    end
                end
            end

            return false
        end

        local OnPlayerDied = da.OnPlayerDied

        function da.OnPlayerDied(a1)
            -- Line: 4
            -- upvalues: u2056 (upval), u1817 (upval), u21 (ref), da (upval), u19 (ref), OnPlayerDied (val)
            if u2056 and u2056.HideSlot then
                u2056.HideSlot(a1)
            end

            if u1817 and not u21 then
                local KillerSlotId = da.DeathStats.KillerSlotId

                if KillerSlotId and KillerSlotId == a1 then
                    u21 = true
                    u19 = nil
                end
            end

            if OnPlayerDied then
                OnPlayerDied(a1)
            end
        end

        local

--- BYTES 798080-802895 ---
                                      elseif dispatch8 < 477 then
                                                if dispatch8 < 473 then
                                                    if dispatch8 < 471 then
                                                        v18 = if dispatch8 < 470 then
                                                            da.FakeLag[v2]
                                                        else
                                                            0
                                                        dispatch8 = 471
                                                    elseif dispatch8 < 472 then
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
                                                    v39 = Z_4
                                                    dispatch8 = if not v2 then 478 else 477
                                                end
                                            elseif dispatch8 < 481 then
                                                if dispatch8 < 479 then
                                                    if dispatch8 < 478 then
                                                        v29 = da.AnimCode[v2]
                                                        dispatch8 = if v29 then 479 else 478
                                                    else
                                                        v29 = 0
                                                        dispatch8 = 479
                                                    end
                                                elseif dispatch8 < 480 then
                                                    dispatch8 = if not v2 then 481 else 480
                                                else
                                                    v28 = da.Pitch[v2]
                                                    dispatch8 = if v28 then 482 else 481
                                                end
                                            elseif dispatch8 < 483 then
                                                if dispatch8 < 482 then
                                                    v28 = 0
                                                    dispatch8 = 482
                                                else
                                                    dispatch8 = if not u2061 then 485 else 483
                                                end
                                            elseif dispatch8 < 484 then
                                                dispatch8 = if not u2061.GetResolvedEnemyPitch then
                                                    485
                                                else
                                                    484
                                            else
                                                v27 = u2061.GetResolvedEnemyPitch(v2, v28)
                                                dispatch8 = 486
                                            end
                                        elseif dispatch8 < 517 then
                       

SOURCE: ReplicatedStorage.SharedEngine.ep | bytes=5825
MATCH: EvaluateFakeLag

--- BYTES 1-4469 ---
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.ep
-- Decompile time: 1.03 ms

local u7 = require(script:WaitForChild("c"))
local v1 = require(script:WaitForChild("ek"))
local z = require(script:WaitForChild("z"))
local v2 = {
    Config = u7.Config,
    Overrides = u7.Overrides,
    State = u7.State,
    IsAntiAimActive = u7.IsAntiAimActive,
    IsYawActive = u7.IsYawActive,
    IsBodyYawActive = u7.IsBodyYawActive,
    IsPitchActive = u7.IsPitchActive,
    IsFakeLagActive = u7.IsFakeLagActive,
    GetFakeLagLimit = u7.GetFakeLagLimit,
    GetConfiguredFakeLagLimit = u7.GetConfiguredFakeLagLimit,
    GetFakeLagVariability = u7.GetFakeLagVariability,
    UnchokeFakeLag = v1.UnchokeFakeLag,
    EvaluatePitch = v1.EvaluatePitch,
    EvaluateYaw = v1.EvaluateYaw,
    EvaluateDesync = v1.EvaluateDesync,
    EvaluateFakeLag = v1.EvaluateFakeLag,
    GetDisplayPitch = v1.GetDisplayPitch,
    GetTargetYaw = v1.GetTargetYaw,
    GetDisplayTargetYaw = v1.GetDisplayTargetYaw,
    GetDisplayFeetYaw = v1.GetDisplayFeetYaw,
    GetDisplayTwist = v1.GetDisplayTwist,
    StepAnimationFreeze = v1.StepAnimationFreeze,
    SetPitch = u7.SetPitch,
    GetPitch = u7.GetPitch,
    SetYawEnabled = u7.SetYawEnabled,
    GetYawEnabled = u7.GetYawEnabled,
    SetYawOffset = u7.SetYawOffset,
    GetYawOffset = u7.GetYawOffset,
    SetAtTargets = u7.SetAtTargets,
    GetAtTargets = u7.GetAtTargets,
    SetYawModifier = u7.SetYawModifier,
    GetYawModifier = u7.GetYawModifier,
    SetYawModifierOffset = u7.SetYawModifierOffset,
    GetYawModifierOffset = u7.GetYawModifierOffset,
    SetBodyYawEnabled = u7.SetBodyYawEnabled,
    GetBodyYawEnabled = u7.GetBodyYawEnabled,
    SetBodyYawInverter = u7.SetBodyYawInverter,
    GetBodyYawInverter = u7.GetBodyYawInverter,
    SetBodyYawLimits = u7.SetBodyYawLimits,
    GetBodyYawLimits = u7.GetBodyYawLimits,
    SetBodyYawOptions = u7.SetBodyYawOptions,
    GetBodyYawOptions = u7.GetBodyYawOptions,
    SetFreestanding = u7.SetFreestanding,
    GetFreestanding = u7.GetFreestanding,
    SetFreestandingMode = u7.SetFreestandingMode,
    GetFreestandingMode = u7.GetFreestandingMode,
    SetFreestandingDisableModifiers = u7.SetFreestandingDisableModifiers,
    GetFreestandingDisableModifiers = u7.GetFreestandingDisableModifiers,
    SetManualsEnabled = u7.SetManualsEnabled,
    GetManualsEnabled = u7.GetManualsEnabled,
    SetActiveManual = u7.SetActiveManual,
    GetActiveManual = u7.GetActiveManual,
    IsManualActive = u7.IsManualActive,
    SetFakeLagEnabled = u7.SetFakeLagEnabled,
    GetFakeLagEnabled = u7.GetFakeLagEnabled,
    SetFakeLagLimit = u7.SetFakeLagLimit,
    SetFakeLagVariability = u7.SetFakeLagVariability,
    GetChokedTicks = u7.GetChokedTicks,
    IsFakeLagChoking = u7.IsFakeLagChoking,
    OverridePitch = u7.OverridePitch,
    OverrideFakePitch = u7.OverrideFakePitch,
    GetOverrideFakePitch = u7.GetOverrideFakePitch,
    IsFakePitchOverridden = u7.IsFakePitchOverridden,
    GetOverridePitch = u7.GetOverridePitch,
    IsPitchOverridden = u7.IsPitchOverridden,
    OverrideYaw = u7.OverrideYaw,
    SetYawBase = u7.SetYawBase,
    GetYawBase = u7.GetYawBase,
    GetOverrideYaw = u7.GetOverrideYaw,
    OverrideYawOffset = u7.OverrideYawOffset,
    GetOverrideYawOffset = u7.GetOverrideYawOffset,
    OverrideYawModifier = u7.OverrideYawModifier,
    IsYawOverridden = u7.IsYawOverridden,
    OverrideBodyYaw = u7.OverrideBodyYaw,
    OverrideInverter = u7.OverrideInverter,
    OverrideDesyncLimits = u7.OverrideDesyncLimits,
    OverrideDesync = u7.OverrideDesync,
    OverrideFakeLag = u7.OverrideFakeLag,
    OverrideFakeLagLimit = u7.OverrideFakeLagLimit,
    OverrideFakeLagVariability = u7.OverrideFakeLagVariability,
    OverrideShowFake = u7.OverrideShowFake,
    GetOverrideShowFake = u7.GetOverrideShowFake,
    GetRoll = u7.GetRoll,
    OverrideRoll = u7.OverrideRoll,
    ResetOverrides = u7.ResetOverrides,
    GetRealFeetYaw = u7.GetRealFeetYaw,
    GetLBY = u7.GetRealFeetYaw,
    GetFakeFeetYaw = u7.GetFakeFeetYaw,
    GetFakeLBY = u7.GetFakeFeetYaw,
    GetRealTwist = u7.GetRealTwist,
    GetTwist = u7.GetRealTwist,
    GetFakeTwist = u7.GetFakeTwist,
    GetTurnStepState = u7.GetTurnStepState,
    GetChokeTarget = u7.GetChokeTarget,
    SetFakePitchMode = u7.SetFakePitchMode,
    GetFakePitchMode = u7.GetFakePitchMode,
    SetRollAngle = u7.SetRollAngle,
    GetRollAngle = u7.GetRollAngle,
    SetFakePitchAngle = u7.SetFakePitchAngle,
  

SOURCE: ReplicatedStorage.SharedEngine.ep.ek | bytes=23238
MATCH: EvaluateFakeLag

--- BYTES 17755-22569 ---

            State.LastEvaluatedModRad or NormalizeAngle(a1 - v2)

        if not v9 then
            v5 = NormalizeAngle(LastPlantBaseYaw + LastEvaluatedModRad)
            v6 = v5
            v8 = (NormalizeAngle(a1 - v5))
        else
            v5 = NormalizeAngle(LastPlantBaseYaw + LastEvaluatedModRad - v10)
            v6 = NormalizeAngle(LastPlantBaseYaw + LastEvaluatedModRad - v11)
            v7 = v10
            v8 = v11
        end
    else
        State.LastMoveTime = v13
        State.NextLbyUpdateTime = v13 + 0.22
        State.IsStepping = false
        State.StepProgress = 0
        State.StepWeight = max(0, State.StepWeight - v1 * 10)
        State.LastPlantBaseYaw = nil

        if not v9 then
            v5 = NormalizeAngle(RealFeetYaw + (NormalizeAngle(a1 - RealFeetYaw)) * (clamp(v1 * 15, 0, 1)))
            v6 = v5
            v8 = (NormalizeAngle(a1 - v5))
        else
            v5 = NormalizeAngle(a1 - v10)
            v6 = NormalizeAngle(a1 - v11)
            v7 = v10
            v8 = v11
        end
    end

    State.RealFeetYaw = v5
    State.FakeFeetYaw = v6
    State.RealTwist = v7
    State.FakeTwist = v8

    return v5, v6, v7, v8
end

function v1.EvaluateFakeLag(a1, a2, a3) -- Line: 4; upvalues: u11 (val), State (val), q (val)
    local v1 = u11.IsDoubleTapBlockingFakeLag((u11.GetHvHCombat()))
    local v2 = u11.IsFakeLagActive() and not v1
    local v3 = if not v1 then u11.GetEffectiveFakeLagLimit() else 0

    if not a1 and not a2 and not a3 and v2 and not (v3 <= 0) and not v1 then
        if State.ChokedTicks < State.ChokeTarget then
            State.ChokedTicks = State.ChokedTicks + 1
            State.IsFakeLagChoking = true

            return true
        end

        State.ChokedTicks = 0
        State.ChokeTarget = q()
        State.IsFakeLagChoking = false
        State.FakeLagUnchokeTriggered = true

        return false
    end

    State.ChokedTicks = 0
    State.IsFakeLagChoking = false
    State.FakeLagUnchokeTriggered = true

    return false
end

function v1.GetDisplayPitch(a1)
    -- Line: 4
    -- upvalues: u11 (val), State (val), Overrides (val), PITCH_LIMIT (val), clamp (val), Config (val)
    if u11.IsFakeLagActive() and State.IsFakeLagChoking and State.LaggedPitch ~= nil then
        return State.LaggedPitch
    end

    if Overrides.Pitch ~= nil then
        return (clamp(Overrides.Pitch, -PITCH_LIMIT, PITCH_LIMIT))
    end

    local v1 = Config.Pitch or "Disabled"

    if v1 == "Up" then
        return PITCH_LIMIT
    end

    if v1 == "Down" then
        return -PITCH_LIMIT
    end

    if v1 == "Zero" then
        return 0
    end

    if u11.IsPitchActive() and State.CurrentPitch ~= nil then
        return State.CurrentPitch
    end

    return a1
end

function v1.GetTargetYaw(a1) -- Line: 4; upvalues: u11 (val), Overrides (val), State (val), NormalizeAngle (val)
    if not u11.IsYawActive() then
        return a1
    end

    if Overrides.YawBase == "world" then
        return State.CurrentYaw
    end

    return NormalizeAngle(a1 + State.LastEvaluatedYawOffset)
end

function v1.GetDisplayTargetYaw(a1) -- Line: 4; upvalues: u11 (val), State (val)
    if u11.IsFakeLagActive() and State.IsFakeLagChoking and State.LaggedYaw ~= nil then
        return State.LaggedYaw
    end

    return a1
end

function v1.GetDisplayFeetYaw(a1) -- Line: 4; upvalues: u11 (val), State (val)
    if u11.IsFakeLagActive() and State.IsFakeLagChoking then
        return State.LaggedFeetYaw
    end

    return a1
end

function v1.GetDisplayTwist(a1) -- Line: 4; upvalues: u11 (val), State (val)
    if u11.IsFakeLagActive() and State.IsFakeLagChoking and State.LaggedRealTwist ~= nil then
        return State.LaggedRealTwist
    end

    return a1
end

function v1.StepAnimationFreeze(a1, a2, a3)
    -- Line: 4
    -- upvalues: u11 (val), State (val), FIXED_DELTA (val), clamp (val)
    if not a1 then
        return
    end

    local v1 = u11.GetHvHCombat()
    local v2 = u11.IsDoubleTapBlockingFakeLag(v1)
    local v3 = u11.IsFakeLagActive() and not v2

    if v3 and a3 then
        local v4 = State.ChokedDuration + a2
        local v5 = true

        if State.FakeLagUnchokeTriggered ~= true then
            v5 = v1 and v1.FakeLagUnchokeTriggered == true
        end

        if not v5 then
            State.ChokedDuration = clamp(v4, 0, 0.35)
            a1.Frozen = true

            if a1.SetFrozen then
                a1:SetFrozen(true)
            end

            if a1.Update then
                a1:Update(0)
                return
            end

            return
        end

        State.FakeLagUnchokeTriggered = false

        if v1 then
            v1.FakeLagUnchokeTriggered = false
        end

        State.ChokedDuration = 0
        a1.Frozen = false

        if a1.SetFrozen th

SOURCE: ReplicatedStorage.SharedEngine.da | bytes=7834
MATCH: LocalVel
MATCH: LocalTick
MATCH: LocalPos
MATCH: RemoteRenderTick

--- BYTES 711-7834 ---
u75 = create(257, 0)
local v2 = create(257, 0)
local v3 = create(257, 0)
local v4 = create(257, 0)
local v5 = create(257, 0)
local v6 = create(257, false)
local v7 = create(257, 0)
local v8 = create(257, "CT")
local v9 = create(257, false)
local v10 = create(257, false)
local v11 = create(257, 0)
local v12 = create(257, 0)
local v13 = create(257, (Vector3.new(0, 0, 0)))
u45[0] = 100
u50[0] = 0
u55[0] = false
u60[0] = false
u65[0] = false
u70[0] = 1
u75[0] = 0
v2[0] = 0
v3[0] = 0
v4[0] = 0
v5[0] = 0
v6[0] = false
v7[0] = 0
v8[0] = "CT"
v9[0] = false
v10[0] = false
local u166 = {
    killerSlotId = 0,
    killerUserId = 0,
    killerName = "",
    damageTaken = 0,
    hitsTaken = 0,
    damageGiven = 0,
    hitsGiven = 0,
    KillerSlotId = 0,
    KillerUserId = 0,
    KillerName = "",
    DamageTaken = 0,
    HitsTaken = 0,
    DamageGiven = 0,
    HitsGiven = 0,
}
local u167 = {
    Health = u45,
    Armor = u50,
    HasHelmet = u55,
    HasKevlar = u60,
    IsDead = u65,
    WeaponEnum = u70,
    ScopeLevel = u75,
    FakeLag = v2,
    Yaw = v3,
    Pitch = v4,
    Twist = v5,
    Crouching = v6,
    AnimCode = v7,
    Team = v8,
    Defensive = v9,
    DTTeleported = v10,
}
u167.LocalPos = Vector3.new(0, 10, 0)
u167.LocalVel = Vector3.new(0, 0, 0)
u167.LocalYaw = 0
u167.LocalPitch = 0
u167.LocalRoll = 0
u167.LocalOnGround = false
u167.LocalCrouching = false
u167.LocalDuckAmount = 0
u167.LocalAnimCode = 0
u167.LocalState = "Standing"
u167.LocalTick = 0
u167.LocalWeaponId = ""
u167.LocalWeaponEnum = 1
u167.LocalScopeLevel = 0
u167.LocalFeetYaw = 0
u167.MySlotId = 0
u167.SetMySlotId = nil
u167.LocalInventory = u31
u167.OnLocalInventorySynced = nil

function u167.GetEquippedItem() -- Line: 4; upvalues: u31 (val)
    return u31:GetEquippedItem()
end

u167.GetScopeLevel = nil
u167.GetLocalFeetYaw = nil
u167.GetIsReloading = nil
u167.GetSpreadSalt = nil
u167.GetLocalTick = nil
u167.AntiAimEngine = u11
u167.AntiAimOverrides = u11.Overrides
u167.ResetAntiAimOverrides = nil
u167.FakeLagChoking = false
u167.FakeDuckRollback = false
u167.UnchokeFakeLag = u11.UnchokeFakeLag
u167.RageEngine = v1
u167.Cash = 16000
u167.InBuyZone = false
u167.PreserveKillfeed = false
u167.SetPreserveKillfeed = nil
u167.HitlogsEnabled = true
u167.SetHitlogsEnabled = nil
u167.GlowEnabled = true
u167.SetGlowEnabled = nil
u167.OnHitlog = nil
u167.OnMisslog = nil
u167.PredictHitlog = nil
u167.ResolveHitlog = nil
u167.RecentShots = {}
u167.RoundPurchasedItems = {}
u167.DeathStats = u166
u167.IsDeathCamActive = false
u167.OnDeathCamEnded = nil
u167.TriggerInspect = nil
u167.EquipSlot = nil
u167.ResetScope = nil
u167.OnLocalVitalsChanged = nil
u167.OnLocalDeath = nil
u167.OnLocalRespawn = nil
u167.OnLocalJumped = nil
u167.OnLocalLanded = nil
u167.OnPlayerDied = nil
u167.OnPlayerPredictedDied = nil
u167.OnPlayerPredictedRevived = nil
u167.OnPlayerRespawned = nil
u167.OnPlayerWeaponChanged = nil
u167.OnMoneyChanged = nil
u167.OnBuyZoneChanged = nil
u167.OnKillfeed = nil
u167.PredictKillfeed = nil
u167.ConfirmKillfeed = nil
u167.RollbackKillfeed = nil
u167.SetPlayerVitals = nil
u167.SetPlayerRespawned = nil
u167.SetLocalDeath = nil
u167.ResetLocalState = nil
u167.HookLocalRespawn = nil
local u238 = {}

local function D(a1)
    -- Line: 4
    -- upvalues: floor (val), clamp (val), u45 (val), u65 (val), u166 (val), u167 (val), u31 (val), u238 (val)
    local v1 = if not a1 then nil else clamp(floor(a1), 0, 255)

    if v1 then
        u45[v1] = 100
        u65[v1] = false
    end

    u166.killerSlotId = 0
    u166.killerUserId = 0
    u166.killerName = ""
    u166.damageTaken = 0
    u166.hitsTaken = 0
    u166.damageGiven = 0
    u166.hitsGiven = 0
    u166.KillerSlotId = 0
    u166.KillerUserId = 0
    u166.KillerName = ""
    u166.DamageTaken = 0
    u166.HitsTaken = 0
    u166.DamageGiven = 0
    u166.HitsGiven = 0

    if u167.RoundPurchasedItems then
        table.clear(u167.RoundPurchasedItems)
    end

    if u31 then
        u31.PredictedEquippedSlot = 0
        u31.PredictedEquipTime = 0
    end

    u167.IsDeathCamActive = false

    if u167.OnLocalRespawn then
        pcall(u167.OnLocalRespawn)
    end

    local v2 = #u238

    for i = 1, v2 do
        pcall(u238[i])
    end
end

function u167.SetMySlotId(a1) -- Line: 4; upvalues: u167 (val)
    u167.MySlotId = a1
end

u167.RemoteRenderTick = v11
u167.RemoteRenderAlpha = v12
u167.RemoteVel = v13

function u167.SetPlayerVitals(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 4
    -- upvalues: floor (val), clamp (val), u45 (val), u50 (val), u65 (val), u55 (val), u60 (val), u167 (val)
    local v1 = clamp(floor(a1 or 0), 0, 255)
    local v2 = clamp(floor(a2 or 0), 0, 500)
    local v3 = clamp(floor(a3 or 0), 0, 100)
    local v4 = a4 == true
    local v5 = a5 == true
    local v6 = a6 == true
    u45[v1] = v2
    u50[v1] = v3
    u65[v1] = v4
    u55[v1] = v5
    u60[v1] = v6

    if a7 and u167.OnLocalVitalsChanged then
        u167.OnLocalVitalsChanged(v2, v3, v5, v6)
    end

    if v4 and u167.OnPlayerDied then
        u167.OnPlayerDied(v1)
    end
end

function u167.SetPlayerRespawned(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 4
    -- upvalues: floor (val), clamp (val), u45 (val), u50 (val), u55 (val), u60 (val), u65 (val), u70 (val), u75 (val)
    -- upvalues: D (val), u167 (val)
    local v1 = clamp(floor(a1 or 0), 0, 255)
    local v2 = clamp(floor(a2 or 1), 0, 20)
    u45[v1] = 100
    local v3 = u50[v1] or 0
    local v4 = u55[v1] or false
    local v5 = u60[v1] or false
    u65[v1] = false
    u70[v1] = v2
    u75[v1] = 0

    if a3 then
        D()

        if u167.OnLocalVitalsChanged then
            u167.OnLocalVitalsChanged(100, v3, v4, v5)
        end
    end

    if u167.OnPlayerRespawned then
        u167.OnPlayerRespawned(v1, v2, a4, a5, a6, a7)
    end
end

function u167.SetLocalDeath(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 4
    -- upvalues: u166 (val), floor (val), clamp (val), u167 (val)
    u166.killerSlotId = clamp(floor(a1 or 0), 0, 255)
    u166.killerUserId = a2 or 0
    u166.killerName = a3 or ""
    u166.damageTaken = clamp(floor(a4 or 0), 0, 5000)
    u166.hitsTaken = clamp(floor(a5 or 0), 0, 255)
    u166.damageGiven = clamp(floor(a6 or 0), 0, 5000)
    u166.hitsGiven = clamp(floor(a7 or 0), 0, 255)
    u166.KillerSlotId = u166.killerSlotId
    u166.KillerUserId = u166.killerUserId
    u166.KillerName = u166.killerName
    u166.DamageTaken = u166.damageTaken
    u166.HitsTaken = u166.hitsTaken
    u166.DamageGiven = u166.damageGiven
    u166.HitsGiven = u166.hitsGiven

    if u167.OnLocalDeath then
        u167.OnLocalDeath(u166.killerSlotId, u166.killerUserId, u166.killerName, u166.damageTaken, u166.hitsTaken, u166.damageGiven, u166.hitsGiven)
    end
end

u167.ResetLocalState = D

function u167.ResetAntiAimOverrides() -- Line: 4; upvalues: u11 (val)
    u11.ResetOverrides()
end

function u167.HookLocalRespawn(a1) -- Line: 4; upvalues: u238 (val)
    table.insert(u238, a1)
end

v13 = {
    __metatable = "The metatable is locked",
    __tostring = function() -- Line: 4
        return "ClientState"
    end,
}

setmetatable(u167, v13)

return u167

SOURCE: ReplicatedStorage.SharedEngine.p.ce.w | bytes=132091
MATCH: LocalVel
MATCH: LocalTick
MATCH: LocalPos

--- BYTES 279-7119 ---
cal v2 = ga[20]
local u24 = game:GetService("ReplicatedStorage")
local v3 = ga[6]
local Parent = script.Parent.Parent
local u35 = require(Parent:WaitForChild("fn"))
local u42 = require(Parent:WaitForChild("bi"))
local v4 = require(Parent:WaitForChild("ae"))
local de = require(Parent:WaitForChild("de"))
local BLOCKED_METHODS = v4.BLOCKED_METHODS
local BLOCKED_CLASSES = v4.BLOCKED_CLASSES
local BLOCKED_SERVICES = v4.BLOCKED_SERVICES
local u67 = require(script.Parent:WaitForChild("fw"))
local STATIC_ENTITY_API = require(script.Parent:WaitForChild("bt")).STATIC_ENTITY_API
local sharedEngine = u67.sharedEngine
local ClientState = u67.ClientState
local AntiAimEngine = u67.AntiAimEngine
local RageEngine = u67.RageEngine
local WeaponRegistry = u67.WeaponRegistry
local SoundEngine = u67.SoundEngine
local WeaponMath = u67.WeaponMath
local ChamsEngine = u67.ChamsEngine
local ChamsMaterials = u67.ChamsMaterials
local ClantagEngine = u67.ClantagEngine
local getEngineDelta = u67.getEngineDelta
local RAD_TO_DEG = u67.RAD_TO_DEG
local DEG_TO_RAD = u67.DEG_TO_RAD
local STATIC_DRAWING_FONTS = u67.STATIC_DRAWING_FONTS
local NormalizeAngle = u67.NormalizeAngle
local toVector2 = u67.toVector2
local getLocalTick = u67.getLocalTick
local getLocalPos = u67.getLocalPos
local getLocalVel = u67.getLocalVel
local getLocalAngles = u67.getLocalAngles
local getLocalSlotId = u67.getLocalSlotId
local getLocalScopeLevel = u67.getLocalScopeLevel
local getLocalWeapon = u67.getLocalWeapon
local getLocalState = u67.getLocalState
local getLocalLBY = u67.getLocalLBY
local getLocalFakeLBY = u67.getLocalFakeLBY
local getLocalTwist = u67.getLocalTwist
local resolvePlayer = u67.resolvePlayer
local resolveSlot = u67.resolveSlot
local isLocalTarget = u67.isLocalTarget
local getPlayerCharacter = u67.getPlayerCharacter
local getCharacterHead = u67.getCharacterHead
local getCharacterRoot = u67.getCharacterRoot
local getCharacterTorso = u67.getCharacterTorso
local getPlayerParts = u67.getPlayerParts
local getPlayerTeam = u67.getPlayerTeam
local isPlayerEnemy = u67.isPlayerEnemy
local getPlayerScopeLevel = u67.getPlayerScopeLevel
local getPlayerWeapon = u67.getPlayerWeapon
local computePlayerState = u67.computePlayerState
local getPlayerLBY = u67.getPlayerLBY
local getPlayerTwist = u67.getPlayerTwist
local resolveInputTarget = u67.resolveInputTarget
local PERSISTENT_SCRIPT_DATABASES = u67.PERSISTENT_SCRIPT_DATABASES
local v5 = {}
local u122 = {}

function u122.screen_size() -- Line: 4; upvalues: u15 (val)
    local CurrentCamera = u15.CurrentCamera

    if CurrentCamera then
        return CurrentCamera.ViewportSize.X, CurrentCamera.ViewportSize.Y
    end

    return 1920, 1080
end

function u122.system_time() -- Line: 4
    return os.time()
end

function u122.get_tick() -- Line: 4; upvalues: getLocalTick (val)
    return getLocalTick()
end

function u122.get_local_position() -- Line: 4; upvalues: getLocalPos (val)
    return getLocalPos()
end

u122.get_position = u122.get_local_position

function u122.get_local_velocity() -- Line: 4; upvalues: getLocalVel (val)
    return getLocalVel()
end

u122.get_velocity = u122.get_local_velocity

function u122.get_local_speed() -- Line: 4; upvalues: getLocalVel (val)
    local v1 = getLocalVel()
    return (math.sqrt(v1.X * v1.X + v1.Z * v1.Z))
end

u122.get_speed = u122.get_local_speed

function u122.get_local_state() -- Line: 4; upvalues: computePlayerState (val)
    return computePlayerState(nil)
end

u122.get_state = u122.get_local_state

function u122.get_camera_angles() -- Line: 4; upvalues: getLocalAngles (val)
    return getLocalAngles()
end

function u122.get_camera_angles_deg() -- Line: 4; upvalues: getLocalAngles (val), RAD_TO_DEG (val)
    local v1, v2, v3 = getLocalAngles()
    return v1 * RAD_TO_DEG, v2 * RAD_TO_DEG, v3 * RAD_TO_DEG
end

function u122.get_pitch_yaw() -- Line: 4; upvalues: getLocalAngles (val)
    local v1, v2 = getLocalAngles()
    return v1, v2
end

u122.get_angles = u122.get_camera_angles

function u122.get_weapon() -- Line: 4; upvalues: getLocalWeapon (val)
    return getLocalWeapon()
end

function u122.get_weapon_name() -- Line: 4; upvalues: getLocalWeapon (val)
    return getLocalWeapon().id or ""
end

function u122.get_scope_level() -- Line: 4; upvalues: getLocalScopeLevel (val)
    return getLocalScopeLevel()
end

u122.get_scope_state = u122.get_scope_level

function u122.is_scoped() -- Line: 4; upvalues: getLocalScopeLevel (val)
    return 0 < getLocalScopeLevel()
end

function u122.is_sniper() -- Line: 4; upvalues: getLocalWeapon (val)
    return getLocalWeapon().is_sniper == true
end

function u122.get_lby() -- Line: 4; upvalues: getLocalLBY (val)
    return getLocalLBY()
end

u122.get_lower_body_yaw = u122.get_lby
u122.get_feet_yaw = u122.get_lby

function u122.get_lby_deg() -- Line: 4; upvalues: getLocalLBY (val), RAD_TO_DEG (val)
    return getLocalLBY() * RAD_TO_DEG
end

u122.get_lower_body_yaw_deg = u122.get_lby_deg
u122.get_feet_yaw_deg = u122.get_lby_deg

function u122.get_fake_lby() -- Line: 4; upvalues: getLocalFakeLBY (val)
    return getLocalFakeLBY()
end

u122.get_fake_lower_body_yaw = u122.get_fake_lby
u122.get_fake_feet_yaw = u122.get_fake_lby

function u122.get_fake_lby_deg() -- Line: 4; upvalues: getLocalFakeLBY (val), RAD_TO_DEG (val)
    return getLocalFakeLBY() * RAD_TO_DEG
end

u122.get_fake_lower_body_yaw_deg = u122.get_fake_lby_deg
u122.get_fake_feet_yaw_deg = u122.get_fake_lby_deg

function u122.get_twist() -- Line: 4; upvalues: getLocalTwist (val)
    return getLocalTwist()
end

function u122.get_twist_deg() -- Line: 4; upvalues: getLocalTwist (val), RAD_TO_DEG (val)
    return getLocalTwist() * RAD_TO_DEG
end

function u122.is_key_down(a1) -- Line: 4; upvalues: resolveInputTarget (val), u17 (val)
    local u3 = resolveInputTarget(a1)

    if not u3 then
        return false
    end

    local success, err = pcall(function() -- Line: 4; upvalues: u3 (val), u17 (upval)
        if u3.EnumType == Enum.KeyCode then
            return u17:IsKeyDown(u3)
        end

        if u3.EnumType == Enum.UserInputType then
            return u17:IsMouseButtonPressed(u3)
        end

        return false
    end)

    return success and err == true
end

u122.key_state = u122.is_key_down
u122.is_key_pressed = u122.is_key_down

function u122.is_mouse_down(a1) -- Line: 4; upvalues: resolveInputTarget (val), u35 (val), u17 (val)
    local err, success
    local MouseButton3 = resolveInputTarget(a1)

    if not MouseButton3 then
        if a1 == 1 or a1 == "1" or a1 == "left" or a1 == "Left" then
            MouseButton3 = Enum.UserInputType.MouseButton1
        elseif a1 == 2 or a1 == "2" or a1 == "right" or a1 == "Right" then
            MouseButton3 = Enum.UserInputType.MouseButton2
        elseif a1 == 3 or a1 == "3" or a1 == "middle" or a1 == "Middle" then
            Mouse

--- BYTES 7974-12999 ---
utton3 (ref)
            return u17:IsMouseButtonPressed(MouseButton3)
        end)
        return success and err == true
    end

    return false
end

function u122.get_mouse_position() -- Line: 4; upvalues: u17 (val)
    local MouseLocation = u17:GetMouseLocation()
    return MouseLocation.X, MouseLocation.Y
end

u122.get_mouse_pos = u122.get_mouse_position
u122.mouse_position = u122.get_mouse_position

function u122.mouse_pos() -- Line: 4; upvalues: u17 (val)
    local MouseLocation = u17:GetMouseLocation()
    return Vector2.new(MouseLocation.X, MouseLocation.Y)
end

function u122.latency() -- Line: 4; upvalues: u16 (val)
    local LocalPlayer = u16.LocalPlayer

    if LocalPlayer then
        local success, err = pcall(LocalPlayer.GetNetworkPing, LocalPlayer)

        if success and type(err) == "number" and err >= 0 then
            return err
        end
    end

    return 0.025
end

u122.real_latency = u122.latency

function u122.timestamp() -- Line: 4
    return (math.floor((os.time()) * 1000))
end

function u122.camera_angles() -- Line: 4; upvalues: u122 (val)
    return u122.get_camera_angles_deg()
end

function u122.eye_position() -- Line: 4; upvalues: u15 (val), getLocalPos (val)
    local CurrentCamera = u15.CurrentCamera

    if CurrentCamera then
        local Position = CurrentCamera.CFrame.Position
        return Position.X, Position.Y, Position.Z
    end

    local v1 = getLocalPos()

    return v1.X, v1.Y + 1.5, v1.Z
end

function u122.userid_to_entindex(a1) -- Line: 4; upvalues: u16 (val)
    local v1
    local v2 = tonumber(a1)

    if not v2 then
        return a1
    end

    local Players = u16:GetPlayers()
    local v3 = #Players

    for i = 1, v3 do
        v1 = Players[i]

        if v1.UserId == v2 then
            return v1
        end
    end

    return a1
end

function u122.exec(a1) -- Line: 4
end

function u122.error_log(...) -- Line: 4
    warn(string.format("[%s]", "Lua Error"), ...)
end

function u122.is_crouching() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.is_crouching(nil)
end

u122.is_ducking = u122.is_crouching

function u122.is_in_air() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.is_in_air(nil)
end

function u122.is_moving() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.is_moving(nil)
end

function u122.get_desync_delta() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.get_desync_delta(nil)
end

function u122.get_info() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.get_info(nil)
end

function u122.get_local_player_name() -- Line: 4; upvalues: u16 (val)
    local LocalPlayer = u16.LocalPlayer

    if LocalPlayer then
        return LocalPlayer.Name
    end

    return ""
end

local u181 = nil

local function KT() -- Line: 4; upvalues: u181 (ref), sharedEngine (val), u24 (val)
    if u181 == nil then
        local SharedEngine = sharedEngine or u24:FindFirstChild("SharedEngine")
        local be = SharedEngine and SharedEngine:FindFirstChild("be")

        if be and be:IsA("ModuleScript") then
            local success, err = pcall(require, be)

            if success then
                u181 = err
            end
        end
    end

    return u181
end

local u185 = RaycastParams.new()
u185.FilterType = Enum.RaycastFilterType.Exclude

function u122.raycast(a1, a2) -- Line: 4; upvalues: KT (val), u185 (val)
    local v1 = KT()

    if v1 and v1.BulletRaycast then
        return v1.BulletRaycast(a1, a2)
    end

    return workspace.Raycast(workspace, a1, a2, u185)
end

local u188 = {}

function u188.line(a1, a2)
    -- Line: 4
    -- upvalues: u16 (val), getPlayerCharacter (val), resolvePlayer (val), resolveSlot (val)
    local v1 = a2 - a1
    local Magnitude = v1.Magnitude

    if Magnitude < 0.0001 then
        return 1, nil, a2, (Vector3.new(0, 1, 0))
    end

    local v2 = RaycastParams.new()
    local v3 = {}
    local LocalPlayer = u16.LocalPlayer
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
    local v3 

--- BYTES 32271-42891 ---
PlayerScopeLevel (val)
    local v1 = if a1 == nil then
        getLocalScopeLevel()
    else
        if not isLocalTarget(a1, resolvePlayer(a1)) then
            getPlayerScopeLevel(a1)
        else
            getLocalScopeLevel()
    return v1 > 0
end

function u316.get_scope_level(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), getLocalScopeLevel (val), getPlayerScopeLevel (val)
    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        return (getPlayerScopeLevel(a1))
    end

    return (getLocalScopeLevel())
end

function u316.get_spread(a1) -- Line: 4; upvalues: u316 (val), WeaponRegistry (val)
    local v1 = u316.get_active(a1)
    local id = if not v1 then "" else v1.id
    v1 = if not WeaponRegistry then nil else if id == "" then nil else WeaponRegistry.Get(id)

    if v1 and v1.Spread then
        return v1.Spread[if not (0 < u316.get_scope_level(a1)) then 1 else 2]
            or v1.Spread[1] or 0
    end

    return 0
end

function u316.get_inaccuracy(a1)
    -- Line: 4
    -- upvalues: u316 (val), WeaponRegistry (val), isLocalTarget (val), resolvePlayer (val), STATIC_ENTITY_API (val)
    -- upvalues: WeaponMath (val), getLocalVel (val), ClientState (val)
    local v1 = u316.get_active(a1)
    local id = if not v1 then "" else v1.id
    v1 = if not WeaponRegistry then nil else if id == "" then nil else WeaponRegistry.Get(id)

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
            return false
        end

        local v1 = STATIC_ENTITY_API.get_player_position(a1)

        if v1 then
            return u122.raycast(v1, (Vector3.new(0, -3.200000047683716, 0))) ~= nil
        end

        return true
    end

    if ClientState and ClientState.LocalOnGround ~= nil then
        return ClientState.LocalOnGround == true
    end

    return (math.abs((getLocalVel()).Y)) < 1
end

function u370.is_ducking(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), ClientState (val), STATIC_ENTITY_API (val)
    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        return STATIC_ENTITY_API.is_crouching(a1)
    end

    if ClientState and ClientState.LocalCrouching ~= nil then
        return ClientState.LocalCrouching == true
    end

    return STATIC_ENTITY_API.is_crouching(nil)
end

u370.is_crouching = u370.is_ducking

function u370.get_duck_amount(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), ClientState (val), u370 (val)
    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        if u370.is_ducking(a1) then
            return 1
        end

        return 0
    end

    if ClientState and ClientState.LocalDuckAmount ~= nil then
        return ClientState.LocalDuckAmount
    end

    if u370.is_ducking(nil) then
        return 1
    end

    return 0
end

function u370.get_state(a1)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), getLocalState (val), STATIC_ENTITY_API (val)
    if a1 ~= nil and not isLocalTarget(a1, resolvePlayer(a1)) then
        return STATIC_ENTITY_API.get_player_state(a1)
    end

    return getLocalState()
end

function u370.predict_position(a1, a2)
    -- Line: 4
    -- upvalues: isLocalTarget (val), resolvePlayer (val), getLocalPos (val), getLocalVel (val), u370 (val)
    -- upvalues: STATIC_ENTITY_API (val), u16 (val), getPlayerCharacter (val), u15 (val)
    local v1, v2, v3
    local v4 = math.clamp(math.floor(a2 or 1), 1, 128)

    if a1 == nil then
        v1 = getLocalPos()
        v2 = getLocalVel()
        v3 = u370.is_grounded(nil)
    elseif not isLocalTarget(a1, resolvePlayer(a1)) then
        v1 = STATIC_ENTITY_API.get_player_position(a1) or Vector3.new(0, 0, 0)
        v2 = STATIC_ENTITY_API.get_player_velocity(a1) or Vector3.new(0, 0, 0)
        v3 = u370.is_grounded(a1)
    else
        v1 = getLocalPos()
        v2 = getLocalVel()
        v3 = u370.is_grounded(nil)
    end

    if v1 == Vector3.new(0, 0, 0) then
        return v1
    end

    local Position = v1
    local v5 = v2
    local v6 = RaycastParams.new()
    v6.FilterType = Enum.RaycastFilterType.Exclude
    local v7 = {}
    local LocalPlayer = u16.LocalPlayer

    if LocalPlayer and LocalPlayer.Character then
        table.insert(v7, LocalPlayer.Character)
    end

    local v8 = getPlayerCharacter(a1)

    if v8 then
        table.insert(v7, v8)
    end

    v6.FilterDescendantsInstances = v7

    for i = 1, v4 do
        if not v3 then
            v5 = Vector3.new(v5.X, v5.Y - 12.5, v5.Z)
        end

        v8 = v5 * 0.015625

        if 0.001 < v8.Magnitude then
            v7 = u15.Raycast(u15, Position, v8, v6)

            if not v7 then
                Position = Position + v8

                if v3 and not u15.Raycast(u15, Position, Vector3.new(0, -2.5, 0), v6) then
                    v3 = false
                end
            else
                Position = v7.Position

                if not (0.7 < v7.Normal.Y) then
                    v5 = v5 - v7.Normal * v5:Dot(v7.Normal)
                else
                    v3 = true
                    v5 = Vector3.new(v5.X, 0, v5.Z)
                end
            end
        end
    end

    return Position
end

if type(u370) == "table" and not table.isfrozen(u370) then
    table.freeze(u370)
end

local v12 = {
    override_visible = function(a1, a2, a3) -- Line: 4; upvalues: Kb (val), ChamsEngine (val)
        local v1 = if a1 == nil then nil else Kb(a1, Color3.fromRGB(150, 200, 60))
        local v2 = if a2 == nil then nil else tostring(a2)
        local v3 = if a3 == nil then nil else tonumber(a3)

        if ChamsEngine and ChamsEngine.SetVisibleOverride then
            ChamsEngine.SetVisibleOverride(v1, v2, v3)
        end
    end,
    override_occluded = function(a1, a2, a3) -- Line: 4; upvalues: Kb (val), ChamsEngine (val)
        local v1 = if a1 == nil then nil else Kb(a1, Color3.fromRGB(60, 120, 180))
        local v2 = if a2 == nil then nil else tostring(a2)
        local v3 = if a3 == nil then nil else tonumber(a3)

        if ChamsEngine and ChamsEngine.SetOccludedOverride then
            ChamsEngine.SetOccludedOverride(v1, v2, v3)
        end
    end,
}
v12.override_hidden = v12.override_occluded

function v12.apply_to_player(a1, a2, a3)
    -- Line: 4
    -- upvalues: getPlayerCharacter (val), resolvePlayer (val), ChamsEngine (val)
    local v1 = getPlayerCharacter(a1) or resolvePlayer(a1)

    if v1 and typeof(v1) == "Instance" and not v1:IsA("Model") then
        local v2 = resolvePlayer(v1)
        v1 = v2 and v2.Character
    end

    if v1
        and typeof(v1) == "Instance"
        and v1:IsA("Model")
        and ChamsEngine
        and ChamsEngine.ApplyToPlayer then
        ChamsEngine.ApplyToPlayer(v1, a2, a3)
    end
end

v12.apply = v12.apply_to_player

function v12.clear_overrides() -- Line: 4; upvalues: ChamsEngine (val)
    if ChamsEngine and ChamsEngine.ClearOverrides then
        ChamsEngine.ClearOverrides()
    end
end

v12.reset = v12.clear_overrides

function v12.set_enabled(a1) -- Line: 4; upvalues: ChamsEngine (val)
    if ChamsEngine 

--- BYTES 117357-122165 ---
 u3[self._id]
                v1._visible = a2 == true

                return
            end

            if self._elem ~= nil and menu and menu.set_visible then
                menu.set_visible(self._elem, a2 == true)
                return
            end

            if self.set_visible and type(self.set_visible) == "function" then
                self:set_visible(a2 == true)
            end
        end
    end

    function u4:set_callback(a2) -- Line: 4; upvalues: u3 (val), menu (val)
        if type(self) == "table" then
            if self._id and u3[self._id] then
                u3[self._id]._callback = a2
                return
            end

            if self._elem ~= nil and menu and menu.set_callback then
                menu.set_callback(self._elem, a2)
                return
            end

            if self.set_callback and type(self.set_callback) == "function" then
                self:set_callback(a2)
            end
        end
    end

    u4.notify = KI
    u4.notification = KI
    a2.ui = u4

    return u4, u3
end

function v5.CreateClientApis(a1, a2)
    -- Line: 4
    -- upvalues: u67 (val), de (val), u202 (val), u303 (val), ClantagEngine (val), getLocalTick (val)
    -- upvalues: resolveInputTarget (val), u35 (val), u241 (val), u42 (val)
    local STATIC_OS = u67.STATIC_OS
    local getLuaEngine = u67.getLuaEngine
    local formatArgs = u67.formatArgs
    local u8 = {}

    function u8.set_event_callback(a1_2, a2) -- Line: 4; upvalues: a1 (val)
        if type(a1_2) == "string" and type(a2) == "function" then
            local v1 = string.lower(a1_2)

            if v1 == "paint_ui" or v1 == "draw" or v1 == "render" then
                v1 = "paint"
            elseif v1 == "predict_command"
                or v1 == "run_command"
                or v1 == "createmove"
                or v1 == "setup_command"
                or v1 == "frame"
                or v1 == "frame_stage_notify" then
                v1 = "create_move"
            end

            local v2 = a1.Callbacks[v1]

            if not v2 then
                a1.Callbacks[v1] = {}
            end

            table.insert(v2, a2)
        end
    end

    function u8.unset_event_callback(a1_2, a2) -- Line: 4; upvalues: a1 (val)
        local v1 = string.lower((tostring(a1_2 or "")))

        if v1 == "paint_ui" or v1 == "draw" or v1 == "render" then
            v1 = "paint"
        elseif v1 == "predict_command"
            or v1 == "run_command"
            or v1 == "createmove"
            or v1 == "setup_command"
            or v1 == "frame"
            or v1 == "frame_stage_notify" then
            v1 = "create_move"
        end

        local v2 = a1.Callbacks[v1]

        if not v2 then
            return
        end

        for i = #v2, 1, -1 do
            if v2[i] == a2 then
                table.remove(v2, i)
                return
            end
        end
    end

    function u8.log(...) -- Line: 4; upvalues: formatArgs (val), a1 (val), getLuaEngine (val)
        local v1 = formatArgs(...)
        print(string.format("[Lua: %s]", a1.Name), ...)

        local v2 = getLuaEngine()

        if v2 and v2.Log then
            v2:Log("info", (string.format("[%s] %s", a1.Name, v1)))
        end
    end

    function u8.color_log(a1_2, a2, a3, ...) -- Line: 4; upvalues: formatArgs (val), a1 (val), getLuaEngine (val)
        local v1 = formatArgs(...)
        print(string.format("[Lua: %s | rgb(%d,%d,%d)]", a1.Name, a1_2 or 255, a2 or 255, a3 or 255), ...)

        local v2 = getLuaEngine()

        if v2 and v2.Log then
            v2:Log("info", (string.format("[%s] %s", a1.Name, v1)))
        end
    end

    function u8.error(...) -- Line: 4; upvalues: formatArgs (val), a1 (val), getLuaEngine (val)
        local v1 = formatArgs(...)
        warn(string.format("[Lua Error: %s]", a1.Name), ...)

        local v2 = getLuaEngine()

        if v2 and v2.Log then
            v2:Log("error", (string.format("[%s] %s", a1.Name, v1)))
        end
    end

    function u8.delay_call(a1_2, a2) -- Line: 4; upvalues: a1 (val)
        if type(a2) ~= "function" then
            return
        end

        task.delay(
            a1_2 or 0,
            function() -- Line: 4; upvalues: a1 (upval), a2 (val)
                if a1.IsActive then
                    pcall(a2)
                end
            end
        )
    end

    function u8.filter_text(a1) -- Line: 4; upvalues: de (upval)
        return de.SanitizeSync((tostring(a1 or "")))
    end

    u8.filter_string = u8.filter_text

    function u8.filter_text_async(a1, a2) -- Line: 4; upvalues: de (upval)
        local v1 = tostring(a1 or "")

        if a2 then
            de.FilterAsync(v1, a2)
            return nil
        end

        local u13 = coroutine.running()
   

--- BYTES 123032-127840 ---
 then
            a1.HasCustomClantag = false
        end

        if ClantagEngine then
            ClantagEngine.Reset()
        end
    end

    function u8.get_clantag() -- Line: 4; upvalues: ClantagEngine (upval)
        if ClantagEngine then
            return (ClantagEngine.Get())
        end

        return ""
    end

    a2.clantag = {
        set = u8.set_clantag,
        reset = u8.reset_clantag,
        get = u8.get_clantag,
        set_frames = function(a1_2, a2) -- Line: 4; upvalues: a1 (val), ClantagEngine (upval)
            if a1 then
                a1.HasCustomClantag = true
            end

            if ClantagEngine then
                ClantagEngine.SetFrames(a1_2, a2)
            end
        end,
        format = function(a1, a2) -- Line: 4; upvalues: ClantagEngine (upval)
            if ClantagEngine then
                return (ClantagEngine.FormatName(a1, a2))
            end

            return (tostring(a1 or ""))
        end,
    }
    a2.set_clantag = u8.set_clantag
    a2.reset_clantag = u8.reset_clantag
    a2.get_clantag = u8.get_clantag
    a2.client = u8
    local u38 = {}
    local u39 = 0

    function u38.get_tick() -- Line: 4; upvalues: getLocalTick (upval)
        return getLocalTick()
    end

    function u38.on_tick(a1) -- Line: 4; upvalues: u38 (val)
        return u38.every_ticks(1, a1)
    end

    function u38.every_ticks(a1_2, a2) -- Line: 4; upvalues: u39 (ref), getLocalTick (upval), a1 (val)
        if type(a2) ~= "function" then
            return nil
        end

        local v1 = math.max(1, (math.floor(a1_2 or 1)))
        u39 = u39 + 1
        local v2 = getLocalTick()
        local u16 = {
            Type = "every",
            TargetTick = 0,
            Active = true,
            Id = u39,
            Interval = v1,
        }
        u16.LastTick = v2 - v1
        u16.Callback = a2

        table.insert(a1.TickListeners, u16)

        v2 = {
            Type = "every",
            Active = true,
            Id = u16.Id,
            Interval = v1,
            remove = function(self) -- Line: 4; upvalues: u16 (val), a1 (upval)
                u16.Active = false
                self.Active = false
                local v1 = #a1.TickListeners

                for i = 1, v1 do
                    if a1.TickListeners[i] == u16 then
                        table.remove(a1.TickListeners, i)
                        return
                    end
                end
            end,
        }
        v2.Destroy = v2.remove
        v2.disconnect = v2.remove
        v2.cancel = v2.remove

        return v2
    end

    function u38.at_tick(a1_2, a2) -- Line: 4; upvalues: u39 (ref), a1 (val)
        if type(a2) ~= "function" then
            return nil
        end

        local v1 = math.floor(a1_2 or 0)
        u39 = u39 + 1
        local u11 = {
            Type = "at",
            Interval = 0,
            LastTick = 0,
            Active = true,
            Id = u39,
            TargetTick = v1,
            Callback = a2,
        }

        table.insert(a1.TickListeners, u11)

        local v2 = {
            Type = "at",
            Active = true,
            Id = u11.Id,
            TargetTick = v1,
            remove = function(self) -- Line: 4; upvalues: u11 (val), a1 (upval)
                u11.Active = false
                self.Active = false
                local v1 = #a1.TickListeners

                for i = 1, v1 do
                    if a1.TickListeners[i] == u11 then
                        table.remove(a1.TickListeners, i)
                        return
                    end
                end
            end,
        }
        v2.Destroy = v2.remove
        v2.disconnect = v2.remove
        v2.cancel = v2.remove

        return v2
    end

    function u38.delay_ticks(a1, a2) -- Line: 4; upvalues: getLocalTick (upval), u38 (val)
        return u38.at_tick((getLocalTick()) + (math.max(1, (math.floor(a1 or 1)))), a2)
    end

    function u38.remove_listener(a1) -- Line: 4
        if type(a1) == "table" and a1.remove then
            a1:remove()
            return true
        end

        return false
    end

    function u38.on(a1, a2) -- Line: 4; upvalues: u8 (val)
        u8.set_event_callback(a1, a2)
        return {
            remove = function() -- Line: 4; upvalues: u8 (upval), a1 (val), a2 (val)
                u8.unset_event_callback(a1, a2)
            end,
            Destroy = function() -- Line: 4; upvalues: u8 (upval), a1 (val), a2 (val)
                u8.unset_event_callback(a1, a2)
            end,
        }
    end

    local v2 = {
        __index = function(a1, a2) -- Line: 4; upvalues: u8 (val)
            local u4 = tostring(a2)
            local v1 = {
                set = function(a1, a2) -- Line: 4; upvalues: u8 (upval),

SOURCE: ReplicatedStorage.SharedEngine.p.ce.bt | bytes=105089
MATCH: LocalVel
MATCH: LocalTick
MATCH: LocalPos

--- BYTES 429-7006 ---
nt:WaitForChild("bi")))

local v4 = require(Parent:WaitForChild("ae"))
require(Parent:WaitForChild("de"))

local BLOCKED_METHODS = v4.BLOCKED_METHODS
local BLOCKED_CLASSES = v4.BLOCKED_CLASSES
local BLOCKED_SERVICES = v4.BLOCKED_SERVICES
local fw = require(script.Parent:WaitForChild("fw"))
local sharedEngine = fw.sharedEngine
local u79 = if not sharedEngine then
    nil
else
    if not sharedEngine:FindFirstChild("ay") then nil else require(sharedEngine:WaitForChild("ay"))
local u93 = if not sharedEngine then
    nil
else
    if not sharedEngine:FindFirstChild("bo") then nil else require(sharedEngine:WaitForChild("bo"))
local ClientState = fw.ClientState
local AntiAimEngine = fw.AntiAimEngine
local RageEngine = fw.RageEngine
local WeaponRegistry = fw.WeaponRegistry
local SoundEngine = fw.SoundEngine
local WeaponMath = fw.WeaponMath
local ChamsEngine = fw.ChamsEngine
local ChamsMaterials = fw.ChamsMaterials
local ClantagEngine = fw.ClantagEngine
local getEngineDelta = fw.getEngineDelta
local RAD_TO_DEG = fw.RAD_TO_DEG
local DEG_TO_RAD = fw.DEG_TO_RAD
local STATIC_DRAWING_FONTS = fw.STATIC_DRAWING_FONTS
local NormalizeAngle = fw.NormalizeAngle
local toVector2 = fw.toVector2
local getLocalTick = fw.getLocalTick
local getLocalPos = fw.getLocalPos
local getLocalVel = fw.getLocalVel
local getLocalAngles = fw.getLocalAngles
local getLocalSlotId = fw.getLocalSlotId
local getLocalScopeLevel = fw.getLocalScopeLevel
local getLocalWeapon = fw.getLocalWeapon
local getLocalState = fw.getLocalState
local getLocalLBY = fw.getLocalLBY
local getLocalFakeLBY = fw.getLocalFakeLBY
local getLocalTwist = fw.getLocalTwist
local resolvePlayer = fw.resolvePlayer
local resolveSlot = fw.resolveSlot
local isLocalTarget = fw.isLocalTarget
local getPlayerCharacter = fw.getPlayerCharacter
local getCharacterHead = fw.getCharacterHead
local getCharacterRoot = fw.getCharacterRoot
local getCharacterTorso = fw.getCharacterTorso
local getPlayerParts = fw.getPlayerParts
local getPlayerTeam = fw.getPlayerTeam
local isPlayerEnemy = fw.isPlayerEnemy
local getPlayerScopeLevel = fw.getPlayerScopeLevel
local getPlayerWeapon = fw.getPlayerWeapon
local computePlayerState = fw.computePlayerState
local getPlayerLBY = fw.getPlayerLBY
local getPlayerTwist = fw.getPlayerTwist
local resolveInputTarget = fw.resolveInputTarget
local PERSISTENT_SCRIPT_DATABASES = fw.PERSISTENT_SCRIPT_DATABASES
local v5 = {}
local v6 = table.freeze({
    curtime = function() -- Line: 4; upvalues: u15 (val)
        return u15:GetServerTimeNow()
    end,
    cur_time = function() -- Line: 4; upvalues: u15 (val)
        return u15:GetServerTimeNow()
    end,
    realtime = function() -- Line: 4
        return os.clock()
    end,
    real_time = function() -- Line: 4
        return os.clock()
    end,
    tickcount = function() -- Line: 4; upvalues: getLocalTick (val)
        return getLocalTick()
    end,
    tick_count = function() -- Line: 4; upvalues: getLocalTick (val)
        return getLocalTick()
    end,
    tickinterval = function() -- Line: 4; upvalues: getEngineDelta (val)
        if getEngineDelta then
            return (getEngineDelta())
        end

        return 0.015625
    end,
    tick_interval = function() -- Line: 4; upvalues: getEngineDelta (val)
        if getEngineDelta then
            return (getEngineDelta())
        end

        return 0.015625
    end,
    frametime = function() -- Line: 4; upvalues: fw (val)
        return fw.getLastRenderDelta()
    end,
    frame_time = function() -- Line: 4; upvalues: fw (val)
        return fw.getLastRenderDelta()
    end,
    choke_ticks = function() -- Line: 4; upvalues: AntiAimEngine (val)
        if AntiAimEngine and AntiAimEngine.GetChokedTicks then
            return AntiAimEngine.GetChokedTicks()
        end

        return 0
    end,
    choked_ticks = function() -- Line: 4; upvalues: AntiAimEngine (val)
        if AntiAimEngine and AntiAimEngine.GetChokedTicks then
            return AntiAimEngine.GetChokedTicks()
        end

        return 0
    end,
})
local u162 = {}
local u163 = nil
local u164 = nil
local u165 = nil
local u166 = nil

function u162.override_pitch(a1, a2) -- Line: 4; upvalues: AntiAimEngine (val), u163 (ref)
    if AntiAimEngine then
        AntiAimEngine.OverridePitch(a1, a2)
    end

    u163 = tonumber(a1)
        or (if a1 ~= "Down" then if a1 ~= "Up" then if a1 ~= "Zero" then nil else 0 else -89 else 89)
end

u162.set_pitch = u162.override_pitch

function u162.override_fake_pitch(a1) -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.OverrideFakePitch then
        AntiAimEngine.OverrideFakePitch(a1)
    end
end

u162.set_fake_pitch = u162.override_fake_pitch

function u162.get_fake_pitch() -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.GetOverrideFakePitch then
        return AntiAimEngine.GetOverrideFakePitch()
    end

    return nil
end

function u162.is_fake_pitch_overridden() -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.IsFakePitchOverridden then
        return AntiAimEngine.IsFakePitchOverridden()
    end

    return false
end

function u162.override_fake_pitch_angle(a1) -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.OverrideFakePitchAngle then
        AntiAimEngine.OverrideFakePitchAngle(a1)
    end
end

u162.set_fake_pitch_angle = u162.override_fake_pitch_angle

function u162.get_fake_pitch_angle() -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.GetFakePitchAngle then
        return AntiAimEngine.GetFakePitchAngle()
    end

    return 0
end

function u162.is_fake_pitch_angle_overridden() -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.IsFakePitchAngleOverridden then
        return AntiAimEngine.IsFakePitchAngleOverridden()
    end

    return false
end

function u162.get_pitch() -- Line: 4; upvalues: AntiAimEngine (val), u163 (ref)
    if AntiAimEngine then
        local v1 = AntiAimEngine.GetOverridePitch()

        if v1 ~= nil then
            return v1
        end
    end

    return u163
end

function u162.is_pitch_overridden() -- Line: 4; upvalues: AntiAimEngine (val), u163 (ref)
    if AntiAimEngine then
        return AntiAimEngine.IsPitchOverridden()
    end

    return u163 ~= nil
end

function u162.override_yaw(a1, a2) -- Line: 4; upvalues: AntiAimEngine (val), u166 (ref)
    if AntiAimEngine then
        AntiAimEngine.OverrideYaw(a1, a2)
    end

    u166 = a1
end

u162.set_yaw = u162.override_yaw

function u162.

--- BYTES 17709-23373 ---
  end

    return false
end

function u162.set_extended_angles_enabled(a1) -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.SetExtendedAnglesEnabled then
        AntiAimEngine.SetExtendedAnglesEnabled(a1)
    end
end

function u162.override_extended_angles_enabled(a1) -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.OverrideExtendedAnglesEnabled then
        AntiAimEngine.OverrideExtendedAnglesEnabled(a1)
    end
end

function u162.get_extended_angles_enabled() -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.GetExtendedAnglesEnabled then
        return AntiAimEngine.GetExtendedAnglesEnabled()
    end

    return false
end

function u162.set_roll(a1) -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.SetRollAngle then
        AntiAimEngine.SetRollAngle(a1)
    end
end

function u162.get_roll() -- Line: 4; upvalues: AntiAimEngine (val)
    if AntiAimEngine and AntiAimEngine.GetRollAngle then
        return AntiAimEngine.GetRollAngle()
    end

    return 0
end

function u162.get_info()
    -- Line: 4
    -- upvalues: AntiAimEngine (val), RAD_TO_DEG (val), getLocalPos (val), DEG_TO_RAD (val)
    local v1 = (if not AntiAimEngine then
        0
    else
        if not AntiAimEngine.GetRealFeetYaw then 0 else AntiAimEngine.GetRealFeetYaw())
        * RAD_TO_DEG
    local v2 = (if not AntiAimEngine then
        0
    else
        if not AntiAimEngine.GetFakeFeetYaw then 0 else AntiAimEngine.GetFakeFeetYaw())
        * RAD_TO_DEG
    local v3 = if not AntiAimEngine then
        0
    else
        if not AntiAimEngine.GetChokedTicks then 0 else AntiAimEngine.GetChokedTicks()
    local v4 = false

    if AntiAimEngine and AntiAimEngine.GetYawModifier then
        v4 = AntiAimEngine.GetYawModifier() == "Defensive"
    end

    local v5 = "right"

    if AntiAimEngine and AntiAimEngine.GetRealTwist then
        v5 = if not (AntiAimEngine.GetRealTwist() < 0) then "right" else "left"
    end

    local v6 = getLocalPos()
    local v7 = Vector3.new(v6.X, v6.Y + 1.5, v6.Z)
    local v8 = math.rad(v1)
    local v9 = Vector3.new(math.cos(v8), 0, -(math.sin(v8)))
    local v10 = math.sin((math.clamp(math.abs(v1 - v2), 0, 84)) * DEG_TO_RAD)
        * 0.82
    local v11 = if v5 ~= "left" then v9 * v10 else -v9 * v10
    v8 = v7 + v11

    return {
        real_yaw = v1,
        fake_yaw = v2,
        desync_side = v5,
        choked_ticks = v3,
        defensive = v4,
        server_head_pos = v8,
        server_head_position = v8,
        v1,
        v2,
        v5,
        v3,
        v4,
        v8,
    }
end

function u162.reset() -- Line: 4; upvalues: u163 (ref), u164 (ref), u165 (ref), u166 (ref), AntiAimEngine (val)
    u163 = nil
    u164 = nil
    u165 = nil
    u166 = nil

    if AntiAimEngine then
        AntiAimEngine.ResetOverrides()
    end
end

u162.clear = u162.reset
local v7 = table.freeze(u162)
local u268 = {}
local u269 = {
    "Force pitch",
    "Force pitch value",
    "Override pitch",
    "Force body yaw",
    "Override resolver",
    "Force body yaw value",
    "Override yaw",
    "Override yaw offset",
    "Force body yaw absolute",
    "Override min damage",
    "Override min dmg",
    "Min dmg",
    "Override prefer body aim",
    "Force body aim",
    "Prefer body aim",
    "Override safe point",
    "Prefer safe point",
    "Force safe point",
    "Override hitboxes",
    "High priority",
    "Whitelist",
}

table.freeze(u269)

function u268.get_keys() -- Line: 4; upvalues: u269 (val)
    return u269
end

u268.keys = u269

function u268.get(a1, a2) -- Line: 4; upvalues: RageEngine (val)
    if RageEngine then
        return RageEngine.GetPlist(a1, a2)
    end

    return nil
end

function u268.set(a1, a2, a3) -- Line: 4; upvalues: RageEngine (val)
    if RageEngine then
        return RageEngine.SetPlist(a1, a2, a3)
    end

    return false
end

function u268.reset(a1) -- Line: 4; upvalues: RageEngine (val)
    if RageEngine then
        RageEngine.ResetPlist(a1)
    end
end

function u268.set_all(a1, a2) -- Line: 4; upvalues: u16 (val), u268 (val)
    local LocalPlayer = u16.LocalPlayer

    for i, j in u16:GetPlayers() do
        if j ~= LocalPlayer then
            u268.set(j, a1, a2)
        end
    end
end

function u268.reset_all() -- Line: 4; upvalues: RageEngine (val)
    if RageEngine then
        RageEngine.ResetAllPlist()
    end
end

local v8 = table.freeze(u268)
local u308 = {}

function u308.override_enabled(a1) -- Line: 4; upvalues: RageEngine (val)
    if RageEngine then
        RageEngine.OverrideEnabled(a1)
    end
end

u308.set_enabled = u308.override_enabled

function u308.is_enabled() -- Line: 4; upvalues: RageEngine (val), ClientState (val)
    if RageEngine and RageEngine.IsRagebotActive then
        local v1 = RageEngine.IsRagebotActive()

        if v1 ~= nil then
            return v1 == true
        end
    end

    if ClientState and ClientState.HvHCombat then
        return ClientState.HvHCombat.Ragebot == true
    end

    return false
end

u308.get_enabled = u308.is_enabled

function u308.override_min_damage(a1) -- Line: 4; upvalues: RageEngine (val)
    if RageEngine then
        RageEngine.OverrideMinDmg(a1)
    end
end

u308.set_min_damage = u308.override_min_damage
u308.override_min_dmg = u308.override_min_damage
u308.set_min_dmg = u308.override_min_damage

function u308.get_min_damage() -- Line: 4; upvalues: RageEngine (val), ClientState (val)
    if RageEngine and RageEngine.GetOverrideMinDmg then
        local v1 = RageEngine.GetOverrideMinDmg()

        if v1 ~= nil then
            retu

--- BYTES 38118-46543 ---
"torso"
            and v1 ~= "chest"
            and v1 ~= "uppertorso"
            and v1 ~= "upper_torso" then
            if v1 ~= "3"
                and v1 ~= "pelvis"
                and v1 ~= "stomach"
                and v1 ~= "lowertorso"
                and v1 ~= "lower_torso" then
                if v1 ~= "4" and v1 ~= "right_arm" and v1 ~= "rightarm" then
                    if v1 ~= "5" and v1 ~= "left_arm" and v1 ~= "leftarm" then
                        if v1 ~= "6" and v1 ~= "right_leg" and v1 ~= "rightleg" then
                            if v1 ~= "7" and v1 ~= "left_leg" and v1 ~= "leftleg" then
                                return 1
                            end

                            return 7
                        end

                        return 6
                    end

                    return 5
                end

                return 4
            end

            return 3
        end

        return 2
    end

    return 1
end

local u412 = RaycastParams.new()
u412.FilterType = Enum.RaycastFilterType.Exclude
u412.RespectCanCollide = false
u412.IgnoreWater = true

function u308.get_damage(a1, a2, a3)
    -- Line: 4
    -- upvalues: getLocalPos (val), WeaponRegistry (val), getLocalWeapon (val), u79 (val), u16 (val)
    -- upvalues: getPlayerCharacter (val), u15 (val), u412 (val), UC (val), resolveSlot (val), RageEngine (val)
    local v1
    local v2 = if typeof(a1) ~= "Vector3" then getLocalPos() + Vector3.new(0, 1.5, 0) else a1

    if not (if typeof(a3) == "Vector3" then
        a3
    else
        if a3 == nil then
            entityApi.get_hitbox_position(a2, "head") or entityApi.get_player_position(a2)
        else
            entityApi.get_hitbox_position(a2, a3)) then
        return 0, false, 0
    end

    local v3 = nil

    if WeaponRegistry then
        v1 = getLocalWeapon()
        v3 = WeaponRegistry.Get(v1 and not (v1.id == "") and v1.id or "Scout")
            or WeaponRegistry.Get("Scout")
    end

    if v3 and u79 and u79.SimulateBulletRayToTarget then
        local v4
        v1 = {}
        local LocalPlayer = u16.LocalPlayer
        local Character = if not LocalPlayer then
            nil
        else
            getPlayerCharacter(LocalPlayer) or LocalPlayer.Character

        if Character then
            table.insert(v1, Character)
        end

        local Characters = u15:FindFirstChild("Characters")

        if Characters then
            table.insert(v1, Characters)
        end

        local v5 = getPlayerCharacter(a2)

        if v5 and v5.Parent ~= Characters then
            table.insert(v1, v5)
        end

        u412.FilterDescendantsInstances = v1
        local v6, v7, v8, v9 = u79.SimulateBulletRayToTarget(v2, v4, v3, u412, false)

        if v6 and not (v7 <= 0) then
            local v10 = UC(a3)
            local v11 = resolveSlot(a2)
            local Collide = if not v5 then nil else v5:FindFirstChild("Collide")

            if RageEngine and RageEngine.PredictDamage then
                return RageEngine.PredictDamage(Collide, v10, (v4 - v2).Magnitude, v3, v7, v11), v9, v8
            end

            return math.floor(v7 * (v3.HitboxMultipliers and v3.HitboxMultipliers[v10] or 1)), v9, v8
        end

        return 0, v9 or false, v8 or 0
    end

    return 0, false, 0
end

function u308.get_hitchance(a1, a2)
    -- Line: 4
    -- upvalues: RageEngine (val), resolveSlot (val), resolvePlayer (val), getPlayerCharacter (val), getLocalPos (val)
    -- upvalues: WeaponRegistry (val), getLocalWeapon (val), getLocalScopeLevel (val), getLocalVel (val)
    -- upvalues: ClientState (val), WeaponMath (val), UC (val), u93 (val)
    if RageEngine and RageEngine.CalculateHitchance then
        local v1, v2, v3, v4, v5, v6
        local v7 = resolveSlot(a1)

        if v7 == nil then
            return 0
        end

        local v8 = resolvePlayer(a1)
        local v9 = getPlayerCharacter(v8 or a1)
        local v10 = if not v9 then nil else v9:FindFirstChild("Collide")
        local v11 = entityApi.get_hitbox_position(a1, a2)

        if not v11 then
            return 0
        end

        v9 = getLocalPos() + Vector3.new(0, 1.5, 0)
        local v12 = v11 - v9
        local Magnitude = v12.Magnitude

        if Magnitude < 0.001 then
            return 100
        end

        local v13 = math.clamp(math.asin((math.clamp(v12.Y * (1 / Magnitude), -1, 1))), -1.55, 1.55)
        local v14 = math.atan2(-v12.X, -v12.Z)
        local v15 = nil

        if WeaponRegistry then
            local v16 = getLocalWeapon()
            v15 = WeaponRegistry.Get(v16 and not (v16.id == "") and v16.id or "Scout")
                or WeaponRegistry.Get("Scout")
        end

        local v17 = if not (0 < getLocalScopeLevel()) then 1 else 2
        local v18 = getLocalVel()
        local v19 = math.sqrt(v18.X * v18.X + v18.Z * v18.Z)
        local LocalOnGround = if not ClientState then
            true
        else
            if ClientState.LocalOnGround == nil then true else ClientState.LocalOnGround
        local LocalCrouching = if not ClientState then
            false
        else
            if ClientState.LocalCrouching == nil then false else ClientState.LocalCrouching
        local v20 = (if not v15 then
            15.962
        else
            if not v15.Speed then 15.962 else v15.Speed[v17] or v15.Speed[1] or 15.962)
            * 0.34
        local v21 = LocalOnGround and v19 <= math.max(1.8, v20)
        local v22 = 0.01
        local v23 = 0.001

        if WeaponMath and v15 then
            v22 = WeaponMath.GetInaccuracy(if not LocalCrouching then if not v15.Inaccuracy then 0.003 else if not v15.Inaccuracy.Stand then 0.003 else v15.Inaccuracy.Stand[v17] or v15.Inaccuracy.Stand[1] or 0.003 else if not v15.Inaccuracy then 0.002 else if not v15.Inaccuracy.Duck then 0.002 else v15.Inaccuracy.Duck[v17] or v15.Inaccuracy.Duck[1] or 0.002, v15, v17, v19, v18.Y, LocalOnGround, LocalCrouching, false)
            v23 = WeaponMath.GetSpread(v15, v17, v21, LocalCrouching)
        end

        local Range = v15 and v15.Range or 350
        local v24 = UC(a2)
        v21 = entityApi.get_player_position(a1)

        if not u93 or not u93.EvaluateR6Transforms or not v21 then
            v1 = CFrame.new(v11)
            v2 = CFrame.new(v11 - Vector3.new(0, 1.2000000476837158, 0))
            v3 = v2 * CFrame.new(1, 0, 0)
            v4 = v2 * CFrame.new(-1, 0, 0)
            v5 = v2 * CFrame.new(0.5, -1.2, 0)
            v6 = v2 * CFrame.new(-0.5, -1.2, 0)
        else
            local v25, v26 = entityApi.get_player_angles(a1)
            local v27 = entityApi.is_crouching(a1)
            local v28 = ClientState and ClientState.AnimCode and ClientState.AnimCode[v7] or 0
            local v29 = ClientState and ClientState.Twist and ClientState.Twist[v7] or 0
            local v30 = ClientState and ClientState.WeaponEnum and ClientState.WeaponEnum[v7]
                or 1
            local v31 = ClientState
                and ClientState.ExtendedAngles and ClientState.ExtendedAngles[v7]
                or 0
            local v32 = ClientState and ClientState.RollAngles and ClientState.RollAngles[v7]
                or 0
            local v33, v34, v35, v36, v37, v38 = u93.EvaluateR6Transforms(v21, v26, v25, v27, v28, os.clock(), v29, v30, v31, 1, v32)
            v1 = v33
            v2 = v34
            v3 = v35
            v4 = v36
            v5 = v37
            v6 = v38
        end

        local CalculateHitchance = RageEngine.CalculateHitchance

        return CalculateHitchance(v10 or v8 and v8.Character and v8.Character.PrimaryPart, v9, v13, v14, v22, v23, Range, v1, v2, v3, v4, v5, v6, v11, 1, v15, false, v24)
            or 0
    end

    return 0
end

function u308.reset() -- Line: 4; upvalues: RageEngine (val)
    if RageEngine then
        RageEngine.ResetOverrides()
    end
end

u308.clear = u308.reset
local v9 = table.freeze(u308)
local u428 = {}

function u428.get_local_player() -- Line: 4; upvalues: u16 (val)
    return u16.LocalPlayer
end

function u428.get_player(a1) -- Line: 4; upvalues: resolvePlayer (val)
    return resolvePlayer(a1)
end

function u428.get_character(a1) -- Line: 4; upvalues: resolvePlayer (val), getPlayerCharacter (val)
    return getPlayerCharacter((resolvePlayer(a1)))
end

function u428.get_players(a1) -- Line: 4; upvalues: u16 (val), isPlayerEnemy (val)
 

--- BYTES 53295-58237 ---
= nil and ClientState and ClientState.IsDead and ClientState.Health then
        if ClientState.IsDead[v1] ~= true and not ((ClientState.Health[v1] or 100) <= 0) then
            v1 = getPlayerCharacter(v2 or a1)

            if not v1 or v1:GetAttribute("IsDead") == true then
                return false
            end

            v2 = v1:GetAttribute("Health")

            if v2 ~= nil and (tonumber(v2) or 0) <= 0 then
                return false
            end

            v2 = v1:FindFirstChildOfClass("Humanoid")

            if v2 then
                return 0 < v2.Health
            end

            return true
        end

        return false
    end

    v1 = getPlayerCharacter(v2 or a1)

    if not v1 or v1:GetAttribute("IsDead") == true then
        return false
    end

    v2 = v1:GetAttribute("Health")

    if v2 ~= nil and (tonumber(v2) or 0) <= 0 then
        return false
    end

    v2 = v1:FindFirstChildOfClass("Humanoid")

    if v2 then
        return 0 < v2.Health
    end

    return true
end

function u428.get_local_position() -- Line: 4; upvalues: getLocalPos (val)
    return getLocalPos()
end

function u428.get_local_velocity() -- Line: 4; upvalues: getLocalVel (val)
    return getLocalVel()
end

function u428.get_local_speed() -- Line: 4; upvalues: getLocalVel (val)
    local v1 = getLocalVel()
    return (math.sqrt(v1.X * v1.X + v1.Z * v1.Z))
end

function u428.get_local_state() -- Line: 4; upvalues: computePlayerState (val)
    return computePlayerState(nil)
end

function u428.get_player_state(a1) -- Line: 4; upvalues: computePlayerState (val)
    return computePlayerState(a1)
end

u428.get_state = u428.get_player_state

function u428.is_crouching(a1) -- Line: 4; upvalues: resolveSlot (val), ClientState (val), u428 (val)
    local v1 = resolveSlot(a1)

    if v1 ~= nil
        and ClientState
        and ClientState.Crouching
        and ClientState.Crouching[v1] ~= nil then
        return ClientState.Crouching[v1] == true
    end

    v1 = string.lower(u428.get_player_state(a1) or "")
    local v2 = true

    if v1 ~= "duck" then
        v2 = true

        if v1 ~= "crouch" then
            v2 = true

            if v1 ~= "crouchwalk" then
                v2 = true

                if v1 ~= "crouch_walk" then
                    v2 = v1 == "crouching"
                end
            end
        end
    end

    return v2
end

u428.is_ducking = u428.is_crouching

function u428.is_in_air(a1) -- Line: 4; upvalues: u428 (val)
    local v1 = string.lower(u428.get_player_state(a1) or "")
    local v2 = true

    if v1 ~= "jumping" then
        v2 = true

        if v1 ~= "falling" then
            v2 = true

            if v1 ~= "air" then
                v2 = v1 == "in_air"
            end
        end
    end

    return v2
end

u428.in_air = u428.is_in_air

function u428.is_moving(a1) -- Line: 4; upvalues: u428 (val)
    return 1.2 < u428.get_player_speed(a1)
end

function u428.is_standing(a1) -- Line: 4; upvalues: u428 (val)
    local v1 = string.lower(u428.get_player_state(a1) or "")
    local v2 = true

    if v1 ~= "stand" then
        v2 = v1 == "standing"
    end

    return v2
end

function u428.is_slow_walking(a1) -- Line: 4; upvalues: u428 (val)
    local v1 = u428.get_player_state(a1)
    local v2 = true

    if v1 ~= "SlowWalk" then
        v2 = v1 == "slow_walking"
    end

    return v2
end

function u428.get_desync_delta(a1) -- Line: 4; upvalues: u428 (val), NormalizeAngle (val), RAD_TO_DEG (val)
    local v1
    _, v1 = u428.get_player_angles(a1)
    local v2 = u428.get_player_lby(a1)

    if not v2 then
        return 0
    end

    return (math.abs((NormalizeAngle(v1 - v2)))) * RAD_TO_DEG
end

u428.get_delta = u428.get_desync_delta

function u428.get_player_position(a1)
    -- Line: 4
    -- upvalues: resolvePlayer (val), isLocalTarget (val), getLocalPos (val), getPlayerCharacter (val)
    -- upvalues: getCharacterRoot (val)
    local v1 = resolvePlayer(a1)

    if isLocalTarget(a1, v1) then
        return getLocalPos()
    end

    v1 = getCharacterRoot((getPlayerCharacter(v1 or a1)))

    if v1 and v1:IsA("BasePart") then
        return v1.Position
    end

    return nil
end

u428.get_position = u428.get_player_position
u428.get_player_origin = u428.get_player_position
u428.get_origin = u428.get_player_position

function u428.get_player_head_position(a1)
    -- Line: 4
    -- upvalues: resolvePlayer (val), isLocalTarget (val), getLocalPos (val), getPlayerCharacter (val)
    -- upvalues: getCharacterHead (val), getCharacterRoot (val)
    local v1
    local v2 = resolvePlayer(a1)

    if isLocalTarget(a1, v2) then
        v1 = getLocalPos()
        return (Vector3.new(v1.X, v1.Y + 1.5, v1.Z))
    end

    v1 = getPlayerCharacter(v2 or a1)
    v2 = getCharacterHead(v1)

    if v2 and v2:IsA("BasePart") then
        return v2.Position
    end

    v2 = getCharacterRoot(v1)

    if v2 and v2:IsA("BasePart") 

--- BYTES 72958-77766 ---
d
    end

    return {
        eye_angles_y = v6,
        eye_angles_x = v7,
        eye_yaw = v6,
        eye_pitch = v7,
        torso_yaw = v2,
        goal_feet_yaw = v13,
        current_feet_yaw = v13,
        feet_yaw = v13,
        lby = v13,
        twist = v12,
        pitch = v7,
        yaw = v6,
        duck_amount = if not v10 then 0 else 1,
        feet_speed_forwards_or_sideways = v9,
        stop_to_full_running_fraction = math.clamp(v9 / 16, 0, 1),
        m_velocity = v9,
        speed = v9,
        velocity = v8,
        velocity_x = v8.X,
        velocity_y = v8.Z,
        velocity_z = v8.Y,
        on_ground = not v11,
        is_in_air = v11,
        is_crouching = v10,
        is_ducking = v10,
        desync = v1,
        desync_delta = v1,
        max_desync = v14,
        max_desync_delta = v14,
    }
end

u428.get_player_anim_state = u428.get_anim_state
u428.get_animstate = u428.get_anim_state
u428.get_player_animstate = u428.get_anim_state
u428.anim_state = u428.get_anim_state
u428.animstate = u428.get_anim_state

function u428.get_prop(a1, a2, a3)
    -- Line: 4
    -- upvalues: u428 (val), RageEngine (val), RAD_TO_DEG (val), NormalizeAngle (val), getLocalTick (val)
    -- upvalues: AntiAimEngine (val), isPlayerEnemy (val), getPlayerCharacter (val), resolvePlayer (val)
    if a2 and type(a2) == "string" then
        local v1
        local v2 = string.lower(a2)

        if v2 ~= "eye_angles_y"
            and v2 ~= "eye_angles[1]"
            and v2 ~= "m_fleyeangles_y"
            and v2 ~= "m_fleyeangles[1]" then
            if v2 ~= "eye_angles_x"
                and v2 ~= "eye_angles[0]"
                and v2 ~= "m_fleyeangles_x"
                and v2 ~= "m_fleyeangles[0]" then
                local v3

                if v2 ~= "resolved_pitch" and v2 ~= "m_angeyeangles_resolved[0]" then
                    if v2 ~= "resolved_yaw" and v2 ~= "m_angeyeangles_resolved[1]" then
                        if v2 ~= "torso_yaw" and v2 ~= "m_fltorsoyaw" then
                            if v2 ~= "goal_feet_yaw"
                                and v2 ~= "current_feet_yaw"
                                and v2 ~= "m_flgoalfeetyaw"
                                and v2 ~= "m_flcurrentfeetyaw"
                                and v2 ~= "lby"
                                and v2 ~= "m_fllowerbodyyawtarget" then
                                if v2 ~= "duck_amount" and v2 ~= "m_fduckamount" and v2 ~= "m_flduckamount" then
                                    if v2 ~= "feet_speed_forwards_or_sideways"
                                        and v2 ~= "m_flfeetspeedforwardsorsideways" then
                                        if v2 ~= "stop_to_full_running_fraction"
                                            and v2 ~= "m_flstoptofullrunningfraction" then
                                            if v2 ~= "m_vecorigin"
                                                and v2 ~= "m_vecabsorigin"
                                                and v2 ~= "origin" then
                                                if v2 ~= "m_vecvelocity"
                                                    and v2 ~= "m_vecabsvelocity"
                                                    and v2 ~= "velocity" then
                                                    if v2 ~= "m_vecvelocity[0]" and v2 ~= "m_vecabsvelocity[0]" then
                                                        if v2 ~= "m_vecvelocity[1]"
                                                            and v2 ~= "m_vecabsvelocity[1]" then
                                                            if v2 ~= "m_vecvelocity[2]"
                                                                and v2 ~= "m_vecabsvelocity[2]" then
                                                                if v2 == "m_vecviewoffset[2]" then
                                                                    return 64
                                                                end

                                                                if v2 == "m_vecviewoffset" then
                                                                    return 0, 0, 64
                                                                end

                                                                if v2 == "m_angeyeangles[0]" then
                                                                    return (u428.get_player_angles_deg(a1))
                                                                end

                                                                if v2 == "m_angeyeangles[1]" then
                                                                    _, v1 = u428.get_player_angles_deg(a1)
                                                                    retur

--- BYTES 96370-101178 ---
                         v3 = v3 + 1
                                                                                        end

                                                                                        if u428.is_crouching(a1) then
                                                                                            v3 = v3 + 2
                                                                                        end

                                                                                        return v3
                                                                                    end

                                                                                    if u428.is_crouching(a1) then
                                                                                        return 1
                                                                                    end

                                                                                    return 0
                                                                                end

                                                                                return getLocalTick()
                                                                            end

                                                                            return getLocalTick() * 0.015625
                                                                        end

                                                                        if u428.is_player_scoped(a1) then
                                                                            return 1
                                                                        end

                                                                        return 0
                                                                    end

                                                                    return u428.get_player_armor(a1)
                                                                end

                                                                return u428.get_player_health(a1)
                                                            end

                                                            v3 = u428.get_player_velocity(a1)

                                                            if v3 then
                                                                return v3.Z
                                                            end

                                                            return 0
                                                        end

                                                        v3 = u428.get_player_velocity(a1)

                                                        if v3 then
                                                            return v3.Y
                                                        end

                                                        return 0
                                                    end

                                                    v3 = u428.get_player_velocity(a1)

                                                    if v3 then
                                                        return v3.X
                                                    end

                                                    return 0
                                                end

                                                v3 = u428.get_player_velocity(a1)

                                                if v3 then
                                                    return v3.X, v3.Y, v3.Z
                                                end

                                                return 0, 0, 0
                                            end

                                            v3 = u428.get_player_position(a1)

                                            if v3 then
                                                return v3.X, v3.Y, v3.Z
                                            end

                                            return 0, 0, 0
                                        end

                                        v3 = u428.get_player_velocity(a1)

                                        return (math.clamp((if not v3 then 0 else math.sqrt(v3.X * v3.X + v3.Z * v3.Z)) / 16, 0, 1))
                                    end

                                    v3 = u428.get_player_velocity(a1)

                                    if v3 then
                                        return (math.sqrt(v3.X * v3.X + v3.Z * v3.Z))
                                    end

                                    return 0
                                end

                  

END OF TRACE
