00:22:44 -- [PB ROUND DUMP V13] ========== MOVEMENT SOURCE TRACE V13 START ==========
00:22:44 -- [PB ROUND DUMP V13] Player=ink_lov2
00:22:44 -- [PB ROUND DUMP V13] Read-only: no properties changed; no remotes; no hooks; no synthetic input.
00:22:44 -- [PB ROUND DUMP V13] APIS decompile=true getgc=true getconstants=true getupvalues=true
00:22:44 -- [PB ROUND DUMP V13] TARGET PlayerScripts.dg path=Players.ink_lov2.PlayerScripts.dg class=LocalScript
00:22:44 -- [PB ROUND DUMP V13] SOURCE_OK PlayerScripts.dg method=decompile(instance) chars=454028
00:22:44 -- [PB ROUND DUMP V13] --- PlayerScripts.dg / FREEZE/UI STATE matches=84 selected=733 ---
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1578 |         if typeof(a1) == "buffer" and not ((buffer.len(a1)) < 1) then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1579 |             if (buffer.readu8(a1, 0)) == SV_BACKPACK_SYNC and 3 <= (buffer.len(a1)) then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1580 |                 u491()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1581 |             end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1582 |         end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1583 |     end)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1584 |     function u69.OnLocalVitalsChanged(a1, a2, a3, a4) -- Line: 4; upvalues: u498 (upval), u499 (upval)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1585 |         if (gameStats and gameStats:GetAttribute("State")) == "MatchEnded" then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1586 |             return
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1587 |         end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1588 |         u498(a1)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1589 |         u499(a2, a3, a4)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1590 |     end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1591 |     function u69.OnLocalDeath(a1, a2, a3, a4, a5, a6, a7)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1592 |         -- Line: 4
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1593 |         -- upvalues: LocalPlayer (upval), u493 (upval), u494 (upval), u495 (upval), u496 (upval), u497 (upval)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1594 |         -- upvalues: u492 (upval)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1595 |         local _gameStats = gameStats and gameStats:GetAttribute("State")
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1596 |         local Attribute = LocalPlayer:GetAttribute("Team")
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1597 |         if _gameStats == "MatchEnded" then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1598 |             if u493 then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1599 |                 u493()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1600 |             end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1601 |             return
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1602 |         end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1603 |         if Attribute ~= "CT" and Attribute ~= "T" then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1604 |             if u493 then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1605 |                 u493()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1606 |             end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:1607 |             return
00:22:44 -- [PB ROUND DUMP V13] ...
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2331 |     local u551 = nil
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2332 |     function u492(a1, a2, a3, a4, a5, a6)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2333 |         -- Line: 4
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2334 |         -- upvalues: LocalPlayer (upval), u550 (ref), u551 (ref), u15 (upval), u286 (val), u348 (val), fv (upval)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2335 |         -- upvalues: u180 (val), u223 (val), u256 (val), u145 (val), u320 (val), u104 (upval), u496 (upval)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2336 |         -- upvalues: u497 (upval), u494 (upval), u495 (upval), u545 (val), u478 (val), u56 (val), u39 (val), u48 (upval)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2337 |         -- upvalues: u5 (val), u493 (upval), u24 (upval), u11 (val), u17 (val)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2338 |         if (gameStats and gameStats:GetAttribute("State")) ~= "MatchEnded"
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2339 |             and LocalPlayer:GetAttribute("Team") ~= "Spectator" then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2340 |             local v1
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2341 |             u550 = u550 + 1
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2342 |             local u20 = u550
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2343 |             if u551 then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2344 |                 u551:Disconnect()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2345 |                 u551 = nil
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2346 |             end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2347 |             local u63 = nil
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:2348 |             if a1 and a1 ~= 0 then
00:22:44 -- [PB ROUND DUMP V13] TRUNCATED PlayerScripts.dg / FREEZE/UI STATE
00:22:44 -- [PB ROUND DUMP V13] --- PlayerScripts.dg / MOVEMENT / COLLISION matches=72 selected=587 ---
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7966 |     local v5 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7967 |     local TouchEnabled = u11.TouchEnabled
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7968 |     if TouchEnabled then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7969 |         TouchEnabled = not u11.KeyboardEnabled
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7970 |         if not TouchEnabled then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7971 |             TouchEnabled = not u11.MouseEnabled
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7972 |         end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7973 |     end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7974 |     local u101 = RaycastParams.new()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7975 |     u101.FilterType = Enum.RaycastFilterType.Exclude
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7976 |     u101.RespectCanCollide = true
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7977 |     u101.IgnoreWater = true
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7978 |     local u108 = table.create(4)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7979 |     local u127 = u48.create(
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7980 |         "Frame",
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7981 |         {
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7982 |             Name = "SpectateBar",
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7983 |             AutoLocalize = false,
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7984 |             BackgroundTransparency = 0.5,
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7985 |             ZIndex = 80,
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7986 |             Visible = false,
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7987 |             AnchorPoint = Vector2.new(0.5, 1),
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7988 |             BackgroundColor3 = v4,
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7989 |             Position = UDim2.fromScale(0.5, 0.94),
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7990 |             Size = UDim2.fromScale(0.36, 0.075),
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:7991 |             Parent = u319,
00:22:44 -- [PB ROUND DUMP V13] ...
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8505 |                 return true
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8506 |             end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8507 |         end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8508 |         return false
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8509 |     end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8510 |     local function yU()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8511 |         -- Line: 4
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8512 |         -- upvalues: u821 (ref), CurrentCamera (val), u823 (ref), u825 (ref), u824 (ref), u827 (ref)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8513 |         u821 = "Freecam"
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8514 |         if not CurrentCamera
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8515 |             or not CurrentCamera.CFrame
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8516 |             or not (0.1 < CurrentCamera.CFrame.Position.Magnitude) then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8517 |             u823 = Vector3.new(-176.97900390625, 919.27197265625, -556.0170288085938)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8518 |             u824 = 0.816290491157748
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8519 |             u825 = -0.7374714221376839
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8520 |         else
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8521 |             u823 = CurrentCamera.CFrame.Position
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8522 |             local v1, v2 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8523 |             u825 = math.clamp(v1, -1.45, 1.45)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8524 |             u824 = v2
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8525 |         end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8526 |         u827 = true
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8527 |     end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8528 |     local function yP()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8529 |         -- Line: 4
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8530 |         -- upvalues: u821 (ref), CurrentCamera (val), u823 (ref), u825 (ref), u824 (ref), u827 (ref)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8531 |         u821 = "Freecam"
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8532 |         if not CurrentCamera
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8533 |             or not CurrentCamera.CFrame
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8534 |             or not (0.1 < CurrentCamera.CFrame.Position.Magnitude) then
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8535 |             u823 = Vector3.new(-176.97900390625, 919.27197265625, -556.0170288085938)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8536 |             u824 = 0.816290491157748
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8537 |             u825 = -0.7374714221376839
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8538 |         else
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8539 |             u823 = CurrentCamera.CFrame.Position
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8540 |             local v1, v2 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8541 |             u825 = math.clamp(v1, -1.45, 1.45)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8542 |             u824 = v2
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8543 |         end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8544 |         u827 = true
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8545 |     end
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8546 |     local function yx() -- Line: 4; upvalues: u1 (val), LocalPlayer (val)
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8547 |         local v1, v2, v3
00:22:44 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:8548 |         local v4 = {}
00:22:44 -- [PB ROUND DUMP V13] TRUNCATED PlayerScripts.dg / MOVEMENT / COLLISION
00:22:45 -- [PB ROUND DUMP V13] --- PlayerScripts.dg / RESPAWN / PROTECTION matches=67 selected=763 ---
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:474 |                 end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:475 |                 v2 = u291[v1] or 0.166667
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:476 |                 v4.Frame.Size = UDim2.new(v2, 0, 1, 0)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:477 |             end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:478 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:479 |     end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:480 |     local Frame_7 = Instance.new("Frame")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:481 |     Frame_7.Name = "Health"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:482 |     Frame_7.AnchorPoint = Vector2.new(0, 0.5)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:483 |     Frame_7.BackgroundTransparency = 1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:484 |     Frame_7.Position = UDim2.fromScale(0.125, 0.5)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:485 |     Frame_7.Size = UDim2.fromScale(0.065, 0.9)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:486 |     Frame_7.Parent = u336
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:487 |     local u190 = Instance.new("ImageLabel")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:488 |     u190.Name = "HPBlur"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:489 |     u190.AnchorPoint = Vector2.new(0, 0.5)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:490 |     u190.BackgroundTransparency = 1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:491 |     u190.Image = "rbxassetid://6430908053"
00:22:45 -- [PB ROUND DUMP V13] ...
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:506 |     TextLabel.Text = "100"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:507 |     TextLabel.TextColor3 = u284
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:508 |     TextLabel.TextScaled = true
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:509 |     TextLabel.TextTransparency = 1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:510 |     TextLabel.ZIndex = 8
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:511 |     TextLabel.Parent = Frame_7
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:512 |     local TextLabel_2 = Instance.new("TextLabel")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:513 |     TextLabel_2.Name = "HealthText"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:514 |     TextLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:515 |     TextLabel_2.BackgroundTransparency = 1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:516 |     TextLabel_2.FontFace = u124
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:517 |     TextLabel_2.Position = UDim2.fromScale(0.5, 0.45)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:518 |     TextLabel_2.Size = UDim2.fromScale(1, 0.8)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:519 |     TextLabel_2.Text = "100"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:520 |     TextLabel_2.TextColor3 = u279
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:521 |     TextLabel_2.TextScaled = true
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:522 |     TextLabel_2.ZIndex = 9
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:523 |     TextLabel_2.Parent = Frame_7
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:524 |     local Frame_8 = Instance.new("Frame")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:525 |     Frame_8.Name = "HealthLine"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:526 |     Frame_8.BackgroundTransparency = 1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:527 |     Frame_8.Position = UDim2.fromScale(0, 0.75)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:528 |     Frame_8.Size = UDim2.fromScale(1, 0.1)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:529 |     Frame_8.Parent = Frame_7
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:530 |     local u275 = Instance.new("Frame")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:531 |     u275.Name = "HealthBar"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:532 |     u275.AnchorPoint = Vector2.new(0, 0.5)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:533 |     u275.BackgroundColor3 = u279
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:534 |     u275.BackgroundTransparency = 0.2
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.dg:535 |     u275.BorderSizePixel = 0
00:22:45 -- [PB ROUND DUMP V13] TRUNCATED PlayerScripts.dg / RESPAWN / PROTECTION
00:22:45 -- [PB ROUND DUMP V13] TARGET PlayerScripts.cf path=Players.ink_lov2.PlayerScripts.cf class=LocalScript
00:22:45 -- [PB ROUND DUMP V13] SOURCE_OK PlayerScripts.cf method=decompile(instance) chars=871616
00:22:45 -- [PB ROUND DUMP V13] --- PlayerScripts.cf / FREEZE/UI STATE matches=18 selected=107 ---
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:20 |     end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:21 | end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:22 | CurrentCamera.CameraType = Enum.CameraType.Scriptable
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:23 | local u1748 = ReplicatedStorage:FindFirstChild("SharedEngine")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:24 | if not u1748 then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:25 |     u1748 = ReplicatedStorage:WaitForChild("SharedEngine", 5)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:26 | end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:27 | local u1773 = ReplicatedStorage:FindFirstChild("GameStats")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:28 | local u1793 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:29 | local u63 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:30 | local u64 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:31 | local u1817 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:32 | local u1841 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:33 | local u67 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:34 | local u68 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:35 | local u69 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:36 | local u1887 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:37 | if not u1773 then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:38 |     task.spawn(function() -- Line: 4; upvalues: ReplicatedStorage (val), u1773 (ref), u1793 (ref)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:39 |         local GameStats = ReplicatedStorage:WaitForChild("GameStats", 30)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:40 |         if GameStats then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:41 |             u1773 = GameStats
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:42 |             u1793 = GameStats:GetAttribute("State") == "Preparation"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:43 |             ;(GameStats:GetAttributeChangedSignal("State")):Connect(function()
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:44 |                 -- Line: 4
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:45 |                 -- upvalues: u1793 (upval), GameStats (val)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:46 |                 u1793 = GameStats:GetAttribute("State") == "Preparation"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:47 |             end)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:48 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:49 |     end)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:50 | else
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:51 |     u1793 = u1773:GetAttribute("State") == "Preparation"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:52 |     ;(u1773:GetAttributeChangedSignal("State")):Connect(function()
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:53 |         -- Line: 4
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:54 |         -- upvalues: u1773 (ref), u1793 (ref), u1817 (ref), u1841 (ref), LocalPlayer (val), u64 (ref), u63 (ref)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:55 |         local Attribute = u1773:GetAttribute("State")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:56 |         u1793 = Attribute == "Preparation"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:57 |         if Attribute == "Preparation" or Attribute == "Warmup" or Attribute == "RoundTime" then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:58 |             u1817 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:59 |             u1841 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:60 |             local Attribute_2 = LocalPlayer:GetAttribute("Team")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:61 |             if Attribute_2 == "CT" or Attribute_2 == "T" then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:62 |                 local v1 = LocalPlayer:GetAttribute("Health") or 100
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:63 |                 if v1 > 0 and LocalPlayer:GetAttribute("IsDead") ~= true then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:64 |                     u64 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:65 |                     u63 = true
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:66 |                     if mySlotId then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:67 |                         ClientState.IsDead[mySlotId] = false
00:22:45 -- [PB ROUND DUMP V13] TRUNCATED PlayerScripts.cf / FREEZE/UI STATE
00:22:45 -- [PB ROUND DUMP V13] --- PlayerScripts.cf / MOVEMENT / COLLISION matches=189 selected=2350 ---
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:176 |         ClientState.IsDeathCamActive = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:177 |         if mySlotId then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:178 |             ClientState.IsDead[mySlotId] = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:179 |             ClientState.Health[mySlotId] = 100
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:180 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:181 |         if u17 then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:182 |             u17.DoubleTapIsCharging = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:183 |             u17.DoubleTapChargedTicks = 0
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:184 |             u17.DoubleTapShifting = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:185 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:186 |         if localCollide then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:187 |             local u48 = CFrame.new(a1 + Vector3.new(0, 2.5, 0))
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:188 |             localCollide.CFrame = u48
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:189 |             if localCollide.Parent then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:190 |                 pcall(function() -- Line: 4; upvalues: u48 (val)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:191 |                     localCollide.Parent:PivotTo(u48)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:192 |                 end)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:193 |             end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:194 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:195 |         CurrentCamera = workspace.CurrentCamera or CurrentCamera
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:196 |         if CurrentCamera then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:197 |             CurrentCamera.CameraType = Enum.CameraType.Scriptable
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:198 |             local v1 = u2538(a1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:199 |             CurrentCamera.CFrame = v1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:200 |             CurrentCamera.Focus = v1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:201 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:202 |     end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:203 |     if v14 then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:204 |         v14(function() -- Line: 4; upvalues: LocalPlayer (val), Rk (val)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:205 |             local Characters = workspace:FindFirstChild("Characters")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:206 |             local Character = Characters and Characters:FindFirstChild(LocalPlayer.Name)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:207 |                 or LocalPlayer.Character
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:208 |             local _localCollide = Character and Character:FindFirstChild("Collide") or localCollide
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:209 |             local v1 = if LocalPlayer:GetAttribute("Team") ~= "T" then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:210 |                 Vector3.new(-224.47000122070312, 838, -542.9000244140625)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:211 |             else
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:212 |                 Vector3.new(-334.1199951171875, 845, -759.4299926757812)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:213 |             Rk(if not _localCollide then v1 else if not ((math.abs(_localCollide.Position.Y)) < 5000) then v1 else _localCollide.Position)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:214 |         end)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:215 |     end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:216 | end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:217 | local u2180 = require(u1748:WaitForChild("ds"))
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:218 | u2180.Init()
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:219 | local u2729 = u1934.GetUnreliableEvent()
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:220 | local u2752 = u1934.GetReliableEvent()
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:221 | local u2775 = 0
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:222 | local u2818 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:223 | local u2841 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:224 | local u2864 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:225 | local u2887 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:226 | local da = require(u1748:WaitForChild("da"))
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:227 | function da.OnLocalJumped(a1) -- Line: 4; upvalues: u2180 (val)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:228 |     if u2180 and u2180.OnLocalPlayerJump then
00:22:45 -- [PB ROUND DUMP V13] ...
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1468 |             Reserve = 0,
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1469 |         }
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1470 |     )
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1471 | end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1472 | if u67:GetEquippedSlot() == 0 then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1473 |     u67:EquipSlot(3)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1474 | end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1475 | local Characters = workspace:WaitForChild("Characters")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1476 | u17.FsRaycastParams = RaycastParams.new()
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1477 | u17.FsRaycastParams.FilterType = Enum.RaycastFilterType.Exclude
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1478 | u17.FsRaycastParams.RespectCanCollide = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1479 | u17.FsRaycastParams.IgnoreWater = true
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1480 | do
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1481 |     local v16 = workspace:FindFirstChild("GhostFolder")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1482 |     if not v16 then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1483 |         v16 = Instance.new("Folder")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1484 |         v16.Name = "GhostFolder"
00:22:45 -- [PB ROUND DUMP V13] TRUNCATED PlayerScripts.cf / MOVEMENT / COLLISION
00:22:45 -- [PB ROUND DUMP V13] --- PlayerScripts.cf / RESPAWN / PROTECTION matches=165 selected=1540 ---
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:55 |         local Attribute = u1773:GetAttribute("State")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:56 |         u1793 = Attribute == "Preparation"
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:57 |         if Attribute == "Preparation" or Attribute == "Warmup" or Attribute == "RoundTime" then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:58 |             u1817 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:59 |             u1841 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:60 |             local Attribute_2 = LocalPlayer:GetAttribute("Team")
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:61 |             if Attribute_2 == "CT" or Attribute_2 == "T" then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:62 |                 local v1 = LocalPlayer:GetAttribute("Health") or 100
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:63 |                 if v1 > 0 and LocalPlayer:GetAttribute("IsDead") ~= true then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:64 |                     u64 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:65 |                     u63 = true
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:66 |                     if mySlotId then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:67 |                         ClientState.IsDead[mySlotId] = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:68 |                         ClientState.Health[mySlotId] = v1
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:69 |                     end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:70 |                 end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:71 |             end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:72 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:73 |     end)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:74 | end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:75 | local eh = require(u1748:WaitForChild("eh"))
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:76 | local function u1645(a1) -- Line: 4; upvalues: eh (val)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:77 |     return eh.HasScope(a1)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:78 | end
00:22:45 -- [PB ROUND DUMP V13] ...
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:171 |         apZ = 0
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:172 |         u64 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:173 |         u63 = true
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:174 |         u1817 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:175 |         u1841 = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:176 |         ClientState.IsDeathCamActive = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:177 |         if mySlotId then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:178 |             ClientState.IsDead[mySlotId] = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:179 |             ClientState.Health[mySlotId] = 100
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:180 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:181 |         if u17 then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:182 |             u17.DoubleTapIsCharging = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:183 |             u17.DoubleTapChargedTicks = 0
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:184 |             u17.DoubleTapShifting = false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:185 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:186 |         if localCollide then
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:187 |             local u48 = CFrame.new(a1 + Vector3.new(0, 2.5, 0))
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:188 |             localCollide.CFrame = u48
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:189 |             if localCollide.Parent then
00:22:45 -- [PB ROUND DUMP V13] ...
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1674 |             return false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1675 |         end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1676 |         return false
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1677 |     end
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cf:1678 |     function u17.GetAtTargetsYaw(a1, a2, a3)
00:22:45 -- [PB ROUND DUMP V13] TRUNCATED PlayerScripts.cf / RESPAWN / PROTECTION
00:22:45 -- [PB ROUND DUMP V13] TARGET PlayerScripts.cz path=Players.ink_lov2.PlayerScripts.cz class=LocalScript
00:22:45 -- [PB ROUND DUMP V13] SOURCE_OK PlayerScripts.cz method=decompile(instance) chars=181065
00:22:45 -- [PB ROUND DUMP V13] --- PlayerScripts.cz / MOVEMENT / COLLISION matches=24 selected=291 ---
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:753 |     -- upvalues: u15 (val), u107 (ref), u178 (ref), SharedEngine (val), u78 (val), SV_VISUALIZER_LAGCOMP (val)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:754 |     -- upvalues: u105 (ref), u108 (ref), SV_VISUALIZER_HITBOXES (val), u104 (ref), u92 (val), SV_VISUALIZER_BULLET (val)
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:755 |     local u0 = {}
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:756 |     local u1 = {}
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:757 |     local u2 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:758 |     local u3 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:759 |     local u4 = nil
00:22:45 -- [PB ROUND DUMP V13] SRC PlayerScripts.cz:760 |     local u5 = {}
00:22:45 -- [PB ROUND DUMP V13] TRUNCATED PlayerScripts.cz / MOVEMENT / COLLISION
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #1 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=110 nparams=? score=8 tags=cframe,getattribute,humanoidrootpart,isdead,move,protected,setattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 workspace
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 CurrentCamera
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 CameraType
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Enum
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Scriptable
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 0.05
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 DetectHoveredDrop
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 HoveredDropId
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 SetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 HoveredDropWeapon
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 NoRecoil
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 IsInitialized
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 GetRenderState
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 FakeDuck
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 FakeDuckActive
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 IsActionDown
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Jump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Vector3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 new
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 myTeam
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Spectator
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 IsDeathCamActive
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 CFrame
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 -345.364
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 848.452
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 -634.72
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 fromEulerAnglesYXZ
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 -0.26164230816646994
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 0.9297543458298994
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 DeathStats
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 KillerName
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 Name
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 KillerSlotId
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #1 os
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [1]=Instance:Workspace.Camera
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [2]=function:?@Players.ink_lov2.PlayerScripts.cf
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [3]=number:0.007993079721927643
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [4]=table count=6 keys=Enabled(boolean),ClearAll(function),TrySwapOrPickup(function),StepAutoPickup(function),DetectHoveredDrop(function),DropPlayerWeapons(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [5]=Instance:Players.ink_lov2
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [6]=table count=236 keys=SetBacktrackEnabled(function),SetButterfly(function),RequestReload(function),CalculateFreestanding(function),GetResolverMode(function),ResolverMissLimit(number),ToggleScope(function),LastRagebotSlotId(number),SetPeekAssistVisuals(function),GetBacktrackEnabled(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [7]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #1 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #2 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=54 nparams=? score=6 tags=cframe,getattribute,isdead,pivotto,respawn,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 SetPlayerRespawned
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 SyncServerVitals
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Armor
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 HasHelmet
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 HasKevlar
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 abs
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Init
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Vector3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 new
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 GetEstimatedServerTick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 floor
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 GetClientTick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 CFrame
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Angles
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Parent
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 PVInstance
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 IsA
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 PivotTo
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 ApplyArms
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 ApplyWeapon
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 table
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 clear
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 ResetDeltaSentCache
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 FindSlotCollide
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Position
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Workspace
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Spawn
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 FindFirstChild
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 Team
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 GetChildren
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #2 BasePart
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [1]=function:cw@ReplicatedStorage.SharedEngine.db
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [2]=number:9
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [3]=table count=111 keys=Pitch(table),Crouching(table),IsMainMenuOpen(function),SetButterfly(function),Twist(table),GlowEnabled(boolean),LocalYaw(number),IsDeathCamActive(boolean),PredictiveLead(number),OnLocalLanded(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [4]=table count=8 keys=OnServerMiss(function),SyncServerVitals(function),OnRemoteServerHit(function),PredictMeleeHit(function),EvaluateAndPredictGunShot(function),IsEnabled(function),SetEnabled(function),OnLocalServerHit(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [5]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [6]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [7]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [8]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [9]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [10]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #2 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #3 group=cf name=YI source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=86 nparams=? score=5 tags=cframe,getattribute,isdead,move,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 State
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Preparation
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 MatchEnded
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 GetEquippedItem
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Id
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 SyncActiveCombatConfig
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 os
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 clock
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Weapons
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Category
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Grenade
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 HE
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Molotov
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 0.25
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 FireRate
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 RapidFire
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 0.1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 C4
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 CanPlant
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 InPlantZone
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 SendWeaponAction
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 C4Plant
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 PlayAnim
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 GrenadeThrow
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 InfAmmo
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 StopLayer
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 UnchokeFakeLag
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 GetEquippedSlot
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 GetItem
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 SetItem
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 table
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 remove
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 4
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 6
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Knife
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Zeus
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 EquipSlot
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #3 Hold
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [1]=Instance:ReplicatedStorage.GameStats
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [2]=table count=236 keys=SetBacktrackEnabled(function),SetButterfly(function),RequestReload(function),CalculateFreestanding(function),GetResolverMode(function),ResolverMissLimit(number),ToggleScope(function),LastRagebotSlotId(number),SetPeekAssistVisuals(function),GetBacktrackEnabled(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [3]=table count=17 keys=SetItem(function),PredictedEquipTime(number),GetEquippedItem(function),_equippedListeners(table),EquipSlot(function),AddEquippedListener(function),Deserialize(function),Serialize(function),GetEquippedSlot(function),State(table)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [4]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [5]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [6]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [7]=table count=0 keys=
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [8]=table count=8 keys=AlwaysResolve(boolean),NoSpread(boolean),FriendlyFire(boolean),RapidFire(boolean),X2Bhop(boolean),InfAmmo(boolean),InfWallbang(boolean),UnhitableHitboxes(boolean)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [10]=function:?@Players.ink_lov2.PlayerScripts.cf
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #3 [12]=Instance:Players.ink_lov2
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #4 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=79 nparams=? score=4 tags=getattribute,isdead,move,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 IsInitialized
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 Team
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 Spectator
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 ResetPeekAssist
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 a
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 LocalVel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 Standing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 LocalState
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 r
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 SyncMoveConfig
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 GetFocusedTextBox
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 IsPlanting
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 IsDefusing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 AdminFreeze
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 AdminNoclip
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 IsActionDown
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 Jump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 Crouch
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 FakeDuck
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 FakeDuckActive
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 14
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 FakeDuckRollback
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 FakeDuckVisualCrouch
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 Walk
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 MoveForward
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 MoveBackward
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 MoveLeft
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 MoveRight
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 65535
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 0.15915494309189535
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 6.283185307179586
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 floor
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #4 127
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [1]=boolean:true
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [2]=table count=29 keys=GetLastAckTick(function),GetDTStats(function),IsInitialized(function),GetLastDirAngle(function),Step(function),SetMovementOptions(function),ResetDTState(function),SetSlotId(function),OnSnapshot(function),GetTargetLead(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [3]=Instance:Players.ink_lov2
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [4]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [5]=number:9
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [6]=table count=111 keys=Pitch(table),Crouching(table),IsMainMenuOpen(function),SetButterfly(function),Twist(table),GlowEnabled(boolean),LocalYaw(number),IsDeathCamActive(boolean),PredictiveLead(number),OnLocalLanded(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [7]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [11]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #4 [12]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #5 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=60 nparams=? score=4 tags=cframe,getattribute,isdead,move
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Team
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Spectator
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 RagebotWantsAutoStop
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 CurrentRagebotTargetSlot
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 GetEquippedItem
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Id
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Knife
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Zeus
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Knifebot
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 InfAmmo
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Ammo
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 os
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 clock
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 RapidFire
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 0.04
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 0.4
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 5.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 3.3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 4.7
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Vector3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 new
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 1.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Parent
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 100
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Position
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Dot
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 CFrame
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 ToOrientation
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Yaw
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Pitch
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 GetResolvedEnemyYaw
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Twist
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 GetResolvedEnemyPitch
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 EvaluateWorldTransforms
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 Torso
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #5 FindFirstChild
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [1]=Instance:Players.ink_lov2
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [2]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [3]=number:9
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [4]=table count=111 keys=Pitch(table),Crouching(table),IsMainMenuOpen(function),SetButterfly(function),Twist(table),GlowEnabled(boolean),LocalYaw(number),IsDeathCamActive(boolean),PredictiveLead(number),OnLocalLanded(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [5]=table count=236 keys=SetBacktrackEnabled(function),SetButterfly(function),RequestReload(function),CalculateFreestanding(function),GetResolverMode(function),ResolverMissLimit(number),ToggleScope(function),LastRagebotSlotId(number),SetPeekAssistVisuals(function),GetBacktrackEnabled(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [6]=table count=17 keys=SetItem(function),PredictedEquipTime(number),GetEquippedItem(function),_equippedListeners(table),EquipSlot(function),AddEquippedListener(function),Deserialize(function),Serialize(function),GetEquippedSlot(function),State(table)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [7]=table count=8 keys=AlwaysResolve(boolean),NoSpread(boolean),FriendlyFire(boolean),RapidFire(boolean),X2Bhop(boolean),InfAmmo(boolean),InfWallbang(boolean),UnhitableHitboxes(boolean)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [10]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [11]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #5 [12]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #6 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=13 nparams=? score=4 tags=getattribute,input,isdead,move
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 UserInputType
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 Enum
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 MouseMovement
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 Team
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 Spectator
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 Delta
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 0.01
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 FieldOfView
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 0.05
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 0.003
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #6 Y
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [1]=Instance:Players.ink_lov2
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [2]=boolean:true
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [3]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [4]=number:9
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [5]=table count=111 keys=Pitch(table),Crouching(table),IsMainMenuOpen(function),SetButterfly(function),Twist(table),GlowEnabled(boolean),LocalYaw(number),IsDeathCamActive(boolean),PredictiveLead(number),OnLocalLanded(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [6]=function:?@Players.ink_lov2.PlayerScripts.cf
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [7]=function:d@ReplicatedStorage.SharedEngine.e
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [9]=function:R@ReplicatedStorage.SharedEngine.e
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [10]=Instance:Workspace.Camera
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [11]=number:-64.3576801275004
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #6 [12]=number:-1.5147030342892585
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #7 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=56 nparams=? score=4 tags=cframe,isdead,pivotto,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 Init
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 Vector3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 new
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 GetClientTick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 table
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 clear
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 Enum
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 MouseBehavior
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 LockCenter
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 MainMenuApi
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 CloseMainMenu
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 ResetLocalState
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 FireAimbotEvent
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 player_spawn
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 player
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 slot
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 CFrame
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 Angles
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 Parent
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 PVInstance
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 IsA
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 PivotTo
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 ApplyArms
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 ApplyWeapon
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 ResetDeltaSentCache
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 DoubleTapShifting
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 ResetPeekAssist
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 ResetFakeLagQueue
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #7 FireServer
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [1]=function:ca@ReplicatedStorage.SharedEngine.db
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [2]=boolean:true
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [3]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [4]=number:763528695
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [5]=number:40727
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [6]=number:763528695
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [7]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [8]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [9]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [10]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [11]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #7 [12]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #8 group=dg name=? source=Players.ink_lov2.PlayerScripts.dg lines=4-? nups=13 nparams=? score=4 tags=getattribute,input,isdead,move
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Team
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Spectator
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 UserInputType
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Enum
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 MouseMovement
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Delta
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Freecam
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 0.0035
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 -1.45
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 1.45
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 ThirdPerson
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 -1.4
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 1.4
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Touch
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Position
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 0.005
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 MouseWheel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #8 1
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [1]=function:yv@Players.ink_lov2.PlayerScripts.dg
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [2]=Instance:Players.ink_lov2
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [3]=string:ThirdPerson
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [4]=number:2.0189402103424072
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [5]=number:-0.5013406276702881
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [6]=number:0.6504401033818659
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [7]=number:-0.7589406186178889
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [9]=table count=0 keys=
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [12]=number:45
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #8 [13]=number:8
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #9 group=dg name=yZ source=Players.ink_lov2.PlayerScripts.dg lines=4-? nups=59 nparams=? score=4 tags=cframe,getattribute,humanoidrootpart,isdead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Team
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 GetAttribute
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 IsDead
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Health
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 IsDeathCamActive
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Spectator
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 ThirdPerson
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 SendSpectateTarget
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Visible
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 UDim2
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 new
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Position
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 g
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 c
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 e
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 d
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 b
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 a
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 f
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Enum
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 MouseBehavior
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Default
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 MouseIconEnabled
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Freecam
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 CFrame
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Magnitude
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 0.1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 ToEulerAnglesYXZ
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 -1.45
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 1.45
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 0.816290491157748
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 -0.7374714221376839
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 LockCenter
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 [FREECAM]
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 Text
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 View: 3P
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 BackgroundColor3
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #9 FREECAM (Waiting for next round...)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [1]=Instance:Players.ink_lov2
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [2]=table count=111 keys=Pitch(table),Crouching(table),IsMainMenuOpen(function),SetButterfly(function),Twist(table),GlowEnabled(boolean),LocalYaw(number),IsDeathCamActive(boolean),PredictiveLead(number),OnLocalLanded(function)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [3]=function:ye@Players.ink_lov2.PlayerScripts.dg
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [4]=function:yv@Players.ink_lov2.PlayerScripts.dg
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [5]=string:ThirdPerson
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [6]=boolean:false
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [7]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [8]=table count=0 keys=
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [9]=Instance:Players.ink_lov2.PlayerGui.KontraHUD.SpectateBar
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [10]=Instance:Players.ink_lov2.PlayerGui.KontraHUD.MobileSpectatorControls
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [11]=Instance:Players.ink_lov2.PlayerGui.KontraHUD.MobileSpectatorControls.SpectatorJoystickBase.SpectatorJoystickKnob
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #9 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #10 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 p
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 pos
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 vel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 onGround
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 crouching
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 duckAmount
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 climbing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 ladderNormal
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 animCode
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 tick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 o
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 lookYawRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 lookPitchRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 twistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 fakeTwistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 dtCharged
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 dtIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 didTeleport
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 DT_COOLDOWN_TICKS
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 14
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 didJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 OnLocalPlayerJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 pcall
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 OnLocalJumped
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 didLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 JumpCirclesOnJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 OnLocalPlayerLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 OnLocalLanded
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 1.44
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #10 0.22
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [1]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [2]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [3]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [4]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [5]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [6]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #10 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #11 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 p
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 pos
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 vel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 onGround
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 crouching
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 duckAmount
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 climbing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 ladderNormal
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 animCode
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 tick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 o
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 lookYawRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 lookPitchRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 twistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 fakeTwistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 dtCharged
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 dtIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 didTeleport
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 DT_COOLDOWN_TICKS
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 14
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 didJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 OnLocalPlayerJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 pcall
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 OnLocalJumped
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 didLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 JumpCirclesOnJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 OnLocalPlayerLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 OnLocalLanded
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 1.44
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #11 0.22
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [1]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [2]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [3]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [4]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [5]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [6]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #11 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #12 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 p
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 pos
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 vel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 onGround
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 crouching
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 duckAmount
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 climbing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 ladderNormal
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 animCode
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 tick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 o
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 lookYawRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 lookPitchRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 twistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 fakeTwistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 dtCharged
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 dtIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 didTeleport
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 DT_COOLDOWN_TICKS
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 14
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 didJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 OnLocalPlayerJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 pcall
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 OnLocalJumped
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 didLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 JumpCirclesOnJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 OnLocalPlayerLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 OnLocalLanded
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 1.44
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #12 0.22
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [1]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [2]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [3]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [4]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [5]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [6]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #12 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #13 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 p
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 pos
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 vel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 onGround
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 crouching
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 duckAmount
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 climbing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 ladderNormal
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 animCode
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 tick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 o
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 lookYawRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 lookPitchRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 twistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 fakeTwistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 dtCharged
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 dtIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 didTeleport
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 DT_COOLDOWN_TICKS
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 14
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 didJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 OnLocalPlayerJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 pcall
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 OnLocalJumped
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 didLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 JumpCirclesOnJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 OnLocalPlayerLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 OnLocalLanded
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 1.44
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #13 0.22
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [1]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [2]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [3]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [4]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [5]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [6]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #13 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #14 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 p
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 pos
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 vel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 onGround
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 crouching
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 duckAmount
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 climbing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 ladderNormal
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 animCode
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 tick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 o
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 lookYawRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 lookPitchRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 twistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 fakeTwistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 dtCharged
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 dtIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 didTeleport
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 DT_COOLDOWN_TICKS
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 14
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 didJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 OnLocalPlayerJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 pcall
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 OnLocalJumped
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 didLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 JumpCirclesOnJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 OnLocalPlayerLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 OnLocalLanded
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 1.44
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #14 0.22
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [1]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [2]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [3]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [4]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [5]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [6]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #14 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #15 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 p
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 pos
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 vel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 onGround
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 crouching
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 duckAmount
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 climbing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 ladderNormal
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 animCode
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 tick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 o
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 lookYawRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 lookPitchRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 twistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 fakeTwistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 dtCharged
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 DoubleTapChargedTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 dtIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 DoubleTapIsCharging
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 0
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 DoubleTapRechargeCooldownTicks
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 didTeleport
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 DT_COOLDOWN_TICKS
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 14
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 math
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 clamp
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 didJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 OnLocalPlayerJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 pcall
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 OnLocalJumped
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 didLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 JumpCirclesOnJump
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 OnLocalPlayerLand
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 OnLocalLanded
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 1.44
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 0.5
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #15 0.22
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [1]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [2]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [3]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [4]=number:-242.16053771972656
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [5]=number:834.4938354492188
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [6]=number:-562.6303100585938
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [8]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [9]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [10]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [11]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_UPVALUE #15 [12]=number:0
00:22:45 -- [PB ROUND DUMP V13] GC_FUNCTION #16 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 p
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 pos
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 X
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 Y
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 Z
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 vel
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 onGround
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 crouching
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 duckAmount
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 climbing
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 ladderNormal
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 animCode
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 tick
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 1
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 k
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 o
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 lookYawRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 lookPitchRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 twistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 fakeTwistRad
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 dtCharged
00:22:45 -- [PB ROUND DUMP V13] GC_CONST #16 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #16 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #16 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #17 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #17 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #17 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #18 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #18 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #18 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #19 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #19 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #19 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #20 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #20 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #20 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #21 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #21 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #21 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #22 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #22 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #22 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #23 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #23 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #23 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #24 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #24 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #24 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #25 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #25 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #25 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #26 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #26 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #26 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #27 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #27 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #27 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #28 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #28 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #28 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #29 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #29 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #29 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #30 group=cf name=? source=Players.ink_lov2.PlayerScripts.cf lines=4-? nups=71 nparams=? score=3 tags=cframe,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 p
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 pos
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 X
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 Y
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 Z
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 vel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 onGround
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 crouching
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 duckAmount
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 climbing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 ladderNormal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 animCode
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 tick
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 k
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 o
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 lookYawRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 lookPitchRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 twistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 fakeTwistRad
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 dtCharged
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 DoubleTapChargedTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 dtIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 DoubleTapIsCharging
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 DoubleTapRechargeCooldownTicks
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 didTeleport
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 DT_COOLDOWN_TICKS
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 math
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 clamp
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 didJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 OnLocalPlayerJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 pcall
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 OnLocalJumped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 didLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 JumpCirclesOnJump
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 OnLocalPlayerLand
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 OnLocalLanded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 1.44
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 0.5
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #30 0.22
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [1]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [2]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [3]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [4]=number:-242.16053771972656
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [5]=number:834.4938354492188
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [6]=number:-562.6303100585938
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [7]=table count=19 keys=a(number),c(number),b(number),e(number),d(number),g(function),f(number),i(function),h(function),k(number)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [8]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [9]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [10]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [11]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #30 [12]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #31 group=cz name=OL source=Players.ink_lov2.PlayerScripts.cz lines=4-? nups=5 nparams=? score=3 tags=anchored,cancollide,cframe
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Parent
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Destroy
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 table
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 create
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Instance
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 new
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Part
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 string
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 format
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Hitbox_%d_%d
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Name
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Size
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Color
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Enum
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Material
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Neon
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 0.65
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Transparency
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 CanCollide
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 CanTouch
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 CanQuery
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 Anchored
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 CastShadow
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #31 CFrame
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #31 [1]=table count=0 keys=
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #31 [2]=function:Or@Players.ink_lov2.PlayerScripts.cz
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #31 [3]=table count=6 keys=1(vector),2(vector),3(vector),4(vector),5(vector),6(vector)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #31 [4]=table count=6 keys=1(userdata),2(userdata),3(userdata),4(userdata),5(userdata),6(userdata)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #31 [5]=userdata
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #32 group=cz name=Ot source=Players.ink_lov2.PlayerScripts.cz lines=4-? nups=5 nparams=? score=3 tags=anchored,cancollide,cframe
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Parent
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Destroy
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 table
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 create
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Instance
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 new
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Part
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 string
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 format
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 LCHitbox_%d_%d
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Name
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Size
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Color
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Enum
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Material
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Neon
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 0.72
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Transparency
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 CanCollide
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 CanTouch
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 CanQuery
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 Anchored
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 CastShadow
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #32 CFrame
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #32 [1]=table count=0 keys=
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #32 [2]=function:Oh@Players.ink_lov2.PlayerScripts.cz
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #32 [3]=table count=6 keys=1(vector),2(vector),3(vector),4(vector),5(vector),6(vector)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #32 [4]=table count=6 keys=1(userdata),2(userdata),3(userdata),4(userdata),5(userdata),6(userdata)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #32 [5]=userdata
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #33 group=cz name=OJ source=Players.ink_lov2.PlayerScripts.cz lines=4-? nups=9 nparams=? score=3 tags=getattribute,isdead,setattribute
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 IsAdminPanelOpen
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 SetAttribute
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 Visible
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 Modal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 MouseIconEnabled
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 Enum
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 MouseBehavior
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 Default
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 RenderStepped
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 Connect
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 Disconnect
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 IsSynUIOpen
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 GetAttribute
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 IsMainMenuOpen
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 IsMatchEndOpen
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 IsDead
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 Team
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 CT
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 T
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #33 LockCenter
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #33 [1]=boolean:false
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #33 [2]=Instance:Players.ink_lov2
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #33 [3]=boolean:false
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #33 [5]=Instance:UserInputService
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #33 [6]=boolean:false
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #33 [8]=Instance:Run Service
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #34 group=cz name=? source=Players.ink_lov2.PlayerScripts.cz lines=4-? nups=11 nparams=? score=3 tags=anchored,cancollide,cframe
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 typeof
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 buffer
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 len
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 0
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 readu8
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 1
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 2
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 3
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 4
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 readu16
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 6
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 7
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 bit32
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 band
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Color3
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 fromRGB
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Instance
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 new
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Model
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 LCShotSnapshot
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Name
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 readf32
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 8
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 3.141592653589793
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 32767
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 12
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 readi16
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 14
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 16
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 18
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Part
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Part_
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 tostring
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Anchored
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 CanCollide
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 CanTouch
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 CanQuery
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 CastShadow
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Enum
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 Material
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 ForceField
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #34 0.45
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [1]=number:17
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [2]=boolean:false
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [3]=number:0
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [4]=function:OH@Players.ink_lov2.PlayerScripts.cz
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [5]=table count=6 keys=1(vector),2(vector),3(vector),4(vector),5(vector),6(vector)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [6]=table count=6 keys=1(vector),2(vector),3(vector),4(vector),5(vector),6(vector)
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [7]=function:Oh@Players.ink_lov2.PlayerScripts.cz
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [8]=number:180
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [9]=boolean:false
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #34 [11]=Instance:ReplicatedStorage.SharedEngine
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #35 group=cz name=OZ source=Players.ink_lov2.PlayerScripts.cz lines=4-? nups=7 nparams=? score=3 tags=characteradded,getattribute,isdead
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 DisplayName
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35  (you)
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 100000
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 UserId
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 AdminMods
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 GetAttributeChangedSignal
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 Connect
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 table
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 insert
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 AdminMinify
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 IsDead
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 Health
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 Team
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 CharacterAdded
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #35 CharacterRemoving
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #35 [1]=table count=0 keys=
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #35 [2]=Instance:Players.ink_lov2
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #35 [3]=function:OK@Players.ink_lov2.PlayerScripts.cz
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #35 [4]=Instance:Players.ink_lov2
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #35 [5]=function:OL@Players.ink_lov2.PlayerScripts.cz
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #35 [6]=function:OV@Players.ink_lov2.PlayerScripts.cz
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #35 [7]=table count=0 keys=
00:22:46 -- [PB ROUND DUMP V13] GC_FUNCTION #36 group=dg name=? source=Players.ink_lov2.PlayerScripts.dg lines=4-? nups=5 nparams=? score=3 tags=freezeperiod,getattribute,state
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 State
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 GetAttribute
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 Playing
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 FreezePeriod
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 task
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 cancel
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 Visible
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 UDim2
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 fromScale
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 1.2
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 Size
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 BackgroundTransparency
00:22:46 -- [PB ROUND DUMP V13] GC_CONST #36 TextTransparency
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #36 [1]=Instance:ReplicatedStorage.GameStats
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #36 [3]=Instance:Players.ink_lov2.PlayerGui.KontraHUD.Notifications.bombnoti
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #36 [4]=Instance:Players.ink_lov2.PlayerGui.KontraHUD.Notifications.bombnoti.Flash
00:22:46 -- [PB ROUND DUMP V13] GC_UPVALUE #36 [5]=Instance:Players.ink_lov2.PlayerGui.KontraHUD.Notifications.bombnoti.Title
00:22:46 -- [PB ROUND DUMP V13] GC_SCAN scanned=9000 matched=131 emitted=36
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT State=RoundTime
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT BuyTime=0
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT FreezePeriod=nil
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT PhaseDuration=115
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT PhaseStartTime=1797888108.989514
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT PhaseEndTime=1797888223.989514
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT BuyEndTime=1797888128.989514
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT Round=14
00:22:46 -- [PB ROUND DUMP V13] GAMESTAT NoSpreadRound=false
00:22:46 -- [PB ROUND DUMP V13] SUMMARY source_lines=340
00:22:46 -- [PB ROUND DUMP V13] ========== MOVEMENT SOURCE TRACE V13 END ==========
