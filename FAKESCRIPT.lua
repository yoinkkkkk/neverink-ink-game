12:55:17 -- [PB MOD TRACE] ========== START ==========
12:55:17 -- [PB MOD TRACE] LocalPlayer=ink_lov2
12:55:17 -- [PB MOD TRACE] SharedEngine=ReplicatedStorage.SharedEngine
12:55:17 -- [PB MOD TRACE] getloadedmodulesCallOK=true count=213
12:55:17 -- [PB MOD TRACE] targets=184
12:55:17 -- [PB MOD TRACE] Needles=AdminModifiers,adminModifiers,RapidFire,rapidFire,InfAmmo,infAmmo,NoSpread,noSpread,no_spread,IsNoSpread,ExecutePrimaryFire,SendWeaponAction,WriteClientWeaponAction,OP_CL_WEAPON_ACTION,FireRate,fireRate,NextFire,nextFire,FireCooldown,fireCooldown,CanFire,canFire,LastFire,lastFire,FireDelay,fireDelay,Ammo,ammo,ReserveAmmo,reserveAmmo,Clip,clip,Reload,reload,GetSpread,GetInaccuracy,SpreadSeed,CalculateSpreadOffset,SV_ADMIN_SYNC,ReadAdminSync
12:55:17 -- [PB MOD TRACE] PROGRESS 1/184 Players.ink_lov2.PlayerScripts.ac reason=priority-live-ac
12:55:17 -- [PB MOD TRACE] SOURCE_MATCH Players.ink_lov2.PlayerScripts.ac bytes=4831 totalHits=1 displayed=1
12:55:17 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.ac #1 keys=reload range=4514-4831 ---
12:55:17 -- [PB MOD TRACE] 15 (val)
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
12:55:17 -- [PB MOD TRACE] PROGRESS 2/184 Players.ink_lov2.PlayerScripts.ax reason=priority-live-ax
12:55:17 -- [PB MOD TRACE] PROGRESS 3/184 Players.ink_lov2.PlayerScripts.bx reason=priority-live-bx
12:55:17 -- [PB MOD TRACE] PROGRESS 4/184 Players.ink_lov2.PlayerScripts.cf reason=priority-live-cf
12:55:18 -- [PB MOD TRACE] SOURCE_MATCH Players.ink_lov2.PlayerScripts.cf bytes=871616 totalHits=198 displayed=36
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #1 keys=NoSpread,RapidFire,InfAmmo,AdminModifiers range=21583-22534 ---
12:55:18 -- [PB MOD TRACE] al("Butterfly")):Connect(Rq)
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
  
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #2 keys=NoSpread,RapidFire,InfAmmo range=312622-313763 ---
12:55:18 -- [PB MOD TRACE] 4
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
            function(a1, a2) -- Line: 4; up
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #3 keys=adminModifiers range=332768-333548 ---
12:55:18 -- [PB MOD TRACE]          if u67 then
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
       
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #4 keys=RapidFire range=343982-344762 ---
12:55:18 -- [PB MOD TRACE] seif dispatch < 30 then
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
                 
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #5 keys=InfAmmo range=347687-348467 ---
12:55:18 -- [PB MOD TRACE]                       dispatch = if not v58 then 52 else 49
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
                        elseif dispatch 
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #6 keys=InfAmmo range=366173-366953 ---
12:55:18 -- [PB MOD TRACE]                                ClipSize = EquippedItem.Ammo or 0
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
                                 
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #7 keys=InfAmmo range=367955-368735 ---
12:55:18 -- [PB MOD TRACE]                   else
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
                    
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #8 keys=InfAmmo range=415505-416285 ---
12:55:18 -- [PB MOD TRACE] then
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
                                  
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #9 keys=NoSpread,NoSpread range=425262-426472 ---
12:55:18 -- [PB MOD TRACE]               if dispatch < 350 then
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
                                        v
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #10 keys=NoSpread range=449282-450062 ---
12:55:18 -- [PB MOD TRACE] n2(-v11.X, -v11.Z)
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
                     
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #11 keys=InfAmmo range=476461-477241 ---
12:55:18 -- [PB MOD TRACE] m)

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
                        if not (0 < (EquippedItem.Reserve or
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #12 keys=InfAmmo range=516455-517235 ---
12:55:18 -- [PB MOD TRACE]                   v1 = u3070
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
                     
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #13 keys=RapidFire range=517850-518630 ---
12:55:18 -- [PB MOD TRACE]                   end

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
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #14 keys=InfAmmo range=552643-553423 ---
12:55:18 -- [PB MOD TRACE]  = EquippedItem.Ammo or 0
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

   
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #15 keys=RapidFire range=557068-557848 ---
12:55:18 -- [PB MOD TRACE]      elseif dispatch < 167 then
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
                                v7 
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #16 keys=NoSpread,NoSpread range=564574-566148 ---
12:55:18 -- [PB MOD TRACE] 10 = v24.Inaccuracy.Stand[2]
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
                                    if dispatch < 214 then
                                        v60 = u1958.GetSpread(v24, v57, v8, u1302)
                                        dispatch = 214
                                    else
             
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #17 keys=InfAmmo range=576832-577612 ---
12:55:18 -- [PB MOD TRACE] 6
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
                            di
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #18 keys=NoSpread,NoSpread range=578835-580288 ---
12:55:18 -- [PB MOD TRACE] h < 278 then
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
                     
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #19 keys=NoSpread,NoSpread range=587623-588910 ---
12:55:18 -- [PB MOD TRACE]                dispatch = 325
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
  
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #20 keys=InfAmmo range=611618-612398 ---
12:55:18 -- [PB MOD TRACE]            local GetEffectiveMinDmg, GetRagebotTarget, Unit, X, Y, Z, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
                    v11, v12, v13, v14, v15, v16, v17
                local v18 = EquippedItem.Ammo or 0
                local v19 = u3070 and u3070.InfAmmo == true
                local v20 = os.clock()

                if v18 > 0 then
                    if not u1267 and u1271 <= v20 then
                        v14 = u1958.Weapons[EquippedItem.Id]
                        v15 = false

                        if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                            GetRagebotTarget = u17.GetRagebotTarget
                            GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                            v17 = GetEffectiveMinDmg and GetE
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #21 keys=NoSpread,NoSpread range=612862-613858 ---
12:55:18 -- [PB MOD TRACE]            v14.Speed[1] or v14.Speed[1] or 15.962)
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

                                if v6 and v7 and v8 and v9 and v10 and v11 and v1
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #22 keys=NoSpread,NoSpread range=615337-616317 ---
12:55:18 -- [PB MOD TRACE]                            v14.Speed[1] or v14.Speed[1] or 15.962)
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
             
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #23 keys=RapidFire range=632525-633305 ---
12:55:18 -- [PB MOD TRACE] Options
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
                                   
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #24 keys=RapidFire range=658321-659101 ---
12:55:18 -- [PB MOD TRACE]              if not FireRate then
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
      
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cf #25 keys=NoSpread range=865524-866304 ---
12:55:18 -- [PB MOD TRACE]                     v3 = true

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
        -- upvalues: u3132 (ref), da (val), u63 (ref), u67 (ref), u1272 (ref), u1273 (ref), u1274 (ref
12:55:18 -- [PB MOD TRACE] HITS_TRUNCATED Players.ink_lov2.PlayerScripts.cf omittedAtLeast=162
12:55:18 -- [PB MOD TRACE] PROGRESS 5/184 Players.ink_lov2.PlayerScripts.cn reason=priority-live-cn
12:55:18 -- [PB MOD TRACE] PROGRESS 6/184 Players.ink_lov2.PlayerScripts.cz reason=priority-live-cz
12:55:18 -- [PB MOD TRACE] SOURCE_MATCH Players.ink_lov2.PlayerScripts.cz bytes=181065 totalHits=4 displayed=4
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #1 keys=ammo,clip range=61053-61972 ---
12:55:18 -- [PB MOD TRACE]  "nospread"},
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

        if not (a1:GetAttribute("IsDead") == true) and not (v1 <= 0
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #2 keys=clip range=71550-72330 ---
12:55:18 -- [PB MOD TRACE]  do
            v1 = u15_2[j.id]

            if v1 and v1.Set then
                v2 = bit32.band(v3, j.bit) ~= 0

                if j.id == 26 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribute("AdminNoclip") == true
                end

                if j.id == 29 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribute("AdminMinify") == true
                end

                v1.Set(v2, false)
            end
        end

        if u16 and u16.Instance then
            v3 = false

            if u12 == LocalPlayer then
                v3 = u108 == 2
            end

            u16.Instance.Visible = v3

            if v3 then
                v4 = true

      
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.cz #3 keys=clip range=133580-134360 ---
12:55:18 -- [PB MOD TRACE]   u609.Position = UDim2.new(0, 0, 0, 112)
        u609.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
        u609.Font = RobotoMono
        u609.TextSize = 11
        u609.TextColor3 = Color3.fromRGB(240, 240, 240)
        u609.PlaceholderText = "e.g. cheater clip id / note"
        u609.Text = ""
        u609.TextXAlignment = Enum.TextXAlignment.Left
        u609.ClearTextOnFocus = false
        u609.Parent = Frame
        v11 = Color3.fromRGB(50, 50, 50)

        u55.addStroke(u609, v11 or Color3.fromRGB(255, 255, 255), 1)

        local Frame_2 = Instance.new("Frame")
        Frame_2.Size = UDim2.new(1, 0, 0, 148)
        Frame_2.Position = UDim2.new(0, 0, 0, 80)
        Frame_2.BackgroundTransparency = 1
        Frame_2.Visible = false
        Frame_2.Parent = Frame_
12:55:18 -- [PB MOD TRACE] PROGRESS 7/184 Players.ink_lov2.PlayerScripts.dg reason=priority-live-dg
12:55:18 -- [PB MOD TRACE] SOURCE_MATCH Players.ink_lov2.PlayerScripts.dg bytes=454028 totalHits=59 displayed=36
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #1 keys=Clip range=14244-15024 ---
12:55:18 -- [PB MOD TRACE] (upval), u279 (upval)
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
        UIPageLayout.TouchInpu
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #2 keys=Ammo,Ammo range=21624-22691 ---
12:55:18 -- [PB MOD TRACE] ageLabel_2.ZIndex = 3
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
    ImageLabel_3.AnchorPoint = Vector2.new(
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #3 keys=Ammo,Ammo,Ammo,Ammo range=22948-24846 ---
12:55:18 -- [PB MOD TRACE] 5)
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
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #4 keys=Clip,Clip,Ammo,Clip,Clip,Clip,Clip,Ammo,Clip,Clip,Clip,Ammo,Clip,Clip,Clip,Ammo,Ammo range=55151-58044 ---
12:55:18 -- [PB MOD TRACE]         XC(5, EquippedSlot == 5)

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

    function u69.OnLocalVitalsChanged(a1, a2, a3, a4) -- Line: 4; upvalues: u498 (upval), u499 (up
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #5 keys=Ammo range=72726-73506 ---
12:55:18 -- [PB MOD TRACE]  not LocalInventory:GetItem(5) then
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
    ;(LocalPlayer:GetA
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #6 keys=NoSpread,NoSpread,NoSpread,NoSpread range=448192-450168 ---
12:55:18 -- [PB MOD TRACE] ction XN(a1)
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
        -- upvalues: u354 (ref), u271 (val), u295 (val), u315 (val), u55 (val
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #7 keys=NoSpread,NoSpread,NoSpread range=451106-452812 ---
12:55:18 -- [PB MOD TRACE]         Xf()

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

    u3
12:55:18 -- [PB MOD TRACE] --- CONTEXT Players.ink_lov2.PlayerScripts.dg #8 keys=NoSpread,NoSpread,NoSpread,NoSpread range=452966-454028 ---
12:55:18 -- [PB MOD TRACE]       end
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
12:55:18 -- [PB MOD TRACE] HITS_TRUNCATED Players.ink_lov2.PlayerScripts.dg omittedAtLeast=23
12:55:18 -- [PB MOD TRACE] PROGRESS 8/184 StarterPlayer.StarterPlayerScripts.ac reason=priority-template-ac
12:55:18 -- [PB MOD TRACE] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.ac bytes=4835 totalHits=1 displayed=1
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.ac #1 keys=reload range=4518-4835 ---
12:55:18 -- [PB MOD TRACE] 15 (val)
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
12:55:18 -- [PB MOD TRACE] PROGRESS 9/184 StarterPlayer.StarterPlayerScripts.ax reason=priority-template-ax
12:55:18 -- [PB MOD TRACE] PROGRESS 10/184 StarterPlayer.StarterPlayerScripts.bx reason=priority-template-bx
12:55:18 -- [PB MOD TRACE] PROGRESS 11/184 StarterPlayer.StarterPlayerScripts.cf reason=priority-template-cf
12:55:18 -- [PB MOD TRACE] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.cf bytes=871620 totalHits=198 displayed=36
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #1 keys=NoSpread,RapidFire,InfAmmo,AdminModifiers range=21587-22538 ---
12:55:18 -- [PB MOD TRACE] al("Butterfly")):Connect(Rq)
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
  
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #2 keys=NoSpread,RapidFire,InfAmmo range=312626-313767 ---
12:55:18 -- [PB MOD TRACE] 4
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
            function(a1, a2) -- Line: 4; up
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #3 keys=adminModifiers range=332772-333552 ---
12:55:18 -- [PB MOD TRACE]          if u67 then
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
       
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #4 keys=RapidFire range=343986-344766 ---
12:55:18 -- [PB MOD TRACE] seif dispatch < 30 then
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
                 
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #5 keys=InfAmmo range=347691-348471 ---
12:55:18 -- [PB MOD TRACE]                       dispatch = if not v58 then 52 else 49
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
                        elseif dispatch 
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #6 keys=InfAmmo range=366177-366957 ---
12:55:18 -- [PB MOD TRACE]                                ClipSize = EquippedItem.Ammo or 0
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
                                 
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #7 keys=InfAmmo range=367959-368739 ---
12:55:18 -- [PB MOD TRACE]                   else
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
                    
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #8 keys=InfAmmo range=415509-416289 ---
12:55:18 -- [PB MOD TRACE] then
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
                                  
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #9 keys=NoSpread,NoSpread range=425266-426476 ---
12:55:18 -- [PB MOD TRACE]               if dispatch < 350 then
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
                                        v
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #10 keys=NoSpread range=449286-450066 ---
12:55:18 -- [PB MOD TRACE] n2(-v11.X, -v11.Z)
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
                     
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #11 keys=InfAmmo range=476465-477245 ---
12:55:18 -- [PB MOD TRACE] m)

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
                        if not (0 < (EquippedItem.Reserve or
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #12 keys=InfAmmo range=516459-517239 ---
12:55:18 -- [PB MOD TRACE]                   v1 = u3070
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
                     
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #13 keys=RapidFire range=517854-518634 ---
12:55:18 -- [PB MOD TRACE]                   end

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
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #14 keys=InfAmmo range=552647-553427 ---
12:55:18 -- [PB MOD TRACE]  = EquippedItem.Ammo or 0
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

   
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #15 keys=RapidFire range=557072-557852 ---
12:55:18 -- [PB MOD TRACE]      elseif dispatch < 167 then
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
                                v7 
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #16 keys=NoSpread,NoSpread range=564578-566152 ---
12:55:18 -- [PB MOD TRACE] 10 = v24.Inaccuracy.Stand[2]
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
                                    if dispatch < 214 then
                                        v60 = u1958.GetSpread(v24, v57, v8, u1302)
                                        dispatch = 214
                                    else
             
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #17 keys=InfAmmo range=576836-577616 ---
12:55:18 -- [PB MOD TRACE] 6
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
                            di
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #18 keys=NoSpread,NoSpread range=578839-580292 ---
12:55:18 -- [PB MOD TRACE] h < 278 then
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
                     
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #19 keys=NoSpread,NoSpread range=587627-588914 ---
12:55:18 -- [PB MOD TRACE]                dispatch = 325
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
  
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #20 keys=InfAmmo range=611622-612402 ---
12:55:18 -- [PB MOD TRACE]            local GetEffectiveMinDmg, GetRagebotTarget, Unit, X, Y, Z, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
                    v11, v12, v13, v14, v15, v16, v17
                local v18 = EquippedItem.Ammo or 0
                local v19 = u3070 and u3070.InfAmmo == true
                local v20 = os.clock()

                if v18 > 0 then
                    if not u1267 and u1271 <= v20 then
                        v14 = u1958.Weapons[EquippedItem.Id]
                        v15 = false

                        if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                            GetRagebotTarget = u17.GetRagebotTarget
                            GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                            v17 = GetEffectiveMinDmg and GetE
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #21 keys=NoSpread,NoSpread range=612866-613862 ---
12:55:18 -- [PB MOD TRACE]            v14.Speed[1] or v14.Speed[1] or 15.962)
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

                                if v6 and v7 and v8 and v9 and v10 and v11 and v1
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #22 keys=NoSpread,NoSpread range=615341-616321 ---
12:55:18 -- [PB MOD TRACE]                            v14.Speed[1] or v14.Speed[1] or 15.962)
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
             
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #23 keys=RapidFire range=632529-633309 ---
12:55:18 -- [PB MOD TRACE] Options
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
                                   
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #24 keys=RapidFire range=658325-659105 ---
12:55:18 -- [PB MOD TRACE]              if not FireRate then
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
      
12:55:18 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cf #25 keys=NoSpread range=865528-866308 ---
12:55:18 -- [PB MOD TRACE]                     v3 = true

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
        -- upvalues: u3132 (ref), da (val), u63 (ref), u67 (ref), u1272 (ref), u1273 (ref), u1274 (ref
12:55:18 -- [PB MOD TRACE] HITS_TRUNCATED StarterPlayer.StarterPlayerScripts.cf omittedAtLeast=162
12:55:18 -- [PB MOD TRACE] PROGRESS 12/184 StarterPlayer.StarterPlayerScripts.cn reason=priority-template-cn
12:55:18 -- [PB MOD TRACE] PROGRESS 13/184 StarterPlayer.StarterPlayerScripts.cz reason=priority-template-cz
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.cz bytes=181069 totalHits=4 displayed=4
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #1 keys=ammo,clip range=61057-61976 ---
12:55:19 -- [PB MOD TRACE]  "nospread"},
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

        if not (a1:GetAttribute("IsDead") == true) and not (v1 <= 0
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #2 keys=clip range=71554-72334 ---
12:55:19 -- [PB MOD TRACE]  do
            v1 = u15_2[j.id]

            if v1 and v1.Set then
                v2 = bit32.band(v3, j.bit) ~= 0

                if j.id == 26 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribute("AdminNoclip") == true
                end

                if j.id == 29 and typeof(u12) == "Instance" and u12:IsA("Player") then
                    v2 = v2 or u12:GetAttribute("AdminMinify") == true
                end

                v1.Set(v2, false)
            end
        end

        if u16 and u16.Instance then
            v3 = false

            if u12 == LocalPlayer then
                v3 = u108 == 2
            end

            u16.Instance.Visible = v3

            if v3 then
                v4 = true

      
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.cz #3 keys=clip range=133584-134364 ---
12:55:19 -- [PB MOD TRACE]   u609.Position = UDim2.new(0, 0, 0, 112)
        u609.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
        u609.Font = RobotoMono
        u609.TextSize = 11
        u609.TextColor3 = Color3.fromRGB(240, 240, 240)
        u609.PlaceholderText = "e.g. cheater clip id / note"
        u609.Text = ""
        u609.TextXAlignment = Enum.TextXAlignment.Left
        u609.ClearTextOnFocus = false
        u609.Parent = Frame
        v11 = Color3.fromRGB(50, 50, 50)

        u55.addStroke(u609, v11 or Color3.fromRGB(255, 255, 255), 1)

        local Frame_2 = Instance.new("Frame")
        Frame_2.Size = UDim2.new(1, 0, 0, 148)
        Frame_2.Position = UDim2.new(0, 0, 0, 80)
        Frame_2.BackgroundTransparency = 1
        Frame_2.Visible = false
        Frame_2.Parent = Frame_
12:55:19 -- [PB MOD TRACE] PROGRESS 14/184 StarterPlayer.StarterPlayerScripts.dg reason=priority-template-dg
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH StarterPlayer.StarterPlayerScripts.dg bytes=454032 totalHits=59 displayed=36
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #1 keys=Clip range=14248-15028 ---
12:55:19 -- [PB MOD TRACE] (upval), u279 (upval)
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
        UIPageLayout.TouchInpu
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #2 keys=Ammo,Ammo range=21628-22695 ---
12:55:19 -- [PB MOD TRACE] ageLabel_2.ZIndex = 3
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
    ImageLabel_3.AnchorPoint = Vector2.new(
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #3 keys=Ammo,Ammo,Ammo,Ammo range=22952-24850 ---
12:55:19 -- [PB MOD TRACE] 5)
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
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #4 keys=Clip,Clip,Ammo,Clip,Clip,Clip,Clip,Ammo,Clip,Clip,Clip,Ammo,Clip,Clip,Clip,Ammo,Ammo range=55155-58048 ---
12:55:19 -- [PB MOD TRACE]         XC(5, EquippedSlot == 5)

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

    function u69.OnLocalVitalsChanged(a1, a2, a3, a4) -- Line: 4; upvalues: u498 (upval), u499 (up
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #5 keys=Ammo range=72730-73510 ---
12:55:19 -- [PB MOD TRACE]  not LocalInventory:GetItem(5) then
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
    ;(LocalPlayer:GetA
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #6 keys=NoSpread,NoSpread,NoSpread,NoSpread range=448196-450172 ---
12:55:19 -- [PB MOD TRACE] ction XN(a1)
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
        -- upvalues: u354 (ref), u271 (val), u295 (val), u315 (val), u55 (val
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #7 keys=NoSpread,NoSpread,NoSpread range=451110-452816 ---
12:55:19 -- [PB MOD TRACE]         Xf()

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

    u3
12:55:19 -- [PB MOD TRACE] --- CONTEXT StarterPlayer.StarterPlayerScripts.dg #8 keys=NoSpread,NoSpread,NoSpread,NoSpread range=452970-454032 ---
12:55:19 -- [PB MOD TRACE]       end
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
12:55:19 -- [PB MOD TRACE] HITS_TRUNCATED StarterPlayer.StarterPlayerScripts.dg omittedAtLeast=23
12:55:19 -- [PB MOD TRACE] PROGRESS 15/184 Players.ink_lov2.PlayerScripts.RbxCharacterSounds.AtomicBinding reason=loaded-game-module
12:55:19 -- [PB MOD TRACE] PROGRESS 16/184 ReplicatedStorage.SharedEngine.ab reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 17/184 ReplicatedStorage.SharedEngine.ad reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 18/184 ReplicatedStorage.SharedEngine.ap reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 19/184 ReplicatedStorage.SharedEngine.as reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 20/184 ReplicatedStorage.SharedEngine.at reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 21/184 ReplicatedStorage.SharedEngine.av reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.av bytes=1596 totalHits=2 displayed=2
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.av #1 keys=Clip,Clip range=1138-1596 ---
12:55:19 -- [PB MOD TRACE]  = cv.GetHealthshootConfig,
    CreateHitMarker = cv.CreateHitMarker,
    CreateHitGhost = cv.CreateHitGhost,
    CreateHitEffect = cv.CreateHitEffect,
    CreateDamageIndicator = cv.CreateDamageIndicator,
    TriggerHealthshoot = cv.TriggerHealthshoot,
    IsClipInstance = v2.IsClipInstance,
    CreateBulletHole = v2.CreateBulletHole,
    CreateKnifeCut = v2.CreateKnifeCut,
    ShowClientShot = v2.ShowClientShot,
    ShowServerShot = v2.ShowServerShot,
}
12:55:19 -- [PB MOD TRACE] PROGRESS 22/184 ReplicatedStorage.SharedEngine.av.cj reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 23/184 ReplicatedStorage.SharedEngine.av.cv reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 24/184 ReplicatedStorage.SharedEngine.av.fe reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 25/184 ReplicatedStorage.SharedEngine.av.fy reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.av.fy bytes=16279 totalHits=6 displayed=6
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.av.fy #1 keys=Clip,Clip,clip,Clip,clip,Clip range=9752-10921 ---
12:55:19 -- [PB MOD TRACE] .Chips
    Chips.Color = ColorSequence.new(v5)

    Chips:Emit(4)
end

local function d(a1) -- Line: 4
    local Name
    local Parent = a1

    while Parent do
        if Parent == workspace then
            break
        end

        if Parent:GetAttribute("Clip") == true then
            return true
        end

        Name = Parent.Name

        if Name ~= "Clip"
            and Name ~= "clip"
            and string.find(Name, "Clip", 1, true) == nil
            and string.find(Name, "clip", 1, true) == nil then
            Parent = Parent.Parent
            continue
        end

        return true
    end

    return false
end

u19.IsClipInstance = d

local function Y(a1) -- Line: 4
    if typeof(a1) == "EnumItem" then
        return a1.Name
    end

    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    return "Concrete"
end

local function X(a1, a2, a3, a4, a5) -- Line: 4; upvalues: u112 (val), R (val), u113 (ref), new (val), u48 (val)
    if #u112 == 0 then
        R()
    end

    local v1 = u112[u113]

    if not v1 then
        return nil
    end

    u113 = u113 % 64 + 1
    local v2 = math.rad((math.random(0, 360)
12:55:19 -- [PB MOD TRACE] PROGRESS 26/184 ReplicatedStorage.SharedEngine.ax reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.ax bytes=10252 totalHits=7 displayed=7
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ax #1 keys=Ammo,Ammo range=1101-1929 ---
12:55:19 -- [PB MOD TRACE]             end,
            SetItem = function(a1, a2, a3) -- Line: 4; upvalues: u4 (val)
                if not (a2 < 1) and not (a1.State.MaxSlots < a2) then
                    if a3 then
                        a3.Slot = a2

                        if a3.Ammo == nil then
                            a3.Ammo = 0
                        end

                        if a3.Reserve == nil then
                            a3.Reserve = 0
                        end
                    end

                    a1.State.Slots[a2] = a3

                    if a1.OnSlotChanged then
                        a1.OnSlotChanged(a2, a3)
                    end

                    local v1 = #u4

                    for i = 1, v1 do
                        u4[i](a2, a3)
                    end

                    if a1.State.Equip
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ax #2 keys=Ammo range=3701-4481 ---
12:55:19 -- [PB MOD TRACE]   end

                return false
            end,
            Unequip = function(self) -- Line: 4
                return self:EquipSlot(0)
            end,
            Serialize = function(a1, a2) -- Line: 4; upvalues: writeu8 (upval)
                local Ammo, Reserve, v1, v2
                local v3 = if a2 == nil then 4 else a2
                local v4 = 0
                local v5 = 3
                local v6 = a1

                for i = 1, a1.State.MaxSlots do
                    v2 = v6.State.Slots[i]

                    if v2 then
                        v4 = v4 + 1
                        v5 = v5 + (#v2.Id + 5 + 1 + #v2.Name + 1 + #v2.Category)
                    end
                end

                local v7 = buffer.create(v5)
                local v8 
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ax #3 keys=Ammo,Ammo,Ammo range=4766-5602 ---
12:55:19 -- [PB MOD TRACE]   local MaxSlots_2 = v6.State.MaxSlots

                for j = 1, MaxSlots_2 do
                    v5 = v6.State.Slots[j]

                    if v5 then
                        writeu8(v7, v8, j)

                        v1 = v8 + 1
                        Ammo = v5.Ammo

                        writeu8(v7, v1, Ammo or 0)

                        v1 = v8 + 2
                        Reserve = v5.Reserve

                        buffer.writeu16(v7, v1, Reserve or 0)

                        v8 = v8 + 4
                        v4 = #v5.Id

                        writeu8(v7, v8, v4)

                        v8 = v8 + 1
                        buffer.writestring(v7, v8, v5.Id, v4)

                        v8 = v8 + v4
                        v4 = #v5.Name

                        writeu8(v7, v8, v4)

                        v8
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ax #4 keys=Ammo range=8202-8982 ---
12:55:19 -- [PB MOD TRACE] buffer.readstring(v14, v13, v8)
                    v13 = v13 + v8
                    v8 = {
                        Id = v4,
                        Name = v5,
                        Slot = v1,
                        Category = v6,
                        Ammo = v2,
                        Reserve = v3,
                    }
                    v15.State.Slots[v1] = v8

                    if v15.OnSlotChanged then
                        v15.OnSlotChanged(v1, v8)
                    end

                    v7 = #u4

                    for j = 1, v7 do
                        u4[j](v1, v8)
                    end
                end

                v13 = v10

                if 0 < v15.PredictedEquippedSlot then
                    if v10 == v15.PredictedEquippedS
12:55:19 -- [PB MOD TRACE] PROGRESS 27/184 ReplicatedStorage.SharedEngine.ay reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.ay bytes=52471 totalHits=5 displayed=5
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ay #1 keys=Clip,Clip,clip,clip,Clip range=22876-24101 ---
12:55:19 -- [PB MOD TRACE]  return false
    end

    local v1 = u57[a1]

    if v1 ~= nil then
        return v1
    end

    local v2 = false
    local Parent = a1

    while Parent do
        if Parent == _workspace then
            break
        end

        if Parent:GetAttribute("Clip") == true then
            v2 = true
            break
        end

        Name = Parent.Name

        if Name ~= "Clip" and Name ~= "clip" then
            if string.find(string.lower(Name), "clip", 1, true) == nil then
                Parent = Parent.Parent
                continue
            end

            v2 = true
            break
        end

        v2 = true
        break
    end

    u57[a1] = v2

    return v2
end

u43.IsClipInstance = f
local Map = _workspace:FindFirstChild("Map")

_workspace.ChildAdded:Connect(function(a1) -- Line: 4; upvalues: Map (ref)
    if a1.Name == "Map" then
        Map = a1
    end
end)

_workspace.ChildRemoved:Connect(function(a1) -- Line: 4; upvalues: Map (ref), _workspace (val)
    if a1 == Map then
        Map = _workspace:FindFirstChild("Map")
    end
end)

u43.CS_STEP_STUDS = 0.2776
u43.MAX_PENETRATION_DISTANCE = 6.246
u43.PENETRATION_LOSS_DIVISOR = 0.1156
u43.MIN_PENETRATION_START_DIST = 208.2
u43.
12:55:19 -- [PB MOD TRACE] PROGRESS 28/184 ReplicatedStorage.SharedEngine.az reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 29/184 ReplicatedStorage.SharedEngine.b reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 30/184 ReplicatedStorage.SharedEngine.bb reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 31/184 ReplicatedStorage.SharedEngine.bb.bu reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 32/184 ReplicatedStorage.SharedEngine.bb.c reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 33/184 ReplicatedStorage.SharedEngine.bb.er reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bb.er bytes=97605 totalHits=16 displayed=16
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #1 keys=adminModifiers,adminModifiers,adminModifiers,adminModifiers range=4109-5102 ---
12:55:19 -- [PB MOD TRACE] 179 (val), u189 (val), u198 (val), new (val)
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

12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #2 keys=adminModifiers range=12247-13027 ---
12:55:19 -- [PB MOD TRACE] a18)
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
                            
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #3 keys=adminModifiers,adminModifiers range=13505-14312 ---
12:55:19 -- [PB MOD TRACE]   return 0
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
                 
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #4 keys=adminModifiers,adminModifiers range=15172-16159 ---
12:55:19 -- [PB MOD TRACE]               v6 = new(-v5 * v2, v3, -v4 * v2)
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
                        v11 
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #5 keys=adminModifiers,adminModifiers range=17940-18881 ---
12:55:19 -- [PB MOD TRACE]         elseif dispatch < 44 then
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
 
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #6 keys=adminModifiers,adminModifiers,NoSpread range=19230-20104 ---
12:55:19 -- [PB MOD TRACE] ch < 39 then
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
                    dispatch = if 
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bb.er #7 keys=adminModifiers,adminModifiers range=26418-27376 ---
12:55:19 -- [PB MOD TRACE] se 77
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
                                        v27, v28 = SimulateBulletRayToTarget_2(a
12:55:19 -- [PB MOD TRACE] PROGRESS 34/184 ReplicatedStorage.SharedEngine.bb.fr reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 35/184 ReplicatedStorage.SharedEngine.be reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.be bytes=28540 totalHits=19 displayed=19
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.be #1 keys=Clip,clip,Clip,clip range=9462-12610 ---
12:55:19 -- [PB MOD TRACE] al)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1.Name == "Clip" then
                v1 = false

                for j in u59 do
                    if j ~= a1 and a1:IsDescendantOf(j) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (upval), B (upval)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1.Name == "clip" then
                v1 = false

                for k in u59 do
                    if k ~= a1 and a1:IsDescendantOf(k) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (upval), B (upval)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1:GetAttribute("Clip") == true then
                v1 = false

                for n in u59 do
                    if n ~= a1 and a1:IsDescendantOf(n) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (upval), B (upval)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1.Name:find("clip", 1, true) then
                v1 = false

                for m in u59 do
                    if m ~= a1 and a1:IsDescendantOf(m) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (u
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.be #2 keys=Clip,clip,clip,Clip,Clip,clip,Clip,clip range=13070-17211 ---
12:55:19 -- [PB MOD TRACE]        and not a1:GetAttribute("KeepQuery") then
            Map = _workspace:FindFirstChild("Map")

            if Map and a1:IsDescendantOf(Map) then
                a1.CanQuery = false
            end
        end

        return
    end

    if a1.Name ~= "Clips"
        and a1.Name ~= "clips"
        and not a1.Name:find("clip", 1, true)
        and not a1.Name:find("Clip", 1, true) then
        if a1:IsA("BasePart") then
            if a1.Name == "CLIP" then
                v1 = false

                for i5 in u59 do
                    if i5 ~= a1 and a1:IsDescendantOf(i5) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (upval), B (upval)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1.Name == "Clip" then
                v1 = false

                for i6 in u59 do
                    if i6 ~= a1 and a1:IsDescendantOf(i6) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (upval), B (upval)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1.Name == "clip" then
                v1 = false

                for i7 in u59 do
                    if i7 ~= a1 and a1:IsDescendantOf(i7) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (upval), B (upval)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1:GetAttribute("Clip") == true then
                v1 = false

                for i8 in u59 do
                    if i8 ~= a1 and a1:IsDescendantOf(i8) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82 (upval), B (upval)
                            if u82 then
                                u82 = false
                                B()
                            end
                        end)
                    end
                end
            elseif a1.Name:find("clip", 1, true) then
                v1 = false

                for i9 in u59 do
                    if i9 ~= a1 and a1:IsDescendantOf(i9) then
                        v1 = true
                        break
                    end
                end

                if not v1 and not u59[a1] then
                    u59[a1] = true
                    table.insert(u58, a1)

                    if not u82 then
                        u82 = true
                        task.defer(function() -- Line: 4; upvalues: u82
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.be #3 keys=Clip,Clip,clip,clip,Clip range=22866-23860 ---
12:55:19 -- [PB MOD TRACE]   local v1 = u118[a1]

    if v1 ~= nil then
        return v1
    end

    local v2 = false
    local Parent = a1

    while Parent do
        if Parent == _workspace then
            break
        end

        if u59[Parent] ~= true and Parent:GetAttribute("Clip") ~= true then
            Name = Parent.Name

            if Name ~= "Clip" and Name ~= "clip" and Name ~= "CLIP" then
                if not Name:find("clip", 1, true)
                    and not Name:find("Clip", 1, true)
                    and not Name:find("CLIP", 1, true) then
                    Parent = Parent.Parent
                    continue
                end

                v2 = true
                break
            end

            v2 = true
            break
        end

        v2 = true
        break
    end

    u118[a1] = v2

    return v2
end

local function mv(a1, a2) -- Line: 4; upvalues: _workspace (val), u31 (val), me (val)
    local v1 = a1
    local v2 = _workspace.Raycast(_workspace, v1, a
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.be #4 keys=Clip,Clip range=27744-28540 ---
12:55:19 -- [PB MOD TRACE] ction() -- Line: 4; upvalues: u19 (val)
        return u19
    end,
    GetFloorParams = function() -- Line: 4; upvalues: u37 (val)
        return u37
    end,
    GetCameraParams = function() -- Line: 4; upvalues: u42 (val)
        return u42
    end,
    GetClipInstances = mg,
    GetToolInstances = mx,
    IsClipInstance = me,
}

local function mG()
    -- Line: 4
    -- upvalues: K (val), Q (val), s (val), W (val), mR (val), mD (val), mk (val), mU (val), mw (val), mZ (val)
    -- upvalues: mE (val), mg (val), mx (val), mv (val), me (val)
    return K, Q, s, W, mR, mD, mk, mU, mw, mZ, mE, mg, mx, mv, me
end

local v4 = {
    __metatable = "The metatable is locked",
    __call = function(a1) -- Line: 4; upvalues: mG (val)
        return mG()
    end,
}

setmetatable(v3, v4)

return v3
12:55:19 -- [PB MOD TRACE] PROGRESS 36/184 ReplicatedStorage.SharedEngine.bf reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 37/184 ReplicatedStorage.SharedEngine.bj reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 38/184 ReplicatedStorage.SharedEngine.bl reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 39/184 ReplicatedStorage.SharedEngine.bl.bh reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bl.bh bytes=80008 totalHits=3 displayed=3
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bl.bh #1 keys=clip,clip,Clip range=1084-1963 ---
12:55:19 -- [PB MOD TRACE] v3[15]
        end
    end
end

local function B(a1) -- Line: 4; upvalues: u17 (val)
    local v1
    local Parent = a1

    while Parent do
        if Parent == u17 then
            break
        end

        v1 = string.lower(Parent.Name)

        if v1 ~= "clip"
            and string.find(v1, "clip", 1, true) == nil
            and Parent:GetAttribute("Clip") ~= true then
            Parent = Parent.Parent
            continue
        end

        return true
    end

    return false
end

local function U(a1) -- Line: 4; upvalues: u90 (ref), B (val)
    if u90 then
        return u90(a1)
    end

    return (B(a1))
end

local u98 = {}
local u99 = 0

local function u(a1) -- Line: 4; upvalues: u98 (val), u90 (ref), B (val), u99 (ref), clear (val)
    if not a1 then
        return false
    end

    local v1 = u98[a1]

    if v1 ~= nil then
        return v1
    end
12:55:19 -- [PB MOD TRACE] PROGRESS 40/184 ReplicatedStorage.SharedEngine.bl.n reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 41/184 ReplicatedStorage.SharedEngine.bo reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 42/184 ReplicatedStorage.SharedEngine.bs reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 43/184 ReplicatedStorage.SharedEngine.bs.ao reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.ao bytes=18470 totalHits=5 displayed=5
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.ao #1 keys=Clip range=5390-6170 ---
12:55:19 -- [PB MOD TRACE] turn v1
end

function u12.createRow(a1, a2, a3, a4, a5) -- Line: 4; upvalues: u12 (val)
    local create = u12.create
    local v1 = {Active = true, Name = a3 .. a2}
    local v2 = a5 and UDim2.new(1, 0, 0, a4) or UDim2.new(1, 0, 0, 0)
    v1.Size = v2
    v1.ClipsDescendants = not a5
    v1.Visible = a5
    v1.Parent = a1.Items

    return create("Frame", v1)
end

function u12.tween(a1, a2, a3) -- Line: 4; upvalues: u5 (val)
    local v1 = u5.TweenService:Create(a1, a2, a3)
    v1:Play()

    return v1
end

function u12.bindHover(a1, a2, a3, a4) -- Line: 4
    local v1 = a1.MouseEnter:Connect(a2)
    local v2 = a1.MouseLeave:Connect(a3)

    if a4 then
        a4:Add(v1)
        a4:Add(v2)
    end

    return v1, v2
end

function u12.isPointInside(a1, a2, a3) -- Line: 4
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.ao #2 keys=Clip,Clip,Clip,Clip range=13015-14569 ---
12:55:19 -- [PB MOD TRACE]  = if a5 ~= nil then a5 else true

    if a1._visTween then
        a1._visTween:Cancel()

        a1._visTween = nil
    end

    if a1.Visible then
        a2.Visible = true

        if not v1 then
            a2.Size = UDim2.new(1, 0, 0, a3)
            a2.ClipsDescendants = false

            return
        end

        a2.ClipsDescendants = true
        local u45 = u5.TweenService:Create(
            a2,
            u5.VISIBILITY_TWEEN_INFO,
            {Size = UDim2.new(1, 0, 0, a3)}
        )
        a1._visTween = u45

        u45.Completed:Connect(function() -- Line: 4; upvalues: a1 (val), u45 (val), a2 (val)
            if a1._visTween == u45 then
                a1._visTween = nil

                if a1.Visible then
                    a2.ClipsDescendants = false
                end
            end
        end)

        u45:Play()

        return
    end

    if a6 then
        a6()
    end

    if not v1 then
        a2.Size = UDim2.new(1, 0, 0, 0)
        a2.Visible = false

        return
    end

    a2.ClipsDescendants = true
    local u83 = u5.TweenService:Create(
        a2,
        u5.VISIBILITY_TWEEN_INFO,
        {Size = UDim2.new(1, 0, 0, 0)}
    )
    a1._visTween = u83

    u83.Completed:Connect(function() -- Line: 4; upvalues: a1 (val), u83 (val), a2 (val)
        if a1._visTween == u83 then
            a1._visTween = nil

            if not a1.Visible then
                a2.Visible = false
            end
        end
    end)

    u83:Play()
end

function u12.attachVisibility(a1, a2, a3) -- Line: 4; upv
12:55:19 -- [PB MOD TRACE] PROGRESS 44/184 ReplicatedStorage.SharedEngine.bs.ar reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 45/184 ReplicatedStorage.SharedEngine.bs.bc reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 46/184 ReplicatedStorage.SharedEngine.bs.bw reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 47/184 ReplicatedStorage.SharedEngine.bs.bz.aa reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 48/184 ReplicatedStorage.SharedEngine.bs.bz.bk reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 49/184 ReplicatedStorage.SharedEngine.bs.bz.dc reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 50/184 ReplicatedStorage.SharedEngine.bs.bz.dk reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 51/184 ReplicatedStorage.SharedEngine.bs.ck reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.ck bytes=103150 totalHits=3 displayed=3
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.ck #1 keys=Clip range=19905-20685 ---
12:55:19 -- [PB MOD TRACE] le = not v6
            local Sidebar = Window.Sidebar
            v2 = if not v5 then UDim2.new(0, 146, 1, -2) else UDim2.new(0, 143, 0, 149)
            Sidebar.Size = v2
            Window.Sidebar.Position = UDim2.new(0, 1, 0, 1)
            Window.Sidebar.ClipsDescendants = not v5
            local UICorner_2 = Window.Sidebar:FindFirstChildOfClass("UICorner")

            if UICorner_2 then
                UICorner_2.CornerRadius = UDim.new(0, if not v5 then 2 else 5)
            end
        end

        if Window.LinoriaHeader then
            Window.LinoriaHeader.Visible = v6
        end

        if Window.LinoriaTabIndicator then
            Window.LinoriaTabIndicator.Visible = v6
            Window.LinoriaTabIndicator.BackgroundColor3 = u54.PrimaryColor
        e
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.ck #2 keys=Clip range=47319-48099 ---
12:55:19 -- [PB MOD TRACE] omaticSize.X,
            TextColor3 = u54.TextPrimary,
            TextXAlignment = Enum.TextXAlignment.Center,
            Parent = v4,
        }
    )
    local v7 = u68.create(
        "Frame",
        {
            BackgroundTransparency = 0,
            ClipsDescendants = true,
            Active = false,
            Corner = 2,
            Size = UDim2.new(0, 146, 1, -2),
            Position = UDim2.new(0, 1, 0, 1),
            BackgroundColor3 = u54.Sidebar,
            Stroke = {Name = "SidebarStroke", Color = u54.SidebarStroke},
            Parent = u1653,
        }
    )
    local v8 = v7:FindFirstChild("SidebarStroke")
    local v9 = u68.create(
        "Frame",
        {
            BackgroundTransparency = 0,
            ZIndex = 5,
            Active = fa
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.ck #3 keys=Clip range=58628-59408 ---
12:55:19 -- [PB MOD TRACE]  v25.Text = Subtitle
    v25.TextColor3 = u54.TextMuted
    v25.Font = Enum.Font.Gotham
    v25.Parent = v19
    local v26 = create_29("TextLabel", v25)
    local v27 = u68.create(
        "Frame",
        {
            BackgroundTransparency = 0,
            ClipsDescendants = false,
            Active = true,
            Corner = 2,
            Size = UDim2.new(1, -154, 1, -2),
            Position = UDim2.new(0, 153, 0, 1),
            BackgroundColor3 = u54.Content,
            Stroke = {Name = "ContentStroke", Color = u54.ContentStroke},
            Parent = u1653,
        }
    )
    local v28 = v27:FindFirstChild("ContentStroke")
    local v29 = u68.create(
        "ImageLabel",
        {
            Image = "rbxassetid://81787065786753",
            ImageTranspar
12:55:19 -- [PB MOD TRACE] PROGRESS 52/184 ReplicatedStorage.SharedEngine.bs.cr reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.cr bytes=46032 totalHits=6 displayed=6
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.cr #1 keys=Clip range=2709-3489 ---
12:55:19 -- [PB MOD TRACE]   }
    )
    local Position = u80.Position

    if Library.ApplyUIScaleTo then
        Library:ApplyUIScaleTo(u80)
    end

    local v5 = u24.create(
        "Frame",
        {
            LayoutOrder = 1,
            BackgroundTransparency = 0,
            ClipsDescendants = true,
            Active = true,
            ZIndex = 6001,
            Corner = 2,
            Size = UDim2.new(0, 0, 0, 22),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = u12.Content,
            Stroke = u12.CardStroke,
            Theme = {BackgroundColor3 = "Content"},
            Parent = u80,
        }
    )
    local UIStroke_2 = v5:FindFirstChildOfClass("UIStroke")

    u12.bind(UIStroke_2, "Color", "CardStroke")

    local v6 = u24.create(
        "Fram
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.cr #2 keys=Clip range=12347-13127 ---
12:55:19 -- [PB MOD TRACE]                a1.KeyBadge.Size = UDim2.new(0, v2, 0, v5)
                local KeyBadge_3 = a1.KeyBadge
                local Accent = if not a2 then u12.Content else u12.Accent
                KeyBadge_3.BackgroundColor3 = Accent
                a1.KeyBadge.ClipsDescendants = not a2

                if a1.KeyTopLine then
                    a1.KeyTopLine.Visible = not a2
                    a1.KeyTopLine.BackgroundColor3 = u12.Accent
                end

                if a1.KeyCorner then
                    a1.KeyCorner.CornerRadius = UDim.new(0, if not a2 then 2 else 4)
                end

                if a1.KeyStroke then
                    a1.KeyStroke.Enabled = not a2
                    a1.KeyStroke.Color = u12.CardStroke
                end

             
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.cr #3 keys=Clip range=15310-16090 ---
12:55:19 -- [PB MOD TRACE]           local ModeBadge_2 = a1.ModeBadge
                local Accent_2 = if not a2 then u12.Content else u12.Accent
                ModeBadge_2.BackgroundColor3 = Accent_2
                a1.ModeBadge.BackgroundTransparency = 0
                a1.ModeBadge.ClipsDescendants = not a2

                if a1.ModeTopLine then
                    a1.ModeTopLine.Visible = not a2
                    a1.ModeTopLine.BackgroundColor3 = u12.Accent
                end

                if a1.ModeCorner then
                    a1.ModeCorner.CornerRadius = UDim.new(0, if not a2 then 2 else 4)
                end

                if a1.ModeStroke then
                    a1.ModeStroke.Enabled = not a2
                    a1.ModeStroke.Color = u12.CardStroke
                end

     
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.cr #4 keys=Clip range=20967-21747 ---
12:55:19 -- [PB MOD TRACE]   v10 = v12
                        else
                            v10 = v11
                        end

                        v9 = v10 + 4
                        v5 = max(20, v9)
                        create = u24.create
                        v8 = {ClipsDescendants = false, Active = true, ZIndex = 6001, Corner = 2}
                        Flag = j.Flag or j.Name or "Item"
                        v8.Name = "KeybindRow_" .. Flag
                        v8.Size = UDim2.new(0, 0, 0, 20)
                        v8.AutomaticSize = Enum.AutomaticSize.X
                        v8.Stroke = u12.CardStroke
                        v8.Padding = {0, 0}
                        v8.List = {
                            3,
                            Enum.FillDirection.Horizonta
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.cr #5 keys=Clip range=22349-23129 ---
12:55:19 -- [PB MOD TRACE] C, u302)

                        v11 = u24.create(
                            "Frame",
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 0,
                                ClipsDescendants = true,
                                ZIndex = 6002,
                                Corner = 2,
                                Size = UDim2.new(0, v4, 0, 20),
                                BackgroundColor3 = u12.Content,
                                Visible = v28,
                                Stroke = u12.CardStroke,
                                Parent = v6,
                            }
                        )
                        v12 = v11:FindFirstChildOfClass("UICorner")
    
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.cr #6 keys=Clip range=26367-27147 ---
12:55:19 -- [PB MOD TRACE]         )
                        v21 = u24.create(
                            "Frame",
                            {
                                LayoutOrder = 3,
                                BackgroundTransparency = 0,
                                ClipsDescendants = true,
                                ZIndex = 6002,
                                Corner = 2,
                                Size = UDim2.new(0, v5, 0, 20),
                                BackgroundColor3 = u12.Content,
                                Stroke = u12.CardStroke,
                                Parent = v6,
                            }
                        )
                        v22 = v21:FindFirstChildOfClass("UICorner")
                        v23 = v21:FindFirstChildOfC
12:55:19 -- [PB MOD TRACE] PROGRESS 53/184 ReplicatedStorage.SharedEngine.bs.cy reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 54/184 ReplicatedStorage.SharedEngine.bs.dj.ak reason=SharedEngine
12:55:19 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.ak bytes=17781 totalHits=1 displayed=1
12:55:19 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.ak #1 keys=Clip range=1386-2166 ---
12:55:19 -- [PB MOD TRACE] k() -- Line: 4
        end
    end

    local v5 = v1.Visible ~= false
    local v6 = v1.IgnoreConfig == true
    local Cleaner = a1.Tab.Window.Cleaner
    local Library = a1.Tab.Window.Library
    local v7 = u20.createRow(a1, u9, "SliderRow_", 30, v5)
    v7.ClipsDescendants = false
    local v8 = u20.create(
        "TextLabel",
        {
            Active = true,
            Size = UDim2.new(1, -70, 0, 12),
            Position = UDim2.new(0, 8, 0, 0),
            Text = v2,
            TextColor3 = u13.TextSecondary,
            Parent = v7,
        }
    )
    local u145 = u20.create(
        "TextBox",
        {
            ClearTextOnFocus = false,
            Active = true,
            Size = UDim2.new(0, 60, 0, 12),
            Position = UDim2.new(1, -68, 0, 0
12:55:19 -- [PB MOD TRACE] PROGRESS 55/184 ReplicatedStorage.SharedEngine.bs.dj.bg reason=SharedEngine
12:55:19 -- [PB MOD TRACE] PROGRESS 56/184 ReplicatedStorage.SharedEngine.bs.dj.bq reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.bq bytes=179150 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.bq #1 keys=Clip range=7837-8617 ---
12:55:20 -- [PB MOD TRACE]         {
            Active = true,
            Size = UDim2.new(1, 0, 0, v7),
            Visible = v8,
            Parent = a1.Items,
        }
    )
    local u77 = u27.create(
        "Frame",
        {
            BackgroundTransparency = 0,
            ClipsDescendants = true,
            Active = true,
            Corner = 4,
            Size = UDim2.new(1, -16, 1, -4),
            Position = UDim2.new(0, 8, 0, 2),
            BackgroundColor3 = u20.Card,
            Stroke = u20.CardStroke,
            Parent = u55,
        }
    )
    local v9 = u27.create(
        "TextButton",
        {
            Text = "",
            ZIndex = 25,
            Active = true,
            Size = UDim2.new(1, 0, 1, 0),
            Parent = u77,
        }
    )
    local v10 = 
12:55:20 -- [PB MOD TRACE] PROGRESS 57/184 ReplicatedStorage.SharedEngine.bs.dj.bv reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.bv bytes=2499 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.bv #1 keys=Clip range=869-1649 ---
12:55:20 -- [PB MOD TRACE] lignment.Left
                else
                    Enum.TextXAlignment.Right
        else
            Enum.TextXAlignment.Center
    local Height = v1.Height or (if not string.find(Text, "\n") then 18 else 28)
    local create = u13.create
    local v4 = {ClipsDescendants = true, Active = true}
    local v5 = v3 and UDim2.new(1, 0, 0, Height) or UDim2.new(1, 0, 0, 0)
    v4.Size = v5
    v4.Visible = v3
    v4.Parent = a1.Items
    v2 = create("Frame", v4)
    local create_2 = u13.create
    v4 = {Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 8, 0, 0), Text = Text}
    local Color = v1.Color or u6.TextSecondary
    v4.TextColor3 = Color
    local TextSize = v1.TextSize or v1.Size or 12
    v4.TextSize = TextSize
    v4.Font = Enum.Font.Gotham
    v4.TextXAl
12:55:20 -- [PB MOD TRACE] PROGRESS 58/184 ReplicatedStorage.SharedEngine.bs.dj.ca reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.ca bytes=22559 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.ca #1 keys=Clip range=692-1472 ---
12:55:20 -- [PB MOD TRACE] t Callback then
        function Callback() -- Line: 4
        end
    end

    local v4 = v1.Visible ~= false
    local v5 = v1.IgnoreConfig == true
    local Cleaner = a1.Tab.Window.Cleaner
    local v6 = ao.createRow(a1, u9 or v2, "Toggle_", 21, v4)
    v6.ClipsDescendants = false
    v6.Active = false
    local v7 = ao.create(
        "TextButton",
        {Text = "", ZIndex = 1, Size = UDim2.new(1, -110, 1, 0), Parent = v6}
    )
    local create_2 = ao.create
    local v8 = {
        BackgroundTransparency = 0,
        Corner = 1,
        Size = UDim2.new(0, 10, 0, 10),
        Position = UDim2.new(0, 8, 0.5, -5),
    }
    local ItemActive = v3 and u13.ItemActive or u13.ItemBackground
    v8.BackgroundColor3 = ItemActive
    v8.Stroke = u13.ItemStroke
    v8.Paren
12:55:20 -- [PB MOD TRACE] PROGRESS 59/184 ReplicatedStorage.SharedEngine.bs.dj.co reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.co bytes=74730 totalHits=2 displayed=2
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.co #1 keys=Clip range=5414-6194 ---
12:55:20 -- [PB MOD TRACE]  255)
end

local function o(a1, a2, a3, a4, a5, a6)
    -- Line: 4
    -- upvalues: u24 (val), u17 (val), clamp (val), round (val), u10 (val)
    local u112
    local v1 = u24.create(
        "Frame",
        {
            Name = "SpeedSliderRow",
            ClipsDescendants = false,
            Active = true,
            Size = UDim2.new(1, 0, 0, 26),
            Position = UDim2.new(0, 0, 0, a2),
            ZIndex = a5,
            Parent = a1,
        }
    )

    u24.create(
        "TextLabel",
        {
            Name = "SpeedTitle",
            Text = "Speed",
            TextSize = 11,
            Active = true,
            Size = UDim2.new(1, -50, 0, 12),
            TextColor3 = u17.TextSecondary,
            ZIndex = a5,
            Parent = v1,
        }

12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.co #2 keys=Clip range=23163-23943 ---
12:55:20 -- [PB MOD TRACE] 3 = a3 and a1.Type == "Dropdown"

    if not a3 then
        local create = u24.create
        local v14 = {Active = true, Name = "ColorpickerRow_" .. u10_2}
        v1 = v6 and UDim2.new(1, 0, 0, 21) or UDim2.new(1, 0, 0, 0)
        v14.Size = v1
        v14.ClipsDescendants = not v6
        v14.Visible = v6
        v14.Parent = Section.Items
        v11 = create("Frame", v14)
        v12 = u24.create(
            "TextLabel",
            {
                TextSize = 12,
                Active = true,
                Size = UDim2.new(1, -70, 1, 0),
                Position = UDim2.new(0, 8, 0, 0),
                Text = v3,
                TextColor3 = u17.TextSecondary,
                Font = Enum.Font.Gotham,
                Parent = v11,
            }
        )
     
12:55:20 -- [PB MOD TRACE] PROGRESS 60/184 ReplicatedStorage.SharedEngine.bs.dj.cp reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 61/184 ReplicatedStorage.SharedEngine.bs.dj.cq reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 62/184 ReplicatedStorage.SharedEngine.bs.dj.dl reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.dl bytes=16072 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.dl #1 keys=Clip range=2359-3139 ---
12:55:20 -- [PB MOD TRACE]     local Cleaner = v1.Tab.Window.Cleaner
    local Library = v1.Tab.Window.Library
    local create = u21.create
    local v8 = {Active = true, Name = "Hitparts_" .. v6}
    v3 = v7 and UDim2.new(1, 0, 0, 260) or UDim2.new(1, 0, 0, 0)
    v8.Size = v3
    v8.ClipsDescendants = not v7
    v8.Visible = v7
    v8.Parent = v1.Items
    v2 = create("Frame", v8)
    local u230 = u21.create(
        "Frame",
        {
            Active = true,
            Size = UDim2.new(0, 192, 0, 240),
            Position = UDim2.new(0.5, -96, 0, 10),
            Parent = v2,
        }
    )
    v8 = u21.create(
        "TextLabel",
        {
            Text = "L",
            TextSize = 13,
            Size = UDim2.new(0, 18, 0, 18),
            Position = UDim2.new(0, 8, 0, 8),
       
12:55:20 -- [PB MOD TRACE] PROGRESS 63/184 ReplicatedStorage.SharedEngine.bs.dj.dz reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 64/184 ReplicatedStorage.SharedEngine.bs.dj.ee reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 65/184 ReplicatedStorage.SharedEngine.bs.dj.ei reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.ei bytes=8304 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.ei #1 keys=Clip range=531-1311 ---
12:55:20 -- [PB MOD TRACE] end
    local v4 = v1.Visible ~= false
    local Cleaner = a1.Tab.Window.Cleaner
    local v5 = u20.createRow(a1, v2:gsub("%s+", ""), "ListRow_", v3, v4)
    local v6 = u20.create(
        "Frame",
        {
            BackgroundTransparency = 0,
            ClipsDescendants = true,
            Active = true,
            Corner = 2,
            Size = UDim2.new(1, -16, 1, -2),
            Position = UDim2.new(0, 8, 0, 1),
            BackgroundColor3 = u13.ListBackground,
            Stroke = u13.ListStroke,
            Parent = v5,
        }
    )
    local v7 = v6:FindFirstChildOfClass("UIStroke")
    local v8 = u20.create(
        "ScrollingFrame",
        {
            Active = true,
            List = 2,
            Size = UDim2.new(1, 0, 1, 0),
            ScrollB
12:55:20 -- [PB MOD TRACE] PROGRESS 66/184 ReplicatedStorage.SharedEngine.bs.dj.ej reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.ej bytes=11432 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.ej #1 keys=Clip range=1861-2641 ---
12:55:20 -- [PB MOD TRACE] nd

    local u544 = v15

    if u544 then
        u544 = true

        if not (u449 >= 4) then
            u544 = 175 < v14 + v3
        end
    end

    v14 = if not u544 then 22 else 36
    local v16 = ao.createRow(a1, u559, "DropletRow_", v14, v1)
    v16.ClipsDescendants = false
    local u539 = nil
    local v17 = {
        BackgroundTransparency = 0,
        Active = true,
        Corner = 2,
        BackgroundColor3 = u13.DropletBackground,
        Stroke = u13.DropletStroke,
        Parent = v16,
    }

    if u544 then
        u539 = ao.create(
            "TextLabel",
            {
                Active = true,
                Size = UDim2.new(1, -16, 0, 12),
                Position = UDim2.new(0, 8, 0, 0),
                Text = v8,
                TextColo
12:55:20 -- [PB MOD TRACE] PROGRESS 67/184 ReplicatedStorage.SharedEngine.bs.dj.fk reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.fk bytes=26396 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.fk #1 keys=Clip range=8887-9667 ---
12:55:20 -- [PB MOD TRACE]              u395 = os.clock()
                end

                u391 = false
                u392 = false
            end
        end))
    )

    local u476 = u20.create(
        "ScrollingFrame",
        {
            ScrollBarThickness = 0,
            ClipsDescendants = false,
            Active = true,
            List = 4,
            Size = UDim2.new(1, 0, 0, 0),
            Position = UDim2.new(0, 0, 0, 26),
            AutomaticSize = Enum.AutomaticSize.Y,
            ScrollBarImageColor3 = u13.TextMuted,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ZIndex = v4 + 11,
            Padding = {0, 6, 0, 0},
            Parent = u277,
        }
    )
    local UIListLayout = u476:FindFirstChildOfClass("UIListLayout")
    local v11 = {
      
12:55:20 -- [PB MOD TRACE] PROGRESS 68/184 ReplicatedStorage.SharedEngine.bs.dj.fz reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.fz bytes=32108 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.fz #1 keys=Clip range=12113-12893 ---
12:55:20 -- [PB MOD TRACE] = UDim2.new(1, -16, 1, -74)
    u532.Position = UDim2.new(0, 8, 0, 66)
    u532.BackgroundColor3 = u33.Content
    u532.BackgroundTransparency = 0
    u532.BorderSizePixel = 0
    u532.Text = ""
    u532.AutoButtonColor = false
    u532.Active = true
    u532.ClipsDescendants = true
    u532.Parent = u46

    u40.addCorner(u532, 4)

    local u567 = u40.addStroke(u532, u33.CardStroke, 1)
    local u572 = u40.create(
        "ScrollingFrame",
        {}
    )
    u572.Name = "ConsoleScroll"
    u572.Size = UDim2.new(1, 0, 1, 0)
    u572.BackgroundTransparency = 1
    u572.BorderSizePixel = 0
    u572.ScrollBarThickness = 5
    u572.ScrollBarImageColor3 = u33.ListScrollbar
    u572.ScrollBarImageTransparency = 0
    u572.BottomImage = "rbxasset://textures/ui/Scroll/scroll-
12:55:20 -- [PB MOD TRACE] PROGRESS 69/184 ReplicatedStorage.SharedEngine.bs.dj.g reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.g bytes=96462 totalHits=27 displayed=27
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.g #1 keys=Clip range=12126-12906 ---
12:55:20 -- [PB MOD TRACE] = UDim2.new(1, -16, 1, -90)
    u491.Position = UDim2.new(0, 8, 0, 66)
    u491.BackgroundColor3 = u37.Content
    u491.BackgroundTransparency = 0
    u491.BorderSizePixel = 0
    u491.Text = ""
    u491.AutoButtonColor = false
    u491.Active = true
    u491.ClipsDescendants = true
    u491.Parent = u46

    u44.addCorner(u491, 4)

    local u526 = u44.addStroke(u491, u37.CardStroke, 1)
    local u531 = u44.create(
        "ScrollingFrame",
        {}
    )
    u531.Name = "CodeScroll"
    u531.Size = UDim2.new(1, 0, 1, 0)
    u531.BackgroundTransparency = 1
    u531.BorderSizePixel = 0
    u531.ScrollBarThickness = 5
    u531.ScrollBarImageColor3 = u37.ListScrollbar
    u531.ScrollBarImageTransparency = 0
    u531.BottomImage = "rbxasset://textures/ui/Scroll/scroll-mid
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.g #2 keys=Clip range=17628-18408 ---
12:55:20 -- [PB MOD TRACE] ackgroundTransparency = 1
        v5.TextColor3 = u37.TextPrimary
        v5.TextXAlignment = Enum.TextXAlignment.Left
        v5.TextYAlignment = Enum.TextYAlignment.Center
        v5.Font = Code
        v5.TextSize = 13
        v5.RichText = true
        v5.ClipsDescendants = false
        v5.ZIndex = 2
        v5.Parent = v1
        u739[i] = {
            lastSelSt = -1,
            lastSelEn = -1,
            f = v1,
            nB = v3,
            n = v4,
            t = v5,
            s = v2,
            wd = {},
        }
    end

    local u859 = u44.create(
        "Frame",
        {}
    )
    u859.Name = "GutterSeparator"
    u859.Size = UDim2.new(0, 1, 1, 0)
    u859.Position = UDim2.new(0, 38, 0, 0)
    u859.BackgroundColor3 = u37.CardStroke
    u859.Back
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.g #3 keys=clip,clip,clip,clip,clip,clip,clip,clip,clip,clip,clip range=48611-50645 ---
12:55:20 -- [PB MOD TRACE] u735 = -1

        nk()

        u628.BackgroundColor3 = fromRGB(255, 200, 80)
        u662.Text = "Modified"

        ni()
    end

    local function Sa() -- Line: 4; upvalues: Sf (val), u662 (val), u628 (val), fromRGB (upval), u560 (val)
        local read_clipboard = syn and syn.read_clipboard or getclipboard

        if read_clipboard then
            local success, err = pcall(read_clipboard)

            if success and type(err) == "string" and err ~= "" then
                Sf(err)

                u662.Text = "Pasted from clipboard!"
                u628.BackgroundColor3 = fromRGB(120, 220, 140)

                return
            end
        end

        u560:CaptureFocus()

        u662.Text = "Hold code to Paste"
        u628.BackgroundColor3 = fromRGB(240, 180, 60)
    end

    local function SZ()
        -- Line: 4
        -- upvalues: u712 (ref), u710 (ref), u713 (ref), u711 (ref), u736 (ref), u708 (ref), u730 (ref), u560 (val)
        -- upvalues: u662 (val), u628 (val), fromRGB (upval)
        local u15
        local v1 = true

        if u712 == u710 then
            v1 = u713 ~= u711
        end

        if not v1 then
            if not u736 then
                u736 = table.concat(u708, "\n")
            end

            u15 = u736
        else
            u15 = getSelectedText()
        end

        if u15 and u15 ~= "" then
            local write_clipboard = syn and syn.write_clipboard or setclipboard

            if write_clipboard then
                pcall(write_clipboard, u15)
            end

            pcall(function() -- Line: 4; upvalues: u730 (upval), u560 (upval), u15 (val)
                u730 = true
                u560.Text = u15
                u560.SelectionStart = 1
                u560.CursorPosition = #u15 + 1

                task.delay(
                    0.1,
                    function() -- Line: 4; upvalues: u730 (upval)
                        u730 = false
                    end
                )
            end)

            local v2 = true

      
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.g #4 keys=clip,clip,clip,clip,clip range=67854-68771 ---
12:55:20 -- [PB MOD TRACE]          end
                end

                if v1 ~= "" then
                    u730 = true
                    u560.Text = v1
                    u560.SelectionStart = 1
                    u560.CursorPosition = #v1 + 1
                    local write_clipboard = syn and syn.write_clipboard or setclipboard

                    if write_clipboard then
                        pcall(write_clipboard, v1)
                    end

                    task.delay(
                        0.1,
                        function() -- Line: 4; upvalues: u730 (upval)
                            u730 = false
                        end
                    )
                end

                return
            end

            if v8 and a1.KeyCode == Enum.KeyCode.X then
                v1 = true

                if u712 == u710 then
                    v1 = u713 ~= u711
                end

                if 
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.g #5 keys=clip,clip,clip,clip,clip,clip,clip,clip,clip range=69764-71627 ---
12:55:20 -- [PB MOD TRACE]     v5 = (u708[v1] or ""):sub(v2 + 1, v4)
                    end

                    u730 = true
                    u560.Text = v5
                    u560.SelectionStart = 1
                    u560.CursorPosition = #v5 + 1
                    local write_clipboard_2 = syn and syn.write_clipboard or setclipboard

                    if write_clipboard_2 then
                        pcall(write_clipboard_2, v5)
                    end

                    task.delay(
                        0.1,
                        function() -- Line: 4; upvalues: u730 (upval)
                            u730 = false
                        end
                    )

                    nK()
                    nC()

                    u722 = x((u708[u710] or ""):sub(1, u711))
                    u736 = nil

                    nN()
                    ny()

                    u734 = 0
                    u735 = -1

                    nk()

                    u628.BackgroundColor3 = fromRGB(255, 200, 80)
                    u662.Text = "Modified"

                    ni()
                end

                return
            end

            if v8 and a1.KeyCode == Enum.KeyCode.V then
                local _getclipboard = getclipboard

                if _getclipboard then
                    local success_3, err = pcall(_getclipboard)

                    if success_3 and type(err) == "string" and err ~= "" then
                        local v9
                        u730 = true

                        nK()
                        nC()

                        v4 = string.split(((err:gsub("\r\n", "\n")):gsub("\r", "\n")):gsub("\t", "    "), "\n")
                        v5 = u708[u710] or ""
                        v6 = v5:sub(1, u711)
                        local v10 = v5:sub(u711 + 1)

                        if #v4 ~= 1 then
    
12:55:20 -- [PB MOD TRACE] PROGRESS 70/184 ReplicatedStorage.SharedEngine.bs.dj.j reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 71/184 ReplicatedStorage.SharedEngine.bs.dj.o reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dj.o bytes=68555 totalHits=2 displayed=2
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.o #1 keys=Clip range=4270-5050 ---
12:55:20 -- [PB MOD TRACE] (val), u14 (upval)
        return Library and Library.Theme or u14
    end

    local Theme = Library and Library.Theme or u14
    local v7 = if not u1023 then "DropdownRow_" else "DropdownToggleRow_"
    local v8 = u21.createRow(a1, u1028, v7, 42, v5)
    v8.ClipsDescendants = not u1023
    local v9 = u21.create(
        "TextLabel",
        {
            TextSize = 12,
            Active = true,
            Size = UDim2.new(1, -16, 0, 14),
            Position = UDim2.new(0, 8, 0, 0),
            Text = Name,
            TextColor3 = Theme.TextSecondary,
            Font = Enum.Font.Gotham,
            Parent = v8,
        }
    )
    local v10 = {
        BackgroundTransparency = 0,
        Active = true,
        Corner = 2,
        Size = UDim2.new(1, -16, 0, 22),
  
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dj.o #2 keys=Clip range=11322-12102 ---
12:55:20 -- [PB MOD TRACE] opdownToggleOverlay_") .. u1028,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = u660,
            Parent = Window.Gui,
        }
    )
    local u1104 = u21.create(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Active = true,
            Visible = false,
            Corner = 3,
            Name = (if not u1023 then "DropdownPopup_" else "DropdownTogglePopup_") .. u1028,
            Size = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = Theme.DropdownPopupBackground,
            ZIndex = u660 + 10,
            Stroke = Theme.DropdownPopupStroke,
            Parent = Window.Gui,
        }
    )
    local u1109 = u1104:FindFirstChildOfClass("UIStroke")
    u1109.Transparency = 1

   
12:55:20 -- [PB MOD TRACE] PROGRESS 72/184 ReplicatedStorage.SharedEngine.bs.dm reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 73/184 ReplicatedStorage.SharedEngine.bs.dn reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.dn bytes=41107 totalHits=3 displayed=3
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dn #1 keys=Clip range=2931-3711 ---
12:55:20 -- [PB MOD TRACE]    }
    )
    local Position = u80.Position

    if Library.ApplyUIScaleTo then
        Library:ApplyUIScaleTo(u80)
    end

    local v5 = ao.create(
        "Frame",
        {
            LayoutOrder = 1,
            BackgroundTransparency = 0,
            ClipsDescendants = true,
            Active = true,
            ZIndex = 6001,
            Corner = 2,
            Size = UDim2.new(0, 0, 0, 22),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = u11.Card,
            Stroke = u11.CardStroke,
            Theme = {BackgroundColor3 = "Card"},
            Parent = u80,
        }
    )
    local UIStroke_2 = v5:FindFirstChildOfClass("UIStroke")

    u11.bind(UIStroke_2, "Color", "CardStroke")

    local v6 = ao.create(
        "Frame",
   
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dn #2 keys=Clip range=15065-15845 ---
12:55:20 -- [PB MOD TRACE] a1 (val), Cleaner (val), q (val)
        -- upvalues: u319 (val), Library (val), u50 (upval), LocalPlayer (upval), u375 (ref), u5 (upval), u374 (val)
        -- upvalues: R (val)
        local v1 = ao.create(
            "Frame",
            {
                ClipsDescendants = false,
                Active = true,
                ZIndex = 6001,
                Corner = 2,
                Name = "SpectatorRow_" .. tostring(a1_2.UserId),
                Size = UDim2.new(0, 0, 0, 20),
                AutomaticSize = Enum.AutomaticSize.X,
                Stroke = u11.CardStroke,
                Padding = {0, 0},
                List = {
                    3,
                    Enum.FillDirection.Horizontal,
                    nil,
                    Enum.VerticalAlignme
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.dn #3 keys=Clip range=16157-16937 ---
12:55:20 -- [PB MOD TRACE] stLayout = v1:FindFirstChildOfClass("UIListLayout")

        u17.bind(u80, v1, a1, Cleaner, q, u319)

        local v4 = ao.create(
            "Frame",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 0,
                ClipsDescendants = true,
                ZIndex = 6002,
                Corner = 2,
                Size = UDim2.new(0, 20, 0, 20),
                BackgroundColor3 = u11.Background,
                Stroke = u11.CardStroke,
                Parent = v1,
            }
        )
        local v5 = v4:FindFirstChildOfClass("UICorner")
        local v6 = v4:FindFirstChildOfClass("UIStroke")
        local v7 = Library:AddGlow(v4, 4, 0.7, u11.Accent)
        v7.ZIndex = 6001

        Library:SetGlowVisibility(v7, false)

 
12:55:20 -- [PB MOD TRACE] PROGRESS 74/184 ReplicatedStorage.SharedEngine.bs.du reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 75/184 ReplicatedStorage.SharedEngine.bs.ey reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 76/184 ReplicatedStorage.SharedEngine.bs.fc reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 77/184 ReplicatedStorage.SharedEngine.bs.fi reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 78/184 ReplicatedStorage.SharedEngine.bs.fj reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.fj bytes=494578 totalHits=2 displayed=2
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.fj #1 keys=Reload,Clip range=7573-9107 ---
12:55:20 -- [PB MOD TRACE] nsparency = 259,
    Misc_BuyBot = 260,
    Misc_BuyBot_SlotMain = 261,
    Misc_BuyBot_SlotSecondary = 262,
    Misc_BuyBot_SlotOther = 263,
    ESP_Layout = 264,
    FakeLag_Enabled = 132,
    FakeLag_Limit = 133,
    FakeLag_Variability = 134,
    Misc_AutoReload = 135,
    Misc_Hitlogs = 136,
    Misc_Knifebot = 137,
    Misc_PreserveKillfeed = 138,
    Movement_FakeDuck = 140,
    Movement_FakeDuckKey = 141,
    Movement_FastLadder = 142,
    Movement_FastStop = 143,
    Movement_FastStop_InAir = 144,
    Movement_WasdStrafe = 145,
    Remove_Scope_Overlay = 146,
    Scope_x1_scale = 147,
    Scope_x2_scale = 148,
    Settings_ConfigName = 149,
    Settings_Glow = 150,
    Settings_Hitlogs = 151,
    Settings_Keybinds = 152,
    Settings_LuaName = 153,
    Settings_MenuBind = 154,
    Settings_PreserveKillfeed = 155,
    Settings_PrimaryColor = 254,
    Settings_SecondaryColor = 255,
    Settings_UIScale = 156,
    Settings_Watermark = 157,
    Settings_WatermarkElements = 158,
    Thirdperson_ClipCamera = 159,
    Thirdperson_Distance = 160,
    Thirdperson_Keybind = 161,
    Thirdperson_Master = 162,
    ca = 163,
    VM_CustomArms = 164,
    VM_CustomArms_Color = 165,
    VM_CustomArms_Material = 166,
    VM_CustomArms_Transparency = 167,
    VM_CustomWeapon = 168,
    VM_CustomWeapon_Color = 169,
    VM_CustomWeapon_Material = 170,
    VM_CustomWeapon_Transparency = 171,
    VM_NoBob = 172,
    VM_NoRecoil = 173,
    VM_Offset_X = 174,
    VM_Offset_Y = 175,
    VM_Offset_Z = 176,
    Vis_BulletTracer
12:55:20 -- [PB MOD TRACE] PROGRESS 79/184 ReplicatedStorage.SharedEngine.bs.fo reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 80/184 ReplicatedStorage.SharedEngine.bs.fu reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 81/184 ReplicatedStorage.SharedEngine.bs.i reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 82/184 ReplicatedStorage.SharedEngine.bs.m reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.bs.m bytes=28110 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.bs.m #1 keys=Clip range=1954-2734 ---
12:55:20 -- [PB MOD TRACE] Y.Offset - 10
            end

            Position = UDim2.new(0.5, Offset, 0.5, v2)
        else
            Position = UDim2.new(0, 14, 0, 52)
        end
    end

    local create_2 = u23.create
    local v3 = {
        BackgroundTransparency = 0,
        ClipsDescendants = true,
        Active = true,
        ZIndex = 5000,
        Corner = 2,
    }
    local v4 = TouchEnabled and Vector2.new(0, 0) or Vector2.new(0, 1)
    v3.AnchorPoint = v4
    v3.Position = Position
    v3.Size = UDim2.new(0, 0, 0, 24)
    v3.BackgroundColor3 = u11.Content
    v3.Visible = u10
    v3.Stroke = u11.CardStroke
    v3.Theme = {BackgroundColor3 = "Content"}
    v3.Parent = u26
    local u144 = create_2("Frame", v3)
    local Position_2 = u144.Position

    if Library.ApplyUIScaleTo th
12:55:20 -- [PB MOD TRACE] PROGRESS 83/184 ReplicatedStorage.SharedEngine.bs.r reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 84/184 ReplicatedStorage.SharedEngine.bs.x reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 85/184 ReplicatedStorage.SharedEngine.cc reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 86/184 ReplicatedStorage.SharedEngine.cg reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 87/184 ReplicatedStorage.SharedEngine.cs reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 88/184 ReplicatedStorage.SharedEngine.cx reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 89/184 ReplicatedStorage.SharedEngine.da reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.da bytes=7834 totalHits=3 displayed=3
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.da #1 keys=Ammo range=211-991 ---
12:55:20 -- [PB MOD TRACE] aitForChild("ep"))
local v1 = require(script.Parent:WaitForChild("bb"))
local u31 = require(script.Parent:WaitForChild("ax")).New(9)

u31:SetItem(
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

u31:EquipSlot(3)

local u45 = create(257, 100)
local u50 = create(257, 0)
local u55 = create(257, false)
local u60 = create(257, false)
local u65 = create(257, false)
local u70 = create(257, 1)
local u75 = create(257, 0)
local v2 = create(257, 0)
local v3 = create(257, 0)
local v4 = create(257, 0)
local v5 = create(257, 0)
local v6 = create(257, false)
local v7 = create(257, 0)
local v8 = create(257, "CT")
local v9 = create(257, false)
local v10 = create(257, false)
local v11 
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.da #2 keys=Reload,GetSpread range=2291-3092 ---
12:55:20 -- [PB MOD TRACE] ySlotId = 0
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
u167.Predict
12:55:20 -- [PB MOD TRACE] PROGRESS 90/184 ReplicatedStorage.SharedEngine.db reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.db bytes=34373 totalHits=10 displayed=10
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.db #1 keys=OP_CL_WEAPON_ACTION,OP_CL_WEAPON_ACTION,SV_ADMIN_SYNC,SV_ADMIN_SYNC range=1667-3138 ---
12:55:20 -- [PB MOD TRACE] Enums.WEAPON_C4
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
local OP_SV_HIT_NOTIFY = OP.OP_SV_HIT
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.db #2 keys=WriteClientWeaponAction range=5651-6431 ---
12:55:20 -- [PB MOD TRACE] 11, a12, a13, a14, a15)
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
    local v11 = buff
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.db #3 keys=WriteClientWeaponAction range=19298-20078 ---
12:55:20 -- [PB MOD TRACE] end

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
        Movement = {WriteMoveConfig = cl, ReadMoveCon
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.db #4 keys=SV_ADMIN_SYNC,SV_ADMIN_SYNC,ReadAdminSync range=27924-29094 ---
12:55:20 -- [PB MOD TRACE]  buffer.writeu8(v1, 0, OP_CL_ADMIN_COMMAND)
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
                return dy.WriteAdminAnnounce(a1, a2, a3, a
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.db #5 keys=WriteClientWeaponAction range=31067-31847 ---
12:55:20 -- [PB MOD TRACE] ,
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


12:55:20 -- [PB MOD TRACE] PROGRESS 91/184 ReplicatedStorage.SharedEngine.df reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.df bytes=12255 totalHits=5 displayed=5
12:55:20 -- [PB MOD TRACE] FULL_SOURCE_BEGIN ReplicatedStorage.SharedEngine.df
12:55:20 -- [PB MOD TRACE] -- Script path: game:GetService("ReplicatedStorage").SharedEngine.df
-- Decompile time: 7.41 ms

local dx, u503, v1, v2, v3
local writeu8 = buffer.writeu8
local create = buffer.create
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Parent = script.Parent or ReplicatedStorage:WaitForChild("SharedEngine")
local u554 = require(Parent:WaitForChild("t"))
local u301 = require(Parent:WaitForChild("dy"))
local u344 = require(Parent:WaitForChild("eh"))
local db = require(Parent:WaitForChild("db"))
local OP = u301.OP
local OP_CL_EQUIP = OP.OP_CL_EQUIP
local OP_CL_SELECT_TEAM = OP.OP_CL_SELECT_TEAM
local OP_CL_BUY = OP.OP_CL_BUY
local OP_CL_LOAD_CONFIG = OP.OP_CL_LOAD_CONFIG
local OP_CL_FETCH_CONFIGS = OP.OP_CL_FETCH_CONFIGS
local OP_CL_DELETE_CONFIG = OP.OP_CL_DELETE_CONFIG
local OP_CL_FETCH_CROSSHAIR = OP.OP_CL_FETCH_CROSSHAIR
local OP_CL_ADMIN_HANDSHAKE = OP.OP_CL_ADMIN_HANDSHAKE
local OP_CL_ADMIN_COMMAND = OP.OP_CL_ADMIN_COMMAND
local OP_CL_PING_REPORT = OP.OP_CL_PING_REPORT
local OP_CL_SPECTATE_TARGET = OP.OP_CL_SPECTATE_TARGET
local OP_CL_MAP_VOTE = OP.OP_CL_MAP_VOTE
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

    writeu8(v2, 0, OP_CL_DELETE_CONFIG)
    writeu8(v2, 1, v1)
    buffer.writestring(v2, 2, a1, v1)
    FireServer_2(dx, v2)
end

function u289.SendFetchConfigs() -- Line: 4; upvalues: u247 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, u247)
end

function u289.SendSaveCrosshair(a1) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientSaveCrosshair(a1)))
end

function u289.SendFetchCrosshair() -- Line: 4; upvalues: u270 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, u270)
end

function u289.SendAdminHandshake()
    -- Line: 4
    -- upvalues: create (val), OP_CL_ADMIN_HANDSHAKE (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(1)
    writeu8(v1, 0, OP_CL_ADMIN_HANDSHAKE)
    FireServer_2(dx, v1)
end

function u289.SendAdminCommand(a1, a2, a3)
    -- Line: 4
    -- upvalues: create (val), OP_CL_ADMIN_COMMAND (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = a3 or 0
    local v2 = create(12)

    writeu8(v2, 0, OP_CL_ADMIN_COMMAND)
    writeu8(v2, 1, a1)
    writeu8(v2, 2, a2)
    writeu8(v2, 3, if v1 ~= 0 then 1 else 0)
    buffer.writef64(v2, 4, v1)
    FireServer_2(dx, v2)
end

function u289.SendAdminAnnounce(a1, a2, a3, a4) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteAdminAnnounce(a1, a2, a3, a4)))
end

function u289.SendPingReport(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_PING_REPORT (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(3)
    writeu8(v1, 0, OP_CL_PING_REPORT)

    local v2 = math.clamp(math.floor((tonumber(a1)) or 0), 0, 999)
    buffer.writeu16(v1, 1, v2)
    FireServer_2(dx, v1)
end

function u289.SendSpectateTarget(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_SPECTATE_TARGET (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(9)
    writeu8(v1, 0, OP_CL_SPECTATE_TARGET)

    local v2 = tonumber(a1)
    buffer.writef64(v1, 1, v2 or 0)
    FireServer_2(dx, v1)
end

local function M(a1, a2) -- Line: 4
    if a1 == "" then
        return ""
    end

    local v1 = utf8.offset(a1, a2 + 1)

    if v1 then
        return (string.sub(a1, 1, v1 - 1))
    end

    return a1
end

function u289.SendClantag(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_SET_CLANTAG (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1, v2
    local v3 = if not a1 then "" else tostring(a1)

    if v3 ~= "" then
        v2 = utf8.offset(v3, 33)
        v1 = if not v2 then v3 else string.sub(v3, 1, v2 - 1)
    else
        v1 = ""
    end

    v3 = #v1
    v2 = math.clamp(v3, 0, 96)

    if v2 < v3 then
        local v4 = v1

        if v4 ~= "" then
            local v5 = utf8.offset(v4, 25)
            v1 = if not v5 then v4 else string.sub(v4, 1, v5 - 1)
        else
            v1 = ""
        end

        v2 = #v1
    end

    v3 = create(v2 + 2)
    writeu8(v3, 0, OP_CL_SET_CLANTAG)
    writeu8(v3, 1, v2)

    if v2 > 0 then
        buffer.writestring(v3, 2, v1, v2)
    end

    FireServer_2(dx, v3)
end

function u289.InvokeAdminModeration(a1) -- Line: 4; upvalues: ex (val)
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
            error("[SEC_VIOLATION] Access to NetworkClient." .. (tostring(a2)) .. " rejected: unauthorized caller context")
        end

        return u289[a2]
    end,
    __newindex = function(a1, a2, a3) -- Line: 4
        error("[SEC_VIOLATION] NetworkClient is immutable")
    end,
    __tostring = function() -- Line: 4
        return "NetworkClient"
    end,
}

setmetatable(v4, v5)

return v4
12:55:20 -- [PB MOD TRACE] FULL_SOURCE_END ReplicatedStorage.SharedEngine.df
12:55:20 -- [PB MOD TRACE] PROGRESS 92/184 ReplicatedStorage.SharedEngine.di reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.di bytes=12215 totalHits=1 displayed=1
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.di #1 keys=Clip range=4209-4989 ---
12:55:20 -- [PB MOD TRACE] ame")
    v1.Name = "Banner"
    v1.AnchorPoint = Vector2.new(0.5, 0)
    v1.Position = UDim2.new(0.5, 0, 0, -160)
    v1.AutomaticSize = Enum.AutomaticSize.Y
    v1.BackgroundColor3 = u32
    v1.BackgroundTransparency = 0.05
    v1.BorderSizePixel = 0
    v1.ClipsDescendants = true
    v1.Visible = false
    v1.Parent = ScreenGui
    u76 = v1
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 7)
    UICorner.Parent = v1
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Name = "BorderStroke"
    UIStroke.Thickness = 1
    UIStroke.Color = u38
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = v1
    u77 = UIStroke
    local Frame = Instance.new("Frame")
    Frame.Name = "Content"
    Frame.Size = U
12:55:20 -- [PB MOD TRACE] PROGRESS 93/184 ReplicatedStorage.SharedEngine.ds reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 94/184 ReplicatedStorage.SharedEngine.ds.aw reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 95/184 ReplicatedStorage.SharedEngine.ds.d reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 96/184 ReplicatedStorage.SharedEngine.ds.dt reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 97/184 ReplicatedStorage.SharedEngine.ds.fb reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 98/184 ReplicatedStorage.SharedEngine.ds.fd reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 99/184 ReplicatedStorage.SharedEngine.dw reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 100/184 ReplicatedStorage.SharedEngine.dy reason=SharedEngine
12:55:20 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.dy bytes=10269 totalHits=4 displayed=4
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.dy #1 keys=OP_CL_WEAPON_ACTION,SV_ADMIN_SYNC range=38-1281 ---
12:55:20 -- [PB MOD TRACE] icatedStorage").SharedEngine.dy
-- Decompile time: 4.44 ms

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
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.dy #2 keys=SV_ADMIN_SYNC range=2458-3238 ---
12:55:20 -- [PB MOD TRACE] SV_USER_CONFIGS = 60,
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
            C4 
12:55:20 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.dy #3 keys=WriteClientWeaponAction range=6859-7639 ---
12:55:20 -- [PB MOD TRACE] en 0 else a15), -20, 20)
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

        loc
12:55:20 -- [PB MOD TRACE] PROGRESS 101/184 ReplicatedStorage.SharedEngine.e reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 102/184 ReplicatedStorage.SharedEngine.ea reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 103/184 ReplicatedStorage.SharedEngine.ea.au reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 104/184 ReplicatedStorage.SharedEngine.ea.ba reason=SharedEngine
12:55:20 -- [PB MOD TRACE] PROGRESS 105/184 ReplicatedStorage.SharedEngine.ea.y reason=SharedEngine
12:55:21 -- [PB MOD TRACE] PROGRESS 106/184 ReplicatedStorage.SharedEngine.ed reason=SharedEngine
12:55:21 -- [PB MOD TRACE] PROGRESS 107/184 ReplicatedStorage.SharedEngine.ed.ai reason=SharedEngine
12:55:21 -- [PB MOD TRACE] PROGRESS 108/184 ReplicatedStorage.SharedEngine.ed.eg reason=SharedEngine
12:55:21 -- [PB MOD TRACE] PROGRESS 109/184 ReplicatedStorage.SharedEngine.ed.eq reason=SharedEngine
12:55:21 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.ed.eq bytes=23459 totalHits=1 displayed=1
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ed.eq #1 keys=Reload range=9992-10772 ---
12:55:21 -- [PB MOD TRACE] hen
                    v1 = true

                    if find(a1, "Attack") == nil then
                        v1 = true

                        if find(a1, "Fire") == nil then
                            v1 = true

                            if find(a1, "Reload") == nil then
                                v1 = true

                                if find(a1, "Throw") == nil then
                                    v1 = find(a1, "Plant") ~= nil
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u7.isCrouchAnim(a1) -- Line: 4; upvalues: find (val)
    local v1 = false

    if a1 ~= nil then
        v1 = find(a1, "C
12:55:21 -- [PB MOD TRACE] PROGRESS 110/184 ReplicatedStorage.SharedEngine.ed.k reason=SharedEngine
12:55:21 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.ed.k bytes=67673 totalHits=6 displayed=6
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ed.k #1 keys=Reload range=12594-13374 ---
12:55:21 -- [PB MOD TRACE]                     RightShoulder = cf(0.15, -0.05, -0.2, -10, 22, 85),
                    LeftShoulder = cf(-0.15, -0.15, -0.4, 2, -38, -86),
                    RightGrip = deagleSpinPose(1080),
                },
            },
        },
    },
    DeagleReload = {
        Loop = false,
        FadeOut = 0.06,
        Priority = PRIORITY_ACTION2,
        Keyframes = {
            {
                Duration = 0.18,
                Wait = 0,
                Easing = E_SINE_OUT,
                Poses = {
                    RightShoulder = cf(0.14, 0.02, -0.18, -14, 26, 92),
                    LeftShoulder = cf(-0.18, -0.26, -0.28, 8, -26, -60),
                },
            },
            {
                Duration = 0.24,
                Wait = 0,
                E
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ed.k #2 keys=Reload range=19145-19925 ---
12:55:21 -- [PB MOD TRACE]          Easing = E_SINE_OUT,
                Poses = {
                    RightShoulder = cf(0.18, -0.04, 0.1, 5, 18, 77),
                    LeftShoulder = cf(-0.15, -0.18, -0.45, 10, -32, -84),
                },
            },
        },
    },
    ScoutReload = {
        Loop = false,
        Priority = PRIORITY_ACTION2,
        Keyframes = {
            {
                Duration = 0.18,
                Wait = 0,
                Easing = E_QUAD_OUT,
                Poses = {
                    RightShoulder = cf(0.08, -0.06, 0.2, 0, 18, 70),
                    LeftShoulder = cf(-0.1, -0.16, -0.38, 8, -25, -65),
                },
            },
            {
                Duration = 0.28,
                Wait = 0.02,
                Easing = E_QUAD_IN,
      
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ed.k #3 keys=Reload range=26114-26894 ---
12:55:21 -- [PB MOD TRACE]          Easing = E_SINE_OUT,
                Poses = {
                    RightShoulder = cf(0.18, -0.04, 0.1, 5, 18, 77),
                    LeftShoulder = cf(-0.15, -0.18, -0.45, 10, -32, -84),
                },
            },
        },
    },
    G3SG1Reload = {
        Loop = false,
        Priority = PRIORITY_ACTION2,
        Keyframes = {
            {
                Duration = 0.18,
                Wait = 0,
                Easing = E_QUAD_OUT,
                Poses = {
                    RightShoulder = cf(0.08, -0.06, 0.2, 0, 18, 70),
                    LeftShoulder = cf(-0.1, -0.16, -0.38, 8, -25, -65),
                },
            },
            {
                Duration = 0.28,
                Wait = 0.02,
                Easing = E_QUAD_IN,
      
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ed.k #4 keys=Reload range=32444-33224 ---
12:55:21 -- [PB MOD TRACE]            Easing = E_SINE_OUT,
                Poses = {
                    RightShoulder = cf(0.18, -0.04, 0.1, 5, 18, 77),
                    LeftShoulder = cf(-0.15, -0.18, -0.45, 10, -32, -84),
                },
            },
        },
    },
    AWPReload = {
        Loop = false,
        Priority = PRIORITY_ACTION2,
        Keyframes = {
            {
                Duration = 0.18,
                Wait = 0,
                Easing = E_QUAD_OUT,
                Poses = {
                    RightShoulder = cf(0.08, -0.06, 0.2, 0, 18, 70),
                    LeftShoulder = cf(-0.1, -0.16, -0.38, 8, -25, -65),
                },
            },
            {
                Duration = 0.28,
                Wait = 0.02,
                Easing = E_QUAD_IN,
      
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ed.k #5 keys=Reload range=37504-38284 ---
12:55:21 -- [PB MOD TRACE]         Easing = E_QUAD_OUT,
                Poses = {
                    RightShoulder = cf(0.16, 0.01, -0.16, -10, 22, 86),
                    LeftShoulder = cf(-0.15, -0.09, -0.38, 2, -38, -87),
                },
            },
        },
    },
    Tec9Reload = {
        Loop = false,
        FadeOut = 0.06,
        Priority = PRIORITY_ACTION2,
        Keyframes = {
            {
                Duration = 0.18,
                Wait = 0,
                Easing = E_SINE_OUT,
                Poses = {
                    RightShoulder = cf(0.14, 0.02, -0.18, -14, 26, 92),
                    LeftShoulder = cf(-0.18, -0.26, -0.28, 8, -26, -60),
                },
            },
            {
                Duration = 0.24,
                Wait = 0,
                E
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.ed.k #6 keys=Reload range=42900-43680 ---
12:55:21 -- [PB MOD TRACE]           Easing = E_SINE_OUT,
                Poses = {
                    RightShoulder = cf(0.16, 0.02, -0.16, -10, 22, 87),
                    LeftShoulder = cf(-0.15, -0.08, -0.38, 2, -38, -88),
                },
            },
        },
    },
    R8Reload = {
        Loop = false,
        FadeOut = 0.06,
        Priority = PRIORITY_ACTION2,
        Keyframes = {
            {
                Duration = 0.18,
                Wait = 0,
                Easing = E_SINE_OUT,
                Poses = {
                    RightShoulder = cf(0.14, 0.02, -0.18, -14, 26, 92),
                    LeftShoulder = cf(-0.18, -0.26, -0.28, 8, -26, -60),
                },
            },
            {
                Duration = 0.24,
                Wait = 0,
                E
12:55:21 -- [PB MOD TRACE] PROGRESS 111/184 ReplicatedStorage.SharedEngine.eh reason=SharedEngine
12:55:21 -- [PB MOD TRACE] SOURCE_MATCH ReplicatedStorage.SharedEngine.eh bytes=27773 totalHits=95 displayed=36
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.eh #1 keys=FireRate,Ammo,ReserveAmmo,Ammo range=939-2055 ---
12:55:21 -- [PB MOD TRACE] w_2(0, -0.1, 0.2)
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
        JumpInitial = {0, 
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.eh #2 keys=FireRate,Ammo,ReserveAmmo,Ammo range=2861-4008 ---
12:55:21 -- [PB MOD TRACE]  Angles(0, 3.141592653589793, 0) * CFrame.identity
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
   
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.eh #3 keys=FireRate,Ammo,ReserveAmmo,Ammo range=5066-6205 ---
12:55:21 -- [PB MOD TRACE] 589793, 0) * new_2(0.4, -0.2, 0)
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
        Duck = {0.02378,
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.eh #4 keys=FireRate,Ammo,Ammo range=7559-8695 ---
12:55:21 -- [PB MOD TRACE] 92653589793, 0) * new_2(0.4, -0.2, 0)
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
        Stand = {0.0258
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.eh #5 keys=FireRate,Ammo,Ammo range=10019-11154 ---
12:55:21 -- [PB MOD TRACE] 92653589793, 0) * new_2(0.4, -0.2, 0)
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
  
12:55:21 -- [PB MOD TRACE] --- CONTEXT ReplicatedStorage.SharedEngine.eh #6 keys=FireRate,Ammo,Ammo range=12474-13607 ---
12:55:21 -- [PB MOD TRACE] 93, 0) * new_2(0.18, -0.05, -0.1)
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
    Spread = {0.002, 0.
12:55:21 -- [PB NS STATE]	State changed
12:55:21 -- IsVipServer:	false
12:55:21 -- AllAdminMods:	0
12:55:21 -- AdminNoSpreadBit:	false
12:55:21 -- NoSpreadRound:	false
12:55:21 -- RoundNoSpreadVoteActive:	false
12:55:21 -- NoSpreadVote:	
12:55:21 -- State:	RoundEnded
