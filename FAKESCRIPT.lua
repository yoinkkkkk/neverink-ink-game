00:47:23 -- [PB ROUND TRACE V17] ========== START ==========
00:47:23 -- [PB ROUND TRACE V17] PLAYER ink_lov2 DURATION 90
00:47:23 -- [PB ROUND TRACE V17] APIS decompile=true getgc=true getconstants=true getupvalues=true getupvalue=true getinfo=true
00:47:23 -- [PB ROUND TRACE V17] SOURCE_OK cf bytes=871616 lines=18969
00:47:23 -- [PB ROUND TRACE V17] SOURCE_RANGE U1793_DECLARATION 35 100
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00035 local u1773 = ReplicatedStorage:FindFirstChild("GameStats")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00036 local u1793 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00037 local u63 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00038 local u64 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00039 local u1817 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00040 local u1841 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00041 local u67 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00042 local u68 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00043 local u69 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00044 local u1887 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00045 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00046 if not u1773 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00047     task.spawn(function() -- Line: 4; upvalues: ReplicatedStorage (val), u1773 (ref), u1793 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00048         local GameStats = ReplicatedStorage:WaitForChild("GameStats", 30)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00049 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00050         if GameStats then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00051             u1773 = GameStats
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00052             u1793 = GameStats:GetAttribute("State") == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00053 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00054             ;(GameStats:GetAttributeChangedSignal("State")):Connect(function()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00055                 -- Line: 4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00056                 -- upvalues: u1793 (upval), GameStats (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00057                 u1793 = GameStats:GetAttribute("State") == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00058             end)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00059         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00060     end)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00061 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00062     u1793 = u1773:GetAttribute("State") == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00063     ;(u1773:GetAttributeChangedSignal("State")):Connect(function()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00064         -- Line: 4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00065         -- upvalues: u1773 (ref), u1793 (ref), u1817 (ref), u1841 (ref), LocalPlayer (val), u64 (ref), u63 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00066         local Attribute = u1773:GetAttribute("State")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00067         u1793 = Attribute == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00068 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00069         if Attribute == "Preparation" or Attribute == "Warmup" or Attribute == "RoundTime" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00070             u1817 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00071             u1841 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00072             local Attribute_2 = LocalPlayer:GetAttribute("Team")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00073 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00074             if Attribute_2 == "CT" or Attribute_2 == "T" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00075                 local v1 = LocalPlayer:GetAttribute("Health") or 100
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00076 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00077                 if v1 > 0 and LocalPlayer:GetAttribute("IsDead") ~= true then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00078                     u64 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00079                     u63 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00080 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00081                     if mySlotId then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00082                         ClientState.IsDead[mySlotId] = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00083                         ClientState.Health[mySlotId] = v1
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00084                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00085                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00086             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00087         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00088     end)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00089 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00090 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00091 local eh = require(u1748:WaitForChild("eh"))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00092 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00093 local function u1645(a1) -- Line: 4; upvalues: eh (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00094     return eh.HasScope(a1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00095 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00096 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00097 local ft = require(u1748:WaitForChild("ft"))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00098 local v3 = ft.PlaySpatial
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00099 local u1934 = require(u1748:WaitForChild("df"))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00100 local u1958 = require(u1748:WaitForChild("fh"))
00:47:23 -- [PB ROUND TRACE V17] SOURCE_RANGE V9_MOVEMENT_GATE 14555 14820
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14555                             u1451.r()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14556 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14557                             if u17 and u17.ResetPeekAssist then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14558                                 u17.ResetPeekAssist()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14559                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14560 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14561                             if u17.SyncMoveConfig then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14562                                 u17.SyncMoveConfig()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14563                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14564                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14565 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14566                         if u1675:GetFocusedTextBox() ~= nil then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14567                             u1323 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14568                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14569 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14570                         v1 = u1793
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14571                         local v8 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14572 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14573                         if LocalPlayer ~= nil then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14574                             v8 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14575 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14576                             if LocalPlayer:GetAttribute("IsPlanting") ~= true then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14577                                 v8 = LocalPlayer:GetAttribute("IsDefusing") == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14578                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14579                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14580 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14581                         local v9 = v1 or v8 or LocalPlayer:GetAttribute("AdminFreeze") == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14582                         local u89 = LocalPlayer:GetAttribute("AdminNoclip") == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14583                         local Jump = u2958.IsActionDown("Jump")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14584                         local v10 = if u2980 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14585                             Jump or u1323
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14586                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14587                             if not u89 then Jump and not u11 or u1323 else Jump or u1323
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14588                         local Crouch = u2958.IsActionDown("Crouch")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14589                         local u119 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14590 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14591                         if u17.FakeDuck == true then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14592                             u119 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14593 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14594                             if u17.FakeDuckActive == true then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14595                                 u119 = u1301
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14596 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14597                                 if u119 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14598                                     u119 = not u1305
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14599 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14600                                     if u119 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14601                                         u119 = not v10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14602 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14603                                         if u119 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14604                                             u119 = not Jump
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14605                                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14606                                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14607                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14608                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14609                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14610 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14611                         if not u119 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14612                             u13 = 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14613                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14614 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14615                         u1451.k = u13
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14616                         local u133 = u119
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14617 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14618                         if u133 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14619                             u133 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14620 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14621                             if u13 >= 10 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14622                                 u133 = 12 <= u13 % 14
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14623                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14624                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14625 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14626                         local v11 = u119 and not u133
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14627                         u17.FakeDuckRollback = u133
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14628                         u17.FakeDuckVisualCrouch = v11
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14629 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14630                         if da then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14631                             da.FakeDuckRollback = u133
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14632                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14633 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14634                         local u157 = u2958.IsActionDown("Walk")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14635                         local v12 = u2958.IsActionDown("MoveForward")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14636                         local MoveBackward = u2958.IsActionDown("MoveBackward")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14637                         local v13 = u2958.IsActionDown("MoveLeft")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14638                         local MoveRight = u2958.IsActionDown("MoveRight")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14639                         local v14 = math.floor(u1310 % 6.283185307179586 * 0.15915494309189535 * 65535)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14640                         local v15 = math.floor((math.clamp(u1311 * 0.6366197723675814, -1, 1)) * 127)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14641                         local u237 = v14 * 9.587526218325454e-05
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14642                         local u238 = v15 * 0.012368475014133044
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14643 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14644                         if u3068 and u1305 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14645                             if u1306 ~= 0 or u1308 ~= 0 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14646                                 local v16 = v12 and not MoveBackward
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14647                                     or not MoveBackward and (v13 or MoveRight)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14648 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14649                                 if v16 or MoveBackward and not v12 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14650                                     v14 = math.floor((math.atan2(u1308, -u1306)) % 6.283185307179586 * 0.15915494309189535 * 65535)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14651                                     v3 = math.floor((math.clamp(-0.9867606471697512, -1, 1)) * 127)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14652                                     u237 = v14 * 9.587526218325454e-05
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14653                                     u238 = v3 * 0.012368475014133044
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14654                                     v12 = not v16
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14655                                     MoveBackward = v16
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14656                                     v13 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14657                                     MoveRight = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14658                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14659                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14660                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14661 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14662                         local u470 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14663                         v15 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14664 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14665                         if u17.PeekAssist
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14666                             and u17.PeekAssistActive
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14667                             and u17.PeekAssistOrigin
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14668                             and not u1305 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14669                             local v17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14670                             local PeekAssistOrigin = u17.PeekAssistOrigin
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14671                             v2 = PeekAssistOrigin.X - u1286
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14672                             v3 = PeekAssistOrigin.Z - u1288
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14673                             v14 = v2 * v2 + v3 * v3
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14674 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14675                             if u17.PeekAssistRetreatMode ~= "On shot" or not u17.PeekAssistIsRetreating then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14676                                 if u17.PeekAssistRetreatMode == "On key release"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14677                                     and not v12
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14678                                     and not MoveBackward
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14679                                     and not v13
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14680                                     and not MoveRight
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14681                                     and v14 > 0.5625 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14682                                     v15 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14683                                     v4 = math.sqrt(v14)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14684                                     v17, v5, v6, v7 = u1451.i(v2 / v4, v3 / v4, u237)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14685                                     v12 = v17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14686                                     MoveBackward = v5
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14687                                     v13 = v6
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14688                                     MoveRight = v7
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14689                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14690                             elseif not (v14 <= 0.5625) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14691                                 v15 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14692                                 v10 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14693                                 v4 = math.sqrt(v14)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14694                                 v17, v5, v6, v7 = u1451.i(v2 / v4, v3 / v4, u237)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14695                                 v12 = v17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14696                                 MoveBackward = v5
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14697                                 v13 = v6
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14698                                 MoveRight = v7
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14699                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14700                                 u17.PeekAssistIsRetreating = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14701                                 v12 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14702                                 MoveBackward = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14703                                 v13 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14704                                 MoveRight = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14705                                 v10 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14706 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14707                                 if u17.UpdatePeekMarker then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14708                                     u17.UpdatePeekMarker()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14709                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14710                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14711                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14712 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14713                         if u17.AutoStop and not v15 and u17.Ragebot then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14714                             local EquippedItem = u67 and u67:GetEquippedItem()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14715                             v3 = EquippedItem and u1958.Weapons[EquippedItem.Id]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14716 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14717                             if v3
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14718                                 and v3.Type ~= "Melee"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14719                                 and v3.Type ~= "Grenade"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14720                                 and v3.Category ~= "Grenade" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14721                                 v4 = os.clock()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14722 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14723                                 if 0 < (EquippedItem.Ammo or 0)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14724                                     and not u1267
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14725                                     and u1271 <= v4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14726                                     and u17.RagebotWantsAutoStop then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14727                                     local v18
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14728                                     local AutoStopOptions = u17.AutoStopOptions
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14729                                     v5 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14730 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14731                                     if AutoStopOptions.MoveBetweenShoots then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14732                                         v6 = (v3.FireRate or 0.25)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14733                                             * (if not u3070.RapidFire then 1 else 0.1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14734                                         v7 = math.sqrt(u1296 * u1296 + u1298 * u1298)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14735                                         v18 = AutoStopOptions.Early
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14736                                             and math.clamp(v7 / 300, 0.035, 0.075)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14737                                             or 0.02
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14738 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14739                                         if v4 - u1430 < v6 - v18 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14740                                             v5 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14741                                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14742                                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14743 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14744                                     if not u1301 and not AutoStopOptions.IfAir then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14745                                         v5 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14746                                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14747 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14748                                     if v5 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14749                                         v6 = math.sqrt(u1296 * u1296 + u1298 * u1298)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14750 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14751                                         if not AutoStopOptions.FullStop or not (v6 > 0.8) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14752                                             v12 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14753                                             MoveBackward = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14754                                             v13 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14755                                             MoveRight = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14756                                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14757                                             local v19, v20
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14758                                             v7, v18, v19, v20 = u1451.i(-u1296 / v6, -u1298 / v6, u237)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14759                                             v12 = v7
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14760                                             MoveBackward = v18
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14761                                             v13 = v19
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14762                                             MoveRight = v20
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14763                                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14764 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14765                                         if not u1301 and AutoStopOptions.IfAir then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14766                                             v10 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14767                                             u470 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14768                                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14769                                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14770                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14771                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14772                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14773 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14774                         local AutoStopOptions_2 = u17.AutoStop == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14775 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14776                         if AutoStopOptions_2 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14777                             AutoStopOptions_2 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14778 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14779                             if u17.RagebotWantsAutoStop == true then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14780                                 AutoStopOptions_2 = u17.AutoStopOptions
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14781                                     and u17.AutoStopOptions.IfAir == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14782                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14783                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14784 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14785                         v5 = u3024 or v15
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14786                         v6 = u3046 or u470 or AutoStopOptions_2
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14787 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14788                         u2316.SetMovementOptions(u2980, u3002, v5, v6, u3068)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14789 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14790                         v2 = (if not MoveBackward then 0 else 1) - (if not v12 then 0 else 1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14791                         v15 = (if not MoveRight then 0 else 1) - (if not v13 then 0 else 1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14792                         local v21 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14793 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14794                         if v15 == 0 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14795                             v21 = v2 ~= 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14796                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14797 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14798                         v13 = 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14799 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14800                         if v21 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14801                             v3 = math.cos(u237)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14802                             v4 = math.sin(u237)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14803                             local v22 = v15 * v3 + v2 * v4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14804                             v12 = -v15 * v4 + v2 * v3
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14805 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14806                             if not (1e-06 < v22 * v22 + v12 * v12) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14807                                 v21 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14808                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14809                                 v13 = math.atan2(v22, v12)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14810                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14811                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14812 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14813                         v3, v4 = u2316.GetDTStats()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14814                         local u649 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14815 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14816                         if u17.DoubleTap == true then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14817                             u649 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14818 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14819                             if u17.DoubleTapActive == true then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14820                                 u649 = v4 <= v3
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXTS count=216
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=36 range=34-38
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00034 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00035 local u1773 = ReplicatedStorage:FindFirstChild("GameStats")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00036 local u1793 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00037 local u63 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00038 local u64 = false
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=47 range=45-49
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00045 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00046 if not u1773 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00047     task.spawn(function() -- Line: 4; upvalues: ReplicatedStorage (val), u1773 (ref), u1793 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00048         local GameStats = ReplicatedStorage:WaitForChild("GameStats", 30)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00049 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=52 range=50-54
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00050         if GameStats then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00051             u1773 = GameStats
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00052             u1793 = GameStats:GetAttribute("State") == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00053 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00054             ;(GameStats:GetAttributeChangedSignal("State")):Connect(function()
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=56 range=54-58
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00054             ;(GameStats:GetAttributeChangedSignal("State")):Connect(function()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00055                 -- Line: 4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00056                 -- upvalues: u1793 (upval), GameStats (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00057                 u1793 = GameStats:GetAttribute("State") == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00058             end)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=57 range=55-59
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00055                 -- Line: 4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00056                 -- upvalues: u1793 (upval), GameStats (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00057                 u1793 = GameStats:GetAttribute("State") == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00058             end)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00059         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=62 range=60-64
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00060     end)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00061 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00062     u1793 = u1773:GetAttribute("State") == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00063     ;(u1773:GetAttributeChangedSignal("State")):Connect(function()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00064         -- Line: 4
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=65 range=63-67
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00063     ;(u1773:GetAttributeChangedSignal("State")):Connect(function()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00064         -- Line: 4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00065         -- upvalues: u1773 (ref), u1793 (ref), u1817 (ref), u1841 (ref), LocalPlayer (val), u64 (ref), u63 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00066         local Attribute = u1773:GetAttribute("State")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00067         u1793 = Attribute == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=67 range=65-69
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00065         -- upvalues: u1773 (ref), u1793 (ref), u1817 (ref), u1841 (ref), LocalPlayer (val), u64 (ref), u63 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00066         local Attribute = u1773:GetAttribute("State")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00067         u1793 = Attribute == "Preparation"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00068 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00069         if Attribute == "Preparation" or Attribute == "Warmup" or Attribute == "RoundTime" then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=136 range=134-138
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00134 local v8 = v7[1]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00135 local u2438 = v7[4]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00136 local v9 = v7[10]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00137 local u2462 = v7[11]()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00138 local u2486 = v7[14]
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=380 range=378-382
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00378     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00379 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00380     local v9 = u3024 or v8
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00381     v8 = u3046 or AutoStopOptions == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00382 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=383 range=381-385
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00381     v8 = u3046 or AutoStopOptions == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00382 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00383     u2316.SetMovementOptions(u2980, u3002, v9, v8, u3068)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00384     u2316.SetFakeLagUi(FakeLagLimit)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00385 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=391 range=389-393
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00389     local v12 = tostring(u2980)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00390     local v13 = tostring(u3002)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00391     local v14 = tostring(v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00392     local v15 = tostring(if not u2058 then u409 else u2058.IsYawActive())
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00393     local v16 = tostring(v8)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=409 range=407-411
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00407 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00408     u420 = v21
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00409     u1934.SendMoveConfig(u2980, u3002, v9, v1, v4, v8, v3, v5, AntiAimYawModifierOffset, FakeLagLimit, v6, v7, v2, v10, v11, u3068)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00410 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00411 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=813 range=811-815
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00811     function u17.SetDoubleTapActive(a1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00812         -- Line: 4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00813         -- upvalues: u17 (ref), u2316 (val), u522 (ref), u2795 (ref), u1793 (ref), u2224 (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00814         local v1 = a1 == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00815         local v2 = u17.DoubleTapActive == true
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=866 range=864-868
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00864                 u17.CancelDoubleTapCharge()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00865             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00866         elseif not u1793 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00867             u2316.QueueDTRelease()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:00868 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1129 range=1127-1131
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01127 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01128         local v8 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01129         local v9 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01130 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01131         for k, n in u538, v8, v9 do
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1131 range=1129-1133
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01129         local v9 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01130 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01131         for k, n in u538, v8, v9 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01132             v1 = Hitparts_2[n] == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01133             Hitparts[n] = v1
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1170 range=1168-1172
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01168 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01169         v8 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01170         v9 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01171 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01172         for i6, i7 in u538, v8, v9 do
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1172 range=1170-1174
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01170         v9 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01171 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01172         for i6, i7 in u538, v8, v9 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01173             v1 = Multipoints_2[i7] == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01174             Multipoints[i7] = v1
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1833 range=1831-1835
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01831 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01832 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01833 u17.FsRaycastParams.FilterDescendantsInstances = v9()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01834 local u3132 = 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01835 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1865 range=1863-1867
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01863     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01864 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01865     v9 = workspace:FindFirstChild("fe")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01866 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01867     if not v9 or not v9:IsA("Folder") then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1867 range=1865-1869
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01865     v9 = workspace:FindFirstChild("fe")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01866 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01867     if not v9 or not v9:IsA("Folder") then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01868         local u992 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01869         u992 = (workspace.ChildAdded:Connect(function(a1) -- Line: 4; upvalues: u992 (ref), Rg (val)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=1879 range=1877-1881
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01877         end))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01878     else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01879         Rg(v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01880     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:01881 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=3780 range=3778-3782
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03778                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03779 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03780                 local v9 = a2
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03781 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03782                 if a2 ~= "Knife" then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=3902 range=3900-3904
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03900                     if not Parent then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03901                         if Parent_2 and Weapons:FindFirstChild("Karambit") then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03902                             v9 = "Karambit"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03903                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03904                     elseif Weapons:FindFirstChild("Butterfly") then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=3905 range=3903-3907
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03903                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03904                     elseif Weapons:FindFirstChild("Butterfly") then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03905                         v9 = "Butterfly"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03906                     elseif Parent_2 and Weapons:FindFirstChild("Karambit") then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03907                         v9 = "Karambit"
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=3907 range=3905-3909
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03905                         v9 = "Butterfly"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03906                     elseif Parent_2 and Weapons:FindFirstChild("Karambit") then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03907                         v9 = "Karambit"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03908                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03909                 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=3911 range=3909-3913
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03909                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03910 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03911                 local v11 = Weapons:FindFirstChild(v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03912 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03913                 if not v11 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=3921 range=3919-3923
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03919 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03920                 v12:SetAttribute("WeaponId", v3)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03921                 v12:SetAttribute("ModelId", v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03922 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03923                 local Handle = v12:FindFirstChild("Handle")
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=3949 range=3947-3951
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03947                 local Scale = v2:GetScale()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03948                 v4 = Scale
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03949                     * (if not (v9 == "Karambit") then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03950                         1
00:47:23 -- [PB ROUND TRACE V17] SRC cf:03951                     else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4014 range=4012-4016
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04012                         v4:SetGripMotor(Motor6D)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04013 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04014                         v4.IsButterfly = v9 == "Butterfly"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04015                         v4:AttachWeaponMotors(if v9 ~= "Butterfly" then nil else v12)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04016                     end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4015 range=4013-4017
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04013 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04014                         v4.IsButterfly = v9 == "Butterfly"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04015                         v4:AttachWeaponMotors(if v9 ~= "Butterfly" then nil else v12)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04016                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04017                 elseif u68 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4020 range=4018-4022
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04018                     u68:SetGripMotor(Motor6D)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04019 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04020                     u68.IsButterfly = v9 == "Butterfly"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04021                     u68:AttachWeaponMotors(if v9 ~= "Butterfly" then nil else v12)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04022                 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4021 range=4019-4023
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04019 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04020                     u68.IsButterfly = v9 == "Butterfly"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04021                     u68:AttachWeaponMotors(if v9 ~= "Butterfly" then nil else v12)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04022                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04023 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4074 range=4072-4076
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04072         function u3205(a1, a2) -- Line: 4; upvalues: u69 (upval), u2414 (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04073             local Children_2, Children_3, v1, v2, v3, v4, v5, v6, v7, v8
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04074             local v9 = a1 == u69
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04075             local Children = a1:GetChildren()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04076             local v10 = #Children
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4082 range=4080-4084
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04080                 v6 = Children[i]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04081 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04082                 if v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04083                     v7 = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04084 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4083 range=4081-4085
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04081 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04082                 if v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04083                     v7 = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04084 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04085                     if v7 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4124 range=4122-4126
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04122                     for j = 1, v1 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04123                         v6 = Children_2[j]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04124                         v2 = v9 and (v7 or v6.Name == "EquippedWeapon")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04125 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04126                         if not v6:IsA("BasePart") then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4178 range=4176-4180
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04176                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04177                 elseif v6 ~= u69 and v6.Name ~= "VisualSkin" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04178                     v7 = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04179 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04180                     if v7 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4219 range=4217-4221
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04217                     for n = 1, v1 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04218                         v6 = Children_2[n]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04219                         v2 = v9 and (v7 or v6.Name == "EquippedWeapon")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04220 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04221                         if not v6:IsA("BasePart") then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4275 range=4273-4277
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04273             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04274 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04275             if v9 and v11 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04276                 u2414.ApplyArms()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04277                 u2414.ApplyWeapon()
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4950 range=4948-4952
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04948                     local v7 = Attribute and da.Twist[Attribute] or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04949                     local v8 = Attribute and da.WeaponEnum[Attribute] or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04950                     local v9 = v8 > 0 and EnumToId[v8] or ""
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04951                     v8 = ((yaw - v7 + 3.141592653589793) % 6.283185307179586 + 6.283185307179586)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04952                         % 6.283185307179586
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4963 range=4961-4965
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04961                         v5:UpdateFromAnimCode(v3, v4, false)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04962 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04963                         if v9 and v9 ~= "" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04964                             v8 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04965 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4980 range=4978-4982
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04978                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04979 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04980                             v5:PlayAnim((if v9 ~= "Knife" then v9 else if not v8 then if not v10 then "Knife" else "Karambit" else "Butterfly") .. "Hold")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04981                             u1887(v2, v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04982                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=4981 range=4979-4983
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04979 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04980                             v5:PlayAnim((if v9 ~= "Knife" then v9 else if not v8 then if not v10 then "Knife" else "Karambit" else "Butterfly") .. "Hold")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04981                             u1887(v2, v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04982                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:04983 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6079 range=6077-6081
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06077                     and u63 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06078                     local v8 = u1287 + (if not u1302 then 3.8 else 2.2)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06079                     local v9 = u1286 - v5.X
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06080                     local v10 = v8 - v5.Y
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06081                     local v11 = u1288 - v5.Z
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6082 range=6080-6084
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06080                     local v10 = v8 - v5.Y
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06081                     local v11 = u1288 - v5.Z
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06082                     local v12 = v9 * v9 + v10 * v10 + v11 * v11
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06083 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06084                     if v12 > 4 and v12 < 90000 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6085 range=6083-6087
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06083 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06084                     if v12 > 4 and v12 < 90000 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06085                         local v13 = v9 * v7.X + v10 * v7.Y + v11 * v7.Z
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06086 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06087                         if v13 > 0 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6113 range=6111-6115
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06111             -- upvalues: u1986 (upval), u2204 (upval), dh (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06112             local ExtendedAngles, HumanoidRootPart, RollAngles, VisualSkin, X, X_2, Y, Y_2, Z, Z_2, slotId,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06113                 stateFlags, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06114 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06115             if typeof(a1) ~= "buffer" then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6198 range=6196-6200
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06196                 v8 = bit32.band(stateFlags, STATE_OWNER_CORR) ~= 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06197                 v2 = v1.duckByte / 255
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06198                 v9 = v1.tagPenaltyByte / 255
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06199 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06200                 if u3132 == nil or slotId ~= u3132 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6286 range=6284-6288
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06284                 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06285                     v20 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06286                     u2316.OnSnapshot(v21, v22, v1.pos, v1.vel, v3, v5, v2, v7, v9, v4, v8, u14, v26)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06287 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06288                     if v8 or v4 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6507 range=6505-6509
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06505                 local v8 = EnumToId[v3] or ""
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06506                 local u16 = u3189[u5]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06507                 local v9 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06508 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06509                 if u16 ~= u3134 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6510 range=6508-6512
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06508 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06509                 if u16 ~= u3134 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06510                     v9 = u5 == u3132
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06511                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06512 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6515 range=6513-6517
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06513                 da.WeaponEnum[u5] = v3
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06514 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06515                 if not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06516                     da.ScopeLevel[u5] = v4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06517                 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6520 range=6518-6522
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06518 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06519                 if v2 == 4 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06520                     if not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06521                         if u16 and v4 > 0 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06522                             PlaySpatial("scope", u16, 0.9)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6548 range=6546-6550
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06546                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06547 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06548                 if u16 and not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06549                     v9 = u3179[u16]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06550 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6549 range=6547-6551
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06547 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06548                 if u16 and not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06549                     v9 = u3179[u16]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06550 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06551                     if not v9 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6551 range=6549-6553
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06549                     v9 = u3179[u16]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06550 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06551                     if not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06552                         u2512[u5] = {
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06553                             actionType = v2,
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6580 range=6578-6582
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06578                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06579 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06580                         v9:PlayAnim(v4, true)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06581 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06582                         return
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6589 range=6587-6591
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06587 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06588                         if v1 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06589                             v9:PlayAnim(v1, true)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06590                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06591 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6618 range=6616-6620
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06616                     if v2 ~= 5 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06617                         if v2 == 6 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06618                             v9:StopLayer(4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06619 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06620                             if v8 ~= "" then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6621 range=6619-6623
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06619 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06620                             if v8 ~= "" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06621                                 v9:PlayAnim((u1452.ResolveWeaponPrefix(v8, u16)) .. "Hold")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06622                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06623                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6637 range=6635-6639
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06635                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06636 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06637                     v9:StopLayer(3)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06638                     v9:StopLayer(4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06639 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6638 range=6636-6640
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06636 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06637                     v9:StopLayer(3)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06638                     v9:StopLayer(4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06639 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06640                     if v8 ~= "" then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6642 range=6640-6644
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06640                     if v8 ~= "" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06641                         local v10 = u1452.ResolveWeaponPrefix(v8, u16)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06642                         v9:PlayAnim(v10 .. "Hold")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06643                         v9:PlayAnim(v10 .. "Equip", true)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06644                     end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6643 range=6641-6645
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06641                         local v10 = u1452.ResolveWeaponPrefix(v8, u16)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06642                         v9:PlayAnim(v10 .. "Hold")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06643                         v9:PlayAnim(v10 .. "Equip", true)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06644                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06645 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6683 range=6681-6685
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06681                 -- upvalues: dh (upval), u3134 (upval), u3184 (upval), u3176 (upval), u3179 (upval), EnumToId (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06682                 -- upvalues: u1887 (upval), LocalPlayer (upval), u3205 (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06683                 local Parent, PushSnapshot, _crouchingFlag, _scopeLevel, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06684                     v12, v13, v14, v15, v16, v17, v18, v19
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06685 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6718 range=6716-6720
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06716                     v8 = v21 + 8
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06717                     v5 = buffer.readi16(v23, v8) * 0.125
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06718                     v9 = v21 + 10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06719                     v6 = buffer.readi16(v23, v9) * 0.125
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06720                     v10 = v21 + 12
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6719 range=6717-6721
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06717                     v5 = buffer.readi16(v23, v8) * 0.125
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06718                     v9 = v21 + 10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06719                     v6 = buffer.readi16(v23, v9) * 0.125
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06720                     v10 = v21 + 12
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06721                     v7 = buffer.readu16(v23, v10) * 9.587526218325454e-05
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6725 range=6723-6727
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06723                     v8 = buffer.readi8(v23, v11) * 0.012368475014133044
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06724                     v12 = v21 + 15
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06725                     v9 = buffer.readi8(v23, v12) * 0.024736950028266088
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06726                     v21 = v21 + 16
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06727                     v10 = bit32.band(v1, 1) ~= 0
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6745 range=6743-6747
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06743                     da.FakeLag[v17] = v3
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06744                     da.Pitch[v17] = v8
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06745                     da.Twist[v17] = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06746                     da.Yaw[v17] = v7
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06747 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6771 range=6769-6773
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06769                     v16 = v3 > 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06770 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06771                     PushSnapshot(v12, v13, v14, Vector3.new(0, 0, 0), true, _crouchingFlag, v15, v7, v8, v9, 0, _scopeLevel, 0, 0, v16, true, os.clock())
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06772 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06773                     v12 = u1452.FindSlotCollide(v17)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6790 range=6788-6792
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06788                         if v11 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06789                             v8 = (CFrame.new(v4, v5 + 3, v6))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06790                                 * CFrame.Angles(0, ((v7 - v9 + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 - 3.141592653589793, 0)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06791                             v11.CFrame = v8
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06792                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6828 range=6826-6830
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06826                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06827                     elseif v17 == u3132 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06828                         v9 = LocalPlayer:GetAttribute("Health") or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06829 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06830                         if LocalPlayer:GetAttribute("IsDead") == true then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6834 range=6832-6836
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06832                                 da.OnPlayerDied(v17)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06833                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06834                         elseif v9 <= 0 and da.OnPlayerDied then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06835                             da.OnPlayerDied(v17)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06836                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6958 range=6956-6960
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06956                     u3205(v7.Parent, true)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06957 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06958                     local v9 = u3176[v7]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06959                     local Parent = v9 and v9.Parent
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06960 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=6959 range=6957-6961
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06957 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06958                     local v9 = u3176[v7]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06959                     local Parent = v9 and v9.Parent
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06960 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:06961                     if Parent then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7044 range=7042-7046
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07042                             * CFrame.Angles(0, v6 or 0, 0)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07043 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07044                         if v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07045                             v9.CFrame = v10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07046                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7045 range=7043-7047
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07043 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07044                         if v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07045                             v9.CFrame = v10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07046                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07047 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7065 range=7063-7067
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07063 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07064                     local v11 = u3179[v7]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07065                     v9 = v2 > 0 and EnumToId[v2] or ""
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07066 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07067                     if Parent and Parent:IsA("Model") and u1887 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7068 range=7066-7070
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07066 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07067                     if Parent and Parent:IsA("Model") and u1887 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07068                         u1887(Parent, v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07069                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07070 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7075 range=7073-7077
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07073                         v11:StopLayer(4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07074 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07075                         if v9 ~= "" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07076                             v11:PlayAnim((u1452.ResolveWeaponPrefix(v9, v7)) .. "Hold")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07077                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7076 range=7074-7078
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07074 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07075                         if v9 ~= "" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07076                             v11:PlayAnim((u1452.ResolveWeaponPrefix(v9, v7)) .. "Hold")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07077                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07078                     end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7123 range=7121-7125
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07121                 local Attribute, FireAimbotEvent, Id, Name, Name_2, Name_3, OnHitlog, OnLocalServerHit, Parent,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07122                     Parent_2, Parent_3, Parent_4, PlayerByUserId, Position, Position_2, Position_3, Position_4, Unit,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07123                     UserId, hitchance, resolved_yaw, tick, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07124                     v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07125                     v33, v34, v35
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7143 range=7141-7145
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07141                                             elseif dispatch < 3 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07142                                                 v11, v22, v29, v31, v32, v33, v34, v35, v1, v2, v3, v4, v5, v6, v7,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07143                                                     v8, v9 = ReadHitNotify(a1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07144                                                 v10 = u3189[v22]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07145                                                 v12 = u3189[v11]
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7548 range=7546-7550
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07546                                     if dispatch < 111 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07547                                         OnLocalServerHit = u2109.OnLocalServerHit
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07548                                         dispatch = if v9 == true then 112 else 111
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07549                                     else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07550                                         v30 = false
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=7808 range=7806-7810
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07806                                     else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07807                                         OnHitlog = da.OnHitlog
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07808                                         dispatch = if v9 == true then 179 else 178
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07809                                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:07810                                 else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8073 range=8071-8075
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08071                         elseif dispatch < 257 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08072                             if dispatch < 256 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08073                                 v9 = Position_3 - Position_4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08074                                 dispatch = if not (0.01 < (v9:Dot(v9))) then 257 else 256
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08075                             else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8074 range=8072-8076
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08072                             if dispatch < 256 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08073                                 v9 = Position_3 - Position_4
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08074                                 dispatch = if not (0.01 < (v9:Dot(v9))) then 257 else 256
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08075                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08076                                 Unit = v9.Unit
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8076 range=8074-8078
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08074                                 dispatch = if not (0.01 < (v9:Dot(v9))) then 257 else 256
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08075                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08076                                 Unit = v9.Unit
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08077                                 dispatch = 261
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08078                             end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8213 range=8211-8215
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08211 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08212                 local v8 = u2061.HitboxIndexToName(v2)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08213                 local v9 = u3189[v1]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08214                 local Name = "Unknown"
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08215                 v3 = nil
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8217 range=8215-8219
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08215                 v3 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08216 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08217                 if not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08218                     for i, j in u1647:GetPlayers() do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08219                         Character = j.Character
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8228 range=8226-8230
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08226                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08227                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08228                 elseif not v9.Parent then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08229                     for k, n in u1647:GetPlayers() do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08230                         Character = n.Character
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8240 range=8238-8242
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08238                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08239                 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08240                     Name = v9.Parent.Name
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08241                     v3 = u1647:FindFirstChild(Name)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08242                 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8249 range=8247-8251
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08247 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08248                 if u2061 and u2061.FireAimbotEvent then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08249                     v9 = if not u2061.GetLastShotId then 0 else u2061.GetLastShotId(v1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08250                     v6 = if not u2061.GetLastShotData then nil else u2061.GetLastShotData(v1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08251                     local FireAimbotEvent = u2061.FireAimbotEvent
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8252 range=8250-8254
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08250                     v6 = if not u2061.GetLastShotData then nil else u2061.GetLastShotData(v1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08251                     local FireAimbotEvent = u2061.FireAimbotEvent
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08252                     local v10 = {damage = 0, id = v9}
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08253                     v10.tick = v4 or v6 and v6.tick or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08254                     v10.target = v1
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=8584 range=8582-8586
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08582         -- upvalues: u1302 (ref), u1428 (ref), u1429 (ref), u1619 (val), u2061 (val), u3189 (val), u3192 (val), at (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08583         -- upvalues: u3176 (val), u3184 (val), u3179 (val), u2204 (val), dh (val), u2486 (ref), u2462 (ref), u3070 (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08584         -- upvalues: u2316 (val), u1793 (ref), u2224 (val), u3211 (val), u1266 (val), u69 (ref), u1887 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08585         -- upvalues: u2010 (val), u2109 (val), u2510 (ref), u1982 (val), u1301 (ref), u1305 (ref), u1303 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:08586         -- upvalues: u1296 (ref), u1297 (ref), u1298 (ref), u2538 (ref), u1313 (ref), u1314 (ref), u1315 (ref)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=9044 range=9042-9046
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09042         u17.GetEffectiveMinDmg = GetEffectiveMinDmgValue
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09043 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09044         local function Ye(a1) -- Line: 4; upvalues: u17 (upval), u2316 (upval), u1793 (upval), u2224 (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09045             local v1 = u17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09046             local v2 = v1 and v1.DoubleTap == true
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=9051 range=9049-9053
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09049             local DoubleTapRechargeCooldownTicks = v1 and v1.DoubleTapRechargeCooldownTicks or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09050 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09051             if u1793 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09052                 return false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09053             end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=9105 range=9103-9107
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09103                 Normal_4, Position, Position_2, Position_3, Position_4, Position_5, PredictMeleeHit_2, RecentShots,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09104                 Unit, Unit_2, Unit_3, Walk, damage, hitbox_id, hitchance, hitchance_2, maxReach, partIndex, partName,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09105                 resolvedYaw, slot, target, target_2, u4607, u4610, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09106                 v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09107                 v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52,
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=9801 range=9799-9803
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09799                                 v6 = math.sin(v44)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09800                                 v7 = math.cos(v60)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09801                                 v9 = Vector3.new(-math.sin(v60) * v4, v6, -v7 * v4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09802                                 v8 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09803                                 v7 = nil
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=9999 range=9997-10001
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09997                                             Unit = (Vector3.new(LookVector.X, 0, LookVector.Z)).Unit
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09998                                             dispatch4 = if 0.45
00:47:23 -- [PB ROUND TRACE V17] SRC cf:09999                                                 < (Vector3.new(v9.X, 0, v9.Z).Unit:Dot(Unit)) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10000                                                 203
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10001                                             else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10004 range=10002-10006
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10002                                                 202
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10003                                         elseif dispatch4 < 200 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10004                                             v36, v37, v38 = u2010.TestKnifeHit(v5, v9, v30, v31, v32, v33, v34, v35, 5.5)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10005 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10006                                             if not v36 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10026 range=10024-10028
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10024                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10025                         elseif dispatch < 206 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10026                             v11 = u2486(v5, v9 * 5.5)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10027                             dispatch = if not v11 then 207 else 206
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10028                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10062 range=10060-10064
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10060                                     dispatch = if not v7 then 216 else 215
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10061                                 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10062                                     v15 = u2109.PredictMeleeHit(v7, "Knife", v10, HITBOX_UPPER_TORSO, v5 + v9 * v4, v5, v9, v8, u3176[v8], u1322 % 65536, ho(v8), v14)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10063                                     dispatch = 217
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10064                                 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10198 range=10196-10200
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10196                             elseif dispatch < 288 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10197                                 v7 = Magnitude_2
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10198                                 v9 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10199                                 v10 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10200                                 HITBOX_UPPER_TORSO_2 = u2010.HITBOX_UPPER_TORSO
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10380 range=10378-10382
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10378                                             if not (dispatch5 < 286) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10379                                                 v7 = v38
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10380                                                 v9 = i15
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10381                                                 v10 = i14
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10382                                                 HITBOX_UPPER_TORSO_2 = v37
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10433 range=10431-10435
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10431                         u1982.CreateTaserZap(v14, v13)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10432 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10433                         dispatch = if not v9 then 306 else 298
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10434                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10435                 elseif dispatch < 443 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10444 range=10442-10446
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10442                                             PredictMeleeHit_2 = u2109.PredictMeleeHit
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10443                                             v19 = v4 + LookVector_2 * v7
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10444                                             v24 = u3176[v9]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10445                                             v25 = u1322 % 65536
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10446                                             v26 = ho(v9)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10446 range=10444-10448
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10444                                             v24 = u3176[v9]
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10445                                             v25 = u1322 % 65536
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10446                                             v26 = ho(v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10447                                             v27 = not at(v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10448                                             dispatch = if v27 then 304 else 301
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10447 range=10445-10449
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10445                                             v25 = u1322 % 65536
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10446                                             v26 = ho(v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10447                                             v27 = not at(v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10448                                             dispatch = if v27 then 304 else 301
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10449                                         elseif dispatch < 302 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10459 range=10457-10461
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10457                                         dispatch = 304
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10458                                     elseif dispatch < 305 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10459                                         dispatch = if not PredictMeleeHit_2(v10, "Zeus", false, HITBOX_UPPER_TORSO_2, v19, v4, LookVector_2, v9, v24, v25, v26, v27) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10460                                             306
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10461                                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10557 range=10555-10559
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10555                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10556                                 v8 = u1296
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10557                                 v9 = u1297
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10558                                 v10 = u1298
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10559                                 v11 = u1301
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10568 range=10566-10570
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10566                                         v13, v14, v15, v16 = u17.GetEffectiveVelocity()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10567                                         v8 = v13
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10568                                         v9 = v14
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10569                                         v10 = v15
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10570                                         v11 = v16
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10648 range=10646-10650
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10646                             if dispatch < 350 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10647                                 Walk = u2958.IsActionDown("Walk")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10648                                 v15 = u1958.GetInaccuracy(u1428, v55, v5, v13, v9, v11, u1302, Walk)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10649                                 dispatch = if not u3070.NoSpread then 351 else 350
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10650                             else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10704 range=10702-10706
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10702                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10703                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10704                                 v9 = if dispatch < 365 then 350 else 1000
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10705                                 dispatch = 366
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10706                             end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10760 range=10758-10762
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10758                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10759                                 v26 = GetEffectiveMinDmgValue()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10760                                 v42, v43, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v56, v57 = u2061.GetTarget(v13, v9, v55, v26, v15, v14, nil, nil)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10761                                 _ = v43
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10762                                 _ = v45
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10860 range=10858-10862
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10858                             Position_2 = CurrentCamera.CFrame.Position
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10859                             LookVector_3 = CurrentCamera.CFrame.LookVector
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10860                             v17 = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10861                             v18 = u2486(Position_2, LookVector_3 * v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10862                             dispatch = if not v18 then 401 else 399
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=10861 range=10859-10863
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10859                             LookVector_3 = CurrentCamera.CFrame.LookVector
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10860                             v17 = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10861                             v18 = u2486(Position_2, LookVector_3 * v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10862                             dispatch = if not v18 then 401 else 399
00:47:23 -- [PB ROUND TRACE V17] SRC cf:10863                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11132 range=11130-11134
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11130                                 dispatch = 455
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11131                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11132                                 v19 = u2085.TraceBulletPath(v13, Unit_3, v9, v55.Damage or 0, v55.RangeModifier or 1, v55.PenetrationPower or 0, u2462, v20)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11133                                 dispatch = if not v20 then 457 else 456
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11134                             end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11138 range=11136-11140
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11136                             if dispatch < 459 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11137                                 if dispatch < 457 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11138                                     maxReach = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11139                                     dispatch = 458
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11140                                 elseif dispatch < 458 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11159 range=11157-11161
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11157                                 dispatch = 461
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11158                             elseif dispatch < 462 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11159                                 v25, v26, v27 = EvaluateAndPredictGunShot(v13, Unit_3, v9, maxReach, v20, v19, v55, Id_2, v7, v35, v36, v37, v38, v39, v40, v41, v42)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11160                                 v16 = v25
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11161                                 v2 = v26
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11172 range=11170-11174
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11170                                 dispatch = if not v20 then 465 else 464
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11171                             elseif dispatch < 465 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11172                                 v25 = v13 + Unit_3 * v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11173                                 dispatch = 468
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11174                             else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11175 range=11173-11177
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11173                                 dispatch = 468
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11174                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11175                                 dispatch = if not (v19.maxReach < v9 - 5) then 467 else 466
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11176                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11177                         elseif dispatch < 468 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11181 range=11179-11183
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11179                                 v13 + Unit_3 * v19.maxReach
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11180                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11181                                 v13 + Unit_3 * v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11182                             dispatch = 468
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11183                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11288 range=11286-11290
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11286                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11287                             elseif dispatch < 489 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11288                                 dispatch = if not (v19.maxReach < v9 - 5) then 496 else 489
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11289                             elseif dispatch < 490 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11290                                 v15 = u2486(v25 - Unit_3 * 0.5, Unit_3 * 1.5)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11364 range=11362-11366
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11362                     elseif dispatch < 510 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11363                         if dispatch < 509 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11364                             dispatch = if not (v19.maxReach < v9 - 5) then 510 else 509
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11365                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11366                             v24 = v25
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11508 range=11506-11510
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11506                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11507                         elseif dispatch < 543 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11508                             v9 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11509                             dispatch = 544
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11510                         elseif dispatch < 544 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11511 range=11509-11513
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11509                             dispatch = 544
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11510                         elseif dispatch < 544 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11511                             v9 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11512                             dispatch = 544
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11513                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=11549 range=11547-11551
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11547                             dispatch = 554
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11548                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11549                             SendWeaponAction(1, EquippedItem.Id, v7, v60, v44, v4, v6, target_2, hitbox_id, u1286, u1287, u1288, v9, v10, v11)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11550 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:11551                             dispatch = if not da.RecentShots then 559 else 555
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=12097 range=12095-12099
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12095             local v7 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12096             local v8 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12097             local v9 = RaycastParams.new()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12098             v9.FilterType = Enum.RaycastFilterType.Exclude
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12099 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=12098 range=12096-12100
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12096             local v8 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12097             local v9 = RaycastParams.new()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12098             v9.FilterType = Enum.RaycastFilterType.Exclude
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12099 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12100             while true do
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=12189 range=12187-12191
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12187                                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12188 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12189                                         v9.FilterDescendantsInstances = v6
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12190                                         v6 = (v5 - Position) * 0.95
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12191                                         v4 = workspace.Raycast(workspace, Position, v6, v9)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=12191 range=12189-12193
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12189                                         v9.FilterDescendantsInstances = v6
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12190                                         v6 = (v5 - Position) * 0.95
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12191                                         v4 = workspace.Raycast(workspace, Position, v6, v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12192 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12193                                         if not v4 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=12303 range=12301-12305
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12301             local Ammo, Attribute, AutoStop, AutoStopOptions, AutoStop_2, CFrame_2, CurrentRagebotTargetSlot,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12302                 CurrentRagebotTargetSlot_2, EquippedItem, Hitchance, Hitchance_2, Id, LookVector, Magnitude, Parent,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12303                 Unit, Unit_2, Unit_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12304                 v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:12305                 v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58,
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13082 range=13080-13084
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13080                                     dispatch = if not u17.AutoStop then 176 else 175
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13081                                 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13082                                     v9 = v8
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13083                                     dispatch = 177
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13084                                 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13087 range=13085-13089
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13085                             elseif dispatch < 178 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13086                                 if dispatch < 177 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13087                                     v9 = 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13088                                     dispatch = 177
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13089                                 else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13090 range=13088-13092
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13088                                     dispatch = 177
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13089                                 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13090                                     dispatch = if not (v59 - u1430 < v5 - v9) then 179 else 178
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13091                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13092                             elseif dispatch < 179 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13114 range=13112-13116
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13112                                 dispatch = 184
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13113                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13114                                 v9 = v10 * 0.34
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13115                                 v8 = v3
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13116                                 dispatch = if not v8 then 188 else 185
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13120 range=13118-13122
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13118                         elseif dispatch < 187 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13119                             if dispatch < 186 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13120                                 dispatch = if v4 <= math.max(1.8, v9) then 187 else 186
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13121                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13122                                 v8 = false
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13129 range=13127-13131
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13127                             dispatch = 188
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13128                         elseif dispatch < 189 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13129                             v9 = u1428
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13130                             dispatch = if not v24 then 201 else 189
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13131                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13175 range=13173-13177
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13173                                     if not u17.AutoScope then 208 else 204
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13174                         elseif dispatch < 200 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13175                             dispatch = if not (v9 < v10) then 208 else 200
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13176                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13177                             v9 = v10
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13177 range=13175-13179
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13175                             dispatch = if not (v9 < v10) then 208 else 200
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13176                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13177                             v9 = v10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13178                             dispatch = 208
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13179                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13191 range=13189-13193
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13189                         dispatch = 207
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13190                     elseif dispatch < 208 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13191                         v9 = v10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13192                         dispatch = 208
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13193                     else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13205 range=13203-13207
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13203                                             0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13204                                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13205                                             u1958.GetInaccuracy(v9, v24, v57, v4, v60, v3, u1302, v61)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13206                                         dispatch = 211
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13207                                     elseif dispatch < 212 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13463 range=13461-13465
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13461                             0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13462                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13463                             u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13464                         dispatch = 282
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13465                     end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13634 range=13632-13636
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13632                                 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13633                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13634                                 u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13635                             dispatch = 329
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13636                         elseif dispatch < 330 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13855 range=13853-13857
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13853                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13854 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13855                 v2 = math.clamp(v9, 0, 1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13856 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13857                 return true, v5.posX + (v6.posX - v5.posX) * v2,
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=13879 range=13877-13881
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13877                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13878 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13879                 v2 = math.clamp(v9, 0, 1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13880 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:13881                 return true, v5.posX + (v6.posX - v5.posX) * v2,
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14275 range=14273-14277
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14273 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14274             if EquippedItem and EquippedItem.Id == "Deagle" then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14275                 local GetEffectiveMinDmg, GetRagebotTarget, Unit, X, Y, Z, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14276                     v11, v12, v13, v14, v15, v16, v17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14277                 local v18 = EquippedItem.Ammo or 0
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14314 range=14312-14316
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14312 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14313                             if GetRagebotTarget then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14314                                 v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14315 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14316                                 if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14316 range=14314-14318
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14314                                 v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14315 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14316                                 if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14317                                     Unit = (v6 - v2).Unit
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14318                                     u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14363 range=14361-14365
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14361 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14362                         if GetRagebotTarget then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14363                             v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14364 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14365                             if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14365 range=14363-14367
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14363                             v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14364 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14365                             if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14366                                 Unit = (v6 - v2).Unit
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14367                                 u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14386 range=14384-14388
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14384         -- upvalues: u1748 (val), ft (val), u1451 (val), u2316 (val), LocalPlayer (val), u1703 (val), u63 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14385         -- upvalues: u64 (ref), u3132 (ref), da (val), u1296 (ref), u1297 (ref), u1298 (ref), u1323 (ref), u1273 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14386         -- upvalues: u1272 (ref), u1274 (ref), u1267 (ref), u17 (ref), u1675 (val), u1793 (ref), u2958 (val)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14387         -- upvalues: u2980 (ref), u1301 (ref), u1305 (ref), u1310 (ref), u1311 (ref), u3068 (ref), u1306 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14388         -- upvalues: u1308 (ref), u1286 (ref), u1288 (ref), u67 (ref), u1958 (val), u1271 (ref), u3070 (val)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14503 range=14501-14505
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14501             -- upvalues: u12 (ref), u1296 (upval), u1297 (upval), u1298 (upval), u1323 (upval), u1273 (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14502             -- upvalues: u1272 (upval), u1274 (upval), u1267 (upval), u17 (upval), u1451 (upval), u1675 (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14503             -- upvalues: u1793 (upval), u2958 (upval), u2980 (upval), u11 (ref), u1301 (upval), u1305 (upval), u13 (ref)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14504             -- upvalues: u1310 (upval), u1311 (upval), u3068 (upval), u1306 (upval), u1308 (upval), u1286 (upval)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14505             -- upvalues: u1288 (upval), u67 (upval), u1958 (upval), u1271 (upval), u3070 (upval), u1430 (upval)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14570 range=14568-14572
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14568                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14569 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14570                         v1 = u1793
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14571                         local v8 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14572 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14581 range=14579-14583
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14579                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14580 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14581                         local v9 = v1 or v8 or LocalPlayer:GetAttribute("AdminFreeze") == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14582                         local u89 = LocalPlayer:GetAttribute("AdminNoclip") == true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14583                         local Jump = u2958.IsActionDown("Jump")
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14856 range=14854-14858
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14854                             v15,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14855                             v6,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14856                             v9,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14857                             u89,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14858                             v1,
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14929 range=14927-14931
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14927                                 u17.DoubleTapChargedTicks = a1.dtCharged
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14928                                 u17.DoubleTapIsCharging = a1.dtIsCharging
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14929                                 local v9 = u17.DoubleTapRechargeCooldownTicks or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14930 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14931                                 if v9 > 0 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14931 range=14929-14933
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14929                                 local v9 = u17.DoubleTapRechargeCooldownTicks or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14930 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14931                                 if v9 > 0 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14932                                     v9 = u17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14933                                     v9.DoubleTapRechargeCooldownTicks = v9.DoubleTapRechargeCooldownTicks - 1
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14932 range=14930-14934
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14930 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14931                                 if v9 > 0 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14932                                     v9 = u17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14933                                     v9.DoubleTapRechargeCooldownTicks = v9.DoubleTapRechargeCooldownTicks - 1
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14934                                 end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=14933 range=14931-14935
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14931                                 if v9 > 0 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14932                                     v9 = u17
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14933                                     v9.DoubleTapRechargeCooldownTicks = v9.DoubleTapRechargeCooldownTicks - 1
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14934                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:14935 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15027 range=15025-15029
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15025                                             if not u1302 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15026                                                 if not u89 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15027                                                     v9 = u16
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15028 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15029                                                     if math.clamp(5.2 / math.sqrt(v8), 0.24, 0.44)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15030 range=15028-15032
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15028 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15029                                                     if math.clamp(5.2 / math.sqrt(v8), 0.24, 0.44)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15030                                                         <= v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15031                                                         v1 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15032                                                         u16 = 0
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15063 range=15061-15065
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15061                                                 u15.IgnoreWater = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15062                                                 v7 = workspace:FindFirstChild("Characters")
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15063                                                 v9 = u15
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15064 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15065                                                 if not v7 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15071 range=15069-15073
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15069                                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15070 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15071                                                 v9.FilterDescendantsInstances = v10
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15072                                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15073 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15074 range=15072-15076
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15072                                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15073 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15074                                             v9 = workspace.Raycast(workspace, Vector3.new(u1286, u1287 + 0.5, u1288), Vector3.new(0, -2, 0), u15)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15075                                             v10 = u14
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15076 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15077 range=15075-15079
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15075                                             v10 = u14
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15076 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15077                                             if not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15078                                                 Material = Enum.Material.Concrete
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15079                                             else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15080 range=15078-15082
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15078                                                 Material = Enum.Material.Concrete
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15079                                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15080                                                 Material = v9.Material
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15081                                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15082 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15137 range=15135-15139
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15135                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15136 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15137                                 v9 = da
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15138 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15139                                 if not EquippedItem then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15145 range=15143-15147
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15143                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15144 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15145                                 v9.LocalWeaponId = Id
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15146                                 da.LocalWeaponEnum = EquippedItem
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15147                                     and eh.GetEnumById(EquippedItem.Id)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15188 range=15186-15190
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15186                                 if u1267 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15187                                     if not u1270 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15188                                         v9 = os.clock()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15189 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15190                                         if u1269 <= v9 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15190 range=15188-15192
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15188                                         v9 = os.clock()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15189 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15190                                         if u1269 <= v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15191                                             u1270 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15192                                             local EquippedItem_2 = u67:GetEquippedItem()
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15213 range=15211-15215
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15211 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15212                                 if u1267 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15213                                     v9 = os.clock()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15214 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15215                                     if u1268 <= v9 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15215 range=15213-15217
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15213                                     v9 = os.clock()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15214 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15215                                     if u1268 <= v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15216                                         u1267 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15217                                         u1268 = 0
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15245 range=15243-15247
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15243 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15244                                 if u1273 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15245                                     v9 = os.clock()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15246                                     local EquippedItem_4 = u67:GetEquippedItem()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15247 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15274 range=15272-15276
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15272                                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15273 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15274                                             if FireRate * v11 <= v9 - u1430 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15275                                                 if u1271 <= v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15276                                                     if not (u1274 > 0) then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15275 range=15273-15277
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15273 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15274                                             if FireRate * v11 <= v9 - u1430 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15275                                                 if u1271 <= v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15276                                                     if not (u1274 > 0) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15277                                                         v2 = 1
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15535 range=15533-15537
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15533             local e = (math.floor(CurrentLocalAntiAimYaw % 6.283185307179586 * 0.15915494309189535 * 65535))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15534             local c = (math.clamp(math.round(v6 * 0.6366197723675814 * 127), -127, 127))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15535             local v9 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15536             v6 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15537 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15551 range=15549-15553
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15549 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15550                 if u1451.a < u1451.b and 0 <= u1451.e then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15551                     v9 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15552                     e = u1451.e
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15553 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15587 range=15585-15589
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15585 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15586                 u1451.g(e * 9.587526218325454e-05, c * 0.012368475014133044, d * 0.024736950028266088, (f or d) * 0.024736950028266088, v10, false, false)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15587             elseif not v9 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15588                 u1451.a = 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15589                 u2058.State.ChokedTicks = 0
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=15797 range=15795-15799
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15795                     LaggedFakeTwist, Parent, Parent_2, Position, PrimaryPart, ServerSimTimeOffset, UpdateSlot,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15796                     VisualSkin, Walk, WeaponTransparency, X, X_3, X_4, Y, Y_2, Z, Z_4, Z_5, _crouch, _isSpectating,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15797                     _isSpectating_2, a, a_2, a_3, b, b_2, c, c_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15798                     v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31,
00:47:23 -- [PB ROUND TRACE V17] SRC cf:15799                     v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16233 range=16231-16235
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16231                                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16232                                                 v8 = math.clamp((v4 - 0.3) * 0.9090909090909091, 0, 1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16233                                                 v9 = v8 * v8 * (3 - v8 * 2)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16234                                                 Position = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16235                                                 dispatch = if u21 then 107 else 99
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16278 range=16276-16280
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16276                                     elseif dispatch < 112 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16277                                         v14 = CFrame.lookAt(v10 + v14 * 8 + Vector3.new(0, 1.7999999523162842, 0), v10)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16278                                         v12 = u18:Lerp(v14, v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16279                                         u20 = v12
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16280                                         CurrentCamera.CFrame = YG(v12)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16291 range=16289-16293
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16289                                     if dispatch < 115 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16290                                         v10 = Vector3.new(X, Y + 1.5, Z)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16291                                         v11 = u18.Position + u18.LookVector * (v9 * -4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16292                                             + Vector3.new(0, v9 * 1.5, 0)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16293                                         CurrentCamera.CFrame = YG(CFrame.lookAt(v11, v10))
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16292 range=16290-16294
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16290                                         v10 = Vector3.new(X, Y + 1.5, Z)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16291                                         v11 = u18.Position + u18.LookVector * (v9 * -4)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16292                                             + Vector3.new(0, v9 * 1.5, 0)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16293                                         CurrentCamera.CFrame = YG(CFrame.lookAt(v11, v10))
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16294                                         dispatch = 136
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16342 range=16340-16344
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16340                                         if dispatch < 121 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16341                                             v8 = v35
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16342                                             v9 = u2610
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16343                                             dispatch = if not v9 then 124 else 121
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16344                                         elseif dispatch < 122 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16343 range=16341-16345
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16341                                             v8 = v35
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16342                                             v9 = u2610
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16343                                             dispatch = if not v9 then 124 else 121
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16344                                         elseif dispatch < 122 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16345                                             dispatch = if 0.01 < u2610() then 123 else 122
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16347 range=16345-16349
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16345                                             dispatch = if 0.01 < u2610() then 123 else 122
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16346                                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16347                                             v9 = false
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16348                                             dispatch = 124
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16349                                         end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16351 range=16349-16353
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16349                                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16350                                     elseif dispatch < 124 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16351                                         v9 = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16352                                         dispatch = 124
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16353                                     else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16357 range=16355-16359
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16355                                             if u17.SmoothCamFollow ~= true then 134 else 125
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16356                                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16357                                             if not v9 then 134 else 126
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16358                                     end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16359                                 elseif dispatch < 129 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16588 range=16586-16590
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16586                                 dispatch = 184
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16587                             elseif dispatch < 185 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16588                                 v7, v8, v9, v10, v11, v12, v14 = u2634()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16589                                 dispatch = if not u2706 then 186 else 185
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16590                             else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16629 range=16627-16631
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16627                                         elseif dispatch < 193 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16628                                             v16 = CurrentCamera.CFrame
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16629                                                 * CFrame.new((v8 or 0) * 0.15, (-1.5 + (v9 or 0)) * 0.15 * v15, (0.2 + (v10 or 0)) * 0.15)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16630                                             dispatch = if not v11 then 194 else 193
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16631                                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16713 range=16711-16715
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16711                                         dispatch = if not _isSpectating_2 then 221 else 220
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16712                                     else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16713                                         v9 = if dispatch < 221 then 1 else 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16714                                         dispatch = 222
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16715                                     end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16848 range=16846-16850
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16846                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16847                             elseif dispatch < 249 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16848                                 dispatch = if v9 == u3162 then 254 else 249
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16849                             elseif dispatch < 254 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16850                                 u3162 = v9
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16850 range=16848-16852
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16848                                 dispatch = if v9 == u3162 then 254 else 249
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16849                             elseif dispatch < 254 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16850                                 u3162 = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16851                                 a = u3142.a
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16852                                 v11 = #a
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=16869 range=16867-16871
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16867                                         else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16868                                             if not (dispatch4 < 252) then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16869                                                 v35.LocalTransparencyModifier = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16870                                                 break
00:47:23 -- [PB ROUND TRACE V17] SRC cf:16871                                             end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17047 range=17045-17049
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17045                                 end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17046                             elseif dispatch < 286 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17047                                 dispatch = if v9 ~= 0 then 292 else 286
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17048                             elseif dispatch < 288 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17049                                 a_2 = u3142.a
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17073 range=17071-17075
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17071 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17072                                         for i6 = 1, v12 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17073                                             a_3[i6].LocalTransparencyModifier = v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17074                                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17075 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17104 range=17102-17106
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17102                                 dispatch = if u17.FakeDuckRollback == true then 301 else 300
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17103                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17104                                 v9 = not (dispatch < 301)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17105                                 dispatch = 302
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17106                             end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17117 range=17115-17119
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17115                                         if v49 then 320 else 308
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17116                             elseif dispatch < 303 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17117                                 _crouch = not v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17118                                 dispatch = 304
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17119                             elseif dispatch < 304 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17130 range=17128-17132
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17128                                 dispatch = if 0.01 < u2610() then 310 else 309
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17129                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17130                                 v9 = not (dispatch < 310)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17131                                 dispatch = 311
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17132                             end
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17134 range=17132-17136
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17132                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17133                         elseif dispatch < 312 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17134                             u68.IsFirstPerson = not v9
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17135                             u68.IsLocalPlayer = true
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17136                             v10 = u68
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17179 range=17177-17181
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17177                                         v14, v15, v16, v17 = u2058.GetTurnStepState()
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17178                                         u68:SetTurnStepState(v14, v15, v16, v17)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17179                                         u2058.StepAnimationFreeze(u68, v1, v9)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17180 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17181                                         dispatch = 320
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17308 range=17306-17310
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17306                             end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17307                         elseif dispatch < 360 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17308                             v9 = LaggedFakeTwist
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17309                             dispatch = 361
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17310                         elseif dispatch < 361 then
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17312 range=17310-17314
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17310                         elseif dispatch < 361 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17311                             v48 = localFakeFeetYaw or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17312                             v9 = u3174 or 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17313                             dispatch = 361
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17314                         else
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17347 range=17345-17349
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17345                                     u2036.SetScale(v51)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17346                                 elseif dispatch < 370 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17347                                     u2036.Update(v48, X, v49, Z, u69, u68, FakePitch, v9, _crouch, v46, v51)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17348                                 else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17349                                     u2036.SetVisible(false)
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17423 range=17421-17425
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17421                                 dispatch = 391
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17422                             else
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17423                                 v9 = u3189
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17424                                 v10 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17425                                 v11 = nil
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17428 range=17426-17430
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17426                                 local dispatchExit8 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17427 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17428                                 for i7, i8 in v9, v10, v11 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17429                                     local dispatch7 = 392
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17430 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17562 range=17560-17564
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17560                             v50 = math.exp(-18 * v1)
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17561                             v46 = 0
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17562                             v9 = u3176
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17563                             v10 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17564                             v11 = nil
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=17567 range=17565-17569
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17565                             local dispatchExit9 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17566 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17567                             for i9, i10 in v9, v10, v11 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17568                                 local dispatch8 = 421
00:47:23 -- [PB ROUND TRACE V17] SRC cf:17569 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=18680 range=18678-18682
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18678                         if dispatch < 683 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18679                             v11 = v46 + 1
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18680                             v9 = u46
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18681                             local dispatchExit10 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18682 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=18683 range=18681-18685
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18681                             local dispatchExit10 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18682 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18683                             for i11 = v11, v9 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18684                                 u42[i11] = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18685                                 u45[i11] = nil
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=18700 range=18698-18702
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18698                         end
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18699                     elseif dispatch < 687 then
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18700                         v9 = u46
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18701                         local dispatchExit11 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18702 
00:47:23 -- [PB ROUND TRACE V17] IDENTIFIER_CONTEXT hit_line=18703 range=18701-18705
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18701                         local dispatchExit11 = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18702 
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18703                         for i12 = 1, v9 do
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18704                             u42[i12] = nil
00:47:23 -- [PB ROUND TRACE V17] SRC cf:18705                             u45[i12] = nil
00:47:23 -- [PB ROUND TRACE V17] GC_SCAN functions=15097 cf_candidates=1
00:47:23 -- [PB ROUND TRACE V17] TARGET_FUNCTION score=22 source==Players.ink_lov2.PlayerScripts.cf linedefined=4 nups=79
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUES 79
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_DIRECT index=6 type=table value=table<111 keys>
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_TABLE index=6 keys=111
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_FIELD index=6 ResetLocalState function
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_FIELD index=6 OnLocalRespawn function
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_FIELD index=6 LocalVel Vector3(0.000, 0.000, 0.000)
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_FIELD index=6 LocalState Standing
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_DIRECT index=19 type=boolean value=false
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_DIRECT index=20 type=table value=table<19 keys>
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_TABLE index=20 keys=19
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_FIELD index=20 VirtualState table<0 keys>
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_FIELD index=20 MoveForward Enum.KeyCode.W
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_DIRECT index=78 type=table value=table<118 keys>
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_TABLE index=78 keys=118
00:47:23 -- [PB ROUND TRACE V17] TARGET_UPVALUE_FIELD index=78 State table<44 keys>
00:47:23 -- [PB ROUND TRACE V17] ========== LIVE TRACE START ==========
00:47:23 -- [PB ROUND TRACE V17] INSTRUCTION Hold W continuously through Preparation and the start of RoundTime.
00:47:23 -- [PB ROUND TRACE V17] NOTE u1793 is read directly from movement closure upvalue #19; no value is changed.
00:47:23 -- [PB ROUND TRACE V17] SAMPLE t=0.00 GameStats.State=RoundTime || GameStats.Round=4 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=true || Player.IsDead=true || Player.Team=T || Character.Protected=true || Outer.Protected=true || Collide.Anchored=true || Collide.Position=Vector3(0.000, -10000.000, 0.000) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:24 -- [PB ROUND TRACE V17] SAMPLE t=0.51 GameStats.State=RoundEnded || GameStats.Round=4 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=true || Player.IsDead=true || Player.Team=T || Character.Protected=true || Outer.Protected=true || Collide.Anchored=true || Collide.Position=Vector3(0.000, -10000.000, 0.000) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:31 -- [PB ROUND TRACE V17] SAMPLE t=7.07 GameStats.State=Preparation || GameStats.Round=5 || GameStats.BuyTime=5 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=true || Player.IsDead=nil || Player.Team=T || Character.Protected=true || Outer.Protected=true || Collide.Anchored=true || Collide.Position=Vector3(-341.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:31 -- [PB ROUND TRACE V17] SAMPLE t=8.09 GameStats.State=Preparation || GameStats.Round=5 || GameStats.BuyTime=4 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=true || Player.IsDead=nil || Player.Team=T || Character.Protected=true || Outer.Protected=true || Collide.Anchored=true || Collide.Position=Vector3(-341.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:32 -- [PB ROUND TRACE V17] SAMPLE t=9.09 GameStats.State=Preparation || GameStats.Round=5 || GameStats.BuyTime=3 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-341.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:33 -- [PB ROUND TRACE V17] SAMPLE t=10.10 GameStats.State=Preparation || GameStats.Round=5 || GameStats.BuyTime=2 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-341.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:34 -- [PB ROUND TRACE V17] SAMPLE t=11.11 GameStats.State=Preparation || GameStats.Round=5 || GameStats.BuyTime=1 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-341.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:35 -- [PB ROUND TRACE V17] SAMPLE t=12.11 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=20 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-342.145, 843.120, -752.552) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-4.862, 0.000, 4.194) || LIVE.movement.LocalState=CrouchWalk || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:36 -- [PB ROUND TRACE V17] SAMPLE t=12.62 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=20 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-344.948, 843.120, -750.134) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-5.160, 0.000, 4.451) || LIVE.movement.LocalState=CrouchWalk || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:36 -- [PB ROUND TRACE V17] SAMPLE t=13.12 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=19 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-348.178, 843.820, -748.215) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-11.048, 0.000, 1.353) || LIVE.movement.LocalState=Walk || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:37 -- [PB ROUND TRACE V17] SAMPLE t=13.62 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=19 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-357.358, 843.820, -748.367) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-20.025, 0.000, -0.886) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:37 -- [PB ROUND TRACE V17] SAMPLE t=14.13 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=18 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-367.369, 843.820, -748.844) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-20.020, 0.000, -0.978) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:38 -- [PB ROUND TRACE V17] SAMPLE t=14.63 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=18 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-367.994, 843.820, -748.930) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.002, 0.000, -0.088) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:38 -- [PB ROUND TRACE V17] SAMPLE t=15.13 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=17 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-373.261, 844.011, -751.514) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-18.509, -1.376, -0.909) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:39 -- [PB ROUND TRACE V17] SAMPLE t=15.64 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=17 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-382.813, 837.253, -751.275) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-18.984, -4.616, 3.642) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:39 -- [PB ROUND TRACE V17] SAMPLE t=16.14 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=16 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-391.510, 836.481, -746.026) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-14.752, 0.000, 13.823) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:40 -- [PB ROUND TRACE V17] SAMPLE t=16.65 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=16 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-398.430, 836.481, -738.961) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-17.605, 0.000, 9.163) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:40 -- [PB ROUND TRACE V17] SAMPLE t=17.16 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=15 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-402.370, 836.481, -735.098) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.002, 0.000, 12.771) || LIVE.movement.LocalState=Walk || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:41 -- [PB ROUND TRACE V17] SAMPLE t=17.66 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=15 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-400.038, 836.481, -726.668) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(7.663, 0.000, 18.528) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:41 -- [PB ROUND TRACE V17] SAMPLE t=18.17 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=14 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-396.081, 836.481, -717.119) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(7.788, 0.000, 18.489) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:42 -- [PB ROUND TRACE V17] SAMPLE t=18.67 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=14 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-392.892, 836.481, -707.614) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(4.505, 0.000, 19.541) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:42 -- [PB ROUND TRACE V17] SAMPLE t=19.17 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=13 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-386.910, 836.792, -699.563) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(16.667, 0.000, 11.339) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:43 -- [PB ROUND TRACE V17] SAMPLE t=19.68 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=13 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-381.571, 836.481, -693.776) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(16.439, 0.000, 10.227) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:43 -- [PB ROUND TRACE V17] SAMPLE t=20.19 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=12 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-372.037, 838.118, -690.232) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.379, 5.633, 5.170) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:44 -- [PB ROUND TRACE V17] SAMPLE t=20.70 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=12 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-362.267, 840.958, -690.809) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(18.906, 5.496, -6.422) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:44 -- [PB ROUND TRACE V17] SAMPLE t=21.20 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=11 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-358.498, 842.053, -688.064) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-11.813, -3.434, 3.837) || LIVE.movement.LocalState=Walk || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:45 -- [PB ROUND TRACE V17] SAMPLE t=21.70 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=11 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-363.740, 840.530, -687.911) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.959, -5.802, -1.840) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:45 -- [PB ROUND TRACE V17] SAMPLE t=22.21 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=10 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-377.703, 836.679, -687.774) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.963, 0.000, 2.782) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:46 -- [PB ROUND TRACE V17] SAMPLE t=22.71 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=10 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-387.066, 836.481, -690.618) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-16.124, 0.000, -12.193) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:46 -- [PB ROUND TRACE V17] SAMPLE t=23.22 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=9 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-393.530, 836.481, -698.705) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-8.795, 0.000, -18.142) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:47 -- [PB ROUND TRACE V17] SAMPLE t=23.73 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=9 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-396.144, 836.481, -705.088) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-5.144, 0.000, -19.561) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:47 -- [PB ROUND TRACE V17] SAMPLE t=24.23 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=8 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-398.585, 836.631, -718.322) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-1.733, 0.000, -19.971) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:48 -- [PB ROUND TRACE V17] SAMPLE t=24.74 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=8 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-399.010, 836.631, -723.630) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-1.488, 0.000, -19.989) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:48 -- [PB ROUND TRACE V17] SAMPLE t=25.25 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=7 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-400.148, 836.481, -738.933) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-1.475, 0.000, -19.990) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:49 -- [PB ROUND TRACE V17] SAMPLE t=25.76 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=7 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-399.548, 836.481, -748.555) || Input.Held=W+D || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.924, 0.000, -17.092) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:50 -- [PB ROUND TRACE V17] SAMPLE t=26.27 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=6 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-395.742, 836.481, -750.843) || Input.Held=W+D || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(13.374, 0.000, -13.786) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:50 -- [PB ROUND TRACE V17] SAMPLE t=26.77 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=6 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-387.139, 838.962, -760.964) || Input.Held=W+D || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(11.655, 0.000, -16.395) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:51 -- [PB ROUND TRACE V17] SAMPLE t=27.28 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=5 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-381.062, 840.817, -766.416) || Input.Held=W+D || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(12.060, 7.925, -0.000) || LIVE.movement.LocalState=Walk || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:51 -- [PB ROUND TRACE V17] SAMPLE t=27.78 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=5 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-373.345, 843.490, -763.215) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(18.387, 8.794, 5.811) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:52 -- [PB ROUND TRACE V17] SAMPLE t=28.29 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=4 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-363.363, 843.820, -760.677) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.536, 0.000, 4.484) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:52 -- [PB ROUND TRACE V17] SAMPLE t=28.79 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=4 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-357.254, 843.820, -759.292) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.556, 0.000, 4.397) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:53 -- [PB ROUND TRACE V17] SAMPLE t=29.30 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=3 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-343.504, 843.820, -756.202) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.557, 0.000, 4.392) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:53 -- [PB ROUND TRACE V17] SAMPLE t=29.80 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=3 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-333.725, 843.820, -754.007) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.557, 0.000, 4.392) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:54 -- [PB ROUND TRACE V17] SAMPLE t=30.31 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=2 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-323.647, 842.652, -751.719) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.532, -3.484, 4.502) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:54 -- [PB ROUND TRACE V17] SAMPLE t=30.82 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=2 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-313.883, 840.910, -749.460) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.527, -3.483, 4.523) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:55 -- [PB ROUND TRACE V17] SAMPLE t=31.32 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=1 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-310.354, 840.281, -748.088) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, -0.000, -0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:55 -- [PB ROUND TRACE V17] SAMPLE t=31.82 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=1 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-310.354, 840.281, -747.732) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-0.002, 0.000, -1.872) || LIVE.movement.LocalState=Walk || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:56 -- [PB ROUND TRACE V17] SAMPLE t=32.33 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-306.700, 839.629, -752.182) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(17.122, -3.054, -1.801) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:56 -- [PB ROUND TRACE V17] SAMPLE t=32.84 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-296.996, 837.898, -751.577) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.928, -3.555, 2.393) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:57 -- [PB ROUND TRACE V17] SAMPLE t=33.34 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-286.823, 836.481, -749.723) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.384, 0.000, 5.322) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:57 -- [PB ROUND TRACE V17] SAMPLE t=33.85 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-279.773, 836.481, -743.275) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.215, 0.000, 18.274) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:58 -- [PB ROUND TRACE V17] SAMPLE t=34.35 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-277.463, 836.481, -733.520) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(3.245, 0.000, 19.782) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:58 -- [PB ROUND TRACE V17] SAMPLE t=34.86 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-274.811, 836.481, -723.523) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(7.705, 0.000, 18.562) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:59 -- [PB ROUND TRACE V17] SAMPLE t=35.37 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-268.222, 836.481, -716.408) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(18.062, 0.000, 9.032) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:47:59 -- [PB ROUND TRACE V17] SAMPLE t=35.87 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-258.805, 836.481, -712.948) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.268, 0.000, 5.571) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:00 -- [PB ROUND TRACE V17] SAMPLE t=36.37 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-248.845, 836.481, -710.113) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(18.805, 0.000, 7.598) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:00 -- [PB ROUND TRACE V17] SAMPLE t=36.87 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-245.391, 837.405, -702.859) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-4.019, 10.133, 15.576) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:01 -- [PB ROUND TRACE V17] SAMPLE t=37.38 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-248.903, 842.160, -693.594) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-6.957, 0.000, 18.836) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:01 -- [PB ROUND TRACE V17] SAMPLE t=37.89 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-248.655, 842.159, -683.564) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(7.247, 0.000, 18.792) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:02 -- [PB ROUND TRACE V17] SAMPLE t=38.39 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-244.426, 842.305, -674.473) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.912, 0.000, 17.954) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:02 -- [PB ROUND TRACE V17] SAMPLE t=38.89 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-239.936, 842.605, -665.513) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(9.006, 0.000, 17.907) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:03 -- [PB ROUND TRACE V17] SAMPLE t=39.40 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-235.290, 842.578, -656.281) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(9.012, 0.000, 17.904) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:03 -- [PB ROUND TRACE V17] SAMPLE t=39.91 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-230.792, 842.578, -647.325) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.854, 0.000, 17.985) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:04 -- [PB ROUND TRACE V17] SAMPLE t=40.41 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-228.344, 842.592, -642.247) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.586, 0.000, 18.112) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:04 -- [PB ROUND TRACE V17] SAMPLE t=40.91 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-222.041, 841.957, -628.945) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.571, 0.000, 18.119) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:05 -- [PB ROUND TRACE V17] SAMPLE t=41.42 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-217.666, 841.957, -619.918) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(9.982, 0.000, 17.587) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:05 -- [PB ROUND TRACE V17] SAMPLE t=41.92 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-211.719, 841.957, -613.325) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(12.039, 0.000, 8.663) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:06 -- [PB ROUND TRACE V17] SAMPLE t=42.43 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-203.054, 841.957, -612.045) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:06 -- [PB ROUND TRACE V17] SAMPLE t=42.93 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-196.834, 841.957, -611.350) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.349, 0.000, 6.105) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:07 -- [PB ROUND TRACE V17] SAMPLE t=43.43 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-190.216, 842.581, -604.463) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.199, 0.000, 18.459) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:07 -- [PB ROUND TRACE V17] SAMPLE t=43.94 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-189.490, 842.576, -594.572) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-4.246, 0.000, 19.840) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:08 -- [PB ROUND TRACE V17] SAMPLE t=44.45 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-195.080, 842.214, -586.350) || Input.Held=W+A || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-15.722, 0.000, 11.240) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:08 -- [PB ROUND TRACE V17] SAMPLE t=44.95 GameStats.State=RoundTime || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-198.788, 841.137, -579.436) || Input.Held=W+A || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 14.827) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:09 -- [PB ROUND TRACE V17] SAMPLE t=45.46 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-198.777, 840.095, -571.579) || Input.Held=W+A || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.214, 0.000, 18.498) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:09 -- [PB ROUND TRACE V17] SAMPLE t=45.96 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-200.184, 837.660, -557.541) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-7.366, -4.997, 18.653) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:10 -- [PB ROUND TRACE V17] SAMPLE t=46.46 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-207.468, 836.993, -551.355) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.124, 0.000, 6.249) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:10 -- [PB ROUND TRACE V17] SAMPLE t=46.97 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-217.283, 836.993, -549.295) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.848, 0.000, 2.818) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:11 -- [PB ROUND TRACE V17] SAMPLE t=47.48 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-227.533, 836.993, -547.972) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.891, 0.000, 2.472) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:11 -- [PB ROUND TRACE V17] SAMPLE t=47.98 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-237.480, 836.993, -546.743) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.893, 0.000, 2.455) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:12 -- [PB ROUND TRACE V17] SAMPLE t=48.48 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-247.426, 836.993, -545.516) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.893, 0.000, 2.454) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:12 -- [PB ROUND TRACE V17] SAMPLE t=48.98 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-257.373, 837.344, -544.290) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.893, 0.000, 2.454) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:13 -- [PB ROUND TRACE V17] SAMPLE t=49.48 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-267.319, 836.994, -543.063) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-19.893, 0.000, 2.454) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:13 -- [PB ROUND TRACE V17] SAMPLE t=49.99 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-270.900, 836.994, -545.123) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(9.295, 0.000, -11.694) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:14 -- [PB ROUND TRACE V17] SAMPLE t=50.49 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-272.798, 837.189, -552.718) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-14.511, 3.570, -11.642) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:14 -- [PB ROUND TRACE V17] SAMPLE t=50.99 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-281.777, 839.398, -554.700) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-20.186, 4.966, 0.494) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:15 -- [PB ROUND TRACE V17] SAMPLE t=51.50 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-291.614, 841.818, -551.712) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-18.655, 4.590, 6.125) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:15 -- [PB ROUND TRACE V17] SAMPLE t=52.00 GameStats.State=RoundEnded || GameStats.Round=5 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-298.071, 843.563, -554.791) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.353, 0.000, -16.467) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:16 -- [PB ROUND TRACE V17] SAMPLE t=52.52 GameStats.State=Preparation || GameStats.Round=6 || GameStats.BuyTime=5 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=true || Player.IsDead=nil || Player.Team=T || Character.Protected=true || Outer.Protected=true || Collide.Anchored=true || Collide.Position=Vector3(-334.125, 847.375, -753.375) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:16 -- [PB ROUND TRACE V17] SAMPLE t=53.02 GameStats.State=Preparation || GameStats.Round=6 || GameStats.BuyTime=5 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=true || Player.IsDead=nil || Player.Team=T || Character.Protected=true || Outer.Protected=true || Collide.Anchored=true || Collide.Position=Vector3(-334.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:17 -- [PB ROUND TRACE V17] SAMPLE t=53.53 GameStats.State=Preparation || GameStats.Round=6 || GameStats.BuyTime=4 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=true || Player.IsDead=nil || Player.Team=T || Character.Protected=true || Outer.Protected=true || Collide.Anchored=true || Collide.Position=Vector3(-334.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:18 -- [PB ROUND TRACE V17] SAMPLE t=54.55 GameStats.State=Preparation || GameStats.Round=6 || GameStats.BuyTime=3 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-334.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:19 -- [PB ROUND TRACE V17] SAMPLE t=55.55 GameStats.State=Preparation || GameStats.Round=6 || GameStats.BuyTime=2 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-334.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:20 -- [PB ROUND TRACE V17] SAMPLE t=56.57 GameStats.State=Preparation || GameStats.Round=6 || GameStats.BuyTime=1 || GameStats.PhaseDuration=5 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-334.122, 847.370, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=true || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:21 -- [PB ROUND TRACE V17] SAMPLE t=57.57 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=20 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-333.522, 846.338, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(3.200, -11.006, 0.000) || LIVE.movement.LocalState=Falling || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:21 -- [PB ROUND TRACE V17] SAMPLE t=58.08 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=20 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-328.429, 843.505, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(18.356, -3.275, -0.000) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:22 -- [PB ROUND TRACE V17] SAMPLE t=58.58 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=19 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-322.601, 842.465, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(20.044, -3.576, -0.000) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:22 -- [PB ROUND TRACE V17] SAMPLE t=59.09 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=19 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-308.193, 839.895, -753.434) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(20.044, -3.576, -0.000) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:23 -- [PB ROUND TRACE V17] SAMPLE t=59.59 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=18 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-301.929, 838.778, -753.375) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(20.025, -3.572, 0.874) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:23 -- [PB ROUND TRACE V17] SAMPLE t=60.10 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=18 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-287.831, 836.481, -752.897) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(20.199, 0.000, -1.601) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:24 -- [PB ROUND TRACE V17] SAMPLE t=60.60 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=17 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-277.920, 836.814, -754.470) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(19.754, 0.000, -3.396) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:24 -- [PB ROUND TRACE V17] SAMPLE t=61.10 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=17 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-274.751, 836.813, -754.964) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-5.841, 0.000, 13.069) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:25 -- [PB ROUND TRACE V17] SAMPLE t=61.61 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=16 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-279.298, 836.481, -744.424) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-4.919, 0.000, 19.534) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:25 -- [PB ROUND TRACE V17] SAMPLE t=62.11 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=16 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-280.882, 836.481, -734.516) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(-1.063, 0.000, 20.076) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:26 -- [PB ROUND TRACE V17] SAMPLE t=62.61 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=15 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-280.904, 836.481, -725.691) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:27 -- [PB ROUND TRACE V17] SAMPLE t=63.63 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=14 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-280.904, 836.481, -725.691) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:28 -- [PB ROUND TRACE V17] SAMPLE t=64.63 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=13 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-280.904, 836.481, -725.691) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:29 -- [PB ROUND TRACE V17] SAMPLE t=65.65 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=12 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-280.904, 836.481, -725.691) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:29 -- [PB ROUND TRACE V17] SAMPLE t=66.15 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=12 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-280.128, 836.481, -722.637) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(8.175, 0.000, 13.833) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:30 -- [PB ROUND TRACE V17] SAMPLE t=66.65 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=11 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-274.895, 836.481, -724.036) || Input.Held=W || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(1.003, 0.000, -16.601) || LIVE.movement.LocalState=Run || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:30 -- [PB ROUND TRACE V17] SAMPLE t=67.16 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=11 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:31 -- [PB ROUND TRACE V17] SAMPLE t=68.17 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=10 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:32 -- [PB ROUND TRACE V17] SAMPLE t=69.18 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=9 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:33 -- [PB ROUND TRACE V17] SAMPLE t=70.19 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=8 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:34 -- [PB ROUND TRACE V17] SAMPLE t=71.19 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=7 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:35 -- [PB ROUND TRACE V17] SAMPLE t=71.70 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=6 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:36 -- [PB ROUND TRACE V17] SAMPLE t=72.71 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=5 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:37 -- [PB ROUND TRACE V17] SAMPLE t=73.72 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=4 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:38 -- [PB ROUND TRACE V17] SAMPLE t=74.73 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=3 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:39 -- [PB ROUND TRACE V17] SAMPLE t=75.73 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=2 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:40 -- [PB ROUND TRACE V17] SAMPLE t=76.74 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=1 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:41 -- [PB ROUND TRACE V17] SAMPLE t=77.75 GameStats.State=RoundTime || GameStats.Round=6 || GameStats.BuyTime=0 || GameStats.PhaseDuration=115 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:50 -- [PB ROUND TRACE V17] SAMPLE t=86.84 GameStats.State=RoundEnded || GameStats.Round=6 || GameStats.BuyTime=0 || GameStats.PhaseDuration=7 || Player.AdminFreeze=nil || Player.IsPlanting=nil || Player.IsDefusing=nil || Player.Protected=nil || Player.IsDead=nil || Player.Team=T || Character.Protected=nil || Outer.Protected=nil || Collide.Anchored=true || Collide.Position=Vector3(-275.666, 836.481, -729.247) || Input.Held=none || Input.FocusedTextBox=false || LIVE.u1793_upvalue19=false || LIVE.input_upvalue20=table<19 keys> || LIVE.movement.LocalVel=Vector3(0.000, 0.000, 0.000) || LIVE.movement.LocalState=Standing || LIVE.movement.ResetLocalState=function || LIVE.movement.OnLocalRespawn=function || LIVE.stateTable=table<118 keys>
00:48:54 -- [PB ROUND TRACE V17] ========== LIVE TRACE END ==========
00:48:54 -- [PB ROUND TRACE V17] samples=179 elapsed=90.38
00:48:54 -- [PB ROUND TRACE V17] ========== COMPLETE ==========
