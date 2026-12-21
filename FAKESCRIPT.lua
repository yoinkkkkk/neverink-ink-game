13:05:37 -- [PB PIPELINE V2] ========== START ==========
13:05:37 -- [PB PIPELINE V2] placeId=122764594952227 jobId=22f86bbb-8225-485c-a62e-10a1e0b3a841
13:05:37 -- [PB PIPELINE V2] isClient=true localPlayer=ink_lov2
13:05:37 -- [PB PIPELINE V2] SharedEngine=ReplicatedStorage.SharedEngine
13:05:37 -- [PB PIPELINE V2] ServerScriptService visibleScriptDescendants=0
13:05:37 -- [PB PIPELINE V2] ServerStorage visibleScriptDescendants=0
13:05:37 -- [PB PIPELINE V2] getloadedmodules=true count=213
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteEvent ReplicatedStorage.Http
13:05:37 -- [PB PIPELINE V2] REMOTE UnreliableRemoteEvent ReplicatedStorage.ex.aq
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteEvent ReplicatedStorage.ex.dx
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteFunction ReplicatedStorage.ex.GetServerList
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteFunction ReplicatedStorage.ex.AdminModeration
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteFunction ReplicatedStorage.ex.LuaHttpProxy
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteFunction ReplicatedStorage.ex.LuaTextFilter
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteFunction ReplicatedStorage.ex.MedalAdminAction
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteEvent ReplicatedStorage.ex.InventoryPacketEvent
13:05:37 -- [PB PIPELINE V2] REMOTE RemoteEvent ReplicatedStorage.ex.WeaponDropSwap
13:05:37 -- [PB PIPELINE V2] remoteCount=10
13:05:37 -- [PB PIPELINE V2] targets=187
13:05:37 -- [PB PIPELINE V2] needles=AdminModifiers,adminModifiers,RapidFire,rapidFire,InfAmmo,infAmmo,NoSpread,noSpread,NoSpreadRound,AllAdminMods,SV_ADMIN_SYNC,ReadAdminSync,RoundNoSpreadVoteActive,SendNoSpreadVote,IsNoSpread,ExecutePrimaryFire,PrimaryAttack,SendWeaponAction,WriteClientWeaponAction,ReadClientWeaponAction,WriteServerWeaponAction,ReadServerWeaponAction,OP_CL_WEAPON_ACTION,SV_WEAPON_ACTION,FireRate,fireRate,NextFire,nextFire,FireCooldown,FireDelay,LastFire,CanFire,ClipSize,ReserveAmmo,EquippedItem.Ammo,Ammo,ammo,Reload,reload,Reloading,ReloadTime,SetAmmo,SetAttribute,OnServerEvent,OnServerInvoke,OnClientEvent,OnClientInvoke,FireServer,InvokeServer,ServerAuthority,ClientState,GameStats,InventorySync,SV_BACKPACK_SYNC,SV_FULL_PLAYER_STATE,HitNotify,ShotDirection,AimDirection
13:05:37 -- [PB PIPELINE V2] PROGRESS 1/187 Players.ink_lov2.PlayerScripts.cf reason=known-live-PlayerScripts-cf
13:05:37 -- [PB PIPELINE V2] SOURCE_MATCH Players.ink_lov2.PlayerScripts.cf bytes=871616 hits=266 shown=16
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #1 keys=RapidFire,InfAmmo,AdminModifiers range=21445-22694 ---
13:05:37 -- [PB PIPELINE V2] (val)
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
            OverrideMinDmgActive = false
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #2 keys=RapidFire,InfAmmo range=312580-313923 ---
13:05:37 -- [PB PIPELINE V2] function(a1, a2)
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

                local v1, v2, v3, v4, 
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #3 keys=adminModifiers range=332608-333708 ---
13:05:37 -- [PB PIPELINE V2] 204 (upval), dh (upval)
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

        local function Ye(a1) -- Line: 4; upvalues: u17 (upval), u2316 (upval), u1793 (upval), u
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #4 keys=RapidFire range=343822-344922 ---
13:05:37 -- [PB PIPELINE V2]                                        dispatch = if FireRate then 30 else 29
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
                                        dispatch = if not u1645(EquippedItem.Id) th
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #5 keys=InfAmmo range=347527-348627 ---
13:05:37 -- [PB PIPELINE V2]    u1430 = v44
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
                                    if dispatc
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #6 keys=InfAmmo range=366013-367113 ---
13:05:37 -- [PB PIPELINE V2]                          dispatch = if not (0 < v55.ClipSize) then 127 else 115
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
                    
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #7 keys=InfAmmo range=367795-368895 ---
13:05:37 -- [PB PIPELINE V2]    elseif dispatch < 125 then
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
                                    e
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #8 keys=InfAmmo range=415345-416445 ---
13:05:37 -- [PB PIPELINE V2]  = 306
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
                   
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #9 keys=InfAmmo range=476301-477401 ---
13:05:37 -- [PB PIPELINE V2] patch = 559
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
   
13:05:37 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #10 keys=RapidFire range=517690-518790 ---
13:05:37 -- [PB PIPELINE V2]                  elseif dispatch < 33 then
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
                                        
13:05:37 -- [PB PIPELINE V2] HITS_TRUNCATED Players.ink_lov2.PlayerScripts.cf omittedAtLeast=250
13:05:37 -- [PB PIPELINE V2] PROGRESS 2/187 Players.ink_lov2.PlayerScripts.dg reason=known-live-PlayerScripts-dg
13:05:38 -- [PB PIPELINE V2] SOURCE_MATCH Players.ink_lov2.PlayerScripts.dg bytes=454028 hits=140 shown=16
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #1 keys=AllAdminMods range=68373-70291 ---
13:05:38 -- [PB PIPELINE V2] me = "RAPIDFIRE"},
        {bit = 4, name = "UNHITABLE"},
        {bit = 8, name = "ALWAYS RESOLVE"},
        {bit = 16, name = "INF WALLBANG"},
        {bit = 32, name = "INF AMMO"},
        {bit = 64, name = "X2 BHOP"},
        {bit = 128, name = "FPV HE"},
    }

    local function XM() -- Line: 4; upvalues: LocalPlayer (upval), u921 (val), u1070 (val), TextLabel_5 (val)
        local v1 = workspace:GetAttribute("AllAdminMods") or 0
        local Attribute = LocalPlayer:GetAttribute("AdminMods")
        local v2 = bit32.bor(LocalPlayer:GetAttribute("EffectiveMods") or 0, v1, Attribute or 0)

        if v2 == 0 then
            u921.Visible = false
            return
        end

        local v3 = {}

        for i, j in u1070 do
            if bit32.band(v2, j.bit) ~= 0 then
                table.insert(v3, j.name)
            end
        end

        if not (#v3 > 0) then
            u921.Visible = false
            return
        end

        TextLabel_5.Text = table.concat(v3, "  â€¢  ")
        u921.Visible = true
    end

    ;(LocalPlayer:GetAttributeChangedSignal("EffectiveMods")):Connect(XM)
    ;(LocalPlayer:GetAttributeChangedSignal("AdminMods")):Connect(XM)
    ;(workspace:GetAttributeChangedSignal("AllAdminMods")):Connect(XM)
    XM()

    local Frame_5 = Instance.new("Frame")
    Frame_5.Name = "PlantProgressFrame"
    Frame_5.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Frame_5.BackgroundTransparency = 0.35
    Frame_5.Position = UDim2.fromScale(0.5, 0.72)
    Frame_5.Size = UDim2.fromOffset(260, 26)
    Frame_5.Visible = false
    Frame_5.ZIndex = 50
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0.2, 0)
    UICorner_2.Parent = Frame_5
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 120, 50)
    UIStroke.Thickness = 1.5
    UIStroke.P
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #2 keys=NoSpread range=448032-450328 ---
13:05:38 -- [PB PIPELINE V2]                u11.MouseBehavior = Enum.MouseBehavior.LockCenter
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
        u271.Text =
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #3 keys=RoundNoSpreadVoteActive range=450941-454028 ---
13:05:38 -- [PB PIPELINE V2]    {Position = UDim2.fromScale(0.015, 0.5)}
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
13:05:38 -- [PB PIPELINE V2] HITS_TRUNCATED Players.ink_lov2.PlayerScripts.dg omittedAtLeast=124
13:05:38 -- [PB PIPELINE V2] PROGRESS 3/187 Players.ink_lov2.PlayerScripts.cz reason=known-live-PlayerScripts-cz
13:05:38 -- [PB PIPELINE V2] SOURCE_MATCH Players.ink_lov2.PlayerScripts.cz bytes=181065 hits=11 shown=11
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #1 keys=SetAttribute range=5326-6426 ---
13:05:38 -- [PB PIPELINE V2] n
                a6(u91)
            end
        end,
        Get = function() -- Line: 4; upvalues: u91 (ref)
            return u91
        end,
        Instance = v1,
    }
end

local u190 = nil

local function OJ(a1)
    -- Line: 4
    -- upvalues: u116 (ref), LocalPlayer (val), u146 (ref), u148 (ref), u16 (val), TouchEnabled (val), u190 (ref)
    -- upvalues: u23 (val), u149 (ref)
    u116 = a1
    LocalPlayer:SetAttribute("IsAdminPanelOpen", a1)

    if u146 then
        u148.Visible = a1
        u148.Modal = a1
    end

    if a1 then
        u16.MouseIconEnabled = true
        u16.MouseBehavior = Enum.MouseBehavior.Default

        if not TouchEnabled and not u190 then
            u190 = u23.RenderStepped:Connect(function()
                -- Line: 4
                -- upvalues: u146 (upval), u149 (upval), u148 (upval), u16 (upval)
                if u146 and u149.Visible then
                    u148.Visible = true
                    u148.Modal = true
                    u16.MouseIconEnabled = true
                    u16.MouseBehavior = Enum.MouseBehavior.Default
         
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #2 keys=OnClientEvent range=43533-44633 ---
13:05:38 -- [PB PIPELINE V2]     u107()
    end

    local function Ov(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: u4 (ref), SharedEngine (upval)
        local v1 = a1 + a2 * a3

        if not u4 then
            u4 = require(SharedEngine:WaitForChild("av"))
        end

        if u4 and u4.ShowServerShot then
            local v2 = if not a4 then nil else a5
            u4.ShowServerShot(a1, v1, a6, v2, a7)
        end
    end

    u78.OnClientEvent:Connect(function(a1)
        -- Line: 4
        -- upvalues: SV_VISUALIZER_LAGCOMP (upval), u105 (upval), u108 (upval), u116 (val), OH (val), u27 (val)
        -- upvalues: u20 (val), Ot (val), u117 (val), u118 (val), u115 (val), u19 (val), SV_VISUALIZER_HITBOXES (upval)
        -- upvalues: u104 (upval), u1 (val), OL (val), u9 (val), u13 (val), u0 (val)
        if typeof(a1) == "buffer" then
            local v1 = buffer.len(a1)

            if not (v1 < 2) then
                local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
                v1 = buffer.readu8(a1, 0)

                if v1 ~= SV_VISUALIZER_LAGCOMP then
           
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #3 keys=OnClientEvent range=53040-54140 ---
13:05:38 -- [PB PIPELINE V2]                             end
                            end
                        end
                    end

                    if v9 > 0 then
                        workspace:BulkMoveTo(u117, u118, Enum.BulkMoveMode.FireCFrameChanged)
                        table.clear(u117)
                        table.clear(u118)
                    end
                end
            end
        end
    end)

    u92.OnClientEvent:Connect(function(a1)
        -- Line: 4
        -- upvalues: SV_VISUALIZER_LAGCOMP (upval), u105 (upval), u108 (upval), OH (val), u27 (val), u20 (val), Oh (val)
        -- upvalues: SV_VISUALIZER_BULLET (upval), u104 (upval), u4 (ref), SharedEngine (upval)
        if typeof(a1) == "buffer" then
            local v1 = buffer.len(a1)

            if not (v1 < 2) then
                local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
                v1 = buffer.readu8(a1, 0)

                if v1 ~= SV_VISUALIZER_LAGCOMP then
                    local v13, v14, v15

                    if (buffer.len(a1)) < 44 or v1 ~= SV_VISUALIZER_BULLET or not u104 then
   
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #4 keys=ammo range=60893-61993 ---
13:05:38 -- [PB PIPELINE V2] , u107 (ref), u173 (ref), u174 (ref), u175 (ref), u149 (ref), OJ (val)
    -- upvalues: u176 (ref), u177 (ref)
    local u0 = {
        {id = 2, bit = 1, name = "nospread"},
        {id = 3, bit = 2, name = "rapid fire"},
        {id = 4, bit = 4, name = "unhitable hitboxes"},
        {id = 5, bit = 8, name = "always resolve"},
        {id = 6, bit = 16, name = "inf wallbang"},
        {id = 7, bit = 32, name = "inf ammo"},
        {id = 8, bit = 64, name = "x2 bhop"},
        {id = 9, bit = 128, name = "fpv he"},
        {id = 26, bit = 256, name = "noclip"},
        {id = 28, bit = 512, name = "friendly fire"},
        {id = 29, bit = 1024, name = "minify"},
    }
    local u12 = LocalPlayer
    local u13 = {}
    local u14 = {}
    local u15_2 = {}
    local u16 = nil
    local u17 = nil
    local u18 = nil
    local u19 = nil
    local u20 = nil
    local u21 = nil
    local u22_2 = nil
    local u23 = nil

    local function Ob(a1) -- Line: 4
        local v1 = a1:GetAttribute("Health") or 0

        if not (a1:GetAttribute("IsDead") == true) and not (v1 <= 0) then
            lo
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #5 keys=AllAdminMods range=70878-71978 ---
13:05:38 -- [PB PIPELINE V2] lor = Color3.fromRGB(40, 40, 40)
        u22_2.Text = "kill (none)"
    end

    u184 = OL

    local function OV()
        -- Line: 4
        -- upvalues: u146 (upval), u12 (ref), u0 (val), u15_2 (val), u16 (ref), LocalPlayer (upval), u108 (upval)
        local v1, v2

        if not u146 then
            return
        end

        local v3 = 0

        if u12 == "all" then
            v3 = workspace:GetAttribute("AllAdminMods") or 0
        elseif typeof(u12) == "Instance" and u12:IsA("Player") then
            v3 = u12:GetAttribute("AdminMods") or 0
        end

        local v4 = u0
        local v5 = nil
        local v6 = nil

        for i, j in v4, v5, v6 do
            v1 = u15_2[j.id]

            if v1 and v1.Set then
                v2 = bit32.band(v3, j.bit) ~= 0

                if j.id == 26 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribute("AdminNoclip") == true
                end

                if j.id == 29 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribut
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #6 keys=AllAdminMods range=95340-96440 ---
13:05:38 -- [PB PIPELINE V2]      u15.PlayerRemoving:Connect(v5)

        u15.ChildAdded:Connect(function(a1) -- Line: 4; upvalues: OZ (upval)
            if a1:IsA("Player") then
                OZ(a1)
            end
        end)

        u15.ChildRemoved:Connect(function(a1) -- Line: 4; upvalues: OP (upval)
            if a1:IsA("Player") then
                OP(a1)
            end
        end)

        ;(workspace:GetAttributeChangedSignal("AllAdminMods")):Connect(function()
            -- Line: 4
            -- upvalues: u12 (upval), OV (upval)
            if u12 == "all" then
                OV()
            end
        end)

        Op(LocalPlayer)
    end
end)()

local function Oq_3()
    -- Line: 4
    -- upvalues: u180 (ref), RobotoMono (val), u169 (ref), u55 (val), u48 (val), Name (val), u108 (ref), u41 (val)
    function u180()
        -- Line: 4
        -- upvalues: RobotoMono (upval), u169 (upval), u55 (upval), u48 (upval), Name (upval), u108 (upval), u41 (upval)
        local TextButton_5, v1, v2
        local u611 = 0
        local u605 = 10
        local TextLabel_2 = Instance.new("TextLabel")
  
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #7 keys=InvokeServer range=175009-179010 ---
13:05:38 -- [PB PIPELINE V2]      else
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
                    if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

                if not u24 then
                    u223.Text = "MedalAdminAction remote missing"
                    return
                end

                u223.Text = "Loading..."
                task.spawn(function() -- Line: 4; upvalues: u24 (val), u7 (val), OV (upval), u223 (upval)
                    local success, err = pcall(u24.InvokeServer, u24, "get", u7)

                    if success then
                        OV(err)
                        return
                    end

                    u223.Text = "Invoke error"
                end)

                return
            end

            u223.Text = "Invalid UserId"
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

            task.spawn(function() -- Line: 4; upvalues: u18 (val), u1 (upval), OV (upval)
                local success, err = pcall(u18.InvokeServer, u18, "revoke_star", u1)

                if success then
                    OV(err)
                end
            end)
        end)

        local function OK()
            -- Line: 4
            -- upvalues: u112 (val), u15 (upval), u55 (upval), u57 (val), u22 (upval), u223 (val), OV (val)
            for i, j in u112:GetChildren() do
                if j:IsA("TextButton") then
                    j:Destroy()
                end
            end

            for k, n in u15:GetPlayers() do
                (u55.create(
                    "TextButton",
                    {
                        BackgroundTransparency = 0,
                        TextSize
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #8 keys=InvokeServer range=180161-181065 ---
13:05:38 -- [PB PIPELINE V2] eFunction") then nil else MedalAdminAction

                    if not u23 then
                        u223.Text = "MedalAdminAction remote missing"
                        return
                    end

                    u223.Text = "Loading..."
                    task.spawn(function() -- Line: 4; upvalues: u23 (val), UserId (val), OV (upval), u223 (upval)
                        local success, err = pcall(u23.InvokeServer, u23, "get", UserId)

                        if success then
                            OV(err)
                            return
                        end

                        u223.Text = "Invoke error"
                    end)
                end)
            end
        end

        u15.PlayerAdded:Connect(OK)
        u15.PlayerRemoving:Connect(OK)
        OK()
    end

    if u161 and not u161:FindFirstChild("SearchRow") then
        u182()
    end
end)()
13:05:38 -- [PB PIPELINE V2] PROGRESS 4/187 Players.ink_lov2.PlayerScripts.cn reason=known-live-PlayerScripts-cn
13:05:38 -- [PB PIPELINE V2] PROGRESS 5/187 Players.ink_lov2.PlayerScripts.ac reason=known-live-PlayerScripts-ac
13:05:38 -- [PB PIPELINE V2] SOURCE_MATCH Players.ink_lov2.PlayerScripts.ac bytes=4831 hits=1 shown=1
13:05:38 -- [PB PIPELINE V2] --- CONTEXT Players.ink_lov2.PlayerScripts.ac #1 keys=reload range=4354-4831 ---
13:05:38 -- [PB PIPELINE V2] "rbxassetid://98690031947493",
    "rbxassetid://99221085399458",
    "rbxassetid://99302422432592",
}

task.spawn(function() -- Line: 4; upvalues: u16 (val), u15 (val)
    local v1
    local v2 = table.create(12)
    local v3 = #u16

    for i = 1, v3, 12 do
        table.clear(v2)

        v1 = math.min(i + 12 - 1, #u16)

        for j = i, v1 do
            table.insert(v2, u16[j])
        end

        pcall(u15.PreloadAsync, u15, v2)
        task.wait(0.05)
    end
end)
13:05:38 -- [PB PIPELINE V2] PROGRESS 6/187 Players.ink_lov2.PlayerScripts.ax reason=known-live-PlayerScripts-ax
13:05:38 -- [PB PIPELINE V2] PROGRESS 7/187 Players.ink_lov2.PlayerScripts.bx reason=known-live-PlayerScripts-bx
13:05:38 -- [PB PIPELINE V2] PROGRESS 8/187 StarterPlayer.StarterPlayerScripts.cf reason=known-template-cf
13:05:38 -- [PB PIPELINE V2] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.cf bytes=871620 hits=266 shown=16
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #1 keys=RapidFire,InfAmmo,AdminModifiers range=21449-22698 ---
13:05:38 -- [PB PIPELINE V2] (val)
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
            OverrideMinDmgActive = false
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #2 keys=RapidFire,InfAmmo range=312584-313927 ---
13:05:38 -- [PB PIPELINE V2] function(a1, a2)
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

                local v1, v2, v3, v4, 
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #3 keys=adminModifiers range=332612-333712 ---
13:05:38 -- [PB PIPELINE V2] 204 (upval), dh (upval)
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

        local function Ye(a1) -- Line: 4; upvalues: u17 (upval), u2316 (upval), u1793 (upval), u
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #4 keys=RapidFire range=343826-344926 ---
13:05:38 -- [PB PIPELINE V2]                                        dispatch = if FireRate then 30 else 29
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
                                        dispatch = if not u1645(EquippedItem.Id) th
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #5 keys=InfAmmo range=347531-348631 ---
13:05:38 -- [PB PIPELINE V2]    u1430 = v44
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
                                    if dispatc
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #6 keys=InfAmmo range=366017-367117 ---
13:05:38 -- [PB PIPELINE V2]                          dispatch = if not (0 < v55.ClipSize) then 127 else 115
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
                    
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #7 keys=InfAmmo range=367799-368899 ---
13:05:38 -- [PB PIPELINE V2]    elseif dispatch < 125 then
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
                                    e
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #8 keys=InfAmmo range=415349-416449 ---
13:05:38 -- [PB PIPELINE V2]  = 306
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
                   
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #9 keys=InfAmmo range=476305-477405 ---
13:05:38 -- [PB PIPELINE V2] patch = 559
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
   
13:05:38 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #10 keys=RapidFire range=517694-518794 ---
13:05:38 -- [PB PIPELINE V2]                  elseif dispatch < 33 then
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
                                        
13:05:38 -- [PB PIPELINE V2] HITS_TRUNCATED StarterPlayer.StarterPlayerScripts.cf omittedAtLeast=250
13:05:38 -- [PB PIPELINE V2] PROGRESS 9/187 StarterPlayer.StarterPlayerScripts.dg reason=known-template-dg
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.dg bytes=454032 hits=140 shown=16
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #1 keys=AllAdminMods range=68377-70295 ---
13:05:39 -- [PB PIPELINE V2] me = "RAPIDFIRE"},
        {bit = 4, name = "UNHITABLE"},
        {bit = 8, name = "ALWAYS RESOLVE"},
        {bit = 16, name = "INF WALLBANG"},
        {bit = 32, name = "INF AMMO"},
        {bit = 64, name = "X2 BHOP"},
        {bit = 128, name = "FPV HE"},
    }

    local function XM() -- Line: 4; upvalues: LocalPlayer (upval), u921 (val), u1070 (val), TextLabel_5 (val)
        local v1 = workspace:GetAttribute("AllAdminMods") or 0
        local Attribute = LocalPlayer:GetAttribute("AdminMods")
        local v2 = bit32.bor(LocalPlayer:GetAttribute("EffectiveMods") or 0, v1, Attribute or 0)

        if v2 == 0 then
            u921.Visible = false
            return
        end

        local v3 = {}

        for i, j in u1070 do
            if bit32.band(v2, j.bit) ~= 0 then
                table.insert(v3, j.name)
            end
        end

        if not (#v3 > 0) then
            u921.Visible = false
            return
        end

        TextLabel_5.Text = table.concat(v3, "  â€¢  ")
        u921.Visible = true
    end

    ;(LocalPlayer:GetAttributeChangedSignal("EffectiveMods")):Connect(XM)
    ;(LocalPlayer:GetAttributeChangedSignal("AdminMods")):Connect(XM)
    ;(workspace:GetAttributeChangedSignal("AllAdminMods")):Connect(XM)
    XM()

    local Frame_5 = Instance.new("Frame")
    Frame_5.Name = "PlantProgressFrame"
    Frame_5.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Frame_5.BackgroundTransparency = 0.35
    Frame_5.Position = UDim2.fromScale(0.5, 0.72)
    Frame_5.Size = UDim2.fromOffset(260, 26)
    Frame_5.Visible = false
    Frame_5.ZIndex = 50
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0.2, 0)
    UICorner_2.Parent = Frame_5
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(255, 120, 50)
    UIStroke.Thickness = 1.5
    UIStroke.P
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #2 keys=NoSpread range=448036-450332 ---
13:05:39 -- [PB PIPELINE V2]                u11.MouseBehavior = Enum.MouseBehavior.LockCenter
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
        u271.Text =
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #3 keys=RoundNoSpreadVoteActive range=450945-454032 ---
13:05:39 -- [PB PIPELINE V2]    {Position = UDim2.fromScale(0.015, 0.5)}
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
13:05:39 -- [PB PIPELINE V2] HITS_TRUNCATED StarterPlayer.StarterPlayerScripts.dg omittedAtLeast=124
13:05:39 -- [PB PIPELINE V2] PROGRESS 10/187 StarterPlayer.StarterPlayerScripts.cz reason=known-template-cz
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.cz bytes=181069 hits=11 shown=11
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #1 keys=SetAttribute range=5330-6430 ---
13:05:39 -- [PB PIPELINE V2] n
                a6(u91)
            end
        end,
        Get = function() -- Line: 4; upvalues: u91 (ref)
            return u91
        end,
        Instance = v1,
    }
end

local u190 = nil

local function OJ(a1)
    -- Line: 4
    -- upvalues: u116 (ref), LocalPlayer (val), u146 (ref), u148 (ref), u16 (val), TouchEnabled (val), u190 (ref)
    -- upvalues: u23 (val), u149 (ref)
    u116 = a1
    LocalPlayer:SetAttribute("IsAdminPanelOpen", a1)

    if u146 then
        u148.Visible = a1
        u148.Modal = a1
    end

    if a1 then
        u16.MouseIconEnabled = true
        u16.MouseBehavior = Enum.MouseBehavior.Default

        if not TouchEnabled and not u190 then
            u190 = u23.RenderStepped:Connect(function()
                -- Line: 4
                -- upvalues: u146 (upval), u149 (upval), u148 (upval), u16 (upval)
                if u146 and u149.Visible then
                    u148.Visible = true
                    u148.Modal = true
                    u16.MouseIconEnabled = true
                    u16.MouseBehavior = Enum.MouseBehavior.Default
         
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #2 keys=OnClientEvent range=43537-44637 ---
13:05:39 -- [PB PIPELINE V2]     u107()
    end

    local function Ov(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: u4 (ref), SharedEngine (upval)
        local v1 = a1 + a2 * a3

        if not u4 then
            u4 = require(SharedEngine:WaitForChild("av"))
        end

        if u4 and u4.ShowServerShot then
            local v2 = if not a4 then nil else a5
            u4.ShowServerShot(a1, v1, a6, v2, a7)
        end
    end

    u78.OnClientEvent:Connect(function(a1)
        -- Line: 4
        -- upvalues: SV_VISUALIZER_LAGCOMP (upval), u105 (upval), u108 (upval), u116 (val), OH (val), u27 (val)
        -- upvalues: u20 (val), Ot (val), u117 (val), u118 (val), u115 (val), u19 (val), SV_VISUALIZER_HITBOXES (upval)
        -- upvalues: u104 (upval), u1 (val), OL (val), u9 (val), u13 (val), u0 (val)
        if typeof(a1) == "buffer" then
            local v1 = buffer.len(a1)

            if not (v1 < 2) then
                local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
                v1 = buffer.readu8(a1, 0)

                if v1 ~= SV_VISUALIZER_LAGCOMP then
           
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #3 keys=OnClientEvent range=53044-54144 ---
13:05:39 -- [PB PIPELINE V2]                             end
                            end
                        end
                    end

                    if v9 > 0 then
                        workspace:BulkMoveTo(u117, u118, Enum.BulkMoveMode.FireCFrameChanged)
                        table.clear(u117)
                        table.clear(u118)
                    end
                end
            end
        end
    end)

    u92.OnClientEvent:Connect(function(a1)
        -- Line: 4
        -- upvalues: SV_VISUALIZER_LAGCOMP (upval), u105 (upval), u108 (upval), OH (val), u27 (val), u20 (val), Oh (val)
        -- upvalues: SV_VISUALIZER_BULLET (upval), u104 (upval), u4 (ref), SharedEngine (upval)
        if typeof(a1) == "buffer" then
            local v1 = buffer.len(a1)

            if not (v1 < 2) then
                local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
                v1 = buffer.readu8(a1, 0)

                if v1 ~= SV_VISUALIZER_LAGCOMP then
                    local v13, v14, v15

                    if (buffer.len(a1)) < 44 or v1 ~= SV_VISUALIZER_BULLET or not u104 then
   
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #4 keys=ammo range=60897-61997 ---
13:05:39 -- [PB PIPELINE V2] , u107 (ref), u173 (ref), u174 (ref), u175 (ref), u149 (ref), OJ (val)
    -- upvalues: u176 (ref), u177 (ref)
    local u0 = {
        {id = 2, bit = 1, name = "nospread"},
        {id = 3, bit = 2, name = "rapid fire"},
        {id = 4, bit = 4, name = "unhitable hitboxes"},
        {id = 5, bit = 8, name = "always resolve"},
        {id = 6, bit = 16, name = "inf wallbang"},
        {id = 7, bit = 32, name = "inf ammo"},
        {id = 8, bit = 64, name = "x2 bhop"},
        {id = 9, bit = 128, name = "fpv he"},
        {id = 26, bit = 256, name = "noclip"},
        {id = 28, bit = 512, name = "friendly fire"},
        {id = 29, bit = 1024, name = "minify"},
    }
    local u12 = LocalPlayer
    local u13 = {}
    local u14 = {}
    local u15_2 = {}
    local u16 = nil
    local u17 = nil
    local u18 = nil
    local u19 = nil
    local u20 = nil
    local u21 = nil
    local u22_2 = nil
    local u23 = nil

    local function Ob(a1) -- Line: 4
        local v1 = a1:GetAttribute("Health") or 0

        if not (a1:GetAttribute("IsDead") == true) and not (v1 <= 0) then
            lo
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #5 keys=AllAdminMods range=70882-71982 ---
13:05:39 -- [PB PIPELINE V2] lor = Color3.fromRGB(40, 40, 40)
        u22_2.Text = "kill (none)"
    end

    u184 = OL

    local function OV()
        -- Line: 4
        -- upvalues: u146 (upval), u12 (ref), u0 (val), u15_2 (val), u16 (ref), LocalPlayer (upval), u108 (upval)
        local v1, v2

        if not u146 then
            return
        end

        local v3 = 0

        if u12 == "all" then
            v3 = workspace:GetAttribute("AllAdminMods") or 0
        elseif typeof(u12) == "Instance" and u12:IsA("Player") then
            v3 = u12:GetAttribute("AdminMods") or 0
        end

        local v4 = u0
        local v5 = nil
        local v6 = nil

        for i, j in v4, v5, v6 do
            v1 = u15_2[j.id]

            if v1 and v1.Set then
                v2 = bit32.band(v3, j.bit) ~= 0

                if j.id == 26 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribute("AdminNoclip") == true
                end

                if j.id == 29 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribut
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #6 keys=AllAdminMods range=95344-96444 ---
13:05:39 -- [PB PIPELINE V2]      u15.PlayerRemoving:Connect(v5)

        u15.ChildAdded:Connect(function(a1) -- Line: 4; upvalues: OZ (upval)
            if a1:IsA("Player") then
                OZ(a1)
            end
        end)

        u15.ChildRemoved:Connect(function(a1) -- Line: 4; upvalues: OP (upval)
            if a1:IsA("Player") then
                OP(a1)
            end
        end)

        ;(workspace:GetAttributeChangedSignal("AllAdminMods")):Connect(function()
            -- Line: 4
            -- upvalues: u12 (upval), OV (upval)
            if u12 == "all" then
                OV()
            end
        end)

        Op(LocalPlayer)
    end
end)()

local function Oq_3()
    -- Line: 4
    -- upvalues: u180 (ref), RobotoMono (val), u169 (ref), u55 (val), u48 (val), Name (val), u108 (ref), u41 (val)
    function u180()
        -- Line: 4
        -- upvalues: RobotoMono (upval), u169 (upval), u55 (upval), u48 (upval), Name (upval), u108 (upval), u41 (upval)
        local TextButton_5, v1, v2
        local u611 = 0
        local u605 = 10
        local TextLabel_2 = Instance.new("TextLabel")
  
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #7 keys=InvokeServer range=175013-179014 ---
13:05:39 -- [PB PIPELINE V2]      else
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
                    if not MedalAdminAction:IsA("RemoteFunction") then nil else MedalAdminAction

                if not u24 then
                    u223.Text = "MedalAdminAction remote missing"
                    return
                end

                u223.Text = "Loading..."
                task.spawn(function() -- Line: 4; upvalues: u24 (val), u7 (val), OV (upval), u223 (upval)
                    local success, err = pcall(u24.InvokeServer, u24, "get", u7)

                    if success then
                        OV(err)
                        return
                    end

                    u223.Text = "Invoke error"
                end)

                return
            end

            u223.Text = "Invalid UserId"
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

            task.spawn(function() -- Line: 4; upvalues: u18 (val), u1 (upval), OV (upval)
                local success, err = pcall(u18.InvokeServer, u18, "revoke_star", u1)

                if success then
                    OV(err)
                end
            end)
        end)

        local function OK()
            -- Line: 4
            -- upvalues: u112 (val), u15 (upval), u55 (upval), u57 (val), u22 (upval), u223 (val), OV (val)
            for i, j in u112:GetChildren() do
                if j:IsA("TextButton") then
                    j:Destroy()
                end
            end

            for k, n in u15:GetPlayers() do
                (u55.create(
                    "TextButton",
                    {
                        BackgroundTransparency = 0,
                        TextSize
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #8 keys=InvokeServer range=180165-181069 ---
13:05:39 -- [PB PIPELINE V2] eFunction") then nil else MedalAdminAction

                    if not u23 then
                        u223.Text = "MedalAdminAction remote missing"
                        return
                    end

                    u223.Text = "Loading..."
                    task.spawn(function() -- Line: 4; upvalues: u23 (val), UserId (val), OV (upval), u223 (upval)
                        local success, err = pcall(u23.InvokeServer, u23, "get", UserId)

                        if success then
                            OV(err)
                            return
                        end

                        u223.Text = "Invoke error"
                    end)
                end)
            end
        end

        u15.PlayerAdded:Connect(OK)
        u15.PlayerRemoving:Connect(OK)
        OK()
    end

    if u161 and not u161:FindFirstChild("SearchRow") then
        u182()
    end
end)()
13:05:39 -- [PB PIPELINE V2] PROGRESS 11/187 StarterPlayer.StarterPlayerScripts.cn reason=known-template-cn
13:05:39 -- [PB PIPELINE V2] PROGRESS 12/187 StarterPlayer.StarterPlayerScripts.ac reason=known-template-ac
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.ac bytes=4835 hits=1 shown=1
13:05:39 -- [PB PIPELINE V2] --- CONTEXT StarterPlayer.StarterPlayerScripts.ac #1 keys=reload range=4358-4835 ---
13:05:39 -- [PB PIPELINE V2] "rbxassetid://98690031947493",
    "rbxassetid://99221085399458",
    "rbxassetid://99302422432592",
}

task.spawn(function() -- Line: 4; upvalues: u16 (val), u15 (val)
    local v1
    local v2 = table.create(12)
    local v3 = #u16

    for i = 1, v3, 12 do
        table.clear(v2)

        v1 = math.min(i + 12 - 1, #u16)

        for j = i, v1 do
            table.insert(v2, u16[j])
        end

        pcall(u15.PreloadAsync, u15, v2)
        task.wait(0.05)
    end
end)
13:05:39 -- [PB PIPELINE V2] PROGRESS 13/187 StarterPlayer.StarterPlayerScripts.ax reason=known-template-ax
13:05:39 -- [PB PIPELINE V2] PROGRESS 14/187 StarterPlayer.StarterPlayerScripts.bx reason=known-template-bx
13:05:39 -- [PB PIPELINE V2] PROGRESS 15/187 ReplicatedStorage.SharedEngine.bb.er reason=known-engine-bb.er
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.bb.er bytes=97605 hits=16 shown=16
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #1 keys=adminModifiers range=3949-5262 ---
13:05:39 -- [PB PIPELINE V2] d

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
       
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #2 keys=adminModifiers range=12087-14472 ---
13:05:39 -- [PB PIPELINE V2] 1))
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
                      
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #3 keys=adminModifiers range=15012-16319 ---
13:05:39 -- [PB PIPELINE V2] n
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
                        
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #4 keys=adminModifiers,NoSpread range=17780-20264 ---
13:05:39 -- [PB PIPELINE V2]            if not (0 < (a16.PenetrationPower or 0)) then 37 else 28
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
            elseif dispatch <
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #5 keys=adminModifiers range=26258-27536 ---
13:05:39 -- [PB PIPELINE V2]  77 else 76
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
                                    
13:05:39 -- [PB PIPELINE V2] PROGRESS 16/187 ReplicatedStorage.SharedEngine.p.ce.w reason=known-engine-p.ce.w
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.p.ce.w bytes=132091 hits=91 shown=16
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.p.ce.w #1 keys=AdminModifiers,NoSpread,NoSpreadRound range=12666-14036 ---
13:05:39 -- [PB PIPELINE V2] a1, a2) -- Line: 4; upvalues: u188 (val)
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

function u122.set_clantag(a1, a2, a3) -- Line: 4; upvalues: Clant
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.p.ce.w #2 keys=ClipSize,FireRate,Ammo range=28031-31416 ---
13:05:39 -- [PB PIPELINE V2] not v1 then
        return {
            name = id or "Unknown",
            id = id or "Unknown",
            damage = 50,
            armor_penetration = 1.5,
            armor_pen = 1.5,
            fire_rate = 0.25,
            can_double_tap = true,
            clip_size = 10,
            penetration_power = 1,
            50,
            1.5,
            0.25,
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
        en
13:05:39 -- [PB PIPELINE V2] HITS_TRUNCATED ReplicatedStorage.SharedEngine.p.ce.w omittedAtLeast=75
13:05:39 -- [PB PIPELINE V2] PROGRESS 17/187 ReplicatedStorage.SharedEngine.ff reason=known-engine-ff
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.ff bytes=23826 hits=4 shown=4
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.ff #1 keys=IsNoSpread range=17649-18751 ---
13:05:39 -- [PB PIPELINE V2] if v5 and v14 > 0 and v12 and not v1 and not v6 and CurrentCamera then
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
                    v10 = if not v15 then math.max(v8 - v7, 0) *
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.ff #2 keys=IsNoSpread range=21800-22902 ---
13:05:39 -- [PB PIPELINE V2] im2.new(0.5, -Gap_2 - v7, 0.5, 0)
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
                        + ((Weapons.CrosshairMinDistance o
13:05:39 -- [PB PIPELINE V2] PROGRESS 18/187 ReplicatedStorage.SharedEngine.fh reason=known-engine-fh
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.fh bytes=15262 hits=1 shown=1
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.fh #1 keys=FireRate range=8940-10040 ---
13:05:39 -- [PB PIPELINE V2] artBullet), 0, 1)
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
            v5 = clamp(a4 / max(v3 * 0.34, 4), 
13:05:39 -- [PB PIPELINE V2] PROGRESS 19/187 ReplicatedStorage.SharedEngine.db reason=known-engine-db
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.db bytes=34373 hits=32 shown=16
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.db #1 keys=OP_CL_WEAPON_ACTION,SV_ADMIN_SYNC range=1507-3298 ---
13:05:39 -- [PB PIPELINE V2] COUT = Enums.WEAPON_SCOUT
local WEAPON_HE = Enums.WEAPON_HE
local WEAPON_MOLOTOV = Enums.WEAPON_MOLOTOV
local WEAPON_ZEUS = Enums.WEAPON_ZEUS
local WEAPON_C4 = Enums.WEAPON_C4
local ID_TO_WEAPON = Enums.ID_TO_WEAPON
local WEAPON_TO_ID = Enums.WEAPON_TO_ID
local MAP_ID_TO_ENUM = Enums.MAP_ID_TO_ENUM
local MAP_ENUM_TO_ID = Enums.MAP_ENUM_TO_ID
local OP_CL_INPUT = OP.OP_CL_INPUT
local OP_CL_EQUIP = OP.OP_CL_EQUIP
local OP_CL_WEAPON_ACTION = OP.OP_CL_WEAPON_ACTION
local OP_CL_WORLD_SYNC = OP.OP_CL_WORLD_SYNC
local OP_CL_READY = OP.OP_CL_READY
local OP_CL_MOVE_CONFIG = OP.OP_CL_MOVE_CONFIG
local OP_CL_SELECT_TEAM = OP.OP_CL_SELECT_TEAM
local OP_CL_BUY = OP.OP_CL_BUY
local OP_CL_SAVE_CONFIG = OP.OP_CL_SAVE_CONFIG
local OP_CL_LOAD_CONFIG = OP.OP_CL_LOAD_CONFIG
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
local OP_SV_CONFIG_RESPONSE = OP.OP_SV_C
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.db #2 keys=WriteClientWeaponAction range=5491-6591 ---
13:05:39 -- [PB PIPELINE V2] EQUIP)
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
     
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.db #3 keys=WriteClientWeaponAction,ReadClientWeaponAction,WriteServerWeaponAction,ReadServerWeaponAction range=19138-20363 ---
13:05:39 -- [PB PIPELINE V2] ild("Unreliable", 5)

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
            Wr
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.db #4 keys=SV_ADMIN_SYNC,ReadAdminSync range=27764-29254 ---
13:05:39 -- [PB PIPELINE V2]   end,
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
          
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.db #5 keys=WriteServerWeaponAction,ReadServerWeaponAction,WriteClientWeaponAction,ReadClientWeaponAction range=30832-32045 ---
13:05:39 -- [PB PIPELINE V2] d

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

            if u228 and u233 the
13:05:39 -- [PB PIPELINE V2] HITS_TRUNCATED ReplicatedStorage.SharedEngine.db omittedAtLeast=16
13:05:39 -- [PB PIPELINE V2] PROGRESS 20/187 ReplicatedStorage.SharedEngine.df reason=known-engine-df
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.df bytes=12255 hits=60 shown=16
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.df #1 keys=FireServer,SendWeaponAction,WriteClientWeaponAction,SendNoSpreadVote range=1419-6273 ---
13:05:39 -- [PB PIPELINE V2]   u503 = ex:FindFirstChild("aq")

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
    -- upvalues: create (va
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.df #2 keys=OP_CL_WEAPON_ACTION range=10494-11616 ---
13:05:39 -- [PB PIPELINE V2] ing(err))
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

l
13:05:39 -- [PB PIPELINE V2] HITS_TRUNCATED ReplicatedStorage.SharedEngine.df omittedAtLeast=44
13:05:39 -- [PB PIPELINE V2] PROGRESS 21/187 ReplicatedStorage.SharedEngine.dy reason=known-engine-dy
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.dy bytes=10269 hits=10 shown=10
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.dy #1 keys=OP_CL_WEAPON_ACTION,SV_ADMIN_SYNC,SV_BACKPACK_SYNC,SV_WEAPON_ACTION,SV_FULL_PLAYER_STATE range=1-3398 ---
13:05:39 -- [PB PIPELINE V2] -- Script path: game:GetService("ReplicatedStorage").SharedEngine.dy
-- Decompile time: 4.19 ms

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
        WEAPON_TO_ID = {"Knife", "Deagle", "Scout", "HE"
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.dy #2 keys=WriteClientWeaponAction range=6699-7799 ---
13:05:39 -- [PB PIPELINE V2]  = clamp(round(if typeof(a14) ~= "number" then 0 else a14), -100, 100)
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

        if a14 == true 
13:05:39 -- [PB PIPELINE V2] PROGRESS 22/187 ReplicatedStorage.SharedEngine.eh reason=known-engine-eh
13:05:39 -- [PB PIPELINE V2] SOURCE_MATCH ReplicatedStorage.SharedEngine.eh bytes=27773 hits=106 shown=16
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #1 keys=FireRate,ClipSize range=779-2190 ---
13:05:39 -- [PB PIPELINE V2] 52609515",
    Description = "Authoritative combat knife for close-quarters engagements.",
    Grip = (new_2(0, 0, -0.6)) * Angles(0, 3.141592653589793, 0) * new_2(0, -0.1, 0.2)
        * Angles(1.5707963267948966, 1.5707963267948966, 2.792526803190927),
    IsGrenade = false,
    HandleSize = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645),
    HandleColor = nil,
    DeployTime = 0.6366,
    FireRate = 0.4,
    ReloadTime = 0,
    ReloadAmmoTime = 0,
    Damage = 25,
    HeadshotMultiplier = 1,
    ArmorRatio = 1.7,
    RangeModifier = 0.99,
    Range = 4.8,
    HitboxMultipliers = {1.2, 1, 1, 1, 1, 1, 1},
    PenetrationPower = 0,
    MaxBodyPenetrations = 1,
    BodyPenetrationModifier = 0,
    ClipSize = 0,
    ReserveAmmo = 0,
    Automatic = false,
    Speed = {17.35, 17.35},
    Spread = {0, 0},
    Recovery = {
        Duck = 0.5,
        DuckFinal = 0.5,
        Stand = 0.5,
        StandFinal = 0.5,
        TransitionStartBullet = 0,
        TransitionEndBullet = 0,
    },
    Recoil = {
        Seed = 0,
        Angle = 0,
        AngleVariance = 0,
        Magnitude = 0,
        MagnitudeVariance = 0,
    },
    Inaccuracy = {
        Duck = {0, 0},
        Stand = {0, 0},
        Jump = {0, 0},
        JumpInitial = {0, 0},
        JumpApex = {0, 0},
        Land = {0, 0},
        Ladder = {0, 0},
        Fire = {0, 0},
        Move = {0, 0},
    },
   
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #2 keys=FireRate,ClipSize range=2701-4143 ---
13:05:39 -- [PB PIPELINE V2] alIcon = "rbxassetid://130484320728025",
    Description = "High-powered semi-automatic magnum pistol with heavy recoil.",
    Grip = (new_2(0, -0.15, -0.45)) * Angles(0, 3.141592653589793, 0) * CFrame.identity
        * Angles(0, 0.3490658503988659, 0),
    IsGrenade = false,
    HandleSize = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645),
    HandleColor = nil,
    DeployTime = 0.6442,
    FireRate = 0.25,
    ReloadTime = 2.233333,
    ReloadAmmoTime = 0.883333,
    Damage = 53,
    HeadshotMultiplier = 3.9,
    ArmorRatio = 1.864,
    RangeModifier = 0.85,
    Range = 350,
    HitboxMultipliers = {3.9, 1, 1.25, 1, 1, 0.75, 0.75},
    PenetrationPower = 2,
    MaxBodyPenetrations = 2,
    BodyPenetrationModifier = 0.75,
    ClipSize = 7,
    ReserveAmmo = 35,
    Automatic = false,
    Speed = {15.962, 15.962},
    Spread = {0.0018, 0.0018},
    Recovery = {
        Duck = 0.25,
        DuckFinal = 0.25,
        Stand = 0.4,
        StandFinal = 0.4,
        TransitionStartBullet = 3,
        TransitionEndBullet = 10,
    },
    Recoil = {
        Seed = 1454,
        Angle = 0,
        AngleVariance = 60,
        Magnitude = 55,
        MagnitudeVariance = 18,
    },
    Inaccuracy = {
        Duck = {0.0018, 0.0018},
        Stand = {0.003024, 0.003024},
        Jump = {0.036495, 0.334395},
        JumpInitial = {0.493938, 0.493938},
        JumpApex = {0.298395, 0.298395},
        Land = {
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #3 keys=FireRate,ClipSize range=4906-6339 ---
13:05:39 -- [PB PIPELINE V2] 42540919110",
    Description = "Lightweight bolt-action sniper rifle with high airborne accuracy.",
    Grip = (new_2(0, -0.15, -0.55)) * Angles(0, 3.141592653589793, 0) * new_2(0.4, -0.2, 0)
        * Angles(-0.2617993877991494, 0.3490658503988659, 0),
    IsGrenade = false,
    HandleSize = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645),
    HandleColor = nil,
    DeployTime = 0.9676,
    FireRate = 1.25,
    ReloadTime = 1.885,
    ReloadAmmoTime = 1.885,
    Damage = 88,
    HeadshotMultiplier = 4,
    ArmorRatio = 1.7,
    RangeModifier = 0.98,
    Range = 1000,
    HitboxMultipliers = {4, 1, 1.25, 1, 1, 0.75, 0.75},
    PenetrationPower = 2.5,
    MaxBodyPenetrations = 3,
    BodyPenetrationModifier = 0.85,
    ClipSize = 10,
    ReserveAmmo = 90,
    Automatic = false,
    UnscopeAfterShot = true,
    Speed = {15.962, 15.962},
    Spread = {0.000252, 0.000207},
    Recovery = {
        Duck = 0.055783,
        DuckFinal = 0.055783,
        Stand = 0.142096,
        StandFinal = 0.142096,
        TransitionStartBullet = 2,
        TransitionEndBullet = 5,
    },
    Recoil = {
        Seed = 1278,
        Angle = 0,
        AngleVariance = 20,
        Magnitude = 33,
        MagnitudeVariance = 15,
    },
    Inaccuracy = {
        Duck = {0.02378, 0.000375},
        Stand = {0.04, 0.0005},
        Jump = {0.005148, 0.005148},
        JumpInitial = {0.187848, 0.187848},
        J
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #4 keys=FireRate,ClipSize range=7399-8829 ---
13:05:39 -- [PB PIPELINE V2] orizontalIcon = "rbxassetid://103622033073452",
    Description = "High-caliber automatic sniper rifle.",
    Grip = (new_2(0, -0.15, -0.55)) * Angles(0, 3.141592653589793, 0) * new_2(0.4, -0.2, 0)
        * Angles(-0.2617993877991494, 0.3490658503988659, 0),
    IsGrenade = false,
    HandleSize = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645),
    HandleColor = nil,
    DeployTime = 1,
    FireRate = 0.25,
    ReloadTime = 2.6,
    ReloadAmmoTime = 2.6,
    Damage = 80,
    HeadshotMultiplier = 4,
    ArmorRatio = 1.65,
    RangeModifier = 0.98,
    Range = 1000,
    HitboxMultipliers = {4, 1, 1.25, 1, 1, 0.75, 0.75},
    PenetrationPower = 2.5,
    MaxBodyPenetrations = 3,
    BodyPenetrationModifier = 0.85,
    ClipSize = 20,
    ReserveAmmo = 90,
    Automatic = true,
    Speed = {14.921, 8.328},
    Spread = {0.0003, 0.0003},
    Recovery = {
        Duck = 0.388808,
        DuckFinal = 0.388808,
        Stand = 0.544331,
        StandFinal = 0.544331,
        TransitionStartBullet = 2,
        TransitionEndBullet = 5,
    },
    Recoil = {
        Seed = 29908,
        Angle = 0,
        AngleVariance = 30,
        Magnitude = 30,
        MagnitudeVariance = 4,
    },
    Inaccuracy = {
        Duck = {0.01935, 0.001125},
        Stand = {0.0258, 0.0015},
        Jump = {0.15377, 0.15377},
        JumpInitial = {0.10769, 0.10769},
        JumpApex = {0, 0},
        Land = {0.0
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #5 keys=FireRate,ClipSize range=9859-11289 ---
13:05:39 -- [PB PIPELINE V2]  "rbxassetid://128322472496551",
    Description = "High-risk and high-reward bolt-action sniper rifle.",
    Grip = (new_2(0, -0.15, -0.55)) * Angles(0, 3.141592653589793, 0) * new_2(0.4, -0.2, 0)
        * Angles(-0.2617993877991494, 0.3490658503988659, 0),
    IsGrenade = false,
    HandleSize = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645),
    HandleColor = nil,
    DeployTime = 1,
    FireRate = 1.455,
    ReloadTime = 3.6,
    ReloadAmmoTime = 2,
    Damage = 115,
    HeadshotMultiplier = 4,
    ArmorRatio = 1.95,
    RangeModifier = 0.99,
    Range = 1000,
    HitboxMultipliers = {4, 1, 1.25, 1, 1, 0.75, 0.75},
    PenetrationPower = 2.5,
    MaxBodyPenetrations = 3,
    BodyPenetrationModifier = 0.85,
    ClipSize = 5,
    ReserveAmmo = 30,
    Automatic = false,
    UnscopeAfterShot = true,
    Speed = {13.88, 6.94},
    Spread = {0.0002, 0.0002},
    Recovery = {
        Duck = 0.24671,
        DuckFinal = 0.24671,
        Stand = 0.34539,
        StandFinal = 0.34539,
        TransitionStartBullet = 2,
        TransitionEndBullet = 5,
    },
    Recoil = {
        Seed = 4100,
        Angle = 0,
        AngleVariance = 20,
        Magnitude = 78,
        MagnitudeVariance = 15,
    },
    Inaccuracy = {
        Duck = {0.0606, 0.0015},
        Stand = {0.12, 0.002},
        Jump = {0.13383, 0.13383},
        JumpInitial = {0.17286, 0.17286},
        JumpApex = {0, 0},
  
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #6 keys=FireRate range=12314-13414 ---
13:05:39 -- [PB PIPELINE V2] n = "rbxassetid://82558165508334",
    Description = "Ideal pistol for Terrorists on the move.",
    Grip = (new_2(0, -0.15, -0.55)) * Angles(0, 3.141592653589793, 0) * new_2(0.18, -0.05, -0.1)
        * Angles(-0.17453292519943295, 0.2617993877991494, 0),
    IsGrenade = false,
    HandleSize = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645),
    HandleColor = nil,
    DeployTime = 0.75,
    FireRate = 0.12,
    ReloadTime = 2.5,
    ReloadAmmoTime = 1.4,
    Damage = 33,
    HeadshotMultiplier = 4,
    ArmorRatio = 1.81,
    RangeModifier = 0.79,
    Range = 350,
    HitboxMultipliers = {4, 1, 1.25, 1, 1, 0.75, 0.75},
    PenetrationPower = 1,
    MaxBodyPenetrations = 2,
    BodyPenetrationModifier = 0.75,
    ClipSize = 18,
    ReserveAmmo = 90,
    Automatic = false,
    Speed = {16.656, 16.656},
    Spread = {0.002, 0.0018},
    Recovery = {
        Duck = 0.315,
        DuckFinal = 0.315,
        Stand = 0.391,
        StandFinal = 0.391,
        TransitionStartBullet = 3,
        TransitionEndBullet = 10,
    },
    Recoil = {
        Seed = 789,
      
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #7 keys=FireRate range=14569-15669 ---
13:05:39 -- [PB PIPELINE V2] d://130484320728025",
    Description = "Heavy-hitting revolver with extreme armor penetration.",
    Grip = (new_2(0, -0.15, -0.55)) * Angles(0, 3.141592653589793, 0) * new_2(0.18, -0.05, -0.1)
        * Angles(-0.17453292519943295, 0.2617993877991494, 0),
    IsGrenade = false,
    HandleSize = Vector3.new(0.4000000059604645, 0.4000000059604645, 0.4000000059604645),
    HandleColor = nil,
    DeployTime = 0.9,
    FireRate = 0.5,
    ReloadTime = 2.3,
    ReloadAmmoTime = 1.3,
    Damage = 86,
    HeadshotMultiplier = 4,
    ArmorRatio = 1.86,
    RangeModifier = 0.94,
    Range = 350,
    HitboxMultipliers = {4, 1, 1.25, 1, 1, 0.75, 0.75},
    PenetrationPower = 2,
    MaxBodyPenetrations = 3,
    BodyPenetrationModifier = 0.85,
    ClipSize = 8,
    ReserveAmmo = 8,
    Automatic = false,
    Speed = {15.2, 15.2},
    Spread = {0.0005, 0.0005},
    Recovery = {
        Duck = 0.25,
        DuckFinal = 0.25,
        Stand = 0.35,
        StandFinal = 0.35,
        TransitionStartBullet = 2,
        TransitionEndBullet = 4,
    },
    Recoil = {
        Seed = 1120,
        Angle = 
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #8 keys=FireRate range=16598-17698 ---
13:05:39 -- [PB PIPELINE V2] t = 4,
    Category = "Grenade",
    Price = 300,
    ShopCategory = "Grenades",
    ShopIndex = 1,
    Icon = "rbxassetid://137592331957143",
    HorizontalIcon = "rbxassetid://130530858077564",
    Description = "High explosive fragmentation grenade.",
    Grip = new_2(0, 0, -0.5),
    IsGrenade = true,
    HandleSize = Vector3.new(1, 1, 1),
    HandleColor = Color3.fromRGB(50, 100, 50),
    DeployTime = 0.65,
    FireRate = 1,
    ReloadTime = 0,
    ReloadAmmoTime = 0,
    Damage = 98,
    HeadshotMultiplier = 1,
    ArmorRatio = 1,
    RangeModifier = 1,
    Range = 500,
    HitboxMultipliers = {1, 1, 1, 1, 1, 1, 1},
    PenetrationPower = 0,
    MaxBodyPenetrations = 0,
    BodyPenetrationModifier = 0,
    ClipSize = 1,
    ReserveAmmo = 0,
    Automatic = false,
    Speed = {15.962, 15.962},
    Spread = {0, 0},
    Recovery = {
        Duck = 0,
        DuckFinal = 0,
        Stand = 0,
        StandFinal = 0,
        TransitionStartBullet = 0,
        TransitionEndBullet = 0,
    },
    Recoil = {
        Seed = 0,
        Angle = 0,
        AngleVariance = 0,
        Magnitu
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #9 keys=FireRate range=18262-19362 ---
13:05:39 -- [PB PIPELINE V2] Category = "Grenade",
    Price = 400,
    ShopCategory = "Grenades",
    ShopIndex = 2,
    Icon = "rbxassetid://79716586365293",
    HorizontalIcon = "rbxassetid://97598614084572",
    Description = "Incendiary fire bottle causing area denial damage.",
    Grip = new_2(0, 0, -0.5),
    IsGrenade = true,
    HandleSize = Vector3.new(1, 1, 1),
    HandleColor = Color3.fromRGB(180, 80, 20),
    DeployTime = 0.65,
    FireRate = 1,
    ReloadTime = 0,
    ReloadAmmoTime = 0,
    Damage = 40,
    HeadshotMultiplier = 1,
    ArmorRatio = 1,
    RangeModifier = 1,
    Range = 500,
    HitboxMultipliers = {1, 1, 1, 1, 1, 1, 1},
    PenetrationPower = 0,
    MaxBodyPenetrations = 0,
    BodyPenetrationModifier = 0,
    ClipSize = 1,
    ReserveAmmo = 0,
    Automatic = false,
    Speed = {15.962, 15.962},
    Spread = {0, 0},
    Recovery = {
        Duck = 0,
        DuckFinal = 0,
        Stand = 0,
        StandFinal = 0,
        TransitionStartBullet = 0,
        TransitionEndBullet = 0,
    },
    Recoil = {
        Seed = 0,
        Angle = 0,
        AngleVariance = 0,
        Magnitu
13:05:39 -- [PB PIPELINE V2] --- CONTEXT ReplicatedStorage.SharedEngine.eh #10 keys=FireRate range=20107-21207 ---
13:05:39 -- [PB PIPELINE V2] 73946659",
    Description = "Close-range high-voltage stun gun capable of neutralizing a target in a single discharge.",
    Grip = (new_2(0.06, -0.15, -0.38)) * Angles(0, 3.141592653589793, 0)
        * Angles(0.10471975511965977, 0.3141592653589793, 0),
    IsGrenade = false,
    HandleSize = Vector3.new(0.49000000953674316, 1.309999942779541, 2.4600000381469727),
    HandleColor = nil,
    DeployTime = 0.65,
    FireRate = 1,
    ReloadTime = 0,
    ReloadAmmoTime = 0,
    Damage = 500,
    HeadshotMultiplier = 1,
    ArmorRatio = 2,
    RangeModifier = 0.95,
    Range = 13,
    HitboxMultipliers = {1, 1, 1, 1, 1, 1, 1},
    PenetrationPower = 0,
    MaxBodyPenetrations = 1,
    BodyPenetrationModifier = 0,
    ClipSize = 1,
    ReserveAmmo = 0,
    Automatic = false,
    Speed = {17.35, 17.35},
    Spread = {0, 0},
    Recovery = {
        Duck = 0.5,
        DuckFinal = 0.5,
        Stand = 0.5,
        StandFinal = 0.5,
        TransitionStartBullet = 0,
        TransitionEndBullet = 0,
    },
    Recoil = {
        Seed = 0,
        Angle = 0,
        AngleVariance = 0,
      
13:05:39 -- [PB PIPELINE V2] HITS_TRUNCATED ReplicatedStorage.SharedEngine.eh omittedAtLeast=90
13:05:39 -- [PB PIPELINE V2] GLOBAL_OUTPUT_LIMIT reached; remaining targets skipped
13:05:39 -- [PB PIPELINE V2] ========== SUMMARY ==========
13:05:39 -- [PB PIPELINE V2] targets=187 matchedSources=16 keywordHits=1156 decompileFailures=0 truncatedSources=0 remoteCount=10 outputChars=124168
13:05:39 -- [PB PIPELINE V2] IMPORTANT: this is a client-visible trace only. Server-only handlers/validation are not replicated to a LocalScript and cannot be proven from their absence here.
13:05:39 -- [PB PIPELINE V2] ========== END ==========
