
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G
local ConfigState
local ScriptActive = true
local OwnedConnections = {}
local OwnedThreads = {}
local DisabledExternalConnections = {}
local DisabledExternalConnectionSet = {}
local function TrackConn(conn)
	if conn then table.insert(OwnedConnections, conn) end
	return conn
end
local function TrackThread(thread)
	if thread then table.insert(OwnedThreads, thread) end
	return thread
end
local function DisconnectAllOwned()
	ScriptActive = false
	pcall(function() RunService:UnbindFromRenderStep("InksenseFog") end)
	pcall(function() RunService:UnbindFromRenderStep("InksenseFogLate") end)
	for _, thread in ipairs(OwnedThreads) do
		pcall(function() task.cancel(thread) end)
	end
	OwnedThreads = {}
	for _, conn in ipairs(OwnedConnections) do
		pcall(function() if conn.Connected then conn:Disconnect() end end)
	end
	OwnedConnections = {}
	for _, conn in ipairs(DisabledExternalConnections) do
		pcall(function() conn:Enable() end)
	end
	DisabledExternalConnections = {}
	DisabledExternalConnectionSet = {}
end
if type(env._InksenseUnload) == "function" then
	pcall(function() env._InksenseUnload(false) end)
end
if env._InksenseESP and env._InksenseESP.Parent then
	pcall(function() env._InksenseESP:Destroy() end)
end
env._InksenseESP = nil
if env._InksenseUI and env._InksenseUI.Parent then
	pcall(function() env._InksenseUI:Destroy() end)
end
env._InksenseUI = nil

local OriginalCamera = workspace.CurrentCamera
local OriginalCameraSettings = {
	FieldOfView = OriginalCamera and OriginalCamera.FieldOfView or 70,
	CameraType = OriginalCamera and OriginalCamera.CameraType or Enum.CameraType.Custom,
	DevCameraOcclusionMode = LocalPlayer.DevCameraOcclusionMode,
	CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance,
}

local function RandomName(len)
	local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local res = ""
	for i = 1, (len or 16) do
		local r = math.random(1, #chars)
		res = res .. chars:sub(r, r)
	end
	return res
end

local function ProtectAndParent(gui)
	local p = (syn and syn.protect_gui) or protect_gui or protectgui
	if type(p) == "function" then pcall(p, gui) end
	local ok, hui = pcall(function() return gethui and gethui() end)
	if ok and hui then gui.Parent = hui else gui.Parent = CoreGui end
	env._InksenseUI = gui
end

local function ShieldTextBox(tb)
	if type(getconnections) == "function" then
		for _, conn in ipairs(getconnections(UserInputService.TextBoxFocused)) do
			pcall(function()
				if conn.Function and not isexecutorclosure(conn.Function) then
					if not DisabledExternalConnectionSet[conn] then
						DisabledExternalConnectionSet[conn] = true
						table.insert(DisabledExternalConnections, conn)
					end
					conn:Disable()
				end
			end)
		end
	end
	return tb
end



local layoutOrderCounters = setmetatable({}, { __mode = "k" })

local function Create(class, props)
	local inst = Instance.new(class)
	inst.Name = RandomName(14)
	for k, v in pairs(props or {}) do if k ~= "Parent" then inst[k] = v end end
	local parent = props and props.Parent
	if parent and inst:IsA("GuiObject") and parent:FindFirstChildOfClass("UIListLayout") then
		local nextOrder = layoutOrderCounters[parent] or 0
		if props.LayoutOrder == nil then
			inst.LayoutOrder = nextOrder
		else
			nextOrder = math.max(nextOrder, tonumber(props.LayoutOrder) or 0)
		end
		layoutOrderCounters[parent] = math.max(nextOrder + 1, inst.LayoutOrder + 1)
	end
	if class == "TextBox" then ShieldTextBox(inst) end
	if parent then inst.Parent = parent end
	return inst
end

local function MakeDraggable(frame, header)
	local dragging = false
	local dragInput, dragStart, startPos
	TrackConn(header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			local conn
			conn = TrackConn(input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					conn:Disconnect()
				end
			end))
		end
	end))
	TrackConn(header.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
	end))
	TrackConn(UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end))
end

local function MakeOmniResizable(frame)
	local resizing = false
	local direction = ""
	local dragStart = Vector3.new()
	local startSize = UDim2.new()
	local startPos = UDim2.new()

	local MIN_X, MIN_Y = 500, 380
	local thickness = 6

	local zones = {
		T  = Create("TextButton", { Text = "", Size = UDim2.new(1, -thickness*2, 0, thickness), Position = UDim2.new(0, thickness, 0, 0), BackgroundTransparency = 1, ZIndex = 65, Parent = frame }),
		B  = Create("TextButton", { Text = "", Size = UDim2.new(1, -thickness*2, 0, thickness), Position = UDim2.new(0, thickness, 1, -thickness), BackgroundTransparency = 1, ZIndex = 65, Parent = frame }),
		L  = Create("TextButton", { Text = "", Size = UDim2.new(0, thickness, 1, -thickness*2), Position = UDim2.new(0, 0, 0, thickness), BackgroundTransparency = 1, ZIndex = 65, Parent = frame }),
		R  = Create("TextButton", { Text = "", Size = UDim2.new(0, thickness, 1, -thickness*2), Position = UDim2.new(1, -thickness, 0, thickness), BackgroundTransparency = 1, ZIndex = 65, Parent = frame }),
		TL = Create("TextButton", { Text = "", Size = UDim2.fromOffset(thickness, thickness), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, ZIndex = 66, Parent = frame }),
		TR = Create("TextButton", { Text = "", Size = UDim2.fromOffset(thickness, thickness), Position = UDim2.new(1, -thickness, 0, 0), BackgroundTransparency = 1, ZIndex = 66, Parent = frame }),
		BL = Create("TextButton", { Text = "", Size = UDim2.fromOffset(thickness, thickness), Position = UDim2.new(0, 0, 1, -thickness), BackgroundTransparency = 1, ZIndex = 66, Parent = frame }),
		BR = Create("TextButton", { Text = "", Size = UDim2.fromOffset(thickness, thickness), Position = UDim2.new(1, -thickness, 1, -thickness), BackgroundTransparency = 1, ZIndex = 66, Parent = frame })
	}

	TrackConn(frame:GetPropertyChangedSignal("Size"):Connect(function()
		zones.B.Position = UDim2.new(0, thickness, 1, -thickness)
		zones.R.Position = UDim2.new(1, -thickness, 0, thickness)
		zones.TR.Position = UDim2.new(1, -thickness, 0, 0)
		zones.BL.Position = UDim2.new(0, 0, 1, -thickness)
		zones.BR.Position = UDim2.new(1, -thickness, 1, -thickness)
	end))

	local function bindZone(dir, inst)
		TrackConn(inst.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				resizing = true
				direction = dir
				dragStart = input.Position
				startSize = frame.Size
				startPos = frame.Position
				local conn
				conn = TrackConn(UserInputService.InputEnded:Connect(function(ended)
					if ended.UserInputType == Enum.UserInputType.MouseButton1 then
						resizing = false
						direction = ""
						conn:Disconnect()
					end
				end))
			end
		end))
	end

	for dir, inst in pairs(zones) do bindZone(dir, inst) end

	TrackConn(UserInputService.InputChanged:Connect(function(input)
		if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position - dragStart
			local newW, newH = startSize.X.Offset, startSize.Y.Offset
			local posW, posH = startPos.X.Offset, startPos.Y.Offset

			if direction:find("R") then newW = math.max(MIN_X, startSize.X.Offset + delta.X)
			elseif direction:find("L") then
				local potW = startSize.X.Offset - delta.X
				if potW >= MIN_X then newW = potW; posW = startPos.X.Offset + delta.X
				else posW = startPos.X.Offset + (startSize.X.Offset - MIN_X); newW = MIN_X end
			end

			if direction:find("B") then newH = math.max(MIN_Y, startSize.Y.Offset + delta.Y)
			elseif direction:find("T") then
				local potH = startSize.Y.Offset - delta.Y
				if potH >= MIN_Y then newH = potH; posH = startPos.Y.Offset + delta.Y
				else posH = startPos.Y.Offset + (startSize.Y.Offset - MIN_Y); newH = MIN_Y end
			end

			frame.Size = UDim2.new(startSize.X.Scale, newW, startSize.Y.Scale, newH)
			frame.Position = UDim2.new(startPos.X.Scale, posW, startPos.Y.Scale, posH)
		end
	end))
end


local Theme = {

	Black = Color3.fromRGB(12, 12, 12),
	OuterBorder = Color3.fromRGB(48, 48, 48),
	MidBorder = Color3.fromRGB(28, 28, 28),
	MainBg = Color3.fromRGB(20, 20, 20),
	GroupBg = Color3.fromRGB(16, 16, 16),
	SidebarBg = Color3.fromRGB(12, 12, 12),
	Accent = Color3.fromRGB(161, 207, 47),
	AccentDark = Color3.fromRGB(115, 150, 32),
	UIAccent = Color3.fromRGB(161, 207, 47),
	UIAccentDark = Color3.fromRGB(115, 150, 32),
	Text = Color3.fromRGB(215, 215, 215),
	TextDim = Color3.fromRGB(130, 130, 130),
	ControlTop = Color3.fromRGB(35, 35, 35),
	ControlBottom = Color3.fromRGB(25, 25, 25),
	CheckOffTop = Color3.fromRGB(50, 50, 50),
	CheckOffBottom = Color3.fromRGB(36, 36, 36)
}



local GUI_FONT = Enum.Font.Arial
local GUI_FONT_BOLD = Enum.Font.ArialBold

local Library = {}
Library.__index = Library

local function BuildTabIcon(parent, kind)
	local holder = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.42, 0), Size = UDim2.fromOffset(36, 36), BackgroundTransparency = 1, ZIndex = 25, Parent = parent })
	local parts = { frames = {}, strokes = {} }
	local grey = Color3.fromRGB(130, 130, 130)

	local function line(x, y, w, h, rot)
		local f = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = grey, BorderSizePixel = 0, Rotation = rot or 0, ZIndex = 26, Parent = holder })
		table.insert(parts.frames, f)
		return f
	end
	local function ring(x, y, w, h, thickness)
		local r = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, ZIndex = 26, Parent = holder })
		Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = r })
		local st = Create("UIStroke", { Color = grey, Thickness = thickness or 1.6, Parent = r })
		table.insert(parts.strokes, st)
		return r
	end

	if kind == "Rebell" then
		line(19, 13, 19, 5, 0); line(29, 13.5, 2, 3, 0); line(11, 10, 2, 1, 0); line(26, 10, 2, 1, 0); line(13, 16.5, 5, 2, 0); line(12.5, 18.5, 5, 2, 0); line(12, 20.5, 5, 2, 0); line(11.5, 22.5, 5, 2, 0); line(11, 24.5, 6, 2, 0); ring(18.5, 17.5, 5, 4, 1.3); line(18.5, 17, 1, 2, 0)
	elseif kind == "Visuals" then
		ring(18, 18, 12, 12, 1.8)
		for angle = 0, 7 do local a = math.rad(angle * 45); line(18 + math.cos(a) * 11.5, 18 + math.sin(a) * 11.5, 5, 1.8, angle * 45) end
	elseif kind == "Settings" then
		ring(18, 18, 15, 15, 1.8); ring(18, 18, 6, 6, 1.5)
		for angle = 0, 7 do local a = math.rad(angle * 45); line(18 + math.cos(a) * 10.5, 18 + math.sin(a) * 10.5, 4.5, 2.2, angle * 45) end
	elseif kind == "Configs" then
		for i = 0, 2 do local card = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 15 + i * 2.5, 0, 15 + i * 2.5), Size = UDim2.fromOffset(15, 18), BackgroundColor3 = Theme.SidebarBg, BorderSizePixel = 0, Rotation = -5 + i * 5, ZIndex = 26 + i, Parent = holder }); local st = Create("UIStroke", { Color = grey, Thickness = 1.4, Parent = card }); table.insert(parts.strokes, st) end
		line(19, 17, 8, 1.5, 5); line(19, 20, 8, 1.5, 5)
	elseif kind == "Player" then

		ring(18, 11, 8, 8, 1.8)
		local torso = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(18, 25), Size = UDim2.fromOffset(21, 12), BackgroundTransparency = 1, ZIndex = 26, Parent = holder })
		Create("UICorner", { CornerRadius = UDim.new(0, 7), Parent = torso })
		local torsoStroke = Create("UIStroke", { Color = grey, Thickness = 1.8, Parent = torso })
		table.insert(parts.strokes, torsoStroke)
	elseif kind == "Misc" then

		line(18, 9, 22, 1.6, 0); line(18, 18, 22, 1.6, 0); line(18, 27, 22, 1.6, 0)
		for _, spec in ipairs({{11,9},{23,18},{15,27}}) do
			local knob = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(spec[1], spec[2]), Size = UDim2.fromOffset(5, 5), BackgroundColor3 = Theme.SidebarBg, BorderSizePixel = 0, ZIndex = 27, Parent = holder })
			Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = knob })
			local knobStroke = Create("UIStroke", { Color = grey, Thickness = 1.5, Parent = knob })
			table.insert(parts.strokes, knobStroke)
		end
	elseif kind == "Games" then
		local body = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(18, 18), Size = UDim2.fromOffset(26, 16), BackgroundTransparency = 1, ZIndex = 26, Parent = holder }); Create("UICorner", { CornerRadius = UDim.new(0, 6), Parent = body }); local st = Create("UIStroke", { Color = grey, Thickness = 1.8, Parent = body }); table.insert(parts.strokes, st); line(11, 18, 6, 2, 0); line(11, 18, 2, 6, 0); local b1 = line(24, 16, 3, 3, 0); Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = b1 }); local b2 = line(27, 20, 3, 3, 0); Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = b2 })
	end
	return parts
end

function Library.new()
	local self = setmetatable({}, Library); self.Tabs = {}; self.ActiveTab = nil; self.OpenPicker = nil
	local gui = Create("ScreenGui", { ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Global, DisplayOrder = 2147483647, IgnoreGuiInset = true }); ProtectAndParent(gui); self.Gui = gui
	local outerFrame = Create("Frame", { Size = UDim2.new(0, 740, 0, 590), Position = UDim2.new(0.5, -370, 0.5, -295), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Visible = true, ZIndex = 10, Parent = gui }); self.MainFrame = outerFrame
	local border1 = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 11, Parent = outerFrame })
	local border2 = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.MidBorder, BorderSizePixel = 0, ZIndex = 12, Parent = border1 })
	local border3 = Create("Frame", { Size = UDim2.new(1, -6, 1, -6), Position = UDim2.new(0, 3, 0, 3), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 13, Parent = border2 })
	local mainInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.MainBg, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 14, Parent = border3 })
	local rainbowClip = Create("Frame", { Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, ClipsDescendants = true, BorderSizePixel = 0, ZIndex = 50, Parent = mainInner })
	local rainbowStrip = Create("Frame", { Position = UDim2.new(-1, 0, 0, 0), Size = UDim2.new(2, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 51, Parent = rainbowClip })
	Create("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0.00, Color3.fromRGB(55, 177, 218)), ColorSequenceKeypoint.new(0.16, Color3.fromRGB(204, 70, 188)), ColorSequenceKeypoint.new(0.33, Color3.fromRGB(204, 227, 53)), ColorSequenceKeypoint.new(0.50, Color3.fromRGB(55, 177, 218)), ColorSequenceKeypoint.new(0.66, Color3.fromRGB(204, 70, 188)), ColorSequenceKeypoint.new(0.83, Color3.fromRGB(204, 227, 53)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(55, 177, 218)) }), Parent = rainbowStrip })
	Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 2), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 52, Parent = mainInner })
	local dragHeaderArea = Create("Frame", { Size = UDim2.new(1, 0, 0, 28), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, ZIndex = 15, Parent = mainInner })
	local rbProgress = 0; TrackConn(RunService.RenderStepped:Connect(function(dt) if outerFrame and outerFrame.Parent and outerFrame.Visible then rbProgress = (rbProgress + dt * 0.25) % 1; rainbowStrip.Position = UDim2.new(-1 + rbProgress, 0, 0, 0) end end))
	MakeDraggable(outerFrame, dragHeaderArea)
	MakeOmniResizable(outerFrame)
	local modalBypassBtn = nil
	local function SetModalUnlock(state)
		if state then
			if not modalBypassBtn then
				modalBypassBtn = Instance.new("TextButton")
				modalBypassBtn.Size = UDim2.fromOffset(0, 0)
				modalBypassBtn.Position = UDim2.fromOffset(0, 0)
				modalBypassBtn.Text = ""
				modalBypassBtn.BackgroundTransparency = 1
				modalBypassBtn.Modal = true
				modalBypassBtn.Parent = outerFrame
			end
		else
			if modalBypassBtn then modalBypassBtn:Destroy() modalBypassBtn = nil end
		end
	end
	TrackConn(UserInputService.InputBegan:Connect(function(input, gpe)
		if not gpe and (input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.Delete) then
			outerFrame.Visible = not outerFrame.Visible
			if self.OpenPicker then self.OpenPicker.Visible = false end
			if self.OpenDropdown and self.OpenDropdown.Close then self.OpenDropdown.Close() end
			SetModalUnlock(outerFrame.Visible)
		end
	end))
	SetModalUnlock(outerFrame.Visible)
	local sidebar = Create("Frame", { Size = UDim2.new(0, 96, 1, -3), Position = UDim2.new(0, 0, 0, 3), BackgroundColor3 = Theme.SidebarBg, BorderSizePixel = 0, ZIndex = 15, Parent = mainInner }); self.Sidebar = sidebar
	Create("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 16, Parent = sidebar }); Create("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -2, 0, 0), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 16, Parent = sidebar })
	local pagesHolder = Create("Frame", { Size = UDim2.new(1, -96, 1, -3), Position = UDim2.new(0, 96, 0, 3), BackgroundTransparency = 1, ZIndex = 14, Parent = mainInner }); self.PagesHolder = pagesHolder
	self:CreateColorPickerPopup(); self:ShowLoadNotification(); return self
end

function Library:ShowLoadNotification()

	local enabled = true
	local duration = 18
	if type(ConfigState) == "table" then
		if ConfigState.UI_NotifEnabled == false then return end
		duration = math.clamp(tonumber(ConfigState.UI_NotifDuration) or 18, 1, 30)
	end
	local notification = Create("CanvasGroup", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 330, 0, 18), Size = UDim2.fromOffset(292, 70), BackgroundColor3 = Color3.fromRGB(16, 17, 17), BorderSizePixel = 0, ZIndex = 300, Parent = self.Gui }); Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = notification }); Create("UIStroke", { Color = Color3.fromRGB(61, 64, 63), Thickness = 1, Parent = notification }); Create("Frame", { Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = Theme.UIAccent, BorderSizePixel = 0, ZIndex = 302, Parent = notification })
	local notifIcon = Create("Frame", { Position = UDim2.fromOffset(16, 20), Size = UDim2.fromOffset(29, 29), BackgroundColor3 = Color3.fromRGB(31, 40, 23), BorderSizePixel = 0, ZIndex = 302, Parent = notification }); Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = notifIcon }); Create("UIStroke", { Color = Color3.fromRGB(87, 118, 49), Thickness = 1, Parent = notifIcon }); Create("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 15, TextColor3 = Theme.UIAccent, Text = "✓", ZIndex = 303, Parent = notifIcon })
	Create("TextLabel", { Position = UDim2.fromOffset(56, 10), Size = UDim2.new(1, -65, 0, 19), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "inksense", ZIndex = 303, Parent = notification }); Create("TextLabel", { Position = UDim2.fromOffset(56, 30), Size = UDim2.new(1, -65, 0, 15), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = "script has loaded!", ZIndex = 303, Parent = notification })
	TweenService:Create(notification, TweenInfo.new(0.48, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0, 18) }):Play()
	TrackThread(task.delay(duration, function() if notification and notification.Parent then TweenService:Create(notification, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = UDim2.new(1, 330, 0, 18), GroupTransparency = 1 }):Play() end end))
end

function Library:ShowUnloadNotification(parent)
	local notificationGui = Instance.new("ScreenGui")
	notificationGui.Name = "InksenseUnloadNotification"
	notificationGui.ResetOnSpawn = false
	notificationGui.IgnoreGuiInset = true
	notificationGui.DisplayOrder = 2147483647
	local protect = (syn and syn.protect_gui) or protect_gui or protectgui
	if type(protect) == "function" then pcall(protect, notificationGui) end
	pcall(function() notificationGui.Parent = parent or CoreGui end)
	if not notificationGui.Parent then
		pcall(function() notificationGui.Parent = CoreGui end)
	end
	if not notificationGui.Parent then return end

	local notification = Create("CanvasGroup", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 330, 0, 18), Size = UDim2.fromOffset(292, 70), BackgroundColor3 = Color3.fromRGB(16, 17, 17), BorderSizePixel = 0, ZIndex = 300, Parent = notificationGui })
	Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = notification })
	Create("UIStroke", { Color = Color3.fromRGB(61, 64, 63), Thickness = 1, Parent = notification })
	Create("Frame", { Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = Theme.UIAccent, BorderSizePixel = 0, ZIndex = 302, Parent = notification })
	local notifIcon = Create("Frame", { Position = UDim2.fromOffset(16, 20), Size = UDim2.fromOffset(29, 29), BackgroundColor3 = Color3.fromRGB(43, 24, 24), BorderSizePixel = 0, ZIndex = 302, Parent = notification })
	Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = notifIcon })
	Create("UIStroke", { Color = Color3.fromRGB(132, 62, 62), Thickness = 1, Parent = notifIcon })
	Create("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 18, TextColor3 = Color3.fromRGB(231, 91, 91), Text = "×", ZIndex = 303, Parent = notifIcon })
	Create("TextLabel", { Position = UDim2.fromOffset(56, 10), Size = UDim2.new(1, -65, 0, 19), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "inksense", ZIndex = 303, Parent = notification })
	Create("TextLabel", { Position = UDim2.fromOffset(56, 28), Size = UDim2.new(1, -65, 0, 31), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextWrapped = true, TextColor3 = Theme.Text, Text = "you unloaded the script.\nbye bye...", ZIndex = 303, Parent = notification })
	TweenService:Create(notification, TweenInfo.new(0.48, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0, 18) }):Play()
	task.delay(18, function()
		if notification and notification.Parent then
			TweenService:Create(notification, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = UDim2.new(1, 330, 0, 18), GroupTransparency = 1 }):Play()
			task.delay(0.4, function() pcall(function() notificationGui:Destroy() end) end)
		else
			pcall(function() notificationGui:Destroy() end)
		end
	end)
end

function Library:CreateColorPickerPopup()
	local popup = Create("Frame", { Size = UDim2.fromOffset(250, 525), Position = UDim2.fromOffset(350, 250), BackgroundColor3 = Color3.fromRGB(8, 8, 8), BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(52, 52, 52), Visible = false, ZIndex = 2000000, Parent = self.Gui })
	self.OpenPicker = popup
	local pBorder = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.fromOffset(1, 1), BackgroundColor3 = Color3.fromRGB(42, 42, 42), BorderSizePixel = 0, ZIndex = 2000001, Parent = popup })
	local pInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.fromOffset(1, 1), BackgroundColor3 = Color3.fromRGB(13, 13, 13), BorderSizePixel = 0, ZIndex = 2000002, Parent = pBorder })
	local pHeader = Create("Frame", { Size = UDim2.new(1, 0, 0, 22), BackgroundColor3 = Color3.fromRGB(10, 10, 10), BorderSizePixel = 0, ZIndex = 2000003, Parent = pInner })
	Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(56, 56, 56), BorderSizePixel = 0, ZIndex = 2000004, Parent = pHeader })
	Create("TextLabel", { Size = UDim2.new(1, -10, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = "Color Picker", ZIndex = 2000004, Parent = pHeader })
	MakeDraggable(popup, pHeader)
	local svBox = Create("ImageButton", { Size = UDim2.fromOffset(232, 110), Position = UDim2.fromOffset(9, 30), BackgroundColor3 = Color3.fromHSV(0, 1, 1), AutoButtonColor = false, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(58, 58, 58), ZIndex = 2000003, Parent = pInner })
	local satGradFrame = Create("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, ZIndex = 2000004, Parent = svBox })
	Create("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }), Parent = satGradFrame })
	local valGradFrame = Create("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, ZIndex = 2000005, Parent = svBox })
	Create("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1,1,1), Color3.new(0,0,0)), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }), Parent = valGradFrame })
	local svMarker = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(6, 6), BackgroundTransparency = 1, ZIndex = 2000007, Parent = svBox })
	Create("UIStroke", { Color = Color3.fromRGB(255, 255, 255), Thickness = 1, Parent = svMarker })
	local hueBar = Create("ImageButton", { Size = UDim2.fromOffset(232, 10), Position = UDim2.fromOffset(9, 147), BackgroundColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(58, 58, 58), ZIndex = 2000003, Parent = pInner })
	Create("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,0)), ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255,255,0)), ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0,255,0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,255,255)), ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0,0,255)), ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255,0,255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255,0,0)) }), Parent = hueBar })
	local hueMarker = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(3, 14), Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(255,255,255), BorderSizePixel = 0, ZIndex = 2000006, Parent = hueBar })
	Create("UIStroke", { Color = Color3.fromRGB(0,0,0), Thickness = 1, Parent = hueMarker })

	local function CreatePickSlider(txt, posY, defaultVal)
		local holder = Create("Frame", { Size = UDim2.new(1, -16, 0, 20), Position = UDim2.fromOffset(9, posY), BackgroundTransparency = 1, ZIndex = 2000003, Parent = pInner })
		Create("TextLabel", { Size = UDim2.new(0, 125, 1, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Text = txt, ZIndex = 2000004, Parent = holder })
		local sBar = Create("TextButton", { Size = UDim2.new(1, -157, 0, 7), Position = UDim2.fromOffset(128, 6), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), Text = "", AutoButtonColor = false, ZIndex = 2000004, Parent = holder })
		local sFill = Create("Frame", { Size = UDim2.fromScale(defaultVal / 100, 1), BackgroundColor3 = Color3.new(1,1,1), BorderSizePixel = 0, ZIndex = 2000005, Parent = sBar })
		local sFillGrad = Create("UIGradient", { Rotation = 90, Parent = sFill })
		local sVal = Create("TextLabel", { Size = UDim2.new(0, 26, 1, 0), Position = UDim2.new(1, -26, 0, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Right, Text = tostring(defaultVal).."%", ZIndex = 2000004, Parent = holder })
		return sBar, sFillGrad, function(v) sFill.Size = UDim2.fromScale(v/100, 1) sVal.Text = tostring(v).."%" end, holder
	end
	local alphaBar, alphaGrad, setAlphaVal = CreatePickSlider("Color Transparency", 167, 100)
	local textDimBar, dimGrad, setTextDimVal = CreatePickSlider("Text Shadow Dim", 190, 50)
	local textLightBar, lightGrad, setTextLightVal = CreatePickSlider("Text Brightness", 213, 85)
	local previewBox = Create("Frame", { Position = UDim2.fromOffset(9, 239), Size = UDim2.fromOffset(26, 20), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), ZIndex = 2000003, Parent = pInner })
	Create("TextLabel", { Position = UDim2.fromOffset(40, 239), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.TextDim, Text = "HEX", ZIndex = 2000003, Parent = pInner })
	local hexBox = Create("TextBox", { Size = UDim2.fromOffset(56, 20), Position = UDim2.fromOffset(62, 239), BackgroundColor3 = Color3.fromRGB(12, 12, 12), BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0, 0, 0), Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.Text, Text = "#FFFFFF", ClearTextOnFocus = false, ZIndex = 2000003, Parent = pInner })
	local function MakeRgbField(lbl, posX)
		Create("TextLabel", { Position = UDim2.fromOffset(posX, 239), Size = UDim2.fromOffset(8, 20), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.TextDim, Text = lbl, ZIndex = 2000003, Parent = pInner })
		local b = Create("TextBox", { Position = UDim2.fromOffset(posX + 8, 239), Size = UDim2.fromOffset(22, 20), BackgroundColor3 = Color3.fromRGB(12, 12, 12), BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0, 0, 0), Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.Text, Text = "255", ClearTextOnFocus = false, ZIndex = 2000003, Parent = pInner })
		return b
	end
	local rBox = MakeRgbField("R", 126); local gBox = MakeRgbField("G", 160); local bBox = MakeRgbField("B", 194); local rgbList = { rBox, gBox, bBox }
	local textPreviewLabel = Create("TextLabel", { Position = UDim2.fromOffset(9, 267), Size = UDim2.new(1, -18, 0, 22), BackgroundColor3 = Color3.fromRGB(14, 14, 14), BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), Font = GUI_FONT, TextSize = 11, Text = "Sample Text (Dim / Light)", ZIndex = 2000003, Parent = pInner })
	local rbHolder = Create("Frame", { Size = UDim2.new(1, -18, 0, 140), Position = UDim2.fromOffset(9, 296), BackgroundTransparency = 1, ZIndex = 2000003, Parent = pInner })
	local rbBtn = Create("TextButton", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "", ZIndex = 2000004, Parent = rbHolder })
	local rbOuter = Create("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.new(0, 2, 0.5, -4), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), ZIndex = 2000005, Parent = rbBtn })
	local rbFill = Create("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(36, 36, 36), BorderSizePixel = 0, ZIndex = 2000006, Parent = rbOuter })
	Create("TextLabel", { Size = UDim2.new(1, -18, 1, 0), Position = UDim2.new(0, 18, 0, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = "Rainbow Mode", ZIndex = 2000005, Parent = rbBtn })
	local speedBar, speedFill, setSpeedVisual = nil, nil, nil
	local sHolder = Create("Frame", { Size = UDim2.new(1, 0, 0, 24), Position = UDim2.fromOffset(0, 20), BackgroundTransparency = 1, ZIndex = 2000004, Parent = rbHolder })
	Create("TextLabel", { Size = UDim2.new(0, 125, 1, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Text = "Rainbow Speed", ZIndex = 2000005, Parent = sHolder })
	local sbOuter = Create("TextButton", { Size = UDim2.new(1, -147, 0, 7), Position = UDim2.fromOffset(128, 6), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), Text = "", AutoButtonColor = false, ZIndex = 2000005, Parent = sHolder })
	speedFill = Create("Frame", { Size = UDim2.fromScale(0.5, 1), BackgroundColor3 = Theme.UIAccent, BorderSizePixel = 0, ZIndex = 2000006, Parent = sbOuter })
	local svTxt = Create("TextLabel", { Size = UDim2.new(0, 26, 1, 0), Position = UDim2.new(1, -26, 0, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Right, Text = "50%", ZIndex = 2000005, Parent = sHolder })
	local mHolder = Create("Frame", { Size = UDim2.new(1, 0, 0, 24), Position = UDim2.fromOffset(0, 46), BackgroundTransparency = 1, ZIndex = 2000004, Parent = rbHolder })
	Create("TextLabel", { Size = UDim2.new(0, 125, 1, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.TextDim, Text = "Rainbow Mode", ZIndex = 2000005, Parent = mHolder })
	local mbBox = Create("TextButton", { Size = UDim2.new(1, -147, 0, 16), Position = UDim2.fromOffset(128, 2), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.Text, Text = "Full Cyclic", AutoButtonColor = false, ZIndex = 2000005, Parent = mHolder })
	local mbList = Create("Frame", { Size = UDim2.fromOffset(95, 34), Position = UDim2.new(0, 0, 1, 1), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), Visible = false, ZIndex = 2000010, Parent = mbBox })
	local m1 = Create("TextButton", { Size = UDim2.new(1, 0, 0, 16), BackgroundColor3 = Color3.fromRGB(25,25,25), BorderSizePixel = 0, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.UIAccent, Text = "Full Cyclic", ZIndex = 2000011, Parent = mbList })
	local m2 = Create("TextButton", { Size = UDim2.new(1, 0, 0, 16), Position = UDim2.fromOffset(0, 17), BackgroundColor3 = Color3.fromRGB(25,25,25), BorderSizePixel = 0, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.Text, Text = "Custom Seq", ZIndex = 2000011, Parent = mbList })
	local seqHolder = Create("Frame", { Size = UDim2.new(1, 0, 0, 45), Position = UDim2.fromOffset(0, 72), BackgroundTransparency = 1, ZIndex = 2000004, Parent = rbHolder })
	Create("TextLabel", { Size = UDim2.new(1, 0, 0, 12), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.TextDim, TextXAlignment = Enum.TextXAlignment.Left, Text = "Custom Sequence Colors (1-6):", ZIndex = 2000005, Parent = seqHolder })
	local customSequenceColors = {Color3.fromRGB(255,0,0), Color3.fromRGB(255,255,0), Color3.fromRGB(0,255,0), Color3.fromRGB(0,255,255), Color3.fromRGB(0,0,255), Color3.fromRGB(255,0,255)}
	local customSwatches = {}
	for i = 1, 6 do
		local swOuter = Create("Frame", { Size = UDim2.fromOffset(20, 12), Position = UDim2.fromOffset((i-1)*34 + 2, 16), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), ZIndex = 2000005, Parent = seqHolder })
		local swBtn = Create("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = customSequenceColors[i], BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 2000006, Parent = swOuter })

		TrackConn(swBtn.MouseButton1Click:Connect(function()
			local col = Color3.fromHSV(h, s, v)
			customSequenceColors[i] = col
			swBtn.BackgroundColor3 = col
		end))
		table.insert(customSwatches, swBtn)
	end
	local applyBtn = Create("TextButton", { Size = UDim2.fromOffset(108, 24), Position = UDim2.fromOffset(9, 442), BackgroundColor3 = Theme.UIAccent, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(70, 90, 28), Font = GUI_FONT_BOLD, TextSize = 10, TextColor3 = Color3.new(0, 0, 0), Text = "Apply", AutoButtonColor = false, ZIndex = 2000004, Parent = pInner })
	local cancelBtn = Create("TextButton", { Size = UDim2.fromOffset(108, 24), Position = UDim2.fromOffset(125, 442), BackgroundColor3 = Color3.fromRGB(22, 22, 22), BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(58, 58, 58), Font = GUI_FONT_BOLD, TextSize = 10, TextColor3 = Color3.fromRGB(220, 220, 220), Text = "Cancel", AutoButtonColor = false, ZIndex = 2000004, Parent = pInner })

	local h, s, v, alpha, textDim, textLight = 0, 1, 1, 100, 50, 85
	local isRainbow, rainbowSpeed, rainbowMode = false, 50, "Full Cyclic"
	local backupState = {}
	local currentCallback, currentSwatch = nil, nil
	local activePickersData = {}

	local function UpdateColor(isInteractive)
		local baseCol = Color3.fromHSV(h, s, v)
		local r, g, b = math.floor(baseCol.R * 255 + 0.5), math.floor(baseCol.G * 255 + 0.5), math.floor(baseCol.B * 255 + 0.5)
		svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		svMarker.Position = UDim2.fromScale(s, 1 - v)
		hueMarker.Position = UDim2.new(h, 0, 0.5, 0)
		previewBox.BackgroundColor3 = baseCol
		previewBox.BackgroundTransparency = (100 - alpha) / 100
		setAlphaVal(alpha); setTextDimVal(textDim); setTextLightVal(textLight)
		if not hexBox:IsFocused() then hexBox.Text = string.format("#%02X%02X%02X", r, g, b) end
		if not rBox:IsFocused() then rBox.Text = tostring(r) end
		if not gBox:IsFocused() then gBox.Text = tostring(g) end
		if not bBox:IsFocused() then bBox.Text = tostring(b) end
		alphaGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, baseCol), ColorSequenceKeypoint.new(1, baseCol:Lerp(Color3.new(0,0,0), 0.4)) })
		dimGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, baseCol), ColorSequenceKeypoint.new(1, Color3.new(0,0,0)) })
		lightGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1,1,1)), ColorSequenceKeypoint.new(1, baseCol) })
		local dimColor = Color3.new(baseCol.R * (textDim/100), baseCol.G * (textDim/100), baseCol.B * (textDim/100))
		local lightColor = Color3.new(math.clamp(baseCol.R + (1 - baseCol.R) * (textLight/100), 0, 1), math.clamp(baseCol.G + (1 - baseCol.G) * (textLight/100), 0, 1), math.clamp(baseCol.B + (1 - baseCol.B) * (textLight/100), 0, 1))
		textPreviewLabel.TextColor3 = lightColor; textPreviewLabel.TextStrokeColor3 = dimColor; textPreviewLabel.TextStrokeTransparency = 0
		rbFill.BackgroundColor3 = isRainbow and Theme.UIAccent or Color3.fromRGB(36, 36, 36)
		speedFill.Size = UDim2.fromScale(rainbowSpeed / 100, 1); svTxt.Text = tostring(rainbowSpeed) .. "%"
		mbBox.Text = rainbowMode
		if currentSwatch then currentSwatch.BackgroundColor3 = baseCol; currentSwatch.BackgroundTransparency = (100 - alpha) / 100 end
		if currentSwatch and activePickersData[currentSwatch] then
			activePickersData[currentSwatch].IsRainbow = isRainbow; activePickersData[currentSwatch].Speed = rainbowSpeed; activePickersData[currentSwatch].Mode = rainbowMode
		end


		if currentCallback then
			currentCallback(baseCol, (100 - alpha) / 100, textDim, textLight)
		end
	end

	TrackConn(rbBtn.MouseButton1Click:Connect(function() isRainbow = not isRainbow UpdateColor() end))
	TrackConn(mbBox.MouseButton1Click:Connect(function() mbList.Visible = not mbList.Visible end))
	TrackConn(m1.MouseButton1Click:Connect(function() rainbowMode = "Full Cyclic" mbBox.Text = rainbowMode mbList.Visible = false m1.TextColor3 = Theme.UIAccent m2.TextColor3 = Theme.Text end))
	TrackConn(m2.MouseButton1Click:Connect(function() rainbowMode = "Custom Seq" mbBox.Text = rainbowMode mbList.Visible = false m2.TextColor3 = Theme.UIAccent m1.TextColor3 = Theme.Text end))

	local dragSV, dragHue = false, false
	local activeSlider = nil
	local function HandleSliderInput(sliderObj, inputObj, calcType)
		activeSlider = calcType
		local function track(inObj)
			local pct = math.clamp((inObj.Position.X - sliderObj.AbsolutePosition.X) / sliderObj.AbsoluteSize.X, 0, 1)
			local finalVal = math.floor(pct * 100 + 0.5)
			if activeSlider == "Alpha" then alpha = finalVal
			elseif activeSlider == "Dim" then textDim = finalVal
			elseif activeSlider == "Light" then textLight = finalVal
			elseif activeSlider == "RainbowSpeed" then rainbowSpeed = finalVal end
			UpdateColor(true)
		end
		track(inputObj)
		local connChanged, connEnded
		connChanged = TrackConn(UserInputService.InputChanged:Connect(function(change) if change.UserInputType == Enum.UserInputType.MouseMovement then track(change) end end))
		connEnded = TrackConn(UserInputService.InputEnded:Connect(function(ended) if ended.UserInputType == Enum.UserInputType.MouseButton1 then activeSlider = nil connChanged:Disconnect() connEnded:Disconnect() end end))
	end
	TrackConn(alphaBar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then HandleSliderInput(alphaBar, i, "Alpha") end end))
	TrackConn(textDimBar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then HandleSliderInput(textDimBar, i, "Dim") end end))
	TrackConn(textLightBar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then HandleSliderInput(textLightBar, i, "Light") end end))
	TrackConn(sbOuter.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then HandleSliderInput(sbOuter, i, "RainbowSpeed") end end))

	TrackConn(svBox.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragSV = true s = math.clamp((i.Position.X - svBox.AbsolutePosition.X)/svBox.AbsoluteSize.X,0,1) v = 1 - math.clamp((i.Position.Y - svBox.AbsolutePosition.Y)/svBox.AbsoluteSize.Y,0,1) UpdateColor() end end))
	TrackConn(hueBar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragHue = true h = math.clamp((i.Position.X - hueBar.AbsolutePosition.X)/hueBar.AbsoluteSize.X,0,1) UpdateColor() end end))
	TrackConn(UserInputService.InputChanged:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseMovement then
			if dragSV then s = math.clamp((i.Position.X - svBox.AbsolutePosition.X)/svBox.AbsoluteSize.X,0,1) v = 1 - math.clamp((i.Position.Y - svBox.AbsolutePosition.Y)/svBox.AbsoluteSize.Y,0,1) UpdateColor()
			elseif dragHue then h = math.clamp((i.Position.X - hueBar.AbsolutePosition.X)/hueBar.AbsoluteSize.X,0,1) UpdateColor() end
		end
	end))
	TrackConn(UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragSV = false dragHue = false end end))
	TrackConn(hexBox.FocusLost:Connect(function() local txt = hexBox.Text:gsub("#", ""); if #txt == 6 then local r, g, b = tonumber(txt:sub(1, 2), 16), tonumber(txt:sub(3, 4), 16), tonumber(txt:sub(5, 6), 16); if r and g and b then h, s, v = Color3.fromRGB(r, g, b):ToHSV(); UpdateColor(true) end end end))
	local function applyRgbFromBoxes()
		local r = math.clamp(tonumber(rBox.Text) or 0, 0, 255)
		local g = math.clamp(tonumber(gBox.Text) or 0, 0, 255)
		local b = math.clamp(tonumber(bBox.Text) or 0, 0, 255)
		h, s, v = Color3.fromRGB(r, g, b):ToHSV()
		UpdateColor(true)
	end
	TrackConn(rBox.FocusLost:Connect(applyRgbFromBoxes))
	TrackConn(gBox.FocusLost:Connect(applyRgbFromBoxes))
	TrackConn(bBox.FocusLost:Connect(applyRgbFromBoxes))

	local pickerGlobalTick = 0
	TrackConn(RunService.Heartbeat:Connect(function(dt)
		pickerGlobalTick = pickerGlobalTick + dt
		local ok, visible = pcall(function() return popup and popup.Visible end)

		if ok and visible and isRainbow then
			local curTick = pickerGlobalTick * (rainbowSpeed / 20)
			if rainbowMode == "Full Cyclic" then h = (curTick * 0.1) % 1; s = 1; v = 1
			else
				local length = math.max(1, #customSequenceColors)
				local progress = (curTick * 0.2) % length
				local currentIdx = math.floor(progress) + 1
				local nextIdx = (currentIdx % length) + 1
				local t = progress - math.floor(progress)
				h, s, v = customSequenceColors[currentIdx]:Lerp(customSequenceColors[nextIdx], t):ToHSV()
			end
			UpdateColor(false)
		end

		for swatch, data in pairs(activePickersData) do
			if data and data.IsRainbow and data.Callback and (not visible or swatch ~= currentSwatch) then
				local spd = data.Speed or 50
				local curTick = pickerGlobalTick * (spd / 20)
				local rh, rs, rv
				if (data.Mode or "Full Cyclic") == "Full Cyclic" then
					rh, rs, rv = (curTick * 0.1) % 1, 1, 1
				else
					local length = math.max(1, #customSequenceColors)
					local progress = (curTick * 0.2) % length
					local currentIdx = math.floor(progress) + 1
					local nextIdx = (currentIdx % length) + 1
					local t = progress - math.floor(progress)
					rh, rs, rv = customSequenceColors[currentIdx]:Lerp(customSequenceColors[nextIdx], t):ToHSV()
				end
				local col = Color3.fromHSV(rh, rs, rv)
				pcall(function()
					swatch.BackgroundColor3 = col
					data.Callback(col, data.Transparency or 0, data.TextDim or 50, data.TextLight or 85)
				end)
			end
		end
	end))

	TrackConn(applyBtn.MouseButton1Click:Connect(function()
		popup.Visible = false
		if currentSwatch and activePickersData[currentSwatch] then
			local data = activePickersData[currentSwatch]
			data.IsRainbow = isRainbow; data.Speed = rainbowSpeed; data.Mode = rainbowMode; data.Transparency = (100 - alpha)/100; data.TextDim = textDim; data.TextLight = textLight
		end
		if currentCallback then currentCallback(Color3.fromHSV(h, s, v), (100 - alpha)/100, textDim, textLight) end
	end))
	TrackConn(cancelBtn.MouseButton1Click:Connect(function()
		popup.Visible = false
		if currentSwatch and backupState.Color then
			currentSwatch.BackgroundColor3 = backupState.Color
			currentSwatch.BackgroundTransparency = backupState.Transparency or 0
			if activePickersData[currentSwatch] then
				activePickersData[currentSwatch].IsRainbow = backupState.IsRainbow
				activePickersData[currentSwatch].Speed = backupState.Speed
				activePickersData[currentSwatch].Mode = backupState.Mode
			end

			if currentCallback then
				currentCallback(backupState.Color, backupState.Transparency or 0, 50, 85)
			end
			h, s, v = backupState.Color:ToHSV()
			alpha = math.floor((1 - (backupState.Transparency or 0)) * 100 + 0.5)
			isRainbow = backupState.IsRainbow or false
		end
	end))

	self.BindPicker = function(swatchBtn, initialColor, callback)
		activePickersData[swatchBtn] = { IsRainbow = false, Speed = 50, Mode = "Full Cyclic", Transparency = 0, TextDim = 50, TextLight = 85, Callback = callback }
		TrackConn(swatchBtn.MouseButton1Click:Connect(function()
			if popup.Visible and currentSwatch == swatchBtn then popup.Visible = false return end
			currentSwatch = swatchBtn; currentCallback = callback
			local data = activePickersData[swatchBtn]
			backupState.Color = swatchBtn.BackgroundColor3; backupState.Transparency = swatchBtn.BackgroundTransparency
			backupState.IsRainbow = data.IsRainbow; backupState.Speed = data.Speed; backupState.Mode = data.Mode
			isRainbow = data.IsRainbow; rainbowSpeed = data.Speed; rainbowMode = data.Mode
			h, s, v = swatchBtn.BackgroundColor3:ToHSV(); alpha = math.floor((1 - swatchBtn.BackgroundTransparency) * 100 + 0.5)
            UpdateColor(false)
            local guiPos, guiSize = self.Gui.AbsolutePosition, self.Gui.AbsoluteSize
            local swPos, swSize = swatchBtn.AbsolutePosition, swatchBtn.AbsoluteSize
            local popupSize = popup.AbsoluteSize
            local px = swPos.X + swSize.X - popupSize.X
            if px < guiPos.X + 4 then px = swPos.X end
            px = math.clamp(px, guiPos.X + 4, math.max(guiPos.X + 4, guiPos.X + guiSize.X - popupSize.X - 4))
            local py = swPos.Y + swSize.Y + 4
            if py + popupSize.Y > guiPos.Y + guiSize.Y - 4 then py = swPos.Y - popupSize.Y - 4 end
            py = math.clamp(py, guiPos.Y + 4, math.max(guiPos.Y + 4, guiPos.Y + guiSize.Y - popupSize.Y - 4))
            popup.Position = UDim2.fromOffset(px - guiPos.X, py - guiPos.Y)
            popup.Visible = true
		end))
	end
end

function Library:AddTab(name, iconType)
	local libRef = self; local tabIdx = #self.Tabs + 1; local tabHeight = 80; local yOffset = 8 + (tabIdx - 1) * 82
	local tabBtn = Create("TextButton", { Size = UDim2.new(1, -2, 0, tabHeight), Position = UDim2.new(0, 0, 0, yOffset), BackgroundColor3 = Theme.SidebarBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 20, Parent = self.Sidebar })
	local topLine = Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, Visible = false, ZIndex = 22, Parent = tabBtn }); local botLine = Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, Visible = false, ZIndex = 22, Parent = tabBtn }); local iconParts = BuildTabIcon(tabBtn, iconType)
	local hoverLabel = Create("TextLabel", { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -6), Size = UDim2.new(1, -8, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextColor3 = Theme.UIAccent, TextTransparency = 1, Text = name, ZIndex = 30, Parent = tabBtn })
	TrackConn(tabBtn.MouseEnter:Connect(function() TweenService:Create(hoverLabel, TweenInfo.new(0.14), { TextTransparency = 0 }):Play() end)); TrackConn(tabBtn.MouseLeave:Connect(function() TweenService:Create(hoverLabel, TweenInfo.new(0.14), { TextTransparency = 1 }):Play() end))


	local page = Create("ScrollingFrame", { Size = UDim2.new(1, -12, 1, -28), Position = UDim2.new(0, 12, 0, 18), BackgroundTransparency = 1, Visible = false, ZIndex = 14, Parent = self.PagesHolder, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ClipsDescendants = false, BorderSizePixel = 0, Active = true })
	local leftCol = Create("Frame", { Size = UDim2.new(0.5, -10, 0, 0), Position = UDim2.new(0, 0, 0, 8), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 14, ClipsDescendants = false, Parent = page }); Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14), Parent = leftCol })
	local rightCol = Create("Frame", { Size = UDim2.new(0.5, -10, 0, 0), Position = UDim2.new(0.5, 10, 0, 8), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 14, ClipsDescendants = false, Parent = page }); Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14), Parent = rightCol })
	local tabData = { Button = tabBtn, TopLine = topLine, BotLine = botLine, Page = page, Left = leftCol, Right = rightCol, IconParts = iconParts }; table.insert(self.Tabs, tabData)
	local function SelectTab()
		for _, t in ipairs(self.Tabs) do t.Page.Visible = false; t.Button.BackgroundColor3 = Theme.SidebarBg; t.Button.Size = UDim2.new(1, -2, 0, tabHeight); t.TopLine.Visible = false; t.BotLine.Visible = false; for _, f in ipairs(t.IconParts.frames) do f.BackgroundColor3 = Color3.fromRGB(130, 130, 130) end; for _, s in ipairs(t.IconParts.strokes) do s.Color = Color3.fromRGB(130, 130, 130) end end
		page.Visible = true; tabBtn.BackgroundColor3 = Theme.MainBg; tabBtn.Size = UDim2.new(1, 0, 0, tabHeight); topLine.Visible = true; botLine.Visible = true; for _, f in ipairs(iconParts.frames) do f.BackgroundColor3 = Color3.fromRGB(240, 240, 240) end; for _, s in ipairs(iconParts.strokes) do s.Color = Color3.fromRGB(240, 240, 240) end; self.ActiveTab = tabData; if self.OpenPicker then self.OpenPicker.Visible = false end; if self.OpenDropdown and self.OpenDropdown.Close then self.OpenDropdown.Close() end
	end
	TrackConn(tabBtn.MouseButton1Click:Connect(SelectTab)); if tabIdx == 1 then SelectTab() end; local TabMethods = { Select = SelectTab }

	function TabMethods:AddGroupbox(title, side)
		local parentCol = (side == "Right") and rightCol or leftCol

		local gOuter = Create("Frame", { Size = UDim2.new(1, 0, 0, 359), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 15, ClipsDescendants = false, Parent = parentCol })
		local gBorder = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 16, Parent = gOuter })
		local gInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.GroupBg, BorderSizePixel = 0, ZIndex = 17, Parent = gBorder })
		local titleUpper = string.upper(tostring(title or ""))
		local titleBg = Create("Frame", { Size = UDim2.new(0, #titleUpper * 7 + 12, 0, 2), Position = UDim2.new(0, 12, 0, 0), BackgroundColor3 = Theme.MainBg, BorderSizePixel = 0, ZIndex = 30, ClipsDescendants = false, Parent = gOuter })
		Create("TextLabel", { Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, -8), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 9, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 31, Text = titleUpper, Parent = titleBg })


		local scroll = Create("ScrollingFrame", { Size = UDim2.new(1, -30, 1, -24), Position = UDim2.new(0, 6, 0, 18), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.None, ZIndex = 18, Parent = gInner, ClipsDescendants = true, Active = true, ScrollingEnabled = true, ScrollingDirection = Enum.ScrollingDirection.Y, ElasticBehavior = Enum.ElasticBehavior.Never })
		local listLayout = Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2), Parent = scroll })

		local scrollTrack = Create("Frame", {
			Size = UDim2.new(0, 5, 1, -2),
			Position = UDim2.new(1, -6, 0, 1),
			BackgroundColor3 = Color3.fromRGB(18, 18, 18),
			BorderSizePixel = 1,
			BorderColor3 = Color3.fromRGB(48, 48, 48),
			Active = true,
			ZIndex = 19,
			Parent = gInner,
		})
		local scrollThumb = Create("Frame", {
			Size = UDim2.new(1, -1, 0, 18),
			Position = UDim2.fromOffset(0, 0),
			BackgroundColor3 = Color3.fromRGB(126, 126, 126),
			BorderSizePixel = 0,
			Active = true,
			ZIndex = 20,
			Parent = scrollTrack,
		})
		Create("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Color3.fromRGB(155, 155, 155), BorderSizePixel = 0, ZIndex = 21, Parent = scrollThumb })
		Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(64, 64, 64), BorderSizePixel = 0, ZIndex = 21, Parent = scrollThumb })

		local scrollArrowColor = Color3.fromRGB(105, 105, 105)
		local scrollUp = Create("TextButton", {
			Size = UDim2.fromOffset(8, 8),
			Position = UDim2.new(1, -23, 0, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = "▲",
			TextColor3 = scrollArrowColor,
			TextTransparency = 0,
			TextSize = 7,
			Font = Enum.Font.ArialBold,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextWrapped = false,
			AutoButtonColor = false,
			ZIndex = 22,
			Parent = gInner,
		})

		local scrollDown = Create("TextButton", {
			Size = UDim2.fromOffset(8, 8),
			Position = UDim2.new(1, -23, 1, -9),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = "▼",
			TextColor3 = scrollArrowColor,
			TextTransparency = 0,
			TextSize = 7,
			Font = Enum.Font.ArialBold,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextWrapped = false,
			AutoButtonColor = false,
			ZIndex = 22,
			Parent = gInner,
		})

		local function UpdateGroupScrollVisual()
			if not scroll.Parent or not scrollTrack.Parent then return end
			local viewport = math.max(1, scroll.AbsoluteSize.Y)
			local canvasHeight = math.max(viewport, scroll.CanvasSize.Y.Offset)
			local trackHeight = math.max(1, scrollTrack.AbsoluteSize.Y)
			local maxScroll = math.max(0, canvasHeight - viewport)
			if maxScroll <= 1 or trackHeight <= 1 then
				scrollTrack.Visible = false
				scrollUp.Visible = false
				scrollDown.Visible = false
				return
			end
			scrollTrack.Visible = true
			scrollUp.Visible = true
			scrollDown.Visible = true
			local minThumb = math.min(16, trackHeight)
			local thumbHeight = math.clamp(math.floor(trackHeight * viewport / canvasHeight), minThumb, trackHeight)
			local travel = math.max(0, trackHeight - thumbHeight)
			local pct = math.clamp(scroll.CanvasPosition.Y / maxScroll, 0, 1)
			scrollThumb.Size = UDim2.new(1, -1, 0, thumbHeight)
			scrollThumb.Position = UDim2.fromOffset(0, pct * travel)
		end

		local function UpdateGroupCanvas()
			if not scroll.Parent then return end
			local contentHeight = math.ceil(listLayout.AbsoluteContentSize.Y + 4)
			local viewport = math.max(1, scroll.AbsoluteSize.Y)
			local canvasHeight = math.max(viewport, contentHeight)
			if math.abs(scroll.CanvasSize.Y.Offset - canvasHeight) > 1 then
				scroll.CanvasSize = UDim2.new(0, 0, 0, canvasHeight)
			end
			local maxScroll = math.max(0, canvasHeight - viewport)
			if scroll.CanvasPosition.Y > maxScroll then
				scroll.CanvasPosition = Vector2.new(0, maxScroll)
			end
			UpdateGroupScrollVisual()
		end

		local scrollDragging = false
		local scrollDragStartY, scrollDragStartCanvas = 0, 0
		TrackConn(scrollThumb.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				scrollDragging = true
				scrollDragStartY = input.Position.Y
				scrollDragStartCanvas = scroll.CanvasPosition.Y
			end
		end))
		TrackConn(UserInputService.InputChanged:Connect(function(input)
			if not scrollDragging then return end
			if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
			local trackHeight = scrollTrack.AbsoluteSize.Y
			local thumbHeight = scrollThumb.AbsoluteSize.Y
			local travel = math.max(1, trackHeight - thumbHeight)
			local maxScroll = math.max(0, scroll.CanvasSize.Y.Offset - scroll.AbsoluteSize.Y)
			local delta = input.Position.Y - scrollDragStartY
			local nextY = math.clamp(scrollDragStartCanvas + (delta / travel) * maxScroll, 0, maxScroll)
			scroll.CanvasPosition = Vector2.new(0, nextY)
		end))
		TrackConn(UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				scrollDragging = false
			end
		end))
		TrackConn(scrollTrack.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
			local point = Vector2.new(input.Position.X, input.Position.Y)
			local thumbPos, thumbSize = scrollThumb.AbsolutePosition, scrollThumb.AbsoluteSize
			if point.X >= thumbPos.X and point.X <= thumbPos.X + thumbSize.X and point.Y >= thumbPos.Y and point.Y <= thumbPos.Y + thumbSize.Y then return end
			local step = math.max(24, scroll.AbsoluteSize.Y * 0.8)
			local direction = point.Y > thumbPos.Y + thumbSize.Y and 1 or -1
			local maxScroll = math.max(0, scroll.CanvasSize.Y.Offset - scroll.AbsoluteSize.Y)
			scroll.CanvasPosition = Vector2.new(0, math.clamp(scroll.CanvasPosition.Y + direction * step, 0, maxScroll))
		end))
		TrackConn(scrollUp.MouseButton1Click:Connect(function()
			scroll.CanvasPosition = Vector2.new(0, math.max(0, scroll.CanvasPosition.Y - 24))
		end))
		TrackConn(scrollDown.MouseButton1Click:Connect(function()
			local maxScroll = math.max(0, scroll.CanvasSize.Y.Offset - scroll.AbsoluteSize.Y)
			scroll.CanvasPosition = Vector2.new(0, math.min(maxScroll, scroll.CanvasPosition.Y + 24))
		end))
		TrackConn(scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(UpdateGroupScrollVisual))
		TrackConn(scroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateGroupCanvas))
		TrackConn(scrollTrack:GetPropertyChangedSignal("AbsoluteSize"):Connect(UpdateGroupScrollVisual))
		TrackConn(listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateGroupCanvas))
		TrackThread(task.defer(UpdateGroupCanvas))

		local GroupMethods = {}

		function GroupMethods:AddCheckbox(text, default, callback, colorOptions)
			local state = default or false
			local row = Create("Frame", { Size = UDim2.new(1, -8, 0, 13), BackgroundTransparency = 1, ZIndex = 19, Parent = scroll })
			local btn = Create("TextButton", { Size = UDim2.new(1, -24, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 20, Parent = row })
			local boxOuter = Create("Frame", { Size = UDim2.fromOffset(6, 6), Position = UDim2.new(0, 3, 0.5, -3), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(40,40,40), ZIndex = 21, Parent = btn })
			local boxFill = Create("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 22, Parent = boxOuter })
			local boxGrad = Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, default and Theme.UIAccent or Theme.CheckOffTop), ColorSequenceKeypoint.new(1, default and Theme.UIAccentDark or Theme.CheckOffBottom) }), Parent = boxFill })
			Create("TextLabel", { Size = UDim2.new(1, -18, 1, 0), Position = UDim2.new(0, 18, 0, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextColor3 = Theme.Text, Text = tostring(text), ZIndex = 21, Parent = btn })
			TrackConn(btn.MouseButton1Click:Connect(function()
				state = not state
				boxGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, state and Theme.UIAccent or Theme.CheckOffTop), ColorSequenceKeypoint.new(1, state and Theme.UIAccentDark or Theme.CheckOffBottom) })
				if callback then callback(state) end
			end))
			if colorOptions then
				local cOuter = Create("Frame", { Size = UDim2.fromOffset(13, 7), Position = UDim2.new(1, -15, 0.5, -3), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), ZIndex = 21, Parent = row })
				local cBtn = Create("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = colorOptions.Default or Color3.new(1, 1, 1), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 22, Parent = cOuter })
				libRef.BindPicker(cBtn, colorOptions.Default, function(col, trans, dVal, lVal)
					cBtn.BackgroundColor3 = col
					cBtn.BackgroundTransparency = trans
					if colorOptions.Callback then colorOptions.Callback(col, trans, dVal, lVal) end
				end)
			end
		end

		function GroupMethods:AddSlider(text, min, max, default, suffix, callback)
            local range = math.max(1, max - min)
            local val = math.clamp(default or min, min, max)
            local holder = Create("Frame", { Size = UDim2.new(1, -8, 0, 30), BackgroundTransparency = 1, ZIndex = 19, Parent = scroll })
            Create("TextLabel", { Size = UDim2.new(1, -18, 0, 12), Position = UDim2.fromOffset(18, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextColor3 = Theme.Text, Text = tostring(text), ZIndex = 20, Parent = holder })

            local barOuter = Create("TextButton", { Size = UDim2.new(1, -36, 0, 4), Position = UDim2.fromOffset(18, 24), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(40,40,40), Text = "", AutoButtonColor = false, ZIndex = 20, Parent = holder })
            local barBg = Create("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Theme.CheckOffBottom, BorderSizePixel = 0, ZIndex = 21, Parent = barOuter })
            local fill = Create("Frame", { Size = UDim2.new((val - min) / range, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 22, Parent = barBg })
            Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.UIAccent), ColorSequenceKeypoint.new(1, Theme.UIAccentDark) }), Parent = fill })


            local valueWidth = 48
            local valText = Create("TextLabel", {
                AnchorPoint = Vector2.new(0.5, 1),
                Size = UDim2.fromOffset(valueWidth, 12),
                Position = UDim2.new((val - min) / range, 0, 0, -1),
                BackgroundTransparency = 1,
                Font = GUI_FONT,
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = Theme.Text,
                TextStrokeColor3 = Theme.Black,
                TextStrokeTransparency = 0,
                Text = tostring(val) .. (suffix or ""),
                ZIndex = 23,
                Parent = barOuter
            })

            local dragging = false
            local function update(inputPos)
                local width = barBg.AbsoluteSize.X
                if width <= 0 then return end
                local pct = math.clamp((inputPos.X - barBg.AbsolutePosition.X) / width, 0, 1)
                val = math.floor(min + (max - min) * pct + 0.5)
                local fillPct = (val - min) / range
                fill.Size = UDim2.new(fillPct, 0, 1, 0)
                valText.Position = UDim2.new(fillPct, 0, 0, -1)
                valText.Text = tostring(val) .. (suffix or "")
                if callback then callback(val) end
            end
            TrackConn(barOuter.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    update(input.Position)
                end
            end))
            TrackConn(UserInputService.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    update(input.Position)
                end
            end))
            TrackConn(UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
            end))
        end

		function GroupMethods:AddDropdown(text, optionsList, default, callback)
			optionsList = type(optionsList) == "table" and optionsList or {}
			local selected = default
			if selected == nil then selected = optionsList[1] or "None" end
			local open = false
			local itemHeight, maxPopupHeight = 16, 192
			local totalHeight = math.max(itemHeight + 2, (#optionsList * itemHeight) + 2)
			local holder = Create("Frame", { Size = UDim2.new(1, -8, 0, 35), BackgroundTransparency = 1, ZIndex = 25, Parent = scroll })
			Create("TextLabel", { Size = UDim2.new(1, -18, 0, 12), Position = UDim2.fromOffset(18, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextColor3 = Theme.Text, Text = tostring(text), ZIndex = 26, Parent = holder })
			local boxOuter = Create("TextButton", { Size = UDim2.new(1, -36, 0, 16), Position = UDim2.fromOffset(18, 14), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(40,40,40), Text = "", AutoButtonColor = false, Active = true, ZIndex = 26, Parent = holder })
			local boxInner = Create("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 27, Parent = boxOuter })
			Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.ControlTop), ColorSequenceKeypoint.new(1, Theme.ControlBottom) }), Parent = boxInner })
			local selLabel = Create("TextLabel", { Size = UDim2.new(1, -22, 1, 0), Position = UDim2.fromOffset(6, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, TextColor3 = Theme.Text, Text = tostring(selected), TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 28, Parent = boxInner })
			Create("TextLabel", { Size = UDim2.fromOffset(14, 17), Position = UDim2.new(1, -16, 0, 0), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 9, TextColor3 = Theme.TextDim, Text = "▼", ZIndex = 28, Parent = boxInner })


			local popup = Create("Frame", {
				Size = UDim2.fromOffset(180, math.min(totalHeight, maxPopupHeight)),
				Position = UDim2.fromOffset(0, 0),
				BackgroundColor3 = Theme.Black,
				BorderColor3 = Color3.fromRGB(48,48,48),
				BorderSizePixel = 1,
				Visible = false,
				ClipsDescendants = true,
				ZIndex = 2000100,
				Parent = libRef.Gui,
			})
			local dropList = Create("ScrollingFrame", {
				Size = UDim2.new(1, -7, 1, -2),
				Position = UDim2.fromOffset(1, 1),
				BackgroundColor3 = Theme.ControlBottom,
				BorderSizePixel = 0,
				Visible = true,
				Active = true,
				ScrollingEnabled = true,
				ScrollingDirection = Enum.ScrollingDirection.Y,
				ElasticBehavior = Enum.ElasticBehavior.Never,
				ClipsDescendants = true,
				ScrollBarThickness = 0,
				CanvasSize = UDim2.fromOffset(0, totalHeight),
				ZIndex = 2000101,
				Parent = popup,
			})
			local dropTrack = Create("Frame", {
				Size = UDim2.new(0, 4, 1, -4), Position = UDim2.new(1, -5, 0, 2),
				BackgroundColor3 = Color3.fromRGB(27,27,27), BorderSizePixel = 0,
				Visible = totalHeight > maxPopupHeight, Active = true, ZIndex = 2000103, Parent = popup,
			})
			local dropThumb = Create("Frame", {
				Size = UDim2.new(1, 0, 0, 28), Position = UDim2.fromOffset(0, 0),
				BackgroundColor3 = Color3.fromRGB(82,82,82), BorderSizePixel = 0,
				Active = true, ZIndex = 2000104, Parent = dropTrack,
			})
			Create("Frame", { Size = UDim2.new(1,0,0,1), BackgroundColor3 = Color3.fromRGB(118,118,118), BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 2000105, Parent = dropThumb })
			Create("Frame", { Size = UDim2.new(1,0,0,1), Position = UDim2.new(0,0,1,-1), BackgroundColor3 = Color3.fromRGB(35,35,35), BackgroundTransparency = 0.2, BorderSizePixel = 0, ZIndex = 2000105, Parent = dropThumb })

			local itemButtons = {}
			local function closeDropdown()
				popup.Visible = false
				dropList.CanvasPosition = Vector2.new(0, 0)
				open = false
				if libRef.OpenDropdown and libRef.OpenDropdown.Close == closeDropdown then libRef.OpenDropdown = nil end
			end
			local function isInside(guiObject, point)
				if not guiObject or not guiObject.Visible then return false end
				local pos, size = guiObject.AbsolutePosition, guiObject.AbsoluteSize
				return point.X >= pos.X and point.X <= pos.X + size.X and point.Y >= pos.Y and point.Y <= pos.Y + size.Y
			end
			local function updateDropScroll()
				local windowH, canvasH = dropList.AbsoluteWindowSize.Y, dropList.AbsoluteCanvasSize.Y
				local trackH = dropTrack.AbsoluteSize.Y
				if canvasH <= windowH + 1 or trackH < 1 then dropTrack.Visible = false; return end
				dropTrack.Visible = true
				local thumbH = math.clamp(math.floor(trackH * (windowH / canvasH)), 16, trackH)
				local maxY = math.max(1, canvasH - windowH)
				local pct = math.clamp(dropList.CanvasPosition.Y / maxY, 0, 1)
				dropThumb.Size = UDim2.new(1, 0, 0, thumbH)
				dropThumb.Position = UDim2.new(0, 0, 0, pct * (trackH - thumbH))
			end
			local function positionDropdown()
				if not open then return end
				local mainFrame = libRef.MainFrame
				if not mainFrame or not mainFrame.Visible then closeDropdown(); return end
				local mainPos, mainSize = mainFrame.AbsolutePosition, mainFrame.AbsoluteSize
				local leftBound, rightBound = mainPos.X + 4, mainPos.X + mainSize.X - 4
				local topBound, bottomBound = mainPos.Y + 4, mainPos.Y + mainSize.Y - 4
				local anchorPos, anchorSize = boxOuter.AbsolutePosition, boxOuter.AbsoluteSize
				if anchorPos.X + anchorSize.X < leftBound or anchorPos.X > rightBound or anchorPos.Y + anchorSize.Y < topBound or anchorPos.Y > bottomBound then
					closeDropdown()
					return
				end
				local maxWidth = math.max(140, mainSize.X - 8)
				local width = math.min(math.max(140, anchorSize.X), maxWidth)
				local wantedHeight = math.min(totalHeight, maxPopupHeight)
				local minHeight = itemHeight + 2
				local below = math.max(0, bottomBound - (anchorPos.Y + anchorSize.Y) - 4)
				local above = math.max(0, anchorPos.Y - topBound - 4)
				local placeBelow = (below >= wantedHeight) or (below >= above)
				local available = placeBelow and below or above
				if available < minHeight then
					placeBelow = not placeBelow
					available = placeBelow and below or above
				end
				local actualHeight = math.min(wantedHeight, available)
				if actualHeight < minHeight then closeDropdown(); return end
				local x = math.clamp(anchorPos.X, leftBound, math.max(leftBound, rightBound - width))
				local y = placeBelow and (anchorPos.Y + anchorSize.Y + 2) or (anchorPos.Y - actualHeight - 2)
				y = math.clamp(y, topBound, math.max(topBound, bottomBound - actualHeight))
				popup.Size = UDim2.fromOffset(width, actualHeight)
				popup.Position = UDim2.fromOffset(x, y)
				TrackThread(task.defer(updateDropScroll))
			end

			if #optionsList == 0 then
				Create("TextLabel", { Size = UDim2.new(1, -8, 0, itemHeight), Position = UDim2.fromOffset(4, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.TextDim, Text = "  No options", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 2000102, Parent = dropList })
			else
				for index, optValue in ipairs(optionsList) do
					local optText = tostring(optValue)
					local optBtn = Create("TextButton", {
						Size = UDim2.new(1, -2, 0, itemHeight), Position = UDim2.fromOffset(1, (index - 1) * itemHeight),
						BackgroundColor3 = Theme.ControlBottom, BorderSizePixel = 0,
						Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Center,
						TextColor3 = (optValue == selected) and Theme.UIAccent or Theme.Text,
						Text = "  " .. optText, TextTruncate = Enum.TextTruncate.AtEnd,
						AutoButtonColor = false, Active = true, ZIndex = 2000102, Parent = dropList,
					})
					table.insert(itemButtons, {Value = optValue, Button = optBtn})
					TrackConn(optBtn.MouseEnter:Connect(function() optBtn.BackgroundColor3 = Theme.ControlTop end))
					TrackConn(optBtn.MouseLeave:Connect(function() optBtn.BackgroundColor3 = Theme.ControlBottom end))
					TrackConn(optBtn.MouseButton1Click:Connect(function()
						selected = optValue
						 selLabel.Text = optText
						for _, entry in ipairs(itemButtons) do
							entry.Button.TextColor3 = (entry.Value == selected) and Theme.UIAccent or Theme.Text
						end
						closeDropdown()
						if callback then callback(selected) end
					end))
				end
			end
			TrackConn(dropList:GetPropertyChangedSignal("CanvasPosition"):Connect(updateDropScroll))
			TrackConn(dropList:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateDropScroll))
			TrackConn(dropList:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateDropScroll))

			local draggingDrop = false
			local dragStartY, dragStartCanvas = 0, 0
			TrackConn(dropThumb.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					draggingDrop = true
					dragStartY = input.Position.Y
					dragStartCanvas = dropList.CanvasPosition.Y
				end
			end))
			TrackConn(dropTrack.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
				local point = Vector2.new(input.Position.X, input.Position.Y)
				local thumbPos, thumbSize = dropThumb.AbsolutePosition, dropThumb.AbsoluteSize
				if point.X >= thumbPos.X and point.X <= thumbPos.X + thumbSize.X and point.Y >= thumbPos.Y and point.Y <= thumbPos.Y + thumbSize.Y then return end
				local trackH = math.max(1, dropTrack.AbsoluteSize.Y)
				local thumbH = dropThumb.AbsoluteSize.Y
				local pct = math.clamp((input.Position.Y - dropTrack.AbsolutePosition.Y - thumbH / 2) / math.max(1, trackH - thumbH), 0, 1)
				dropList.CanvasPosition = Vector2.new(0, pct * math.max(0, dropList.AbsoluteCanvasSize.Y - dropList.AbsoluteWindowSize.Y))
			end))
			TrackConn(UserInputService.InputChanged:Connect(function(input)
				if not draggingDrop then return end
				if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
				local trackH, thumbH = dropTrack.AbsoluteSize.Y, dropThumb.AbsoluteSize.Y
				local travel = math.max(1, trackH - thumbH)
				local delta = input.Position.Y - dragStartY
				local maxY = math.max(0, dropList.AbsoluteCanvasSize.Y - dropList.AbsoluteWindowSize.Y)
				dropList.CanvasPosition = Vector2.new(0, math.clamp(dragStartCanvas + (delta / travel) * maxY, 0, maxY))
			end))
			TrackConn(UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then draggingDrop = false end
			end))

			local dropdownState = {Close = closeDropdown}
			TrackConn(boxOuter.MouseButton1Click:Connect(function()
				if open then closeDropdown(); return end
				if libRef.OpenDropdown and libRef.OpenDropdown.Close then libRef.OpenDropdown.Close() end
				open = true
				libRef.OpenDropdown = dropdownState
				popup.Visible = true
				positionDropdown()
			end))
			TrackConn(UserInputService.InputBegan:Connect(function(input)
				if not open then return end
				if input.KeyCode == Enum.KeyCode.Escape then closeDropdown(); return end
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
				local point = Vector2.new(input.Position.X, input.Position.Y)
				if not isInside(boxOuter, point) and not isInside(popup, point) then closeDropdown() end
			end))
			TrackConn(boxOuter:GetPropertyChangedSignal("AbsolutePosition"):Connect(positionDropdown))
			TrackConn(boxOuter:GetPropertyChangedSignal("AbsoluteSize"):Connect(positionDropdown))
			local scrollAncestor = holder.Parent
			while scrollAncestor do
				if scrollAncestor:IsA("ScrollingFrame") then
					TrackConn(scrollAncestor:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
						if open then closeDropdown() end
					end))
				end
				scrollAncestor = scrollAncestor.Parent
			end
		end
		function GroupMethods:AddButton(text, callback)
			local holder = Create("Frame", { Size = UDim2.new(1, -8, 0, 22), BackgroundTransparency = 1, ZIndex = 19, Parent = scroll }); local btnOuter = Create("TextButton", { Size = UDim2.new(1, -36, 0, 17), Position = UDim2.new(0, 18, 0, 2), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(40,40,40), Text = "", AutoButtonColor = false, ZIndex = 20, Parent = holder }); local btnInner = Create("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 21, Parent = btnOuter }); local btnGrad = Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.ControlTop), ColorSequenceKeypoint.new(1, Theme.ControlBottom) }), Parent = btnInner }); Create("TextLabel", { Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, -1), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextColor3 = Theme.Text, Text = text, ZIndex = 22, Parent = btnInner })
			TrackConn(btnOuter.MouseButton1Click:Connect(function() if callback then callback() end end))
		end

		GroupMethods._scroll = scroll
		GroupMethods._libRef = libRef
		return GroupMethods
	end
	return TabMethods
end

ConfigState = {

	FogEnabled = false, FogColor = Color3.fromRGB(155, 165, 180), FogTransparency = 70, FogHeight = 60,
	FogGlare = 20, FogStartDist = 0, FogEndDist = 200,
	RainEnabled = false, RainColor = Color3.fromRGB(160, 210, 255), RainTransparency = 30, RainAmount = 250, RainSpeed = 110, RainSize = 12,
	SnowEnabled = false, SnowColor = Color3.fromRGB(255, 255, 255), SnowTransparency = 15, SnowAmount = 180, SnowSpeed = 35, SnowSize = 12,
	RainGlow = false, RainGlowColor = Color3.fromRGB(0, 255, 255),
	SnowGlow = false, SnowGlowColor = Color3.fromRGB(255, 0, 255),
	GlowIntensity = 50,
	WorldChangerEnabled = false, WorldColor = Color3.fromRGB(255, 255, 255), WorldMaterial = Enum.Material.Plastic,
	LightingEnabled = false, LightingColor = Color3.fromRGB(128, 128, 128),
	SunlightEnabled = false, SunlightColor = Color3.fromRGB(255, 255, 255),
	NightMode = false, NightInt = 80, NightColor = Color3.fromRGB(10, 12, 22), Fullbright = false, FullbrightColor = Color3.fromRGB(255, 255, 255),
	ExposureValue = 0, ContrastValue = 0, SaturationValue = 0, TintEnabled = false, TintColor = Color3.fromRGB(255, 255, 255),
	VignetteEnabled = false, VignetteColor = Color3.fromRGB(0,0,0), VignetteStrength = 50, VignetteTransp = 40,
	FOVEnabled = false, FOVValue = 70,
	UnlockMaxZoom = false, MaxZoomDistance = 400,
	CameraNoclip = false,

	UI_ToggleKey = Enum.KeyCode.Insert, UI_NotifEnabled = true, UI_NotifDuration = 18, UI_AccentHue = 0.2145833333,

	ESP_Master = false,
	ESP_TextScale = 100,
	ESP_TextAutoStack = true, GESP_TextAutoStack = true,

	GuardESP_Master = false,
	ESP_TextScale = 100,

	GuardESP_IncludePlayers = true,
	GuardESP_IncludeNPCs = true,
	ESP_PrevMode = "Player",

	GESP_Box2D = false,
	GESP_Box2DStyle = "Bounding Full",
	GESP_Box2DGradient = false,
	GESP_Box2DGradientColor1 = Color3.fromRGB(255, 82, 92),
	GESP_Box2DGradientColor2 = Color3.fromRGB(255, 164, 86),
	GESP_Box2DGradientColor3 = Color3.fromRGB(190, 84, 180),
	GESP_Box2DGradientColor4 = Color3.fromRGB(75, 145, 232),
	GESP_Box2DGradientMode = "Clockwise",
	GESP_CornerBoxEnabled = false,
	GESP_CornerBoxType = "Default",
	GESP_Box2DThick = 1,
	GESP_Box2DCornerLen = 28,
	GESP_Box2DTransp = 0,
	GESP_Box2DRoundness = 0,
	GESP_Box2DWidthOffset = 0,
	GESP_Box2DHeightOffset = 0,
	GESP_Box2DColor = Color3.fromRGB(255, 55, 55),
	GESP_Box2DOutline = true,
	GESP_Box2DOutlineColor = Color3.fromRGB(0, 0, 0),
	GESP_Box2DOutlineMode = "Both",
	GESP_Box2DOutlineSides = 2,
	GESP_Box2DOutlineThick = 1,
	GESP_Box2DOutlineTransp = 0,
	GESP_Box2DFill = false,
	GESP_Box2DFillColor = Color3.fromRGB(255, 55, 55),
	GESP_Box2DFillTransp = 0.8,
	GESP_Box2DRainbow = false,
	GESP_Box2DRainbowSpeed = 50,
	GESP_Box3D = false,
	GESP_Box3DColor = Color3.fromRGB(255, 55, 55),
	GESP_Box3DThick = 1,
	GESP_Box3DOutline = false,
	GESP_Box3DOutlineColor = Color3.fromRGB(0, 0, 0),
	GESP_Box3DRainbow = false,
	GESP_Box3DRainbowSpeed = 50,
	GESP_Nick = false,
	GESP_NickUsername = true,
	GESP_NickDisplay = false,
	GESP_NickSize = 14,
	GESP_NickPos = "Top",
	GESP_NickShowHP = false,
	GESP_NickHPChip = false,
	GESP_NickHPChipOutline = true,
	GESP_NickHPChipOutlineMode = "Outside",
	GESP_NickHPChipOutlineThick = 1,
	GESP_NickHPChipRound = 4,
	GESP_NickHPChipTransp = 0.12,
	GESP_NickHPChipPadX = 3,
	GESP_NickHPChipPadY = 1,
	GESP_NickColor = Color3.fromRGB(255, 255, 255),
	GESP_NickStrokeColor = Color3.fromRGB(0, 0, 0),
	GESP_NickOutline = true,
	GESP_NickRainbow = false,
	GESP_NickRainbowSpeed = 50,
	GESP_NickOffsetX = 0,
	GESP_NickOffsetY = 0,
	GESP_NickMaxDist = 300,
	GESP_HBar = false,
	GESP_HBarOrient = "Vertical",
	GESP_HBarPos = "Vertical Left",
	GESP_HBarThick = 3,
	GESP_HBarRoundness = 0,
	GESP_HBarOffsetX = 0,
	GESP_HBarOffsetY = 0,
	GESP_HBarNumber = false,
	GESP_HBarNumberColor = Color3.fromRGB(230, 230, 230),
	GESP_HBarNumberOutline = true,
	GESP_HBarNumberOutlineColor = Color3.fromRGB(0, 0, 0),
	GESP_HBarNumberSize = 11,
	GESP_HBarBgColor = Color3.fromRGB(12, 12, 12),
	GESP_HBarBgTransp = 0.55,
	GESP_HBarMode = "HealthBased",
	GESP_HBarColLow = Color3.fromRGB(0, 0, 0),
	GESP_HBarColMid = Color3.fromRGB(240, 240, 240),
	GESP_HBarColHigh = Color3.fromRGB(80, 200, 255),
	GESP_HBarGrad1 = Color3.fromRGB(80, 200, 255),
	GESP_HBarGrad2 = Color3.fromRGB(255, 255, 255),
	GESP_HBarGrad3 = Color3.fromRGB(255, 55, 55),
	GESP_HBarGradDir = "Vertical",
	GESP_HBarOutline = false,
	GESP_HBarOutlineColor = Color3.fromRGB(0, 0, 0),
	GESP_HBarOutlineThick = 1,
	GESP_HBarGlow = false,
	GESP_HBarShadow = false,
	GESP_HBarGlowColor = Color3.fromRGB(80, 200, 255),
	GESP_HBarShadowColor = Color3.fromRGB(80, 200, 255),
	GESP_HBarGlowIntensity = 50,
	GESP_HBarShadowIntensity = 50,
	GESP_HBarGlowTransp = 0.35,
	GESP_HBarRainbow = false,
	GESP_HBarRainbowSpeed = 50,
	GESP_Dist = false,
	GESP_DistSize = 12,
	GESP_DistPos = "Bottom",
	GESP_DistOffsetX = 0,
	GESP_DistOffsetY = 0,
	GESP_DistMaxDist = 500,
	GESP_DistDecimals = 0,
	GESP_DistColor = Color3.fromRGB(80, 200, 255),
	GESP_DistStrokeColor = Color3.fromRGB(0, 0, 0),
	GESP_DistRainbow = false,
	GESP_DistRainbowSpeed = 50,
	GESP_Skel = false,
	GESP_SkelHead = false,
	GESP_SkelHeadSize = 15,
	GESP_SkelThick = 1,
	GESP_SkelTransp = 0,
	GESP_SkelColor = Color3.fromRGB(255, 55, 55),
	GESP_SkelRainbow = false,
	GESP_SkelRainbowSpeed = 50,
	GESP_Tracer = false,
	GESP_TracerOrigin = "Center",
	GESP_TracerThick = 1,
	GESP_TracerTransp = 0,
	GESP_TracerMaxDist = 500,
	GESP_TracerColor = Color3.fromRGB(255, 55, 55),
	GESP_TracerRainbow = false,
	GESP_TracerRainbowSpeed = 50,
	GESP_HLChams = false,
	GESP_HLFillOn = true,
	GESP_HLOutOn = true,
	GESP_HLFillColor = Color3.fromRGB(255, 55, 55),
	GESP_HLOutColor = Color3.fromRGB(255, 255, 255),
	GESP_HLFillTransp = 0.55,
	GESP_HLOutTransp = 0,
	GESP_HLRainbow = false,
	GESP_HLRainbowSpeed = 50,
	GESP_MatChams = false,
	GESP_MatChamsColor = Color3.fromRGB(255, 72, 72),
	GESP_MatChamsTransp = 0.5,
	GESP_MatChamsMaterial = "ForceField",
	GESP_MatChamsRainbow = false,
	GESP_MatChamsRainbowSpeed = 50,
	GESP_Tool = false,
	GESP_ToolSize = 11,
	GESP_ToolPos = "Bottom",
	GESP_ToolColor = Color3.fromRGB(255, 255, 255),
	GESP_ToolStrokeColor = Color3.fromRGB(0, 0, 0),
	GESP_ToolRainbow = false,
	GESP_ToolRainbowSpeed = 50,
	GESP_HeadDot = false,
	GESP_HeadDotSize = 6,
	GESP_HeadDotColor = Color3.fromRGB(80, 200, 255),
	GESP_Arrows = false,
	GESP_ArrowColor = Color3.fromRGB(255, 55, 55),
	GESP_ArrowSize = 32,
	GESP_ArrowDist = 60,
	GESP_ArrowMaxDist = 500,
	GESP_ArrowTransp = 0,
	GESP_ArrowBlink = false,
	GESP_ArrowBlinkSpeed = 50,
	GESP_ArrowOutline = true,
	GESP_ArrowOutlineColor = Color3.fromRGB(0, 0, 0),
	GESP_ArrowRainbow = false,
	GESP_ArrowRainbowSpeed = 50,
	GESP_State = false,
	GESP_StateSize = 10,
	GESP_StateColor = Color3.fromRGB(200, 200, 200),
	GESP_Rig = false,
	GESP_RigSize = 10,
	GESP_RigColor = Color3.fromRGB(200, 200, 200),
	GESP_MaxDist = 500,
	GESP_GlobalFont = "Code",
	ESP_Box2D = false, ESP_Box2DStyle = "Bounding Full", ESP_Box2DGradient = false,
	ESP_Box2DGradientColor1 = Color3.fromRGB(154, 218, 66),
	ESP_Box2DGradientColor2 = Color3.fromRGB(66, 205, 178),
	ESP_Box2DGradientColor3 = Color3.fromRGB(75, 145, 232),
	ESP_Box2DGradientColor4 = Color3.fromRGB(190, 84, 180),
	ESP_Box2DGradientMode = "Clockwise",
	ESP_CornerBoxEnabled = false, ESP_CornerBoxType = "Default",
	ESP_Box2DColor = Color3.fromRGB(161,207,47), ESP_Box2DOutlineColor = Color3.fromRGB(0,0,0), ESP_Box2DFillColor = Color3.fromRGB(161,207,47),
	ESP_Box2DThick = 1, ESP_Box2DTransp = 0, ESP_Box2DFill = false, ESP_Box2DFillTransp = 0.8, ESP_Box2DOutline = true,
	ESP_Box2DCornerLen = 28,
	ESP_Box2DOutlineSides = 2,
	ESP_Box2DOutlineMode = "Both",
	ESP_Box2DOutlineThick = 1,
	ESP_Box2DOutlineTransp = 0,
	ESP_OutlineSides = 2,
	ESP_Box2DRainbow = false, ESP_Box2DRainbowSpeed = 50, ESP_Box2DGlow = false, ESP_Box2DGlowColor = Color3.fromRGB(161,207,47), ESP_Box2DGlowInt = 40,
	ESP_Box2DRoundness = 0, ESP_Box2DWidthOffset = 0, ESP_Box2DHeightOffset = 0,
	ESP_Box3D = false,
	ESP_Box3DColor = Color3.fromRGB(161,207,47), ESP_Box3DOutlineColor = Color3.fromRGB(0,0,0), ESP_Box3DFillColor = Color3.fromRGB(161,207,47),
	ESP_Box3DThick = 1, ESP_Box3DTransp = 0, ESP_Box3DFill = false, ESP_Box3DFillTransp = 0.9,
	ESP_Box3DRainbow = false, ESP_Box3DRainbowSpeed = 50, ESP_Box3DGlow = false, ESP_Box3DGlowColor = Color3.fromRGB(161,207,47), ESP_Box3DGlowInt = 40,
	ESP_HBar = false, ESP_HBarOrient = "Vertical", ESP_HBarPos = "Vertical Left", ESP_HBarThick = 2,
	ESP_HBarBgColor = Color3.fromRGB(12,12,12), ESP_HBarBgTransp = 0.55,
	ESP_HBarSolidColor = Color3.fromRGB(161,207,47),
	ESP_HBarMode = "HealthBased",
	ESP_HBarColLow = Color3.fromRGB(0,0,0), ESP_HBarColMid = Color3.fromRGB(240,240,240), ESP_HBarColHigh = Color3.fromRGB(180,220,80),
	ESP_HBarGrad1 = Color3.fromRGB(180,220,80), ESP_HBarGrad2 = Color3.fromRGB(240,240,240), ESP_HBarGrad3 = Color3.fromRGB(0,0,0),
	ESP_HBarGradDir = "Vertical",
	ESP_HBarRainbow = false, ESP_HBarRainbowSpeed = 50, ESP_HBarGlow = false, ESP_HBarNumber = false,
	ESP_HBarNumberColor = Color3.fromRGB(240, 240, 240),
	ESP_HBarNumberOutline = true,
	ESP_HBarNumberOutlineColor = Color3.fromRGB(0, 0, 0),
	ESP_HBarNumberSize = 11,
	ESP_GlobalFont = "Code",
	ESP_NickShowHP = false,
	ESP_NickHPChip = false, ESP_NickHPChipOutline = true, ESP_NickHPChipRound = 3, ESP_NickHPChipTransp = 0.12,
	ESP_NickHPChipOutlineThick = 1, ESP_NickHPChipOutlineMode = "Outside", ESP_NickHPChipPadX = 3, ESP_NickHPChipPadY = 1,
	ESP_HBarRoundness = 0,
	ESP_HBarOffsetX = 0, ESP_HBarOffsetY = 0,
	ESP_HBarOutline = false, ESP_HBarOutlineColor = Color3.fromRGB(0,0,0), ESP_HBarOutlineThick = 1,
	ESP_HBarShadow = false, ESP_HBarShadowColor = Color3.fromRGB(0,0,0), ESP_HBarShadowIntensity = 50,
	ESP_NickStrokeColor = Color3.fromRGB(0,0,0),
	ESP_DistStrokeColor = Color3.fromRGB(0,0,0),
	ESP_ToolStrokeColor = Color3.fromRGB(0,0,0),
	ESP_Tool = false,
	ESP_ToolColor = Color3.fromRGB(200,200,200), ESP_ToolSize = 11, ESP_ToolPos = "Bottom",
	ESP_ToolRainbow = false, ESP_ToolRainbowSpeed = 50, ESP_ToolGlow = false,
	ESP_Nick = false, ESP_NickUsername = true, ESP_NickDisplay = false,
	ESP_NickColor = Color3.fromRGB(240,240,240), ESP_NickSize = 11, ESP_NickOutline = true, ESP_NickPos = "Top", ESP_NickMaxDist = 300,
	ESP_NickOffsetX = 0, ESP_NickOffsetY = 0, ESP_NickFont = "Code",
	ESP_NickRainbow = false, ESP_NickRainbowSpeed = 50, ESP_NickGlow = false,
	ESP_Dist = false,
	ESP_DistColor = Color3.fromRGB(170,170,170), ESP_DistSize = 10, ESP_DistMaxDist = 500,
	ESP_DistOffsetX = 0, ESP_DistOffsetY = 0, ESP_DistFont = "Code", ESP_DistPos = "Bottom",
	ESP_DistRainbow = false, ESP_DistRainbowSpeed = 50, ESP_DistGlow = false, ESP_DistDecimals = 0,
	ESP_Tracer = false,
	ESP_TracerColor = Color3.fromRGB(161,207,47), ESP_TracerThick = 1, ESP_TracerTransp = 0,
	ESP_TracerOrigin = "Center", ESP_TracerMaxDist = 500,
	ESP_TracerRainbow = false, ESP_TracerRainbowSpeed = 50, ESP_TracerGlow = false,
	ESP_Skel = false,
	ESP_SkelColor = Color3.fromRGB(240,240,240), ESP_SkelThick = 1, ESP_SkelTransp = 0,
	ESP_SkelRainbow = false, ESP_SkelRainbowSpeed = 50, ESP_SkelGlow = false,
	ESP_SkelHead = false, ESP_SkelHeadSize = 15,
	ESP_HLChams = false,
	ESP_HLFillColor = Color3.fromRGB(161,207,47), ESP_HLOutColor = Color3.fromRGB(240,240,240),
	ESP_HLFillTransp = 0.7, ESP_HLOutTransp = 0, ESP_HLFillOn = true, ESP_HLOutOn = true,
	ESP_HLRainbow = false, ESP_HLRainbowSpeed = 50,
	ESP_MatChams = false,
	ESP_MatChamsColor = Color3.fromRGB(161,207,47), ESP_MatChamsTransp = 0.5,
	ESP_MatChamsMaterial = "ForceField",
	ESP_MatChamsRainbow = false, ESP_MatChamsRainbowSpeed = 50,
	ESP_ChamsOutlineEnabled = true, ESP_ChamsOutlineColor = Color3.fromRGB(0,0,0), ESP_ChamsOutlineTransp = 0,
	ESP_PrevAutoRot = false, ESP_PrevRotSpeed = 40,

	ESP_HeadDot = false, ESP_HeadDotColor = Color3.fromRGB(240, 240, 240), ESP_HeadDotSize = 6,

	ESP_State = false, ESP_StateColor = Color3.fromRGB(180, 180, 180), ESP_StateSize = 10, ESP_StatePos = "Top",
	ESP_Friend = false, ESP_FriendColor = Color3.fromRGB(161, 207, 47),
	ESP_Rig = false, ESP_RigColor = Color3.fromRGB(170, 170, 170), ESP_RigSize = 10, ESP_RigPos = "Top",
}

local SavedWorldStates = {}; local Local3DWeatherFolder = nil; local Local3DParticles = {}


local OriginalLightingSettings = {
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	ClockTime = Lighting.ClockTime,
	ColorShift_Top = Lighting.ColorShift_Top,
	FogStart = Lighting.FogStart,
	FogEnd = Lighting.FogEnd,
	FogColor = Lighting.FogColor
}

local OriginalAtmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
local OriginalAtmosphereData = nil
local FogUsingOriginal = false
local FogAppliedOnce = false
if OriginalAtmosphere and OriginalAtmosphere.Name ~= "InksenseEverywhereAtmosphere" then
	OriginalAtmosphereData = {
		Density = OriginalAtmosphere.Density,
		Haze = OriginalAtmosphere.Haze,
		Color = OriginalAtmosphere.Color,
		Decay = OriginalAtmosphere.Decay,
		Glare = OriginalAtmosphere.Glare,
		Offset = OriginalAtmosphere.Offset
	}
end

do
	local leftover = Lighting:FindFirstChild("InksenseEverywhereAtmosphere")
	if leftover then pcall(function() leftover:Destroy() end) end
end

local function GetLocalWeatherFolder()
	if not ScriptActive then return Local3DWeatherFolder end
	if not Local3DWeatherFolder or not Local3DWeatherFolder.Parent then
		Local3DWeatherFolder = workspace:FindFirstChild("Inksense3DClientWeather")
		if not Local3DWeatherFolder then
			Local3DWeatherFolder = Instance.new("Folder", workspace)
			Local3DWeatherFolder.Name = "Inksense3DClientWeather"
		end
	end
	return Local3DWeatherFolder
end

local function UpdateColorCorrection()
	local cc = Lighting:FindFirstChild("InksenseWorldColorCorrection")
	local need = (ConfigState.ExposureValue ~= 0) or (ConfigState.ContrastValue ~= 0) or (ConfigState.SaturationValue ~= 0)
		or (ConfigState.TintEnabled == true)
	if need then
		if not cc then
			cc = Instance.new("ColorCorrectionEffect", Lighting)
			cc.Name = "InksenseWorldColorCorrection"
		end
		cc.Brightness = ConfigState.ExposureValue / 15
		cc.Contrast = ConfigState.ContrastValue / 15
		cc.Saturation = ConfigState.SaturationValue / 15
		if ConfigState.TintEnabled then
			cc.TintColor = ConfigState.TintColor or Color3.fromRGB(255,255,255)
		else
			cc.TintColor = Color3.fromRGB(255,255,255)
		end
		cc.Enabled = true
	else
		if cc then
			cc.Brightness = 0
			cc.Contrast = 0
			cc.Saturation = 0
			cc.TintColor = Color3.fromRGB(255,255,255)
			cc.Enabled = false
		end
	end
end



local VignetteGui = nil
local function UpdateVignette()
	if ConfigState.VignetteEnabled then
		if not VignetteGui or not VignetteGui.Parent then
			VignetteGui = Instance.new("ScreenGui")
			VignetteGui.Name = "InksenseVignette"
			VignetteGui.IgnoreGuiInset = true
			VignetteGui.DisplayOrder = 50
			VignetteGui.ResetOnSpawn = false
			pcall(function() VignetteGui.Parent = game:GetService("CoreGui") end)
			if not VignetteGui.Parent then
				pcall(function()
					VignetteGui.Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui")
				end)
			end
			local function edge(name, rot)
				local f = Instance.new("Frame")
				f.Name = name
				f.BorderSizePixel = 0
				f.BackgroundColor3 = Color3.new(0, 0, 0)
				f.Parent = VignetteGui
				local g = Instance.new("UIGradient")
				g.Rotation = rot
				g.Parent = f
				return f
			end
			edge("Top", 90)
			edge("Bottom", 270)
			edge("Left", 0)
			edge("Right", 180)
		end
		local strength = math.clamp((ConfigState.VignetteStrength or 50) / 100, 0, 1)
		local baseT = math.clamp((ConfigState.VignetteTransp or 40) / 100, 0, 1)
		local edgeAlpha = math.clamp(strength * (1 - baseT * 0.85), 0.05, 0.95)
		local col = ConfigState.VignetteColor or Color3.new(0, 0, 0)
		local bandH = 0.12 + strength * 0.28
		local bandW = 0.10 + strength * 0.22
		local layout = {
			Top = { UDim2.new(1, 0, bandH, 0), UDim2.new(0, 0, 0, 0) },
			Bottom = { UDim2.new(1, 0, bandH, 0), UDim2.new(0, 0, 1 - bandH, 0) },
			Left = { UDim2.new(bandW, 0, 1, 0), UDim2.new(0, 0, 0, 0) },
			Right = { UDim2.new(bandW, 0, 1, 0), UDim2.new(1 - bandW, 0, 0, 0) },
		}
		for name, geom in pairs(layout) do
			local f = VignetteGui:FindFirstChild(name)
			if f then
				f.Size = geom[1]
				f.Position = geom[2]
				f.BackgroundColor3 = col
				f.BackgroundTransparency = 0
				local g = f:FindFirstChildOfClass("UIGradient")
				if g then
					g.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1 - edgeAlpha),
						NumberSequenceKeypoint.new(0.5, 1 - edgeAlpha * 0.4),
						NumberSequenceKeypoint.new(1, 1),
					})
				end
				f.Visible = true
			end
		end

		local legacy = VignetteGui:FindFirstChild("Vig")
		if legacy then legacy.Visible = false end
		VignetteGui.Enabled = true
	else
		if VignetteGui then VignetteGui.Enabled = false end
	end
end

local FogAppliedOnce = FogAppliedOnce or false
local StashedAtmospheres = StashedAtmospheres or {}
local function UpdateEverywhereFog()
	if ConfigState.FogEnabled then
		local opacity = math.clamp((ConfigState.FogTransparency or 70) / 100, 0, 1)
		local heightPct = math.clamp((ConfigState.FogHeight or 60) / 100, 0, 1)
		local col = ConfigState.FogColor or Color3.fromRGB(155, 165, 180)
		local decay = Color3.new(
			math.clamp(col.R * 0.4, 0, 1),
			math.clamp(col.G * 0.4, 0, 1),
			math.clamp(col.B * 0.45, 0, 1)
		)

		local fogEnd = math.clamp(tonumber(ConfigState.FogEndDist) or 200, 20, 600)
		local distFactor = 1 - math.clamp((fogEnd - 20) / 580, 0, 1)


		pcall(function()
			Lighting.FogColor = col
			Lighting.FogStart = math.clamp(fogEnd * 0.05, 0, fogEnd * 0.3)
			Lighting.FogEnd = fogEnd
		end)
		FogAppliedOnce = true

		local atm = Lighting:FindFirstChild("InksenseEverywhereAtmosphere")
		if not atm or not atm.Parent then
			atm = Instance.new("Atmosphere")
			atm.Name = "InksenseEverywhereAtmosphere"
			atm.Parent = Lighting
		end

		local dens = math.clamp(0.08 + opacity * 0.55 + distFactor * 0.4, 0.05, 0.99)

		local haze = math.clamp(heightPct * 12, 0, 12)
		local offset = math.clamp(heightPct * 0.9, 0, 1)
		pcall(function()
			atm.Density = dens
			atm.Haze = haze
			atm.Color = col
			atm.Decay = decay
			atm.Glare = math.clamp(opacity * 0.15, 0, 0.35)
			atm.Offset = offset
		end)

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("Atmosphere") and child ~= atm then
				if StashedAtmospheres[child] == nil then
					StashedAtmospheres[child] = {
						Density = child.Density,
						Haze = child.Haze,
						Glare = child.Glare,
						Offset = child.Offset,
						Color = child.Color,
						Decay = child.Decay,
					}
				end
				pcall(function()
					child.Density = 0
					child.Haze = 0
					child.Glare = 0
					child.Offset = 0
				end)
			end
		end
	else
		if FogAppliedOnce then
			pcall(function()
				if OriginalLightingSettings then
					Lighting.FogStart = OriginalLightingSettings.FogStart or 0
					Lighting.FogEnd = OriginalLightingSettings.FogEnd or 100000
					Lighting.FogColor = OriginalLightingSettings.FogColor or Color3.fromRGB(192, 192, 192)
				else
					Lighting.FogStart = 0
					Lighting.FogEnd = 100000
				end
			end)
			FogAppliedOnce = false
		end
		for child, snap in pairs(StashedAtmospheres) do
			if child and child.Parent then
				pcall(function()
					child.Density = snap.Density
					child.Haze = snap.Haze
					child.Glare = snap.Glare
				end)
			end
		end
		StashedAtmospheres = {}
		local atm = Lighting:FindFirstChild("InksenseEverywhereAtmosphere")
		if atm then pcall(function() atm:Destroy() end) end
	end
end

local function UpdateCustomParticles(dt)
	if not ScriptActive then return end
	dt = math.clamp(tonumber(dt) or (1/60), 0.001, 0.1)
	if not ConfigState.RainEnabled and not ConfigState.SnowEnabled then

		if #Local3DParticles > 0 then
			for _, data in ipairs(Local3DParticles) do
				if data.Obj then pcall(function() data.Obj:Destroy() end) end
			end
			Local3DParticles = {}
		end
		local folder = workspace:FindFirstChild("Inksense3DClientWeather")
		if folder then pcall(function() folder:Destroy() end) end
		Local3DWeatherFolder = nil
		return
	end
	local folder = GetLocalWeatherFolder()
	local cam = workspace.CurrentCamera
	local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	local centerPos = (root and root.Position) or (cam and cam.CFrame.Position)
	if not folder or not centerPos then return end
	local maxCount = 0
	if ConfigState.RainEnabled then maxCount = maxCount + ConfigState.RainAmount end
	if ConfigState.SnowEnabled then maxCount = maxCount + ConfigState.SnowAmount end

	if ConfigState.RainEnabled and #Local3DParticles < maxCount then
		for i = 1, 4 do
			local p = Instance.new("Part", folder) p.Anchored = true; p.CanCollide = false; p.CastShadow = false
			p.Position = centerPos + Vector3.new(math.random(-120, 120), math.random(35, 65), math.random(-120, 120))
			table.insert(Local3DParticles, {Obj = p, IsSnow = false, FallSpeed = (ConfigState.RainSpeed or 110) / 40})
		end
	end
	if ConfigState.SnowEnabled and #Local3DParticles < maxCount then
		for i = 1, 2 do
			local p = Instance.new("Part", folder) p.Shape = Enum.PartType.Ball; p.Anchored = true; p.CanCollide = false; p.CastShadow = false
			p.Position = centerPos + Vector3.new(math.random(-120, 120), math.random(35, 65), math.random(-120, 120))
			table.insert(Local3DParticles, {Obj = p, IsSnow = true, FallSpeed = (ConfigState.SnowSpeed or 35) / 40, Drift = math.random(-20, 20) / 100})
		end
	end

	local glowMultiplier = (ConfigState.GlowIntensity / 100)
	for i = #Local3DParticles, 1, -1 do
		local data = Local3DParticles[i]
		if data.Obj and data.Obj.Parent then

			if data.IsSnow then
				data.FallSpeed = (ConfigState.SnowSpeed or 35) / 40
				data.Obj.Size = Vector3.new(ConfigState.SnowSize * 0.1, ConfigState.SnowSize * 0.1, ConfigState.SnowSize * 0.1)
				if ConfigState.SnowGlow then
					data.Obj.Material = Enum.Material.Neon
					data.Obj.Color = ConfigState.SnowGlowColor
					data.Obj.Transparency = math.clamp((ConfigState.SnowTransparency / 100) * (1 - glowMultiplier * 0.5), 0, 1)
				else
					data.Obj.Material = Enum.Material.SmoothPlastic
					data.Obj.Color = ConfigState.SnowColor
					data.Obj.Transparency = ConfigState.SnowTransparency / 100
				end
				data.Obj.Position = data.Obj.Position - Vector3.new((data.Drift or 0) * dt * 60, data.FallSpeed * dt * 60, 0)
			else
				data.FallSpeed = (ConfigState.RainSpeed or 110) / 40
				data.Obj.Size = Vector3.new(0.04, ConfigState.RainSize * 0.18, 0.04)
				if ConfigState.RainGlow then
					data.Obj.Material = Enum.Material.Neon
					data.Obj.Color = ConfigState.RainGlowColor
					data.Obj.Transparency = math.clamp((ConfigState.RainTransparency / 100) * (1 - glowMultiplier * 0.5), 0, 1)
				else
					data.Obj.Material = Enum.Material.Glass
					data.Obj.Color = ConfigState.RainColor
					data.Obj.Transparency = ConfigState.RainTransparency / 100
				end
				data.Obj.Position = data.Obj.Position - Vector3.new(0, data.FallSpeed * dt * 60, 0)
			end
			if data.Obj.Position.Y < centerPos.Y - 25 or (centerPos - data.Obj.Position).Magnitude > 160 then
				data.Obj:Destroy()
				table.remove(Local3DParticles, i)
			end
		else
			table.remove(Local3DParticles, i)
		end
	end
end

TrackThread(task.spawn(function()
	while ScriptActive and task.wait(2) do
		if not ScriptActive then break end
		if ConfigState.WorldChangerEnabled then
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("BasePart") and not obj:IsDescendantOf(LocalPlayer.Character) and not obj:IsDescendantOf(GetLocalWeatherFolder()) then
					if not SavedWorldStates[obj] then SavedWorldStates[obj] = {Color = obj.Color, Material = obj.Material} end
					obj.Color = ConfigState.WorldColor; obj.Material = ConfigState.WorldMaterial
				end
			end
		else
			if next(SavedWorldStates) ~= nil then
				for obj, state in pairs(SavedWorldStates) do if obj and obj.Parent then obj.Color = state.Color; obj.Material = state.Material end end
				SavedWorldStates = {}
			end
		end
	end
end))

pcall(function()
	pcall(function() RunService:UnbindFromRenderStep("InksenseFog") end)
	pcall(function() RunService:UnbindFromRenderStep("InksenseFogLate") end)
	RunService:BindToRenderStep("InksenseFog", Enum.RenderPriority.Last.Value, function()
		if ScriptActive then pcall(UpdateEverywhereFog) end
	end)
end)
TrackConn(RunService.RenderStepped:Connect(function(dt)
	if not ScriptActive then return end
	UpdateColorCorrection(); UpdateCustomParticles(dt); pcall(UpdateVignette); pcall(UpdateEverywhereFog)
	if ConfigState.Fullbright then
		Lighting.Ambient = ConfigState.FullbrightColor; Lighting.OutdoorAmbient = ConfigState.FullbrightColor; Lighting.ClockTime = 14
	elseif ConfigState.NightMode then
		local factor = (101 - ConfigState.NightInt) / 100
		local blendedNight = Color3.new(ConfigState.NightColor.R * factor, ConfigState.NightColor.G * factor, ConfigState.NightColor.B * factor)
		Lighting.Ambient = blendedNight; Lighting.OutdoorAmbient = blendedNight; Lighting.ClockTime = 0
	elseif ConfigState.LightingEnabled then
		Lighting.Ambient = ConfigState.LightingColor; Lighting.OutdoorAmbient = ConfigState.LightingColor; Lighting.ClockTime = 14
	else
		Lighting.Ambient = OriginalLightingSettings.Ambient; Lighting.OutdoorAmbient = OriginalLightingSettings.OutdoorAmbient; Lighting.ClockTime = OriginalLightingSettings.ClockTime
	end
	if ConfigState.SunlightEnabled then Lighting.ColorShift_Top = ConfigState.SunlightColor
	else Lighting.ColorShift_Top = OriginalLightingSettings.ColorShift_Top end

	local cam = workspace.CurrentCamera
	if cam then
		if ConfigState.FOVEnabled then
			cam.FieldOfView = math.clamp(ConfigState.FOVValue or 70, 1, 120)
		end
		if ConfigState.CameraNoclip then

			pcall(function()
				LocalPlayer.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
				cam.CameraType = Enum.CameraType.Custom
			end)
		else
			pcall(function()
				LocalPlayer.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Zoom
			end)
		end
	end

	if ConfigState.UnlockMaxZoom then
		pcall(function()
			LocalPlayer.CameraMaxZoomDistance = ConfigState.MaxZoomDistance or 400
		end)
	end
end))


pcall(function() RunService:UnbindFromRenderStep("InksenseFogLate") end)
RunService:BindToRenderStep("InksenseFogLate", Enum.RenderPriority.Last.Value, function()
	if not ScriptActive then return end
	pcall(UpdateEverywhereFog)
end)


local Window = Library.new()
local VisualsTab = Window:AddTab("Visuals", "Visuals")
local PlayerListTab = Window:AddTab("Player List", "Player")

local PlayerTab = VisualsTab
local RebellTab = Window:AddTab("Rebell", "Rebell")
local MiscTab = Window:AddTab("Misc", "Misc")
local SettingsTab = Window:AddTab("Settings", "Settings")
local ConfigsTab = Window:AddTab("Configs", "Configs")
local GamesTab = Window:AddTab("Games", "Games")

local WorldGroup = VisualsTab:AddGroupbox("WORLD & LOCAL PLAYER", "Right")
Create("TextLabel", { Size = UDim2.new(1, -12, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "  MATERIAL", ZIndex = 19, Parent = WorldGroup._scroll })
WorldGroup:AddCheckbox("Material Changer", false, function(state) ConfigState.WorldChangerEnabled = state end, { Default = ConfigState.WorldColor, Callback = function(c) ConfigState.WorldColor = c end })
local materialNames = {"Plastic", "Wood", "Slate", "Neon", "Glass", "ForceField", "Foil", "Brick", "SmoothPlastic", "Marble", "Ice", "Granite", "Grass", "Sand", "Fabric", "Pebble", "Cobblestone", "Concrete", "Rust", "DiamondPlate", "Metal", "WoodPlanks", "CorrodedMetal", "Carpet", "CeramicTiles", "Mud", "Snow", "Rock", "Roofing", "Rubber"}
WorldGroup:AddDropdown("World material", materialNames, "Plastic", function(s)
	local ok, mat = pcall(function() return Enum.Material[s] end)
	ConfigState.WorldMaterial = (ok and mat) or Enum.Material.Plastic
end)
Create("TextLabel", { Size = UDim2.new(1, -12, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "  LIGHTING", ZIndex = 19, Parent = WorldGroup._scroll })
WorldGroup:AddCheckbox("Ambient", false, function(state) ConfigState.LightingEnabled = state end, { Default = ConfigState.LightingColor, Callback = function(c) ConfigState.LightingColor = c end })
WorldGroup:AddCheckbox("Sunlight", false, function(state) ConfigState.SunlightEnabled = state end, { Default = ConfigState.SunlightColor, Callback = function(c) ConfigState.SunlightColor = c end })
WorldGroup:AddSlider("Ambience Exposure", -100, 100, 0, "%", function(v) ConfigState.ExposureValue = v end)
WorldGroup:AddSlider("Ambience Contrast", -100, 100, 0, "%", function(v) ConfigState.ContrastValue = v end)
WorldGroup:AddSlider("Ambience Saturation", -100, 100, 0, "%", function(v) ConfigState.SaturationValue = v end)
WorldGroup:AddCheckbox("Tint Color", false, function(state) ConfigState.TintEnabled = state end, { Default = ConfigState.TintColor, Callback = function(c) ConfigState.TintColor = c end })
WorldGroup:AddCheckbox("Fullbright", false, function(state) ConfigState.Fullbright = state end, { Default = ConfigState.FullbrightColor, Callback = function(c) ConfigState.FullbrightColor = c end })
WorldGroup:AddCheckbox("Night Mode", false, function(state) ConfigState.NightMode = state end, { Default = ConfigState.NightColor, Callback = function(c) ConfigState.NightColor = c end })
WorldGroup:AddSlider("Night Intensity", 1, 100, 80, "%", function(v) ConfigState.NightInt = v end)

Create("TextLabel", { Size = UDim2.new(1, -12, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "  FOG", ZIndex = 19, Parent = WorldGroup._scroll })
WorldGroup:AddCheckbox("Fog", false, function(state)
	ConfigState.FogEnabled = state
	pcall(UpdateEverywhereFog)
end, { Default = ConfigState.FogColor, Callback = function(c)
	ConfigState.FogColor = c
	pcall(UpdateEverywhereFog)
end })
WorldGroup:AddSlider("Fog Opacity", 5, 100, 70, "%", function(v)
	ConfigState.FogTransparency = v
	pcall(UpdateEverywhereFog)
end)
WorldGroup:AddSlider("Fog Height", 1, 100, 60, "%", function(v)
	ConfigState.FogHeight = v
	pcall(UpdateEverywhereFog)
end)
WorldGroup:AddSlider("Fog Distance", 20, 600, 200, "st", function(v)
	ConfigState.FogEndDist = v
	pcall(UpdateEverywhereFog)
end)
Create("TextLabel", { Size = UDim2.new(1, -12, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "  SCREEN", ZIndex = 19, Parent = WorldGroup._scroll })
WorldGroup:AddCheckbox("Vignette", false, function(state) ConfigState.VignetteEnabled = state; pcall(UpdateVignette) end, { Default = ConfigState.VignetteColor, Callback = function(c) ConfigState.VignetteColor = c; pcall(UpdateVignette) end })
WorldGroup:AddSlider("Vignette Strength", 0, 100, 50, "%", function(v) ConfigState.VignetteStrength = v; pcall(UpdateVignette) end)
WorldGroup:AddSlider("Vignette Transparency", 0, 100, 40, "%", function(v) ConfigState.VignetteTransp = v; pcall(UpdateVignette) end)
Create("TextLabel", { Size = UDim2.new(1, -12, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "  CAMERA", ZIndex = 19, Parent = WorldGroup._scroll })
WorldGroup:AddCheckbox("FOV Override", false, function(state) ConfigState.FOVEnabled = state end)
WorldGroup:AddSlider("FOV", 1, 120, 70, "°", function(v) ConfigState.FOVValue = v end)
WorldGroup:AddCheckbox("Unlock Max Zoom", false, function(state) ConfigState.UnlockMaxZoom = state end)
WorldGroup:AddSlider("Max Zoom Distance", 50, 2000, 400, "st", function(v) ConfigState.MaxZoomDistance = v end)
WorldGroup:AddCheckbox("Camera Noclip", false, function(state) ConfigState.CameraNoclip = state end)
Create("TextLabel", { Size = UDim2.new(1, -12, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "  RAIN", ZIndex = 19, Parent = WorldGroup._scroll })
WorldGroup:AddCheckbox("Rain System", false, function(state)
	ConfigState.RainEnabled = state
	if not state then
		for i = #Local3DParticles, 1, -1 do
			local d = Local3DParticles[i]
			if d and not d.IsSnow then
				if d.Obj then pcall(function() d.Obj:Destroy() end) end
				table.remove(Local3DParticles, i)
			end
		end
	end
end, { Default = ConfigState.RainColor, Callback = function(c) ConfigState.RainColor = c end })
WorldGroup:AddSlider("Rain Amount", 10, 500, 250, "x", function(v) ConfigState.RainAmount = v end)
WorldGroup:AddSlider("Rain Size", 1, 100, 12, "%", function(v) ConfigState.RainSize = v end)
WorldGroup:AddSlider("Rain Speed", 10, 300, 110, "", function(v) ConfigState.RainSpeed = v end)
WorldGroup:AddSlider("Rain Transparency", 0, 100, 30, "%", function(v) ConfigState.RainTransparency = v end)
WorldGroup:AddCheckbox("Rain Glow Effect", false, function(state) ConfigState.RainGlow = state end, { Default = ConfigState.RainGlowColor, Callback = function(c) ConfigState.RainGlowColor = c end })
Create("TextLabel", { Size = UDim2.new(1, -12, 0, 14), BackgroundTransparency = 1, Font = GUI_FONT_BOLD, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.UIAccent, Text = "  SNOW", ZIndex = 19, Parent = WorldGroup._scroll })
WorldGroup:AddCheckbox("Snow System", false, function(state)
	ConfigState.SnowEnabled = state
	if not state then
		for i = #Local3DParticles, 1, -1 do
			local d = Local3DParticles[i]
			if d and d.IsSnow then
				if d.Obj then pcall(function() d.Obj:Destroy() end) end
				table.remove(Local3DParticles, i)
			end
		end
	end
end, { Default = ConfigState.SnowColor, Callback = function(c) ConfigState.SnowColor = c end })
WorldGroup:AddSlider("Snow Amount", 10, 500, 180, "x", function(v) ConfigState.SnowAmount = v end)
WorldGroup:AddSlider("Snow Size", 1, 100, 12, "%", function(v) ConfigState.SnowSize = v end)
WorldGroup:AddSlider("Snow Speed", 5, 150, 35, "", function(v) ConfigState.SnowSpeed = v end)
WorldGroup:AddSlider("Snow Transparency", 0, 100, 15, "%", function(v) ConfigState.SnowTransparency = v end)
WorldGroup:AddCheckbox("Snow Glow Effect", false, function(state) ConfigState.SnowGlow = state end, { Default = ConfigState.SnowGlowColor, Callback = function(c) ConfigState.SnowGlowColor = c end })
WorldGroup:AddSlider("Glow Brightness", 0, 100, 50, "%", function(v) ConfigState.GlowIntensity = v end)
WorldGroup:AddButton("Remove all effects", function()
	ConfigState.FogEnabled = false
	ConfigState.RainEnabled = false
	ConfigState.SnowEnabled = false
	ConfigState.RainGlow = false
	ConfigState.SnowGlow = false
	ConfigState.WorldChangerEnabled = false
	ConfigState.Fullbright = false
	ConfigState.NightMode = false
	ConfigState.LightingEnabled = false
	ConfigState.SunlightEnabled = false
	ConfigState.ExposureValue = 0
	ConfigState.ContrastValue = 0

	UpdateEverywhereFog()
	UpdateColorCorrection()
	for _, pData in ipairs(Local3DParticles) do if pData.Obj then pcall(function() pData.Obj:Destroy() end) end end
	Local3DParticles = {}
	local folder = workspace:FindFirstChild("Inksense3DClientWeather")
	if folder then pcall(function() folder:Destroy() end) end
	Local3DWeatherFolder = nil
	local namedAtm = Lighting:FindFirstChild("InksenseEverywhereAtmosphere")
	if namedAtm then pcall(function() namedAtm:Destroy() end) end
	local cc = Lighting:FindFirstChild("InksenseWorldColorCorrection")
	if cc then pcall(function() cc:Destroy() end) end

	if OriginalAtmosphere and OriginalAtmosphere.Parent and OriginalAtmosphereData then
		OriginalAtmosphere.Density = OriginalAtmosphereData.Density
		OriginalAtmosphere.Haze = OriginalAtmosphereData.Haze
		OriginalAtmosphere.Color = OriginalAtmosphereData.Color
		OriginalAtmosphere.Decay = OriginalAtmosphereData.Decay
		OriginalAtmosphere.Glare = OriginalAtmosphereData.Glare
		if OriginalAtmosphereData.Offset ~= nil then
			pcall(function() OriginalAtmosphere.Offset = OriginalAtmosphereData.Offset end)
		end
	end
	FogUsingOriginal = false

	if next(SavedWorldStates) ~= nil then
		for obj, state in pairs(SavedWorldStates) do
			if obj and obj.Parent then
				pcall(function() obj.Color = state.Color; obj.Material = state.Material end)
			end
		end
		SavedWorldStates = {}
	end
	Lighting.Ambient = OriginalLightingSettings.Ambient
	Lighting.OutdoorAmbient = OriginalLightingSettings.OutdoorAmbient
	Lighting.ClockTime = OriginalLightingSettings.ClockTime
	Lighting.ColorShift_Top = OriginalLightingSettings.ColorShift_Top
	Lighting.FogStart = OriginalLightingSettings.FogStart
	Lighting.FogEnd = OriginalLightingSettings.FogEnd
	Lighting.FogColor = OriginalLightingSettings.FogColor
	FogAppliedOnce = false
end)

local BindPicker = Window.BindPicker

local function ESPColorRow(scroll, label, defaultColor, callback)
	local row = Create("Frame", { Size = UDim2.new(1, -8, 0, 14), BackgroundTransparency = 1, ZIndex = 19, Parent = scroll })
	Create("TextLabel", { Size = UDim2.new(1, -26, 1, 0), Position = UDim2.new(0, 2, 0, 0), BackgroundTransparency = 1, Font = GUI_FONT, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = label, ZIndex = 21, Parent = row })
	local cOuter = Create("Frame", { Size = UDim2.fromOffset(14, 7), Position = UDim2.new(1, -18, 0.5, -3), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(0,0,0), ZIndex = 21, Parent = row })
	local cBtn = Create("TextButton", { Size = UDim2.new(1,0,1,0), BackgroundColor3 = defaultColor, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 22, Parent = cOuter })
	BindPicker(cBtn, defaultColor, function(col, trans) cBtn.BackgroundColor3 = col; cBtn.BackgroundTransparency = trans; if callback then callback(col, trans) end end)
	return cBtn
end

local function ESPSectionLabel(scroll, text)
	Create("TextLabel", {
		Size = UDim2.new(1, -12, 0, 14),
		BackgroundTransparency = 1,
		Font = GUI_FONT_BOLD,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.UIAccent,
		Text = "  " .. text,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 19,
		Parent = scroll
	})
end

local function ESPDivider(scroll)
	Create("Frame", { Size = UDim2.new(1, -8, 0, 1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 19, Parent = scroll })
end


local function AutoStackTextLabels(pool, enabled)
	if not enabled or not pool then return end
	local labels = { pool.nick, pool.nickHP, pool.dist, pool.tool, pool.state, pool.rig }
	local active = {}
	for _, label in ipairs(labels) do
		if label and label.Visible then
			table.insert(active, label)
		end
	end
	table.sort(active, function(a, b) return a.AbsolutePosition.Y < b.AbsolutePosition.Y end)
	local placed = {}
	for _, label in ipairs(active) do
		local pos = label.Position
		local x, y = pos.X.Offset, pos.Y.Offset
		local w, h = label.AbsoluteSize.X, math.max(14, label.AbsoluteSize.Y)
		local attempts = 0
		local moved = true
		while moved and attempts < 8 do
			moved = false; attempts += 1
			for _, other in ipairs(placed) do
				local ox, oy = other.x, other.y
				local overlapX = x < ox + other.w and x + w > ox
				local overlapY = y < oy + other.h + 2 and y + h + 2 > oy
				if overlapX and overlapY then y = oy + other.h + 2; moved = true end
			end
		end
		label.Position = UDim2.fromOffset(x, y)
		table.insert(placed, {x=x, y=y, w=w, h=h})
	end
end

local playerESP = PlayerTab:AddGroupbox("Player ESP", "Left")
local espScroll = playerESP._scroll

playerESP:AddCheckbox("Enable Player ESP", false, function(v) ConfigState.ESP_Master = v end)
playerESP:AddSlider("ESP Text Scale", 50, 200, 100, "%", function(v) ConfigState.ESP_TextScale = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "2D BOX")
playerESP:AddCheckbox("Enable 2D Box", false, function(v) ConfigState.ESP_Box2D = v end)
playerESP:AddDropdown("Box Mode", {"Full", "Bounding Full", "Corner Default", "Corner Bounding"}, "Bounding Full", function(v)
	ConfigState.ESP_Box2DStyle = v
	ConfigState.ESP_CornerBoxEnabled = (v == "Corner Default" or v == "Corner Bounding")
	ConfigState.ESP_CornerBoxType = (v == "Corner Bounding") and "Bounding" or "Default"
end)
playerESP:AddSlider("Thickness", 1, 6, 1, "px", function(v) ConfigState.ESP_Box2DThick = v end)
playerESP:AddSlider("Corner Length", 10, 60, 28, "%", function(v) ConfigState.ESP_Box2DCornerLen = v end)
playerESP:AddSlider("Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_Box2DTransp = v / 100 end)
playerESP:AddSlider("Roundness", 0, 10, 0, "px", function(v) ConfigState.ESP_Box2DRoundness = v end)
playerESP:AddSlider("Width Offset", -50, 50, 0, "px", function(v) ConfigState.ESP_Box2DWidthOffset = v end)
playerESP:AddSlider("Height Offset", -50, 50, 0, "px", function(v) ConfigState.ESP_Box2DHeightOffset = v end)
ESPColorRow(espScroll, "Box Color", ConfigState.ESP_Box2DColor, function(c) ConfigState.ESP_Box2DColor = c end)
playerESP:AddCheckbox("Gradient Box", ConfigState.ESP_Box2DGradient, function(v) ConfigState.ESP_Box2DGradient = v end)
playerESP:AddDropdown("Gradient Mode", {"Clockwise", "Counter Clockwise", "Horizontal", "Vertical", "Diagonal Down", "Diagonal Up"}, ConfigState.ESP_Box2DGradientMode or "Clockwise", function(v) ConfigState.ESP_Box2DGradientMode = v end)
ESPColorRow(espScroll, "Gradient Color 1", ConfigState.ESP_Box2DGradientColor1, function(c) ConfigState.ESP_Box2DGradientColor1 = c end)
ESPColorRow(espScroll, "Gradient Color 2", ConfigState.ESP_Box2DGradientColor2, function(c) ConfigState.ESP_Box2DGradientColor2 = c end)
ESPColorRow(espScroll, "Gradient Color 3", ConfigState.ESP_Box2DGradientColor3, function(c) ConfigState.ESP_Box2DGradientColor3 = c end)
ESPColorRow(espScroll, "Gradient Color 4", ConfigState.ESP_Box2DGradientColor4, function(c) ConfigState.ESP_Box2DGradientColor4 = c end)
playerESP:AddCheckbox("Outline", true, function(v) ConfigState.ESP_Box2DOutline = v end)
ESPColorRow(espScroll, "Outline Color", ConfigState.ESP_Box2DOutlineColor, function(c) ConfigState.ESP_Box2DOutlineColor = c end)
playerESP:AddDropdown("Outline Mode", {"Outside", "Inside", "Both"}, "Both", function(v)
	ConfigState.ESP_Box2DOutlineMode = v
	ConfigState.ESP_Box2DOutlineSides = (v == "Outside" and 1) or (v == "Inside" and 0) or 2
end)
playerESP:AddSlider("Outline Thickness", 1, 5, 1, "px", function(v) ConfigState.ESP_Box2DOutlineThick = v end)
playerESP:AddSlider("Outline Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_Box2DOutlineTransp = v / 100 end)
playerESP:AddCheckbox("Fill", false, function(v) ConfigState.ESP_Box2DFill = v end)
ESPColorRow(espScroll, "Fill Color", ConfigState.ESP_Box2DFillColor, function(c) ConfigState.ESP_Box2DFillColor = c end)
playerESP:AddSlider("Fill Transparency", 0, 100, 80, "%", function(v) ConfigState.ESP_Box2DFillTransp = v / 100 end)
playerESP:AddCheckbox("Rainbow 2D Box", false, function(v) ConfigState.ESP_Box2DRainbow = v end)
playerESP:AddSlider("Rainbow Speed", 1, 100, 50, "%", function(v) ConfigState.ESP_Box2DRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "NICKNAME")
playerESP:AddCheckbox("Enable Nickname", false, function(v) ConfigState.ESP_Nick = v end)
playerESP:AddCheckbox("Show Username", true, function(v) ConfigState.ESP_NickUsername = v end)
playerESP:AddCheckbox("Show Display Name", false, function(v) ConfigState.ESP_NickDisplay = v end)
playerESP:AddSlider("Nick Text Size", 8, 48, 14, "px", function(v) ConfigState.ESP_NickSize = v end)
playerESP:AddDropdown("Nick Position", {"Top","Bottom","Left","Right"}, "Top", function(v) ConfigState.ESP_NickPos = v end)
playerESP:AddCheckbox("Show HP in Nickname", false, function(v) ConfigState.ESP_NickShowHP = v end)
playerESP:AddCheckbox("HP Chip Background", false, function(v) ConfigState.ESP_NickHPChip = v end)
playerESP:AddCheckbox("HP Chip Outline", true, function(v) ConfigState.ESP_NickHPChipOutline = v end)
playerESP:AddDropdown("HP Chip Outline Mode", {"Outside", "Inside", "Both"}, "Outside", function(v) ConfigState.ESP_NickHPChipOutlineMode = v end)
playerESP:AddSlider("HP Chip Outline Thick", 1, 4, 1, "px", function(v) ConfigState.ESP_NickHPChipOutlineThick = v end)
playerESP:AddSlider("HP Chip Roundness", 0, 12, 4, "px", function(v) ConfigState.ESP_NickHPChipRound = v end)
playerESP:AddSlider("HP Chip Transparency", 0, 100, 25, "%", function(v) ConfigState.ESP_NickHPChipTransp = v / 100 end)
playerESP:AddSlider("Nick Offset X", -100, 100, 0, "px", function(v) ConfigState.ESP_NickOffsetX = v end)
playerESP:AddSlider("Nick Offset Y", -100, 100, 0, "px", function(v) ConfigState.ESP_NickOffsetY = v end)
playerESP:AddSlider("Nick Max Distance", 50, 1000, 300, " st", function(v) ConfigState.ESP_NickMaxDist = v end)
playerESP:AddCheckbox("Nick Outline", true, function(v) ConfigState.ESP_NickOutline = v end)
ESPColorRow(espScroll, "Nickname Color", ConfigState.ESP_NickColor, function(c) ConfigState.ESP_NickColor = c end)
ESPColorRow(espScroll, "Outline Color", ConfigState.ESP_NickStrokeColor, function(c) ConfigState.ESP_NickStrokeColor = c end)
playerESP:AddCheckbox("Rainbow Nickname", false, function(v) ConfigState.ESP_NickRainbow = v end)
playerESP:AddSlider("Rainbow Speed Nick", 1, 100, 50, "%", function(v) ConfigState.ESP_NickRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "HEALTH BAR")
playerESP:AddCheckbox("Enable Health Bar", false, function(v) ConfigState.ESP_HBar = v end)
playerESP:AddDropdown("HB Position", {"Vertical Left","Vertical Right","Horizontal Top","Horizontal Bottom"}, "Vertical Left", function(v)
	ConfigState.ESP_HBarPos = v
	if v:find("Horizontal") then ConfigState.ESP_HBarOrient = "Horizontal"
	else ConfigState.ESP_HBarOrient = "Vertical" end
end)
playerESP:AddSlider("Bar Thickness", 1, 24, 4, "px", function(v) ConfigState.ESP_HBarThick = v end)
playerESP:AddSlider("Roundness", 0, 10, 0, "px", function(v) ConfigState.ESP_HBarRoundness = v end)
playerESP:AddSlider("HBar Offset X", -20, 20, 0, "px", function(v) ConfigState.ESP_HBarOffsetX = v end)
playerESP:AddSlider("HBar Offset Y", -30, 30, 0, "px", function(v) ConfigState.ESP_HBarOffsetY = v end)
playerESP:AddCheckbox("Show HP Number", false, function(v) ConfigState.ESP_HBarNumber = v end)
ESPColorRow(espScroll, "HP Number Color", ConfigState.ESP_HBarNumberColor, function(c) ConfigState.ESP_HBarNumberColor = c end)
playerESP:AddCheckbox("HP Number Outline", true, function(v) ConfigState.ESP_HBarNumberOutline = v end)
ESPColorRow(espScroll, "HP Number Outline Color", ConfigState.ESP_HBarNumberOutlineColor, function(c) ConfigState.ESP_HBarNumberOutlineColor = c end)
playerESP:AddSlider("HP Number Size", 8, 28, 11, "px", function(v) ConfigState.ESP_HBarNumberSize = v end)
ESPColorRow(espScroll, "Background Color", ConfigState.ESP_HBarBgColor, function(c) ConfigState.ESP_HBarBgColor = c end)
playerESP:AddSlider("BG Transparency", 0, 100, 55, "%", function(v) ConfigState.ESP_HBarBgTransp = v / 100 end)
playerESP:AddDropdown("HBar Color Mode", {"HealthBased", "PermanentGradient"}, "HealthBased", function(v) ConfigState.ESP_HBarMode = v end)
ESPColorRow(espScroll, "Low HP Color (mode A)", ConfigState.ESP_HBarColLow, function(c) ConfigState.ESP_HBarColLow = c end)
ESPColorRow(espScroll, "Mid HP Color (mode A)", ConfigState.ESP_HBarColMid, function(c) ConfigState.ESP_HBarColMid = c end)
ESPColorRow(espScroll, "Full HP Color (mode A)", ConfigState.ESP_HBarColHigh, function(c) ConfigState.ESP_HBarColHigh = c end)
ESPColorRow(espScroll, "Gradient Stop 1 (mode B)", ConfigState.ESP_HBarGrad1, function(c) ConfigState.ESP_HBarGrad1 = c end)
ESPColorRow(espScroll, "Gradient Stop 2 (mode B)", ConfigState.ESP_HBarGrad2, function(c) ConfigState.ESP_HBarGrad2 = c end)
ESPColorRow(espScroll, "Gradient Stop 3 (mode B)", ConfigState.ESP_HBarGrad3, function(c) ConfigState.ESP_HBarGrad3 = c end)
playerESP:AddDropdown("Gradient Direction", {"Vertical", "Horizontal"}, "Vertical", function(v) ConfigState.ESP_HBarGradDir = v end)
playerESP:AddCheckbox("Enable Outline", false, function(v) ConfigState.ESP_HBarOutline = v end)
ESPColorRow(espScroll, "Outline Color", ConfigState.ESP_HBarOutlineColor, function(c) ConfigState.ESP_HBarOutlineColor = c end)
playerESP:AddCheckbox("Bar Glow", false, function(v) ConfigState.ESP_HBarGlow = v; ConfigState.ESP_HBarShadow = v end)
ESPColorRow(espScroll, "Glow Color", ConfigState.ESP_HBarGlowColor or ConfigState.ESP_HBarShadowColor, function(c) ConfigState.ESP_HBarGlowColor = c; ConfigState.ESP_HBarShadowColor = c end)
playerESP:AddSlider("Glow Intensity", 1, 100, 50, "%", function(v) ConfigState.ESP_HBarGlowIntensity = v; ConfigState.ESP_HBarShadowIntensity = v end)
playerESP:AddSlider("Glow Transparency", 0, 100, 35, "%", function(v) ConfigState.ESP_HBarGlowTransp = v / 100 end)
playerESP:AddSlider("Outline Thickness", 1, 4, 1, "px", function(v) ConfigState.ESP_HBarOutlineThick = v end)
playerESP:AddCheckbox("Rainbow Health Bar", false, function(v) ConfigState.ESP_HBarRainbow = v end)
playerESP:AddSlider("Rainbow Speed HBar", 1, 100, 50, "%", function(v) ConfigState.ESP_HBarRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "DISTANCE")
playerESP:AddCheckbox("Enable Distance", false, function(v) ConfigState.ESP_Dist = v end)
playerESP:AddSlider("Dist Text Size", 8, 48, 12, "px", function(v) ConfigState.ESP_DistSize = v end)
playerESP:AddDropdown("Dist Position", {"Top","Bottom","Left","Right"}, "Bottom", function(v) ConfigState.ESP_DistPos = v end)
playerESP:AddSlider("Dist Offset X", -100, 100, 0, "px", function(v) ConfigState.ESP_DistOffsetX = v end)
playerESP:AddSlider("Dist Offset Y", -100, 100, 0, "px", function(v) ConfigState.ESP_DistOffsetY = v end)
playerESP:AddSlider("Dist Max Distance", 50, 1000, 500, " st", function(v) ConfigState.ESP_DistMaxDist = v end)
playerESP:AddDropdown("Dist Decimals", {"0","1","2"}, "0", function(v) ConfigState.ESP_DistDecimals = tonumber(v) end)
ESPColorRow(espScroll, "Distance Color", ConfigState.ESP_DistColor, function(c) ConfigState.ESP_DistColor = c end)
ESPColorRow(espScroll, "Outline Color", ConfigState.ESP_DistStrokeColor, function(c) ConfigState.ESP_DistStrokeColor = c end)
playerESP:AddCheckbox("Rainbow Distance", false, function(v) ConfigState.ESP_DistRainbow = v end)
playerESP:AddSlider("Rainbow Speed Dst", 1, 100, 50, "%", function(v) ConfigState.ESP_DistRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "SKELETON")
playerESP:AddCheckbox("Enable Skeleton", false, function(v) ConfigState.ESP_Skel = v end)
playerESP:AddCheckbox("Skeleton Head Circle", false, function(v) ConfigState.ESP_SkelHead = v end)
playerESP:AddSlider("Skel Head Size", 4, 48, 15, "px", function(v) ConfigState.ESP_SkelHeadSize = v end)
playerESP:AddSlider("Skel Thickness", 1, 5, 1, "px", function(v) ConfigState.ESP_SkelThick = v end)
playerESP:AddSlider("Skel Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_SkelTransp = v / 100 end)
ESPColorRow(espScroll, "Skeleton Color", ConfigState.ESP_SkelColor, function(c) ConfigState.ESP_SkelColor = c end)
playerESP:AddCheckbox("Rainbow Skeleton", false, function(v) ConfigState.ESP_SkelRainbow = v end)
playerESP:AddSlider("Rainbow Speed Skel", 1, 100, 50, "%", function(v) ConfigState.ESP_SkelRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "TRACERS")
playerESP:AddCheckbox("Enable Tracers", false, function(v) ConfigState.ESP_Tracer = v end)
playerESP:AddDropdown("Tracer Origin", {"Bottom","Center","Top"}, "Center", function(v) ConfigState.ESP_TracerOrigin = v end)
playerESP:AddSlider("Tracer Thickness", 1, 5, 1, "px", function(v) ConfigState.ESP_TracerThick = v end)
playerESP:AddSlider("Tracer Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_TracerTransp = v / 100 end)
playerESP:AddSlider("Tracer Max Dist", 50, 1000, 500, " st", function(v) ConfigState.ESP_TracerMaxDist = v end)
ESPColorRow(espScroll, "Tracer Color", ConfigState.ESP_TracerColor, function(c) ConfigState.ESP_TracerColor = c end)
playerESP:AddCheckbox("Rainbow Tracers", false, function(v) ConfigState.ESP_TracerRainbow = v end)
playerESP:AddSlider("Rainbow Speed Trc", 1, 100, 50, "%", function(v) ConfigState.ESP_TracerRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "HIGHLIGHT CHAMS")
playerESP:AddCheckbox("Enable Highlight", false, function(v) ConfigState.ESP_HLChams = v end)
playerESP:AddCheckbox("Fill Enabled", true, function(v) ConfigState.ESP_HLFillOn = v end)
ESPColorRow(espScroll, "Fill Color", ConfigState.ESP_HLFillColor, function(c) ConfigState.ESP_HLFillColor = c end)
playerESP:AddSlider("Fill Transparency", 0, 100, 70, "%", function(v) ConfigState.ESP_HLFillTransp = v / 100 end)
playerESP:AddCheckbox("Outline Enabled", true, function(v) ConfigState.ESP_HLOutOn = v; ConfigState.ESP_ChamsOutlineEnabled = v end)
ESPColorRow(espScroll, "Outline Color", ConfigState.ESP_HLOutColor, function(c) ConfigState.ESP_HLOutColor = c; ConfigState.ESP_ChamsOutlineColor = c end)
playerESP:AddSlider("Outline Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_HLOutTransp = v / 100; ConfigState.ESP_ChamsOutlineTransp = v / 100 end)
playerESP:AddCheckbox("Rainbow Highlight", false, function(v) ConfigState.ESP_HLRainbow = v end)
playerESP:AddSlider("Rainbow Speed HL", 1, 100, 50, "%", function(v) ConfigState.ESP_HLRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "ARROWS")
playerESP:AddCheckbox("Enable Arrows", false, function(v) ConfigState.ESP_Arrows = v end)
ESPColorRow(espScroll, "Arrow Color", ConfigState.ESP_ArrowColor, function(c) ConfigState.ESP_ArrowColor = c end)
playerESP:AddSlider("Arrow Size", 12, 96, 52, "px", function(v) ConfigState.ESP_ArrowSize = v end)
playerESP:AddSlider("Arrow Edge Padding", 10, 200, 60, "px", function(v) ConfigState.ESP_ArrowDist = v end)
playerESP:AddSlider("Arrow Max Distance", 50, 2000, 500, "st", function(v) ConfigState.ESP_ArrowMaxDist = v end)
playerESP:AddSlider("Arrow Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_ArrowTransp = v / 100 end)
playerESP:AddCheckbox("Rainbow Arrows", false, function(v) ConfigState.ESP_ArrowRainbow = v end)
playerESP:AddSlider("Rainbow Speed Arw", 1, 100, 50, "%", function(v) ConfigState.ESP_ArrowRainbowSpeed = v end)
playerESP:AddCheckbox("Arrow Blink", false, function(v) ConfigState.ESP_ArrowBlink = v end)
playerESP:AddSlider("Blink Speed", 1, 100, 50, "%", function(v) ConfigState.ESP_ArrowBlinkSpeed = v end)
playerESP:AddCheckbox("Arrow Outline", true, function(v) ConfigState.ESP_ArrowOutline = v end)
ESPColorRow(espScroll, "Arrow Outline Color", ConfigState.ESP_ArrowOutlineColor, function(c) ConfigState.ESP_ArrowOutlineColor = c end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "3D BOX")
playerESP:AddCheckbox("Enable 3D Box", false, function(v) ConfigState.ESP_Box3D = v end)
playerESP:AddCheckbox("3D Box Outline", false, function(v) ConfigState.ESP_Box3DOutline = v end)
ESPColorRow(espScroll, "3D Outline Color", ConfigState.ESP_Box3DOutlineColor, function(c) ConfigState.ESP_Box3DOutlineColor = c end)
playerESP:AddDropdown("3D Outline Mode", {"Outside", "Inside", "Both"}, "Both", function(v)
	ConfigState.ESP_Box3DOutlineMode = v
	ConfigState.ESP_Box3DOutlineSides = (v == "Outside" and 1) or (v == "Inside" and 0) or 2
end)
playerESP:AddSlider("3D Outline Thickness", 1, 5, 1, "px", function(v) ConfigState.ESP_Box3DOutlineThick = v end)
playerESP:AddSlider("3D Outline Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_Box3DOutlineTransp = v / 100 end)
playerESP:AddSlider("3D Thickness", 1, 6, 1, "px", function(v) ConfigState.ESP_Box3DThick = v end)
playerESP:AddSlider("3D Transparency", 0, 100, 0, "%", function(v) ConfigState.ESP_Box3DTransp = v / 100 end)
ESPColorRow(espScroll, "3D Box Color", ConfigState.ESP_Box3DColor, function(c) ConfigState.ESP_Box3DColor = c end)
playerESP:AddCheckbox("Fill 3D Box", false, function(v) ConfigState.ESP_Box3DFill = v end)
ESPColorRow(espScroll, "3D Fill Color", ConfigState.ESP_Box3DFillColor, function(c) ConfigState.ESP_Box3DFillColor = c end)
playerESP:AddSlider("3D Fill Transparency", 0, 100, 90, "%", function(v) ConfigState.ESP_Box3DFillTransp = v / 100 end)
playerESP:AddCheckbox("Rainbow 3D Box", false, function(v) ConfigState.ESP_Box3DRainbow = v end)
playerESP:AddSlider("Rainbow Speed 3D", 1, 100, 50, "%", function(v) ConfigState.ESP_Box3DRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "TOOL ESP")
playerESP:AddCheckbox("Enable Tool ESP", false, function(v) ConfigState.ESP_Tool = v end)
playerESP:AddSlider("Tool Text Size", 8, 18, 11, "px", function(v) ConfigState.ESP_ToolSize = v end)
playerESP:AddDropdown("Tool Position", {"Bottom","Top"}, "Bottom", function(v) ConfigState.ESP_ToolPos = v end)
ESPColorRow(espScroll, "Tool Color", ConfigState.ESP_ToolColor, function(c) ConfigState.ESP_ToolColor = c end)
ESPColorRow(espScroll, "Outline Color", ConfigState.ESP_ToolStrokeColor, function(c) ConfigState.ESP_ToolStrokeColor = c end)
playerESP:AddCheckbox("Rainbow Tool", false, function(v) ConfigState.ESP_ToolRainbow = v end)
playerESP:AddSlider("Rainbow Speed Tool", 1, 100, 50, "%", function(v) ConfigState.ESP_ToolRainbowSpeed = v end)
ESPDivider(espScroll)

ESPSectionLabel(espScroll, "MATERIAL CHAMS")
playerESP:AddCheckbox("Enable Mat Chams", false, function(v)
	ConfigState.ESP_MatChams = v
	if not v then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LocalPlayer and p.Character then
				for _, part in ipairs(p.Character:GetDescendants()) do
					if part:IsA("BasePart") then
						pcall(function()
							part.Material = part:GetAttribute("OrigMaterial") or Enum.Material.Plastic
							part.Color = part:GetAttribute("OrigColor") or Color3.new(1,1,1)
							part.Transparency = part:GetAttribute("OrigTransp") or 0
						end)
					end
				end
			end
		end
	end
end)

ConfigState.ESP_MatChamsMaterial = "ForceField"
playerESP:AddSlider("Mat Transparency", 0, 100, 50, "%", function(v) ConfigState.ESP_MatChamsTransp = v / 100 end)
ESPColorRow(espScroll, "Mat Chams Color", ConfigState.ESP_MatChamsColor, function(c) ConfigState.ESP_MatChamsColor = c end)
playerESP:AddCheckbox("Rainbow Mat Chams", false, function(v) ConfigState.ESP_MatChamsRainbow = v end)
playerESP:AddSlider("Rainbow Speed Mat", 1, 100, 50, "%", function(v) ConfigState.ESP_MatChamsRainbowSpeed = v end)
ESPDivider(espScroll)
ESPSectionLabel(espScroll, "PLAYER HIGHLIGHTS")
playerESP:AddCheckbox("Friend ESP", false, function(v) ConfigState.ESP_Friend = v end)
ESPColorRow(espScroll, "Friend Color", ConfigState.ESP_FriendColor, function(c) ConfigState.ESP_FriendColor = c end)

playerESP:AddCheckbox("Head Dot ESP", false, function(v) ConfigState.ESP_HeadDot = v end)
ESPColorRow(espScroll, "Head Dot Color", ConfigState.ESP_HeadDotColor, function(c) ConfigState.ESP_HeadDotColor = c end)
playerESP:AddSlider("Head Dot Size", 2, 20, 6, "px", function(v) ConfigState.ESP_HeadDotSize = v end)



playerESP:AddCheckbox("Player State ESP", false, function(v) ConfigState.ESP_State = v end)
ESPColorRow(espScroll, "State Color", ConfigState.ESP_StateColor, function(c) ConfigState.ESP_StateColor = c end)
playerESP:AddSlider("State Text Size", 8, 20, 10, "px", function(v) ConfigState.ESP_StateSize = v end)

playerESP:AddCheckbox("Rig Type ESP", false, function(v) ConfigState.ESP_Rig = v end)
ESPColorRow(espScroll, "Rig Color", ConfigState.ESP_RigColor, function(c) ConfigState.ESP_RigColor = c end)
playerESP:AddSlider("Rig Text Size", 8, 20, 10, "px", function(v) ConfigState.ESP_RigSize = v end)

ESPDivider(espScroll)

ESPSectionLabel(espScroll, "GLOBAL ESP FONT")
playerESP:AddDropdown("ESP Font (all text)", {"Code","SourceSans","SourceSansBold","Gotham","GothamBold","Arial","ArialBold","Ubuntu","Legacy","Roboto","RobotoMono"}, "Code", function(v) ConfigState.ESP_GlobalFont = v end)
ESPDivider(espScroll)
playerESP:AddCheckbox("Auto Stack Text ESP", true, function(v) ConfigState.ESP_TextAutoStack = v end)


local guardESP = PlayerTab:AddGroupbox("GUARD ESP", "Left")
local guardScroll = guardESP._scroll

guardESP:AddCheckbox("Enable Guard ESP", false, function(v) ConfigState.GuardESP_Master = v end)
guardESP:AddCheckbox("Player Guards (IsGuard)", true, function(v) ConfigState.GuardESP_IncludePlayers = v end)
guardESP:AddCheckbox("NPC Guards", true, function(v) ConfigState.GuardESP_IncludeNPCs = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "2D BOX")
guardESP:AddCheckbox("Enable 2D Box", false, function(v) ConfigState.GESP_Box2D = v end)
guardESP:AddDropdown("Box Mode", {"Full", "Bounding Full", "Corner Default", "Corner Bounding"}, "Bounding Full", function(v)
	ConfigState.GESP_Box2DStyle = v
	ConfigState.GESP_CornerBoxEnabled = (v == "Corner Default" or v == "Corner Bounding")
	ConfigState.GESP_CornerBoxType = (v == "Corner Bounding") and "Bounding" or "Default"
end)
guardESP:AddSlider("Thickness", 1, 6, 1, "px", function(v) ConfigState.GESP_Box2DThick = v end)
guardESP:AddSlider("Corner Length", 10, 60, 28, "%", function(v) ConfigState.GESP_Box2DCornerLen = v end)
guardESP:AddSlider("Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_Box2DTransp = v / 100 end)
guardESP:AddSlider("Roundness", 0, 10, 0, "px", function(v) ConfigState.GESP_Box2DRoundness = v end)
guardESP:AddSlider("Width Offset", -50, 50, 0, "px", function(v) ConfigState.GESP_Box2DWidthOffset = v end)
guardESP:AddSlider("Height Offset", -50, 50, 0, "px", function(v) ConfigState.GESP_Box2DHeightOffset = v end)
ESPColorRow(guardScroll, "Box Color", ConfigState.GESP_Box2DColor, function(c) ConfigState.GESP_Box2DColor = c end)
guardESP:AddCheckbox("Gradient Box", ConfigState.GESP_Box2DGradient, function(v) ConfigState.GESP_Box2DGradient = v end)
guardESP:AddDropdown("Gradient Mode", {"Clockwise", "Counter Clockwise", "Horizontal", "Vertical", "Diagonal Down", "Diagonal Up"}, ConfigState.GESP_Box2DGradientMode or "Clockwise", function(v) ConfigState.GESP_Box2DGradientMode = v end)
ESPColorRow(guardScroll, "Gradient Color 1", ConfigState.GESP_Box2DGradientColor1, function(c) ConfigState.GESP_Box2DGradientColor1 = c end)
ESPColorRow(guardScroll, "Gradient Color 2", ConfigState.GESP_Box2DGradientColor2, function(c) ConfigState.GESP_Box2DGradientColor2 = c end)
ESPColorRow(guardScroll, "Gradient Color 3", ConfigState.GESP_Box2DGradientColor3, function(c) ConfigState.GESP_Box2DGradientColor3 = c end)
ESPColorRow(guardScroll, "Gradient Color 4", ConfigState.GESP_Box2DGradientColor4, function(c) ConfigState.GESP_Box2DGradientColor4 = c end)
guardESP:AddCheckbox("Outline", true, function(v) ConfigState.GESP_Box2DOutline = v end)
ESPColorRow(guardScroll, "Outline Color", ConfigState.GESP_Box2DOutlineColor, function(c) ConfigState.GESP_Box2DOutlineColor = c end)
guardESP:AddDropdown("Outline Mode", {"Outside", "Inside", "Both"}, "Both", function(v)
	ConfigState.GESP_Box2DOutlineMode = v
	ConfigState.GESP_Box2DOutlineSides = (v == "Outside" and 1) or (v == "Inside" and 0) or 2
end)
guardESP:AddSlider("Outline Thickness", 1, 5, 1, "px", function(v) ConfigState.GESP_Box2DOutlineThick = v end)
guardESP:AddSlider("Outline Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_Box2DOutlineTransp = v / 100 end)
guardESP:AddCheckbox("Fill", false, function(v) ConfigState.GESP_Box2DFill = v end)
ESPColorRow(guardScroll, "Fill Color", ConfigState.GESP_Box2DFillColor, function(c) ConfigState.GESP_Box2DFillColor = c end)
guardESP:AddSlider("Fill Transparency", 0, 100, 80, "%", function(v) ConfigState.GESP_Box2DFillTransp = v / 100 end)
guardESP:AddCheckbox("Rainbow 2D Box", false, function(v) ConfigState.GESP_Box2DRainbow = v end)
guardESP:AddSlider("Rainbow Speed", 1, 100, 50, "%", function(v) ConfigState.GESP_Box2DRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "NICKNAME")
guardESP:AddCheckbox("Enable Nickname", false, function(v) ConfigState.GESP_Nick = v end)
guardESP:AddCheckbox("Show Username", true, function(v) ConfigState.GESP_NickUsername = v end)
guardESP:AddCheckbox("Show Display Name", false, function(v) ConfigState.GESP_NickDisplay = v end)
guardESP:AddSlider("Nick Text Size", 8, 48, 14, "px", function(v) ConfigState.GESP_NickSize = v end)
guardESP:AddDropdown("Nick Position", {"Top","Bottom","Left","Right"}, "Top", function(v) ConfigState.GESP_NickPos = v end)
guardESP:AddCheckbox("Show HP in Nickname", false, function(v) ConfigState.GESP_NickShowHP = v end)
guardESP:AddCheckbox("HP Chip Background", false, function(v) ConfigState.GESP_NickHPChip = v end)
guardESP:AddCheckbox("HP Chip Outline", true, function(v) ConfigState.GESP_NickHPChipOutline = v end)
guardESP:AddDropdown("HP Chip Outline Mode", {"Outside", "Inside", "Both"}, "Outside", function(v) ConfigState.GESP_NickHPChipOutlineMode = v end)
guardESP:AddSlider("HP Chip Outline Thick", 1, 4, 1, "px", function(v) ConfigState.GESP_NickHPChipOutlineThick = v end)
guardESP:AddSlider("HP Chip Roundness", 0, 12, 4, "px", function(v) ConfigState.GESP_NickHPChipRound = v end)
guardESP:AddSlider("HP Chip Transparency", 0, 100, 25, "%", function(v) ConfigState.GESP_NickHPChipTransp = v / 100 end)
guardESP:AddSlider("Nick Offset X", -100, 100, 0, "px", function(v) ConfigState.GESP_NickOffsetX = v end)
guardESP:AddSlider("Nick Offset Y", -100, 100, 0, "px", function(v) ConfigState.GESP_NickOffsetY = v end)
guardESP:AddSlider("Nick Max Distance", 50, 1000, 300, " st", function(v) ConfigState.GESP_NickMaxDist = v end)
guardESP:AddCheckbox("Nick Outline", true, function(v) ConfigState.GESP_NickOutline = v end)
ESPColorRow(guardScroll, "Nickname Color", ConfigState.GESP_NickColor, function(c) ConfigState.GESP_NickColor = c end)
ESPColorRow(guardScroll, "Outline Color", ConfigState.GESP_NickStrokeColor, function(c) ConfigState.GESP_NickStrokeColor = c end)
guardESP:AddCheckbox("Rainbow Nickname", false, function(v) ConfigState.GESP_NickRainbow = v end)
guardESP:AddSlider("Rainbow Speed Nick", 1, 100, 50, "%", function(v) ConfigState.GESP_NickRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "HEALTH BAR")
guardESP:AddCheckbox("Enable Health Bar", false, function(v) ConfigState.GESP_HBar = v end)
guardESP:AddDropdown("HB Position", {"Vertical Left","Vertical Right","Horizontal Top","Horizontal Bottom"}, "Vertical Left", function(v)
	ConfigState.GESP_HBarPos = v
	if v:find("Horizontal") then ConfigState.GESP_HBarOrient = "Horizontal"
	else ConfigState.GESP_HBarOrient = "Vertical" end
end)
guardESP:AddSlider("Bar Thickness", 1, 24, 4, "px", function(v) ConfigState.GESP_HBarThick = v end)
guardESP:AddSlider("Roundness", 0, 10, 0, "px", function(v) ConfigState.GESP_HBarRoundness = v end)
guardESP:AddSlider("HBar Offset X", -20, 20, 0, "px", function(v) ConfigState.GESP_HBarOffsetX = v end)
guardESP:AddSlider("HBar Offset Y", -30, 30, 0, "px", function(v) ConfigState.GESP_HBarOffsetY = v end)
guardESP:AddCheckbox("Show HP Number", false, function(v) ConfigState.GESP_HBarNumber = v end)
ESPColorRow(guardScroll, "HP Number Color", ConfigState.GESP_HBarNumberColor, function(c) ConfigState.GESP_HBarNumberColor = c end)
guardESP:AddCheckbox("HP Number Outline", true, function(v) ConfigState.GESP_HBarNumberOutline = v end)
ESPColorRow(guardScroll, "HP Number Outline Color", ConfigState.GESP_HBarNumberOutlineColor, function(c) ConfigState.GESP_HBarNumberOutlineColor = c end)
guardESP:AddSlider("HP Number Size", 8, 28, 11, "px", function(v) ConfigState.GESP_HBarNumberSize = v end)
ESPColorRow(guardScroll, "Background Color", ConfigState.GESP_HBarBgColor, function(c) ConfigState.GESP_HBarBgColor = c end)
guardESP:AddSlider("BG Transparency", 0, 100, 55, "%", function(v) ConfigState.GESP_HBarBgTransp = v / 100 end)
guardESP:AddDropdown("HBar Color Mode", {"HealthBased", "PermanentGradient"}, "HealthBased", function(v) ConfigState.GESP_HBarMode = v end)
ESPColorRow(guardScroll, "Low HP Color (mode A)", ConfigState.GESP_HBarColLow, function(c) ConfigState.GESP_HBarColLow = c end)
ESPColorRow(guardScroll, "Mid HP Color (mode A)", ConfigState.GESP_HBarColMid, function(c) ConfigState.GESP_HBarColMid = c end)
ESPColorRow(guardScroll, "Full HP Color (mode A)", ConfigState.GESP_HBarColHigh, function(c) ConfigState.GESP_HBarColHigh = c end)
ESPColorRow(guardScroll, "Gradient Stop 1 (mode B)", ConfigState.GESP_HBarGrad1, function(c) ConfigState.GESP_HBarGrad1 = c end)
ESPColorRow(guardScroll, "Gradient Stop 2 (mode B)", ConfigState.GESP_HBarGrad2, function(c) ConfigState.GESP_HBarGrad2 = c end)
ESPColorRow(guardScroll, "Gradient Stop 3 (mode B)", ConfigState.GESP_HBarGrad3, function(c) ConfigState.GESP_HBarGrad3 = c end)
guardESP:AddDropdown("Gradient Direction", {"Vertical", "Horizontal"}, "Vertical", function(v) ConfigState.GESP_HBarGradDir = v end)
guardESP:AddCheckbox("Enable Outline", false, function(v) ConfigState.GESP_HBarOutline = v end)
ESPColorRow(guardScroll, "Outline Color", ConfigState.GESP_HBarOutlineColor, function(c) ConfigState.GESP_HBarOutlineColor = c end)
guardESP:AddCheckbox("Bar Glow", false, function(v) ConfigState.GESP_HBarGlow = v; ConfigState.GESP_HBarShadow = v end)
ESPColorRow(guardScroll, "Glow Color", ConfigState.GESP_HBarGlowColor or ConfigState.GESP_HBarShadowColor, function(c) ConfigState.GESP_HBarGlowColor = c; ConfigState.GESP_HBarShadowColor = c end)
guardESP:AddSlider("Glow Intensity", 1, 100, 50, "%", function(v) ConfigState.GESP_HBarGlowIntensity = v; ConfigState.GESP_HBarShadowIntensity = v end)
guardESP:AddSlider("Glow Transparency", 0, 100, 35, "%", function(v) ConfigState.GESP_HBarGlowTransp = v / 100 end)
guardESP:AddSlider("Outline Thickness", 1, 4, 1, "px", function(v) ConfigState.GESP_HBarOutlineThick = v end)
guardESP:AddCheckbox("Rainbow Health Bar", false, function(v) ConfigState.GESP_HBarRainbow = v end)
guardESP:AddSlider("Rainbow Speed HBar", 1, 100, 50, "%", function(v) ConfigState.GESP_HBarRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "DISTANCE")
guardESP:AddCheckbox("Enable Distance", false, function(v) ConfigState.GESP_Dist = v end)
guardESP:AddSlider("Dist Text Size", 8, 48, 12, "px", function(v) ConfigState.GESP_DistSize = v end)
guardESP:AddDropdown("Dist Position", {"Top","Bottom","Left","Right"}, "Bottom", function(v) ConfigState.GESP_DistPos = v end)
guardESP:AddSlider("Dist Offset X", -100, 100, 0, "px", function(v) ConfigState.GESP_DistOffsetX = v end)
guardESP:AddSlider("Dist Offset Y", -100, 100, 0, "px", function(v) ConfigState.GESP_DistOffsetY = v end)
guardESP:AddSlider("Dist Max Distance", 50, 1000, 500, " st", function(v) ConfigState.GESP_DistMaxDist = v end)
guardESP:AddDropdown("Dist Decimals", {"0","1","2"}, "0", function(v) ConfigState.GESP_DistDecimals = tonumber(v) end)
ESPColorRow(guardScroll, "Distance Color", ConfigState.GESP_DistColor, function(c) ConfigState.GESP_DistColor = c end)
ESPColorRow(guardScroll, "Outline Color", ConfigState.GESP_DistStrokeColor, function(c) ConfigState.GESP_DistStrokeColor = c end)
guardESP:AddCheckbox("Rainbow Distance", false, function(v) ConfigState.GESP_DistRainbow = v end)
guardESP:AddSlider("Rainbow Speed Dst", 1, 100, 50, "%", function(v) ConfigState.GESP_DistRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "SKELETON")
guardESP:AddCheckbox("Enable Skeleton", false, function(v) ConfigState.GESP_Skel = v end)
guardESP:AddCheckbox("Skeleton Head Circle", false, function(v) ConfigState.GESP_SkelHead = v end)
guardESP:AddSlider("Skel Head Size", 4, 48, 15, "px", function(v) ConfigState.GESP_SkelHeadSize = v end)
guardESP:AddSlider("Skel Thickness", 1, 5, 1, "px", function(v) ConfigState.GESP_SkelThick = v end)
guardESP:AddSlider("Skel Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_SkelTransp = v / 100 end)
ESPColorRow(guardScroll, "Skeleton Color", ConfigState.GESP_SkelColor, function(c) ConfigState.GESP_SkelColor = c end)
guardESP:AddCheckbox("Rainbow Skeleton", false, function(v) ConfigState.GESP_SkelRainbow = v end)
guardESP:AddSlider("Rainbow Speed Skel", 1, 100, 50, "%", function(v) ConfigState.GESP_SkelRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "TRACERS")
guardESP:AddCheckbox("Enable Tracers", false, function(v) ConfigState.GESP_Tracer = v end)
guardESP:AddDropdown("Tracer Origin", {"Bottom","Center","Top"}, "Center", function(v) ConfigState.GESP_TracerOrigin = v end)
guardESP:AddSlider("Tracer Thickness", 1, 5, 1, "px", function(v) ConfigState.GESP_TracerThick = v end)
guardESP:AddSlider("Tracer Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_TracerTransp = v / 100 end)
guardESP:AddSlider("Tracer Max Dist", 50, 1000, 500, " st", function(v) ConfigState.GESP_TracerMaxDist = v end)
ESPColorRow(guardScroll, "Tracer Color", ConfigState.GESP_TracerColor, function(c) ConfigState.GESP_TracerColor = c end)
guardESP:AddCheckbox("Rainbow Tracers", false, function(v) ConfigState.GESP_TracerRainbow = v end)
guardESP:AddSlider("Rainbow Speed Trc", 1, 100, 50, "%", function(v) ConfigState.GESP_TracerRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "HIGHLIGHT CHAMS")
guardESP:AddCheckbox("Enable Highlight", false, function(v) ConfigState.GESP_HLChams = v end)
guardESP:AddCheckbox("Fill Enabled", true, function(v) ConfigState.GESP_HLFillOn = v end)
ESPColorRow(guardScroll, "Fill Color", ConfigState.GESP_HLFillColor, function(c) ConfigState.GESP_HLFillColor = c end)
guardESP:AddSlider("Fill Transparency", 0, 100, 70, "%", function(v) ConfigState.GESP_HLFillTransp = v / 100 end)
guardESP:AddCheckbox("Outline Enabled", true, function(v) ConfigState.GESP_HLOutOn = v; ConfigState.GESP_ChamsOutlineEnabled = v end)
ESPColorRow(guardScroll, "Outline Color", ConfigState.GESP_HLOutColor, function(c) ConfigState.GESP_HLOutColor = c; ConfigState.GESP_ChamsOutlineColor = c end)
guardESP:AddSlider("Outline Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_HLOutTransp = v / 100; ConfigState.GESP_ChamsOutlineTransp = v / 100 end)
guardESP:AddCheckbox("Rainbow Highlight", false, function(v) ConfigState.GESP_HLRainbow = v end)
guardESP:AddSlider("Rainbow Speed HL", 1, 100, 50, "%", function(v) ConfigState.GESP_HLRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "ARROWS")
guardESP:AddCheckbox("Enable Arrows", false, function(v) ConfigState.GESP_Arrows = v end)
ESPColorRow(guardScroll, "Arrow Color", ConfigState.GESP_ArrowColor, function(c) ConfigState.GESP_ArrowColor = c end)
guardESP:AddSlider("Arrow Size", 12, 96, 52, "px", function(v) ConfigState.GESP_ArrowSize = v end)
guardESP:AddSlider("Arrow Edge Padding", 10, 200, 60, "px", function(v) ConfigState.GESP_ArrowDist = v end)
guardESP:AddSlider("Arrow Max Distance", 50, 2000, 500, "st", function(v) ConfigState.GESP_ArrowMaxDist = v end)
guardESP:AddSlider("Arrow Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_ArrowTransp = v / 100 end)
guardESP:AddCheckbox("Rainbow Arrows", false, function(v) ConfigState.GESP_ArrowRainbow = v end)
guardESP:AddSlider("Rainbow Speed Arw", 1, 100, 50, "%", function(v) ConfigState.GESP_ArrowRainbowSpeed = v end)
guardESP:AddCheckbox("Arrow Blink", false, function(v) ConfigState.GESP_ArrowBlink = v end)
guardESP:AddSlider("Blink Speed", 1, 100, 50, "%", function(v) ConfigState.GESP_ArrowBlinkSpeed = v end)
guardESP:AddCheckbox("Arrow Outline", true, function(v) ConfigState.GESP_ArrowOutline = v end)
ESPColorRow(guardScroll, "Arrow Outline Color", ConfigState.GESP_ArrowOutlineColor, function(c) ConfigState.GESP_ArrowOutlineColor = c end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "3D BOX")
guardESP:AddCheckbox("Enable 3D Box", false, function(v) ConfigState.GESP_Box3D = v end)
guardESP:AddCheckbox("3D Box Outline", false, function(v) ConfigState.GESP_Box3DOutline = v end)
ESPColorRow(guardScroll, "3D Outline Color", ConfigState.GESP_Box3DOutlineColor, function(c) ConfigState.GESP_Box3DOutlineColor = c end)
guardESP:AddDropdown("3D Outline Mode", {"Outside", "Inside", "Both"}, "Both", function(v)
	ConfigState.GESP_Box3DOutlineMode = v
	ConfigState.GESP_Box3DOutlineSides = (v == "Outside" and 1) or (v == "Inside" and 0) or 2
end)
guardESP:AddSlider("3D Outline Thickness", 1, 5, 1, "px", function(v) ConfigState.GESP_Box3DOutlineThick = v end)
guardESP:AddSlider("3D Outline Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_Box3DOutlineTransp = v / 100 end)
guardESP:AddSlider("3D Thickness", 1, 6, 1, "px", function(v) ConfigState.GESP_Box3DThick = v end)
guardESP:AddSlider("3D Transparency", 0, 100, 0, "%", function(v) ConfigState.GESP_Box3DTransp = v / 100 end)
ESPColorRow(guardScroll, "3D Box Color", ConfigState.GESP_Box3DColor, function(c) ConfigState.GESP_Box3DColor = c end)
guardESP:AddCheckbox("Fill 3D Box", false, function(v) ConfigState.GESP_Box3DFill = v end)
ESPColorRow(guardScroll, "3D Fill Color", ConfigState.GESP_Box3DFillColor, function(c) ConfigState.GESP_Box3DFillColor = c end)
guardESP:AddSlider("3D Fill Transparency", 0, 100, 90, "%", function(v) ConfigState.GESP_Box3DFillTransp = v / 100 end)
guardESP:AddCheckbox("Rainbow 3D Box", false, function(v) ConfigState.GESP_Box3DRainbow = v end)
guardESP:AddSlider("Rainbow Speed 3D", 1, 100, 50, "%", function(v) ConfigState.GESP_Box3DRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "TOOL ESP")
guardESP:AddCheckbox("Enable Tool ESP", false, function(v) ConfigState.GESP_Tool = v end)
guardESP:AddSlider("Tool Text Size", 8, 18, 11, "px", function(v) ConfigState.GESP_ToolSize = v end)
guardESP:AddDropdown("Tool Position", {"Bottom","Top"}, "Bottom", function(v) ConfigState.GESP_ToolPos = v end)
ESPColorRow(guardScroll, "Tool Color", ConfigState.GESP_ToolColor, function(c) ConfigState.GESP_ToolColor = c end)
ESPColorRow(guardScroll, "Outline Color", ConfigState.GESP_ToolStrokeColor, function(c) ConfigState.GESP_ToolStrokeColor = c end)
guardESP:AddCheckbox("Rainbow Tool", false, function(v) ConfigState.GESP_ToolRainbow = v end)
guardESP:AddSlider("Rainbow Speed Tool", 1, 100, 50, "%", function(v) ConfigState.GESP_ToolRainbowSpeed = v end)
ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "MATERIAL CHAMS")
guardESP:AddCheckbox("Enable Mat Chams", false, function(v)
	ConfigState.GESP_MatChams = v
	if not v then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LocalPlayer and p.Character then
				for _, part in ipairs(p.Character:GetDescendants()) do
					if part:IsA("BasePart") then
						pcall(function()
							part.Material = part:GetAttribute("OrigMaterial") or Enum.Material.Plastic
							part.Color = part:GetAttribute("OrigColor") or Color3.new(1,1,1)
							part.Transparency = part:GetAttribute("OrigTransp") or 0
						end)
					end
				end
			end
		end
	end
end)

guardESP:AddSlider("Mat Transparency", 0, 100, 50, "%", function(v) ConfigState.GESP_MatChamsTransp = v / 100 end)
ESPColorRow(guardScroll, "Mat Chams Color", ConfigState.GESP_MatChamsColor, function(c) ConfigState.GESP_MatChamsColor = c end)
guardESP:AddCheckbox("Rainbow Mat Chams", false, function(v) ConfigState.GESP_MatChamsRainbow = v end)
guardESP:AddSlider("Rainbow Speed Mat", 1, 100, 50, "%", function(v) ConfigState.GESP_MatChamsRainbowSpeed = v end)
ESPDivider(guardScroll)
ESPSectionLabel(guardScroll, "PLAYER HIGHLIGHTS")
guardESP:AddCheckbox("Friend ESP", false, function(v) ConfigState.GESP_Friend = v end)
ESPColorRow(guardScroll, "Friend Color", ConfigState.GESP_FriendColor, function(c) ConfigState.GESP_FriendColor = c end)

guardESP:AddCheckbox("Head Dot ESP", false, function(v) ConfigState.GESP_HeadDot = v end)
ESPColorRow(guardScroll, "Head Dot Color", ConfigState.GESP_HeadDotColor, function(c) ConfigState.GESP_HeadDotColor = c end)
guardESP:AddSlider("Head Dot Size", 2, 20, 6, "px", function(v) ConfigState.GESP_HeadDotSize = v end)



guardESP:AddCheckbox("Player State ESP", false, function(v) ConfigState.GESP_State = v end)
ESPColorRow(guardScroll, "State Color", ConfigState.GESP_StateColor, function(c) ConfigState.GESP_StateColor = c end)
guardESP:AddSlider("State Text Size", 8, 20, 10, "px", function(v) ConfigState.GESP_StateSize = v end)

guardESP:AddCheckbox("Rig Type ESP", false, function(v) ConfigState.GESP_Rig = v end)
ESPColorRow(guardScroll, "Rig Color", ConfigState.GESP_RigColor, function(c) ConfigState.GESP_RigColor = c end)
guardESP:AddSlider("Rig Text Size", 8, 20, 10, "px", function(v) ConfigState.GESP_RigSize = v end)

ESPDivider(guardScroll)

ESPSectionLabel(guardScroll, "GLOBAL ESP FONT")
guardESP:AddDropdown("ESP Font (all text)", {"Code","SourceSans","SourceSansBold","Gotham","GothamBold","Arial","ArialBold","Ubuntu","Legacy","Roboto","RobotoMono"}, "Code", function(v) ConfigState.GESP_GlobalFont = v end)
ESPDivider(guardScroll)
guardESP:AddCheckbox("Auto Stack Text ESP", true, function(v) ConfigState.GESP_TextAutoStack = v end)



local previewGroup = PlayerTab:AddGroupbox("Player Looks Like...", "Right")
local prevScroll = previewGroup._scroll

local vpfOuter = Create("Frame", { Size = UDim2.new(1, -8, 0, 240), BackgroundColor3 = Theme.Black, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(50,50,50), ZIndex = 19, Parent = prevScroll })
local vpf = Instance.new("ViewportFrame")
vpf.Size = UDim2.new(1, -2, 1, -2)
vpf.Position = UDim2.fromOffset(1, 1)
vpf.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
vpf.BackgroundTransparency = 0
vpf.ZIndex = 20
vpf.Parent = vpfOuter

local vpcam = Instance.new("Camera")
vpcam.Parent = vpf
vpf.CurrentCamera = vpcam
vpcam.CFrame = CFrame.new(Vector3.new(0, 2, 8), Vector3.new(0, 0, 0))
vpcam.FieldOfView = 50

local prevModel = nil
local prevSkelParts = {}


local prevBoxRoot = Create("Frame", {
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromScale(0, 0),
	ZIndex = 30,
	Visible = true,
	Parent = vpf,
})
local prevBox2d = Create("Frame", {
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 31,
	Parent = prevBoxRoot,
})
local prevBox2dStroke = Create("UIStroke", { Thickness = 1, Color = Theme.Accent, Parent = prevBox2d })
local prevBox2dGradientEdges = {}
for i = 1, 4 do
	local edge = Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 33, Parent = prevBoxRoot })
	Create("UIGradient", { Rotation = 0, Color = ColorSequence.new(Color3.new(1,1,1), Color3.new(0.5,0.5,0.5)), Parent = edge })
	prevBox2dGradientEdges[i] = edge
end
local prevBox2dOutline = Create("Frame", {
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 30,
	Parent = prevBoxRoot,
})
local prevBox2dOutlineStroke = Create("UIStroke", { Thickness = 1, Color = Color3.fromRGB(0,0,0), Parent = prevBox2dOutline })
local prevBox2dFill = Create("Frame", {
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 29,
	Parent = prevBoxRoot,
})
local prevBox2dFillGradient = Create("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(80,80,80)), Parent = prevBox2dFill })
local prevBoxCorners = {}
for i = 1, 8 do
	prevBoxCorners[i] = Create("Frame", {
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 32,
		Parent = prevBoxRoot,
	})
	Create("UIGradient", { Rotation = (i % 2 == 1) and 0 or 90, Color = ColorSequence.new(Color3.new(1,1,1), Color3.new(0.5,0.5,0.5)), Parent = prevBoxCorners[i] })
end

local prevNickL = Create("TextLabel", { BackgroundTransparency = 1, Visible = false, ZIndex = 40, Parent = prevBoxRoot, TextStrokeTransparency = 0, Font = Enum.Font.Code })
local prevNickHP = Create("TextLabel", { BackgroundTransparency = 1, Visible = false, ZIndex = 42, Parent = prevBoxRoot, TextStrokeTransparency = 0, Font = Enum.Font.Code, TextXAlignment = Enum.TextXAlignment.Center })
local prevHPChip = Create("Frame", { BorderSizePixel = 0, Visible = false, ZIndex = 41, Parent = prevBoxRoot, BackgroundColor3 = Color3.fromRGB(18, 21, 18) })
local prevHPChipCorner = Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = prevHPChip })
local prevHPChipStroke = Create("UIStroke", { Thickness = 1, Color = Color3.fromRGB(161,207,47), Transparency = 0.12, Parent = prevHPChip })
local prevDistL = Create("TextLabel", { BackgroundTransparency = 1, Visible = false, ZIndex = 40, Parent = prevBoxRoot, TextStrokeTransparency = 0, Font = Enum.Font.Code })
local prevStateL = Create("TextLabel", { BackgroundTransparency = 1, Visible = false, ZIndex = 40, Parent = prevBoxRoot, TextStrokeTransparency = 0, Font = Enum.Font.Code })
local prevRigL = Create("TextLabel", { BackgroundTransparency = 1, Visible = false, ZIndex = 40, Parent = prevBoxRoot, TextStrokeTransparency = 0, Font = Enum.Font.Code })
local prevHeadDot = Create("Frame", { BackgroundColor3 = Color3.new(1,1,1), BorderSizePixel = 0, Visible = false, ZIndex = 41, Parent = prevBoxRoot })
Create("UICorner", { CornerRadius = UDim.new(1,0), Parent = prevHeadDot })
local prevSkelHead = Create("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 43, Parent = prevBoxRoot })
Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = prevSkelHead })
local prevSkelHeadStroke = Create("UIStroke", { Thickness = 1.5, Color = Color3.new(1,1,1), Transparency = 0, Parent = prevSkelHead })
local prevHBarBg = Create("Frame", { BorderSizePixel = 0, Visible = false, ZIndex = 39, Parent = prevBoxRoot, BackgroundColor3 = Color3.fromRGB(12,12,12) })
local prevHBarBgStroke = Create("UIStroke", { Thickness = 1, Color = Color3.fromRGB(0,0,0), Enabled = false, Parent = prevHBarBg })
local prevHBarFill = Create("Frame", { BorderSizePixel = 0, Visible = false, ZIndex = 40, Parent = prevBoxRoot })
local prevHBarFillGrad = Create("UIGradient", { Enabled = false, Parent = prevHBarFill })
local prevHBarNumber = Create("TextLabel", { BackgroundTransparency = 1, Visible = false, ZIndex = 44, Parent = prevBoxRoot, Font = Enum.Font.Code, TextSize = 11, TextColor3 = Color3.fromRGB(240,240,240), TextStrokeColor3 = Color3.fromRGB(0,0,0), TextStrokeTransparency = 0, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center })
local prevTracer = Create("Frame", { BorderSizePixel = 0, Visible = false, ZIndex = 38, Parent = prevBoxRoot, AnchorPoint = Vector2.new(0.5, 0.5) })
local prev3dLines = {}
for i = 1, 12 do
	prev3dLines[i] = Create("Frame", { BorderSizePixel = 0, Visible = false, ZIndex = 33, Parent = prevBoxRoot, AnchorPoint = Vector2.new(0.5, 0.5) })
end
local prevSkel2d = {}
for i = 1, 24 do
	prevSkel2d[i] = Create("Frame", { BorderSizePixel = 0, Visible = false, ZIndex = 34, Parent = prevBoxRoot, AnchorPoint = Vector2.new(0.5, 0.5) })
end

local function HidePreviewBox()
	prevBox2d.Visible = false
	prevBox2dOutline.Visible = false
	prevBox2dFill.Visible = false
	for _, edge in ipairs(prevBox2dGradientEdges) do edge.Visible = false end
	for i = 1, 8 do prevBoxCorners[i].Visible = false end
	prevNickL.Visible = false
	if prevNickHP then prevNickHP.Visible = false end
	if prevHPChip then prevHPChip.Visible = false end
	prevDistL.Visible = false
	prevStateL.Visible = false
	prevRigL.Visible = false
	prevHeadDot.Visible = false
	prevSkelHead.Visible = false
	prevHBarBg.Visible = false
	prevHBarFill.Visible = false
	prevHBarNumber.Visible = false
	prevTracer.Visible = false
	for i = 1, 12 do prev3dLines[i].Visible = false end
	for i = 1, 24 do if prevSkel2d[i] then prevSkel2d[i].Visible = false end end
end


local function PrevIsGuardMode()
	return ConfigState.ESP_PrevMode == "Guard"
end
local function PrevCol(playerKey, guardKey, fallback)
	if PrevIsGuardMode() then
		return ConfigState[guardKey] or ConfigState[playerKey] or fallback
	end
	return ConfigState[playerKey] or fallback
end
local function PrevFlag(playerKey, guardKey)
	if PrevIsGuardMode() then
		local v = ConfigState[guardKey]
		if v == nil then return ConfigState[playerKey] end
		return v
	end
	return ConfigState[playerKey]
end


local function GetRainbowCol(speed, offset)
	local t = (tick() * math.max(speed, 1) * 0.015 + (offset or 0)) % 1
	return Color3.fromHSV(t, 1, 1)
end


local previewOriginalVisuals = setmetatable({}, {__mode = "k"})
local previewOutlineModel = nil
local previewOutlineOwner = nil
local previewOutlineParts = {}

local function ClearPreviewOutline()
	if previewOutlineModel then pcall(function() previewOutlineModel:Destroy() end) end
	previewOutlineModel = nil
	previewOutlineOwner = nil
	table.clear(previewOutlineParts)
end

local function RestorePreviewVisuals()
	for part, saved in pairs(previewOriginalVisuals) do
		if part and part.Parent then
			pcall(function()
				part.Material = saved.Material
				part.Color = saved.Color
				part.Transparency = saved.Transparency
				part.LocalTransparencyModifier = saved.LocalTransparencyModifier
				for surface, originalColor in pairs(saved.SurfaceColors or {}) do
					if surface and surface.Parent then pcall(function() surface.Color = originalColor end) end
				end
				for decal, originalColor in pairs(saved.DecalColors or {}) do
					if decal and decal.Parent then pcall(function() decal.Color3 = originalColor end) end
				end
			end)
		end
		previewOriginalVisuals[part] = nil
	end
end

local function GetPreviewOutlinePart(sourcePart)
	local clone = previewOutlineParts[sourcePart]
	if clone and clone.Parent then return clone end
	pcall(function() sourcePart.Archivable = true end)
	local ok, newClone = pcall(function() return sourcePart:Clone() end)
	if not ok or not newClone then return nil end
	for _, child in ipairs(newClone:GetDescendants()) do
		if child:IsA("Script") or child:IsA("LocalScript") or child:IsA("ModuleScript")
		or child:IsA("SurfaceAppearance") or child:IsA("Decal") or child:IsA("Texture")
		or child:IsA("JointInstance") or child:IsA("WeldConstraint") or child:IsA("Attachment") then
			pcall(function() child:Destroy() end)
		end
	end
	newClone.Name = "PreviewChamsOutline"
	newClone.Anchored = true
	newClone.CanCollide = false
	newClone.CanTouch = false
	newClone.CanQuery = false
	newClone.Massless = true
	newClone.CastShadow = false
	newClone.Material = Enum.Material.ForceField
	newClone.Color = Color3.new(1, 1, 1)
	newClone.Transparency = 0.5
	newClone.Parent = previewOutlineModel
	previewOutlineParts[sourcePart] = newClone
	return newClone
end

local function UpdatePreviewChams()
	if not prevModel or not prevModel.Parent then
		RestorePreviewVisuals()
		ClearPreviewOutline()
		return
	end

	local highlightEnabled = PrevFlag("ESP_HLChams", "GESP_HLChams") == true
	local fillEnabled = highlightEnabled and PrevFlag("ESP_HLFillOn", "GESP_HLFillOn") ~= false
	local fillColor = PrevCol("ESP_HLFillColor", "GESP_HLFillColor", Theme.Accent)
	if PrevFlag("ESP_HLRainbow", "GESP_HLRainbow") then
		fillColor = GetRainbowCol(PrevCol("ESP_HLRainbowSpeed", "GESP_HLRainbowSpeed", 50) or 50)
	end
	local fillTransparency = math.clamp(tonumber(PrevCol("ESP_HLFillTransp", "GESP_HLFillTransp", 0.5)) or 0.5, 0, 1)

	local materialEnabled = PrevFlag("ESP_MatChams", "GESP_MatChams") == true
	local materialColor = PrevCol("ESP_MatChamsColor", "GESP_MatChamsColor", Theme.Accent)
	if PrevFlag("ESP_MatChamsRainbow", "GESP_MatChamsRainbow") then
		materialColor = GetRainbowCol(PrevCol("ESP_MatChamsRainbowSpeed", "GESP_MatChamsRainbowSpeed", 50) or 50)
	end
	local materialTransparency = math.clamp(tonumber(PrevCol("ESP_MatChamsTransp", "GESP_MatChamsTransp", 0.5)) or 0.5, 0, 1)
	local materialName = PrevCol("ESP_MatChamsMaterial", "GESP_MatChamsMaterial", "ForceField") or "ForceField"
	local materialEnum = Enum.Material[materialName] or Enum.Material.ForceField
	local anyChams = fillEnabled or materialEnabled

	for _, part in ipairs(prevModel:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			local saved = previewOriginalVisuals[part]
			if not saved then
				saved = {
					Material = part.Material,
					Color = part.Color,
					Transparency = part.Transparency,
					LocalTransparencyModifier = part.LocalTransparencyModifier,
					SurfaceColors = {},
					DecalColors = {},
				}
				for _, child in ipairs(part:GetDescendants()) do
					if child:IsA("SurfaceAppearance") then
						saved.SurfaceColors[child] = child.Color
					elseif child:IsA("Decal") or child:IsA("Texture") then
						saved.DecalColors[child] = child.Color3
					end
				end
				previewOriginalVisuals[part] = saved
			end

			if materialEnabled then
				part.Material = materialEnum
				part.Color = materialColor
				part.Transparency = materialTransparency
				part.LocalTransparencyModifier = 0
				for surface, originalColor in pairs(saved.SurfaceColors or {}) do
					if surface and surface.Parent then pcall(function() surface.Color = materialColor end) end
				end
				for decal, originalColor in pairs(saved.DecalColors or {}) do
					if decal and decal.Parent then pcall(function() decal.Color3 = materialColor end) end
				end
			elseif fillEnabled then
				local opacity = 1 - fillTransparency
				part.Material = saved.Material
				part.Color = saved.Color:Lerp(fillColor, opacity)
				part.Transparency = saved.Transparency
				part.LocalTransparencyModifier = 0
				for surface, originalColor in pairs(saved.SurfaceColors or {}) do
					if surface and surface.Parent then pcall(function() surface.Color = originalColor:Lerp(fillColor, opacity) end) end
				end
				for decal, originalColor in pairs(saved.DecalColors or {}) do
					if decal and decal.Parent then pcall(function() decal.Color3 = originalColor:Lerp(fillColor, opacity) end) end
				end
			else
				part.Material = saved.Material
				part.Color = saved.Color
				part.Transparency = saved.Transparency
				part.LocalTransparencyModifier = saved.LocalTransparencyModifier
				for surface, originalColor in pairs(saved.SurfaceColors or {}) do
					if surface and surface.Parent then pcall(function() surface.Color = originalColor end) end
				end
				for decal, originalColor in pairs(saved.DecalColors or {}) do
					if decal and decal.Parent then pcall(function() decal.Color3 = originalColor end) end
				end
			end
		end
	end

	local outlineEnabled = highlightEnabled and PrevFlag("ESP_HLOutOn", "GESP_HLOutOn") ~= false
	local outlineColor = PrevCol("ESP_HLOutColor", "GESP_HLOutColor", Color3.new(1, 1, 1))
	local outlineTransparency = math.clamp(tonumber(PrevCol("ESP_HLOutTransp", "GESP_HLOutTransp", 0)) or 0, 0, 1)
	if not outlineEnabled or outlineTransparency >= 0.98 then
		ClearPreviewOutline()
		return
	end

	if previewOutlineOwner ~= prevModel or not previewOutlineModel or previewOutlineModel.Parent ~= prevModel.Parent then
		ClearPreviewOutline()
		previewOutlineOwner = prevModel
		previewOutlineModel = Instance.new("Model")
		previewOutlineModel.Name = "PreviewChamsOutlineModel"
		previewOutlineModel.Parent = prevModel.Parent
	end

	for _, sourcePart in ipairs(prevModel:GetDescendants()) do
		if sourcePart:IsA("BasePart") and sourcePart.Name ~= "HumanoidRootPart" then
			local outlinePart = GetPreviewOutlinePart(sourcePart)
			if outlinePart then
				pcall(function()
					outlinePart.CFrame = sourcePart.CFrame
					outlinePart.Size = sourcePart.Size * 1.045
					outlinePart.Anchored = true
					outlinePart.CanCollide = false
					outlinePart.CanTouch = false
					outlinePart.CanQuery = false
					outlinePart.CastShadow = false
					outlinePart.Material = Enum.Material.ForceField
					outlinePart.Color = outlineColor
					outlinePart.Transparency = math.clamp(outlineTransparency, 0, 0.92)
					outlinePart.LocalTransparencyModifier = 0
				end)
			end
		end
	end

	if not anyChams and not outlineEnabled then
		RestorePreviewVisuals()
		ClearPreviewOutline()
	end
end


local function PrevProject(worldPos, abs)
	if not vpcam or not abs or abs.X < 2 or abs.Y < 2 then
		return Vector2.new(0, 0), false
	end
	local camCF = vpcam.CFrame
	local rel = camCF:PointToObjectSpace(worldPos)

	if rel.Z >= -0.05 then
		return Vector2.new(0, 0), false
	end
	local fov = math.rad(vpcam.FieldOfView or 70)
	local tanHalf = math.tan(fov * 0.5)
	local aspect = abs.X / abs.Y

	local ndcX = (rel.X / -rel.Z) / (tanHalf * aspect)
	local ndcY = (rel.Y / -rel.Z) / tanHalf

	local x = (ndcX + 1) * 0.5 * abs.X
	local y = (1 - ndcY) * 0.5 * abs.Y
	return Vector2.new(x, y), true
end

local function PrevDrawLine(frame, p1, p2, color, thick)
	if not frame then return end
	local d = p2 - p1
	local len = d.Magnitude
	if len < 0.5 then frame.Visible = false return end
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromOffset((p1.X + p2.X) * 0.5, (p1.Y + p2.Y) * 0.5)
	frame.Size = UDim2.fromOffset(len, math.max(1, thick or 1))
	frame.Rotation = math.deg(math.atan2(d.Y, d.X))
	frame.BackgroundColor3 = color or Color3.new(1,1,1)
	frame.BackgroundTransparency = 0
	frame.Visible = true
end


local function PrevModelBounds(abs)
	if not prevModel or not prevModel.Parent or not vpcam then return nil end
	local names = {
		"Head", "Torso", "UpperTorso", "LowerTorso", "HumanoidRootPart",
		"Left Arm", "Right Arm", "Left Leg", "Right Leg",
		"LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
		"LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg",
		"LeftHand", "RightHand", "LeftFoot", "RightFoot",
	}
	local minX, minY = math.huge, math.huge
	local maxX, maxY = -math.huge, -math.huge
	local any = false
	for _, n in ipairs(names) do
		local p = prevModel:FindFirstChild(n)
		if p and p:IsA("BasePart") then
			local cf, sz = p.CFrame, p.Size
			local pts = {
				(cf * CFrame.new(-sz.X*0.5, -sz.Y*0.5, 0)).Position,
				(cf * CFrame.new( sz.X*0.5, -sz.Y*0.5, 0)).Position,
				(cf * CFrame.new(-sz.X*0.5,  sz.Y*0.5, 0)).Position,
				(cf * CFrame.new( sz.X*0.5,  sz.Y*0.5, 0)).Position,
				p.Position,
			}
			for _, wp in ipairs(pts) do
				local sp, on = PrevProject(wp, abs)
				if on then
					any = true
					minX = math.min(minX, sp.X)
					minY = math.min(minY, sp.Y)
					maxX = math.max(maxX, sp.X)
					maxY = math.max(maxY, sp.Y)
				end
			end
		end
	end
	if not any then return nil end
	local w = math.max(6, maxX - minX)
	local h = math.max(10, maxY - minY)
	local pad = 2

	local lift = math.clamp(h * 0.06, 3, 10)
	minX = math.clamp(minX - pad, 0, abs.X)
	minY = math.clamp(minY - pad - lift, 0, abs.Y)
	w = math.clamp(w + pad * 2, 6, abs.X - minX)
	h = math.clamp(h + pad * 2, 10, abs.Y - minY)
	return { x = minX, y = minY, w = w, h = h, cx = minX + w * 0.5, cy = minY + h * 0.5 }
end

local function ResolveBoxMode(style, legacyCornerEnabled, legacyCornerType)
	style = tostring(style or "Full")
	if style == "Corner Default" or style == "Corner Bounding" then
		return style
	end

	if style == "Corner" or legacyCornerEnabled == true then
		return (legacyCornerType == "Bounding") and "Corner Bounding" or "Corner Default"
	end
	if style == "Bounding Full" or style == "Bounding" then return "Bounding Full" end
	return "Full"
end

local function ApplyFixedBoxRatio(bx, by, bw, bh, mode)
	if mode == "Full" or mode == "Corner Default" then
		local centerX = bx + bw * 0.5
		bw = math.max(18, math.floor(bh * 0.42 + 0.5))
		bx = math.floor(centerX - bw * 0.5)
	end
	return bx, by, bw, bh
end

local function GetBoxGradientColors(prefix)
	prefix = prefix or "ESP_"
	local c1 = ConfigState[prefix .. "Box2DGradientColor1"] or Theme.Accent
	local c2 = ConfigState[prefix .. "Box2DGradientColor2"] or c1:Lerp(Color3.new(1, 1, 1), 0.35)
	local c3 = ConfigState[prefix .. "Box2DGradientColor3"] or c2:Lerp(Color3.new(0, 0, 0), 0.25)
	local c4 = ConfigState[prefix .. "Box2DGradientColor4"] or c3:Lerp(c1, 0.5)
	local mode = ConfigState[prefix .. "Box2DGradientMode"] or "Clockwise"
	return c1, c2, c3, c4, mode
end

local function GetBoxGradientCornerColors(prefix, c1, c2, c3, c4, mode)
	if mode == "Counter Clockwise" then
		return c2, c1, c4, c3
	elseif mode == "Horizontal" then
		return c1, c4, c4, c1
	elseif mode == "Vertical" then
		return c1, c1, c4, c4
	elseif mode == "Diagonal Down" then
		return c1, c2, c4, c3
	elseif mode == "Diagonal Up" then
		return c4, c1, c2, c3
	end
	return c1, c2, c3, c4
end

local function MakeBoxGradientSequence(a, b, c, d)
	if c and d then
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0, a),
			ColorSequenceKeypoint.new(1 / 3, b),
			ColorSequenceKeypoint.new(2 / 3, c),
			ColorSequenceKeypoint.new(1, d)
		})
	end
	return ColorSequence.new(a, b)
end

local function GetBoxGradientSequence(prefix, segment, cornerMode)
	local c1, c2, c3, c4, mode = GetBoxGradientColors(prefix)
	if cornerMode then
		local tl, tr, br, bl = GetBoxGradientCornerColors(prefix, c1, c2, c3, c4, mode)
		local topMid = tl:Lerp(tr, 0.5)
		local rightMid = tr:Lerp(br, 0.5)
		local bottomMid = bl:Lerp(br, 0.5)
		local leftMid = tl:Lerp(bl, 0.5)
		local pairs = {
			[1] = {tl, topMid},
			[2] = {tl, leftMid},
			[3] = {topMid, tr},
			[4] = {tr, rightMid},
			[5] = {bl, bottomMid},
			[6] = {leftMid, bl},
			[7] = {bottomMid, br},
			[8] = {rightMid, br}
		}
		local pair = pairs[segment] or {c1, c2}
		return MakeBoxGradientSequence(pair[1], pair[2])
	end

	if mode == "Horizontal" then
		if segment == 1 or segment == 3 then
			return MakeBoxGradientSequence(c1, c2, c3, c4)
		end
		local side = segment == 2 and c4 or c1
		return MakeBoxGradientSequence(side, side)
	elseif mode == "Vertical" then
		if segment == 2 or segment == 4 then
			return MakeBoxGradientSequence(c1, c2, c3, c4)
		end
		local side = segment == 1 and c1 or c4
		return MakeBoxGradientSequence(side, side)
	elseif mode == "Counter Clockwise" then
		local pairs = {
			[1] = {c2, c1},
			[2] = {c1, c4},
			[3] = {c3, c4},
			[4] = {c2, c3}
		}
		local pair = pairs[segment] or {c1, c2}
		return MakeBoxGradientSequence(pair[1], pair[2])
	elseif mode == "Diagonal Down" then
		local pairs = {
			[1] = {c1, c2},
			[2] = {c2, c4},
			[3] = {c3, c4},
			[4] = {c1, c3}
		}
		local pair = pairs[segment] or {c1, c2}
		return MakeBoxGradientSequence(pair[1], pair[2])
	elseif mode == "Diagonal Up" then
		local pairs = {
			[1] = {c4, c1},
			[2] = {c1, c2},
			[3] = {c3, c2},
			[4] = {c4, c3}
		}
		local pair = pairs[segment] or {c1, c2}
		return MakeBoxGradientSequence(pair[1], pair[2])
	end

	local pairs = {
		[1] = {c1, c2},
		[2] = {c2, c3},
		[3] = {c4, c3},
		[4] = {c1, c4}
	}
	local pair = pairs[segment] or {c1, c2}
	return MakeBoxGradientSequence(pair[1], pair[2])
end

local function ApplyBoxGradientSegment(frame, prefix, segment, direction, transparency, cornerMode)
	if not frame then return end
	frame.BorderSizePixel = 0
	frame.BackgroundColor3 = Color3.new(1, 1, 1)
	frame.BackgroundTransparency = math.clamp(tonumber(transparency) or 0, 0, 1)
	local gradient = frame:FindFirstChildOfClass("UIGradient")
	if gradient then
		gradient.Enabled = true
		gradient.Rotation = type(direction) == "number" and direction or (direction and 90 or 0)
		gradient.Color = GetBoxGradientSequence(prefix, segment, cornerMode == true)
		gradient.Transparency = NumberSequence.new(0)
	end
	frame.Visible = true
end

local function DrawBoxGradientEdges(edges, x, y, w, h, thickness, transparency, prefix)
	if not edges then return end
	local t = math.max(1, math.floor(thickness or 1))
	t = math.min(t, math.max(1, math.floor(math.min(w, h) * 0.25)))
	local innerH = math.max(1, h - t * 2)
	local specs = {
		{x, y, math.max(1, w), t, 1, 0},
		{x + w - t, y + t, t, innerH, 2, 90},
		{x, y + h - t, math.max(1, w), t, 3, 0},
		{x, y + t, t, innerH, 4, 90},
	}
	for i = 1, 4 do
		local spec = specs[i]
		local edge = edges[i]
		if edge then
			edge.Position = UDim2.fromOffset(spec[1], spec[2])
			edge.Size = UDim2.fromOffset(spec[3], spec[4])
			ApplyBoxGradientSegment(edge, prefix, spec[5], spec[6], transparency, false)
		end
	end
end

local function UpdatePreviewBox2D()
	if not PrevFlag("ESP_Box2D", "GESP_Box2D") or not prevModel or not prevModel.Parent or not vpcam then
		HidePreviewBox()
		return
	end
	local abs = vpf.AbsoluteSize
	if abs.X < 4 or abs.Y < 4 then HidePreviewBox() return end
	local bounds = PrevModelBounds(abs)
	if not bounds then HidePreviewBox() return end
	local pad = 1
	local bx = bounds.x - pad + (ConfigState.ESP_Box2DWidthOffset or 0) * 0.1
	local by = bounds.y - pad + (ConfigState.ESP_Box2DHeightOffset or 0) * 0.1
	local bw = math.max(8, bounds.w + pad * 2)
	local bh = math.max(12, bounds.h + pad * 2)

	local boxType = ResolveBoxMode(
		PrevCol("ESP_Box2DStyle", "GESP_Box2DStyle", "Bounding Full"),
		PrevFlag("ESP_CornerBoxEnabled", "GESP_CornerBoxEnabled"),
		PrevCol("ESP_CornerBoxType", "GESP_CornerBoxType", "Default")
	)
	local cornerBoxEnabled = (boxType == "Corner Default" or boxType == "Corner Bounding")
	bx, by, bw, bh = ApplyFixedBoxRatio(bx, by, bw, bh, boxType)
	local bc
	if PrevFlag("ESP_Box2DRainbow", "GESP_Box2DRainbow") then
		local ok, col = pcall(GetRainbowCol, ConfigState.ESP_Box2DRainbowSpeed or ConfigState.GESP_Box2DRainbowSpeed or 50)
		bc = ok and col or Color3.fromHSV((tick() * 0.5) % 1, 1, 1)
	else
		bc = PrevCol("ESP_Box2DColor", "GESP_Box2DColor", Theme.Accent)
	end
	local thick = math.max(1, PrevCol("ESP_Box2DThick", "GESP_Box2DThick", 1) or 1)
	if type(thick) ~= "number" then thick = 1 end
	local gradientEnabled = PrevFlag("ESP_Box2DGradient", "GESP_Box2DGradient") == true
	local gradientPrefix = PrevIsGuardMode() and "GESP_" or "ESP_"
	local previewCornerLen = PrevCol("ESP_Box2DCornerLen", "GESP_Box2DCornerLen", 28)
	local style = boxType
	local transp = PrevCol("ESP_Box2DTransp", "GESP_Box2DTransp", 0) or 0
	if type(transp) ~= "number" then transp = 0 end

	if ConfigState.ESP_Box2DFill then
		prevBox2dFill.Position = UDim2.fromOffset(bx, by)
		prevBox2dFill.Size = UDim2.fromOffset(bw, bh)
		prevBox2dFill.BackgroundColor3 = ConfigState.ESP_Box2DFillColor or bc
		prevBox2dFillGradient.Color = ColorSequence.new(bc:Lerp(Color3.new(1,1,1), 0.35), bc:Lerp(Color3.new(0,0,0), 0.45))
		prevBox2dFill.BackgroundTransparency = ConfigState.ESP_Box2DFillTransp or 0.8
		prevBox2dFill.Visible = true
	else
		prevBox2dFill.Visible = false
	end

	if cornerBoxEnabled or style == "Corner" then
		prevBox2d.Visible = false
		prevBox2dOutline.Visible = false
		for _, edge in ipairs(prevBox2dGradientEdges) do edge.Visible = false end
		local ratio = math.clamp((tonumber(previewCornerLen) or 28) / 100, 0.08, 0.7)
		local len = math.clamp(math.floor(math.min(bw, bh) * ratio), 4, math.floor(math.min(bw, bh) * 0.5))
		local function seg(i, px, py, sw, sh, col, useGradient, vertical)
			local f = prevBoxCorners[i]
			f.Position = UDim2.fromOffset(px, py)
			f.Size = UDim2.fromOffset(math.max(1, sw), math.max(1, sh))
			f.BackgroundColor3 = col
			f.BackgroundTransparency = transp
			local gradient = f:FindFirstChildOfClass("UIGradient")
			if gradient then
				gradient.Enabled = useGradient == true
				if useGradient then ApplyBoxGradientSegment(f, gradientPrefix, i, vertical, transp, true) end
			end
			f.Visible = true
		end
		local oc = ConfigState.ESP_Box2DOutline and (ConfigState.ESP_Box2DOutlineColor or Color3.fromRGB(0,0,0)) or bc
		local ot = thick + (ConfigState.ESP_Box2DOutline and 1 or 0)
		if ConfigState.ESP_Box2DOutline then
			seg(1, bx - 1, by - 1, len + 2, ot, oc); seg(2, bx - 1, by - 1, ot, len + 2, oc)
			seg(3, bx + bw - len - 1, by - 1, len + 2, ot, oc); seg(4, bx + bw - ot, by - 1, ot, len + 2, oc)
			seg(5, bx - 1, by + bh - ot, len + 2, ot, oc); seg(6, bx - 1, by + bh - len - 1, ot, len + 2, oc)
			seg(7, bx + bw - len - 1, by + bh - ot, len + 2, ot, oc); seg(8, bx + bw - ot, by + bh - len - 1, ot, len + 2, oc)
		else
			for i = 1, 8 do prevBoxCorners[i].Visible = false end
		end

		seg(1, bx, by, len, thick, bc, gradientEnabled, false); seg(2, bx, by, thick, len, bc, gradientEnabled, true)
		seg(3, bx + bw - len, by, len, thick, bc, gradientEnabled, false); seg(4, bx + bw - thick, by, thick, len, bc, gradientEnabled, true)
		seg(5, bx, by + bh - thick, len, thick, bc, gradientEnabled, false); seg(6, bx, by + bh - len, thick, len, bc, gradientEnabled, true)
		seg(7, bx + bw - len, by + bh - thick, len, thick, bc, gradientEnabled, false); seg(8, bx + bw - thick, by + bh - len, thick, len, bc, gradientEnabled, true)
	else
		for i = 1, 8 do prevBoxCorners[i].Visible = false end
		if ConfigState.ESP_Box2DOutline then
			prevBox2dOutline.Position = UDim2.fromOffset(bx, by)
			prevBox2dOutline.Size = UDim2.fromOffset(bw, bh)
			prevBox2dOutlineStroke.Color = ConfigState.ESP_Box2DOutlineColor or Color3.fromRGB(0,0,0)
			prevBox2dOutlineStroke.Thickness = math.max(1, ConfigState.ESP_Box2DOutlineThick or 1)
			prevBox2dOutlineStroke.Transparency = ConfigState.ESP_Box2DOutlineTransp or 0
			prevBox2dOutline.Visible = true
		else
			prevBox2dOutline.Visible = false
		end
		prevBox2d.Position = UDim2.fromOffset(bx, by)
		prevBox2d.Size = UDim2.fromOffset(bw, bh)
		prevBox2dStroke.Color = bc
		prevBox2dStroke.Thickness = thick
		prevBox2dStroke.Enabled = not gradientEnabled
		prevBox2dStroke.Transparency = transp
		prevBox2d.Visible = true
		if gradientEnabled then
			DrawBoxGradientEdges(prevBox2dGradientEdges, bx, by, bw, bh, thick, transp, gradientPrefix)
		else
			for _, edge in ipairs(prevBox2dGradientEdges) do edge.Visible = false end
		end
	end
end



local function AnchorModel(model)
	for _, v in ipairs(model:GetDescendants()) do
		if v:IsA("BasePart") then
			v.Anchored = true
			v.CanCollide = false
			v.CastShadow = false
		end
	end

	local hum = model:FindFirstChildOfClass("Humanoid")
	if hum then
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.Physics) end)
		hum.PlatformStand = true
	end
end

local function CenterModel(model)
	local root = model:FindFirstChild("HumanoidRootPart")
		or model:FindFirstChild("UpperTorso")
		or model:FindFirstChild("Torso")
	if root then
		pcall(function() model:PivotTo(CFrame.new(0, 1.5, 0)) end)
		return
	end

	local ok, cf, size = pcall(function() return model:GetBoundingBox() end)
	if ok and cf then
		pcall(function() model:PivotTo(CFrame.new(0, size.Y * 0.5, 0)) end)
	end
end

local function BuildSkelLines(model)
	for _, sp in ipairs(prevSkelParts) do pcall(function() sp:Destroy() end) end
	prevSkelParts = {}
	local PREV_BONES_R15 = {
		{"HumanoidRootPart","UpperTorso"}, {"UpperTorso","Head"},
		{"UpperTorso","LeftUpperArm"}, {"LeftUpperArm","LeftLowerArm"}, {"LeftLowerArm","LeftHand"},
		{"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"}, {"RightLowerArm","RightHand"},
		{"HumanoidRootPart","LeftUpperLeg"}, {"LeftUpperLeg","LeftLowerLeg"}, {"LeftLowerLeg","LeftFoot"},
		{"HumanoidRootPart","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"}, {"RightLowerLeg","RightFoot"},
	}
	local PREV_BONES_R6 = {
		{"HumanoidRootPart","Torso"}, {"Torso","Head"},
		{"Torso","Left Arm"}, {"Torso","Right Arm"},
		{"HumanoidRootPart","Left Leg"}, {"HumanoidRootPart","Right Leg"},
	}
	local bones = model:FindFirstChild("UpperTorso") and PREV_BONES_R15 or PREV_BONES_R6
	for i, bone in ipairs(bones) do
		local pA = model:FindFirstChild(bone[1], true)
		local pB = model:FindFirstChild(bone[2], true)
		if pA and pB then
			local len = math.max((pA.Position - pB.Position).Magnitude, 0.05)
			local mid = pA.Position:Lerp(pB.Position, 0.5)
			local cf = CFrame.new(mid, pB.Position) * CFrame.Angles(math.pi/2, 0, 0)
			local sp = Instance.new("Part")
			sp.Size = Vector3.new(0.07, len, 0.07)
			sp.CFrame = cf; sp.Anchored = true; sp.CanCollide = false; sp.CastShadow = false
			sp.Material = Enum.Material.Neon; sp.Color = ConfigState.ESP_SkelColor
			sp.Transparency = 1
			sp.Parent = model
			prevSkelParts[i] = sp
		end
	end
end

local prevHBGui, prevHBBg, prevHBFill = nil, nil, nil
local prevNGui, prevNLabel = nil, nil
local prevDGui, prevDLabel = nil, nil
local prevTGui, prevTLabel = nil, nil
local prevIdleTrack = nil

local function StopPreviewIdle()
	if prevIdleTrack then
		pcall(function() prevIdleTrack:Stop() end)
		prevIdleTrack = nil
	end
end

local function PlayPreviewIdle(model)
	StopPreviewIdle()
	local hum = model and model:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local animator = hum:FindFirstChildOfClass("Animator")
	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = hum
	end
	local isR6 = hum.RigType == Enum.HumanoidRigType.R6 or model:FindFirstChild("Torso")
	local anim = Instance.new("Animation")
	anim.AnimationId = isR6 and "rbxassetid://180435571" or "rbxassetid://507766666"
	local ok, track = pcall(function() return animator:LoadAnimation(anim) end)
	if ok and track then
		track.Looped = true
		pcall(function() track.Priority = Enum.AnimationPriority.Idle end)
		track:Play()
		prevIdleTrack = track
	end
end

local function BuildBillboards(model)
	if prevHBGui then pcall(function() prevHBGui:Destroy() end) end
	if prevNGui then pcall(function() prevNGui:Destroy() end) end
	if prevDGui then pcall(function() prevDGui:Destroy() end) end
	if prevTGui then pcall(function() prevTGui:Destroy() end) end
	prevHBGui, prevNGui, prevDGui, prevTGui = nil, nil, nil, nil
	local function board(adornee, size, offset)
		local g = Instance.new("BillboardGui")
		g.AlwaysOnTop = true
		g.LightInfluence = 0
		g.MaxDistance = 1000
		g.Size = size
		g.StudsOffset = offset
		g.Adornee = adornee
		g.Parent = model
		return g
	end
	local hbAdornee = model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model:FindFirstChild("HumanoidRootPart")
	if hbAdornee then
		prevHBGui = board(hbAdornee, UDim2.fromOffset(8, 70), Vector3.new(-1.6, 0.2, 0))
		prevHBBg = Instance.new("Frame"); prevHBBg.Size = UDim2.fromScale(1,1); prevHBBg.BackgroundColor3 = ConfigState.ESP_HBarBgColor or Color3.fromRGB(20,20,20); prevHBBg.BorderSizePixel = 0; prevHBBg.Parent = prevHBGui
		prevHBFill = Instance.new("Frame"); prevHBFill.Size = UDim2.new(1,0,0.75,0); prevHBFill.AnchorPoint = Vector2.new(0,1); prevHBFill.Position = UDim2.fromScale(0,1); prevHBFill.BorderSizePixel = 0; prevHBFill.BackgroundColor3 = ConfigState.ESP_HBarColHigh; prevHBFill.Parent = prevHBBg
	end
	local nkAdornee = model:FindFirstChild("Head") or hbAdornee
	if nkAdornee then
		prevNGui = board(nkAdornee, UDim2.fromOffset(160, 22), Vector3.new(0, 1.6, 0))
		prevNLabel = Instance.new("TextLabel"); prevNLabel.Size = UDim2.fromScale(1,1); prevNLabel.BackgroundTransparency = 1; prevNLabel.Font = Enum.Font.Code; prevNLabel.TextSize = 14; prevNLabel.TextColor3 = ConfigState.ESP_NickColor; prevNLabel.TextStrokeTransparency = 0; prevNLabel.Text = "inksense"; prevNLabel.Parent = prevNGui
	end
	local dtAdornee = model:FindFirstChild("LowerTorso") or model:FindFirstChild("Torso") or hbAdornee
	if dtAdornee then
		prevDGui = board(dtAdornee, UDim2.fromOffset(100, 18), Vector3.new(0, -2.4, 0))
		prevDLabel = Instance.new("TextLabel"); prevDLabel.Size = UDim2.fromScale(1,1); prevDLabel.BackgroundTransparency = 1; prevDLabel.Font = Enum.Font.Code; prevDLabel.TextSize = 12; prevDLabel.TextColor3 = ConfigState.ESP_DistColor; prevDLabel.TextStrokeTransparency = 0; prevDLabel.Text = "12 st"; prevDLabel.Parent = prevDGui
		prevTGui = board(dtAdornee, UDim2.fromOffset(120, 18), Vector3.new(0, -3.2, 0))
		prevTLabel = Instance.new("TextLabel"); prevTLabel.Size = UDim2.fromScale(1,1); prevTLabel.BackgroundTransparency = 1; prevTLabel.Font = Enum.Font.Code; prevTLabel.TextSize = 12; prevTLabel.TextColor3 = ConfigState.ESP_ToolColor or Color3.new(1,1,1); prevTLabel.TextStrokeTransparency = 0; prevTLabel.Text = "Tool"; prevTLabel.Parent = prevTGui
	end
end

local vpfLoadLabel = Create("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Font = Enum.Font.Code,
	TextSize = 11,
	TextColor3 = Theme.TextDim,
	Text = "Loading avatar...",
	ZIndex = 25,
	Parent = vpf,
})

local function HidePreviewLoading()
	if vpfLoadLabel then
		vpfLoadLabel.Visible = false
		pcall(function() vpfLoadLabel:Destroy() end)
		vpfLoadLabel = nil
	end
end

local function PreparePreviewModel(model)
	if not model then return end
	for _, v in ipairs(model:GetDescendants()) do
		if v:IsA("Script") or v:IsA("LocalScript") or v:IsA("ModuleScript") then
			pcall(function() v:Destroy() end)
		elseif v:IsA("BasePart") then
			v.CanCollide = false
			v.CastShadow = false
			v.Anchored = true
		end
	end

	local hum = model:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.PlatformStand = false
		hum.AutoRotate = false
		hum.WalkSpeed = 0
		hum.JumpPower = 0
		pcall(function() hum:ChangeState(Enum.HumanoidStateType.RunningNoPhysics) end)
	end
	local world = vpf:FindFirstChildOfClass("WorldModel")
	if not world then
		world = Instance.new("WorldModel")
		world.Parent = vpf
	end
	RestorePreviewVisuals()
	ClearPreviewOutline()
	if prevModel then pcall(function() prevModel:Destroy() end) end
	for _, ch in ipairs(world:GetChildren()) do
		pcall(function() ch:Destroy() end)
	end
	prevModel = model
	prevModel.Parent = world
	CenterModel(prevModel)

	for _, v in ipairs(prevModel:GetDescendants()) do
		if v:IsA("BasePart") then
			v.CanCollide = false
			v.CastShadow = false
			v.Anchored = (v.Name == "HumanoidRootPart")
		end
	end
	BuildSkelLines(prevModel)
	BuildBillboards(prevModel)
	pcall(function() PlayPreviewIdle(prevModel) end)
	HidePreviewLoading()
end

TrackThread(task.spawn(function()
	if not ScriptActive then return end
	local function countAcc(m)
		if not m then return 0 end
		local n = 0
		for _, d in ipairs(m:GetDescendants()) do
			if d:IsA("Accessory") or d:IsA("LayeredClothing") then n = n + 1 end
		end
		return n
	end
	local function cloneLive()
		local char = LocalPlayer.Character
		if not char then
			local okw, c = pcall(function() return LocalPlayer.CharacterAdded:Wait() end)
			if okw then char = c end
		end
		if not char or not ScriptActive then return nil end
		pcall(function() char:WaitForChild("Humanoid", 5) end)
		pcall(function() char:WaitForChild("Head", 5) end)
		if not ScriptActive then return nil end
		task.wait(0.15)
		if not ScriptActive then return nil end
		for _, d in ipairs(char:GetDescendants()) do
			pcall(function() d.Archivable = true end)
		end
		pcall(function() char.Archivable = true end)
		local ok, cloned = pcall(function() return char:Clone() end)
		return (ok and cloned) or nil
	end

	local quick = cloneLive()
	if not ScriptActive then
		if quick then pcall(function() quick:Destroy() end) end
		return
	end
	if quick then
		PreparePreviewModel(quick)
	end


	local needCatalog = not prevModel or not prevModel:FindFirstChild("Head")
	if needCatalog then
		local ok, model = pcall(function()
			if type(Players.CreateHumanoidModelFromUserIdAsync) == "function" then
				return Players:CreateHumanoidModelFromUserIdAsync(LocalPlayer.UserId)
			end
			if type(Players.CreateHumanoidModelFromUserId) == "function" then
				return Players:CreateHumanoidModelFromUserId(LocalPlayer.UserId)
			end
			local desc
			if type(Players.GetHumanoidDescriptionFromUserIdAsync) == "function" then
				desc = Players:GetHumanoidDescriptionFromUserIdAsync(LocalPlayer.UserId)
			else
				desc = Players:GetHumanoidDescriptionFromUserId(LocalPlayer.UserId)
			end
			local rig = Enum.HumanoidRigType.R15
			if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Torso") and not LocalPlayer.Character:FindFirstChild("UpperTorso") then
				rig = Enum.HumanoidRigType.R6
			end
			return Players:CreateHumanoidModelFromDescription(desc, rig)
		end)
		if not ScriptActive then
			if ok and model then pcall(function() model:Destroy() end) end
			return
		end
		if ok and model then
			PreparePreviewModel(model)
		end
	end

	if not ScriptActive then return end
	if not prevModel then
		local dummy = Instance.new("Model")
		local function mkPart(name, size, pos, color)
			local part = Instance.new("Part")
			part.Name = name; part.Size = size; part.Position = pos; part.Color = color
			part.Anchored = true; part.Parent = dummy
			return part
		end
		mkPart("HumanoidRootPart", Vector3.new(2,2,1), Vector3.new(0,0,0), Color3.new(1,1,1))
		mkPart("Torso", Vector3.new(2,2,1), Vector3.new(0,0,0), Color3.fromRGB(50,50,100))
		mkPart("Head", Vector3.new(1.2,1.2,1.2), Vector3.new(0,1.6,0), Color3.fromRGB(255,200,150))
		mkPart("Left Arm", Vector3.new(1,2,1), Vector3.new(-1.5,0,0), Color3.fromRGB(255,200,150))
		mkPart("Right Arm", Vector3.new(1,2,1), Vector3.new(1.5,0,0), Color3.fromRGB(255,200,150))
		mkPart("Left Leg", Vector3.new(1,2,1), Vector3.new(-0.5,-2,0), Color3.fromRGB(50,100,50))
		mkPart("Right Leg", Vector3.new(1,2,1), Vector3.new(0.5,-2,0), Color3.fromRGB(50,100,50))
		PreparePreviewModel(dummy)
	end
	HidePreviewLoading()
end))

local prevAngleH = -math.pi * 0.5
local prevAngleV = 0.12
local prevDist   = 7.5
local prevDragging = false
local prevDragLast = Vector2.new()




local prevHover = false
local previewScrollStates = {}
local function SetPreviewScrollLock(locked)
	if locked then
		local ancestor = vpfOuter.Parent
		while ancestor do
			if ancestor:IsA("ScrollingFrame") and previewScrollStates[ancestor] == nil then
				previewScrollStates[ancestor] = ancestor.ScrollingEnabled
				ancestor.ScrollingEnabled = false
			end
			ancestor = ancestor.Parent
		end
	else
		for frame, wasEnabled in pairs(previewScrollStates) do
			if frame and frame.Parent then frame.ScrollingEnabled = wasEnabled end
		end
		table.clear(previewScrollStates)
	end
end
vpfOuter.Active = true
vpf.Active = true

TrackConn(vpfOuter.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseWheel then
		prevHover = true
		prevDist = math.clamp(prevDist - input.Position.Z * 0.55, 2, 22)
	end
end))
TrackConn(vpfOuter.MouseEnter:Connect(function()
	prevHover = true
	SetPreviewScrollLock(true)
end))
TrackConn(vpfOuter.MouseLeave:Connect(function()
	prevHover = false
	if not prevDragging then SetPreviewScrollLock(false) end
end))
TrackConn(vpfOuter.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		prevDragging = true
		prevDragLast = Vector2.new(input.Position.X, input.Position.Y)
		SetPreviewScrollLock(true)
	end
end))
TrackConn(vpfOuter.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		prevDragging = false
		if not prevHover then SetPreviewScrollLock(false) end
	end
end))
TrackConn(UserInputService.InputChanged:Connect(function(input)
	if prevDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local cur = Vector2.new(input.Position.X, input.Position.Y)
		local delta = cur - prevDragLast; prevDragLast = cur
		prevAngleH = prevAngleH + delta.X * 0.012
		prevAngleV = math.clamp(prevAngleV - delta.Y * 0.008, -0.65, 0.65)
	end
end))

TrackConn(UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseWheel and (prevHover or prevDragging) then
		prevDist = math.clamp(prevDist - input.Position.Z * 0.55, 2, 22)
	end
end))

previewGroup:AddCheckbox("Auto Rotate", false, function(v) ConfigState.ESP_PrevAutoRot = v end)
previewGroup:AddSlider("Rotate Speed", 1, 100, 40, "%", function(v) ConfigState.ESP_PrevRotSpeed = v end)
previewGroup:AddButton("Reset Camera", function() prevAngleH = -math.pi * 0.5; prevAngleV = 0.12; prevDist = 7.5 end)
previewGroup:AddDropdown("Preview Mode", {"Player", "Guard"}, "Player", function(v)
	ConfigState.ESP_PrevMode = v
end)


local MainGroup = RebellTab:AddGroupbox("INKSENSE v50", "Left")
local PerformFullUnload
MainGroup:AddButton("Unload Script", function()
	if PerformFullUnload then PerformFullUnload(true) end
end)
MainGroup:AddButton("Remove All World Effects", function()
	ConfigState.FogEnabled = false; ConfigState.RainEnabled = false; ConfigState.SnowEnabled = false
	ConfigState.WorldChangerEnabled = false; ConfigState.Fullbright = false; ConfigState.NightMode = false
	ConfigState.LightingEnabled = false; ConfigState.SunlightEnabled = false
	ConfigState.ExposureValue = 0; ConfigState.ContrastValue = 0; ConfigState.SaturationValue = 0
	pcall(UpdateEverywhereFog); pcall(UpdateColorCorrection)
end)



local function ApplyMenuAccent(hue)
    hue = math.clamp(tonumber(hue) or 0.20, 0, 1)
    local oldMain, oldDark = Theme.UIAccent, Theme.UIAccentDark
    local newMain = Color3.fromHSV(hue, 0.77294686, 0.81176471)
    local newDark = Color3.fromHSV(hue, 0.78666667, 0.58823529)
    Theme.UIAccent, Theme.UIAccentDark = newMain, newDark
    Theme.Accent, Theme.AccentDark = newMain, newDark

    local guiRoot = env._InksenseUI
    if not guiRoot then return end
    for _, obj in ipairs(guiRoot:GetDescendants()) do
        if obj:IsA("GuiObject") then
            if obj.BackgroundColor3 == oldMain then obj.BackgroundColor3 = newMain end
            if obj.BackgroundColor3 == oldDark then obj.BackgroundColor3 = newDark end
            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                if obj.TextColor3 == oldMain then obj.TextColor3 = newMain end
                if obj.TextColor3 == oldDark then obj.TextColor3 = newDark end
            end
        elseif obj:IsA("UIGradient") then
            local oldSeq = obj.Color
            local points = {}
            for _, kp in ipairs(oldSeq.Keypoints) do
                local c = kp.Value
                if c == oldMain then c = newMain elseif c == oldDark then c = newDark end
                table.insert(points, ColorSequenceKeypoint.new(kp.Time, c))
            end
            obj.Color = ColorSequence.new(points)
        end
    end
end

local InfoGroup = MiscTab:AddGroupbox("Info", "Right")
InfoGroup:AddButton("v50 Skeet UI + Fog hybrid fix", function() end)
InfoGroup:AddButton("Fog / Weather / ESP / Preview ready", function() end)

local MiscGroup = MiscTab:AddGroupbox("UI UTILITIES", "Left")
MiscGroup:AddButton("Close All Popups", function()
	if Window.OpenDropdown and Window.OpenDropdown.Close then Window.OpenDropdown.Close() end
	if Window.OpenPicker then Window.OpenPicker.Visible = false end
end)
MiscGroup:AddButton("Center / Reset Window", function()
	if Window and Window.MainFrame then
		Window.MainFrame.Size = UDim2.fromOffset(740, 590)
		Window.MainFrame.Position = UDim2.new(0.5, -370, 0.5, -295)
	end
end)


local UISetGroup = SettingsTab:AddGroupbox("Interface", "Left")
UISetGroup:AddSlider("Notification Duration", 1, 30, 18, "s", function(v) ConfigState.UI_NotifDuration = v end)
UISetGroup:AddSlider("Menu Accent Hue", 0, 100, 21.46, "%", function(v) ConfigState.UI_AccentHue = v / 100; ApplyMenuAccent(v / 100) end)
UISetGroup:AddCheckbox("Notifications", true, function(v) ConfigState.UI_NotifEnabled = v end)
UISetGroup:AddButton("Reset UI Position", function()
	if Window and Window.MainFrame then
		Window.MainFrame.Position = UDim2.new(0.5, -370, 0.5, -295)
		Window.MainFrame.Size = UDim2.new(0, 740, 0, 590)
	end
end)

ApplyMenuAccent(ConfigState.UI_AccentHue)

local BehGroup = SettingsTab:AddGroupbox("Behavior", "Right")
BehGroup:AddButton("Reset All World Settings", function()
	ConfigState.FogEnabled = false; ConfigState.FogTransparency = 75; ConfigState.FogHeight = 90; ConfigState.FogGlare = 0
	ConfigState.RainEnabled = false; ConfigState.SnowEnabled = false
	ConfigState.WorldChangerEnabled = false; ConfigState.Fullbright = false; ConfigState.NightMode = false
	ConfigState.LightingEnabled = false; ConfigState.SunlightEnabled = false
	ConfigState.ExposureValue = 0; ConfigState.ContrastValue = 0; ConfigState.SaturationValue = 0
	ConfigState.TintColor = Color3.fromRGB(255,255,255)
	pcall(UpdateEverywhereFog); pcall(UpdateColorCorrection)
end)
BehGroup:AddButton("Reset All ESP Settings", function()
	ConfigState.ESP_Master = false
	ConfigState.ESP_Box2D = false; ConfigState.ESP_Box3D = false; ConfigState.ESP_HBar = false
	ConfigState.ESP_Skel = false; ConfigState.ESP_Tracer = false; ConfigState.ESP_Arrows = false
	ConfigState.ESP_Nick = false; ConfigState.ESP_Dist = false; ConfigState.ESP_Tool = false
	ConfigState.ESP_HLChams = false; ConfigState.ESP_MatChams = false
	ConfigState.ESP_HeadDot = false; ConfigState.ESP_State = false; ConfigState.ESP_Rig = false
end)


local CfgGroup = ConfigsTab:AddGroupbox("Configuration", "Left")
local function SerializeColor(c)
	if typeof(c) ~= "Color3" then return nil end
	return {R = c.R, G = c.G, B = c.B}
end
local function DeserializeColor(t)
	if type(t) ~= "table" or not t.R then return Color3.new(1,1,1) end
	return Color3.new(t.R, t.G, t.B)
end
local function BuildSaveTable()
	local out = {}
	for k, v in pairs(ConfigState) do
		if typeof(v) == "Color3" then out[k] = SerializeColor(v)
		elseif typeof(v) == "EnumItem" then out[k] = tostring(v)
		elseif type(v) == "number" or type(v) == "boolean" or type(v) == "string" then out[k] = v
		end
	end
	return out
end
local function ApplySaveTable(data)
	if type(data) ~= "table" then return end
	for k, v in pairs(data) do
		if ConfigState[k] ~= nil then
			if typeof(ConfigState[k]) == "Color3" and type(v) == "table" then
				ConfigState[k] = DeserializeColor(v)
			elseif type(ConfigState[k]) == type(v) then
				ConfigState[k] = v
			end
		end
	end
	pcall(UpdateEverywhereFog)
	pcall(UpdateColorCorrection)
end
CfgGroup:AddButton("Save Config (getgenv)", function()
	local ok, enc = pcall(function()
		local data = BuildSaveTable()
		if game:GetService("HttpService") then
			return game:GetService("HttpService"):JSONEncode(data)
		end
		return nil
	end)
	if ok and enc then
		env._InksenseConfig = enc
		if writefile then pcall(writefile, "inksense_config.json", enc) end
	else
		env._InksenseConfig = BuildSaveTable()
	end
end)
CfgGroup:AddButton("Load Config (getgenv)", function()
	local raw = env._InksenseConfig
	if type(raw) == "string" and game:GetService("HttpService") then
		local ok, data = pcall(function() return game:GetService("HttpService"):JSONDecode(raw) end)
		if ok then ApplySaveTable(data) end
	elseif type(raw) == "table" then
		ApplySaveTable(raw)
	elseif isfile and isfile("inksense_config.json") and readfile then
		local ok, data = pcall(function()
			return game:GetService("HttpService"):JSONDecode(readfile("inksense_config.json"))
		end)
		if ok then ApplySaveTable(data) end
	end
end)
CfgGroup:AddButton("Reset Config to Defaults", function()
	ConfigState.FogEnabled = false; ConfigState.FogTransparency = 75; ConfigState.FogHeight = 90; ConfigState.FogGlare = 0
	ConfigState.RainEnabled = false; ConfigState.SnowEnabled = false
	ConfigState.ESP_Master = false
	ConfigState.ExposureValue = 0; ConfigState.ContrastValue = 0; ConfigState.SaturationValue = 0
	pcall(UpdateEverywhereFog); pcall(UpdateColorCorrection)
end)

local CfgInfo = ConfigsTab:AddGroupbox("Notes", "Right")
CfgInfo:AddButton("Saves Color3 / numbers / bools", function() end)
CfgInfo:AddButton("writefile if available", function() end)


local GamesInfo = GamesTab:AddGroupbox("Games", "Left")
GamesInfo:AddButton("Per-game profiles — extend here", function() end)




local PlayerRowsGroup = PlayerListTab:AddGroupbox("PLAYERS", "Left")
local PlayerDetailsGroup = PlayerListTab:AddGroupbox("PLAYER INFO", "Right")
local playerListScroll = PlayerRowsGroup._scroll
local playerDetailsScroll = PlayerDetailsGroup._scroll
local playerListRows = {}
local selectedListPlayer = nil
local selectedHealthConnection = nil

local playerInfoFields = {}
local function AddPlayerInfoField(labelText)
	local holder = Create("Frame", {
		Size = UDim2.new(1, -8, 0, 18),
		BackgroundTransparency = 1,
		ZIndex = 19,
		Parent = playerDetailsScroll,
	})
	Create("TextLabel", {
		Size = UDim2.new(0.42, 0, 1, 0),
		Position = UDim2.fromOffset(4, 0),
		BackgroundTransparency = 1,
		Font = GUI_FONT_BOLD,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.TextDim,
		Text = labelText,
		ZIndex = 20,
		Parent = holder,
	})
	local value = Create("TextLabel", {
		Size = UDim2.new(0.58, -4, 1, 0),
		Position = UDim2.new(0.42, 0, 0, 0),
		BackgroundTransparency = 1,
		Font = GUI_FONT,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextColor3 = Theme.Text,
		Text = "-",
		ZIndex = 20,
		Parent = holder,
	})
	playerInfoFields[labelText] = value
	return value
end

AddPlayerInfoField("Username")
AddPlayerInfoField("Display name")
AddPlayerInfoField("Team")
AddPlayerInfoField("User ID")
AddPlayerInfoField("Rig type")
AddPlayerInfoField("Health")
AddPlayerInfoField("Guard")
local selectedPlayerHint = Create("TextLabel", {
	Size = UDim2.new(1, -8, 0, 28),
	BackgroundTransparency = 1,
	Font = GUI_FONT,
	TextSize = 9,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = Theme.TextDim,
	Text = "Select a player from the list.",
	ZIndex = 20,
	Parent = playerDetailsScroll,
})

local function SetPlayerInfo(player)
	selectedListPlayer = player
	if selectedHealthConnection then
		pcall(function() selectedHealthConnection:Disconnect() end)
		selectedHealthConnection = nil
	end
	local function setField(key, value)
		if playerInfoFields[key] then playerInfoFields[key].Text = tostring(value or "-") end
	end
	if not player then
		setField("Username", "-")
		setField("Display name", "-")
		setField("Team", "-")
		setField("User ID", "-")
		setField("Rig type", "-")
		setField("Health", "-")
		setField("Guard", "-")
		selectedPlayerHint.Text = "Select a player from the list."
	else
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local rig = humanoid and tostring(humanoid.RigType):match("R6") and "R6"
			or (humanoid and "R15" or "Unknown")
		setField("Username", "@" .. player.Name)
		setField("Display name", player.DisplayName)
		setField("Team", player.Team and player.Team.Name or "None")
		setField("User ID", player.UserId)
		setField("Rig type", rig)
		setField("Health", humanoid and (math.floor(humanoid.Health + 0.5) .. " / " .. math.floor(humanoid.MaxHealth + 0.5)) or "Unknown")
		setField("Guard", player:GetAttribute("IsGuard") and "Yes" or "No")
		selectedPlayerHint.Text = "Selected player information"
		if humanoid then
			selectedHealthConnection = TrackConn(humanoid.HealthChanged:Connect(function()
				if selectedListPlayer == player then
					setField("Health", math.floor(humanoid.Health + 0.5) .. " / " .. math.floor(humanoid.MaxHealth + 0.5))
				end
			end))
		end
	end
	for target, row in pairs(playerListRows) do
		if row and row.Parent then
			row.BackgroundColor3 = (target == selectedListPlayer) and Color3.fromRGB(36, 43, 26) or Theme.ControlBottom
			local marker = row:FindFirstChild("SelectionMarker")
			if marker then marker.BackgroundTransparency = (target == selectedListPlayer) and 0 or 1 end
		end
	end
end

local function RefreshPlayerList()
	for player, row in pairs(playerListRows) do
		if row then pcall(function() row:Destroy() end) end
		playerListRows[player] = nil
	end
	local players = Players:GetPlayers()
	table.sort(players, function(a, b)
		local an = string.lower(a.DisplayName .. a.Name)
		local bn = string.lower(b.DisplayName .. b.Name)
		return an < bn
	end)
	if #players == 0 then
		Create("TextLabel", {
			Size = UDim2.new(1, -8, 0, 20),
			BackgroundTransparency = 1,
			Font = GUI_FONT,
			TextSize = 10,
			TextColor3 = Theme.TextDim,
			TextXAlignment = Enum.TextXAlignment.Left,
			Text = "  No players found",
			ZIndex = 20,
			Parent = playerListScroll,
		})
	else
		for index, player in ipairs(players) do
			local row = Create("TextButton", {
				Size = UDim2.new(1, -8, 0, 22),
				BackgroundColor3 = (player == selectedListPlayer) and Color3.fromRGB(36, 43, 26) or Theme.ControlBottom,
				BorderSizePixel = 1,
				BorderColor3 = Theme.MidBorder,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 20,
				Parent = playerListScroll,
			})
			row.LayoutOrder = index + 10
			local marker = Create("Frame", {
				Name = "SelectionMarker",
				Size = UDim2.new(0, 2, 1, -4),
				Position = UDim2.fromOffset(2, 2),
				BackgroundColor3 = Theme.UIAccent,
				BackgroundTransparency = (player == selectedListPlayer) and 0 or 1,
				BorderSizePixel = 0,
				ZIndex = 22,
				Parent = row,
			})
			Create("TextLabel", {
				Size = UDim2.new(0.62, -10, 1, 0),
				Position = UDim2.fromOffset(9, 0),
				BackgroundTransparency = 1,
				Font = GUI_FONT,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = Theme.Text,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Text = player.DisplayName,
				ZIndex = 21,
				Parent = row,
			})
			Create("TextLabel", {
				Size = UDim2.new(0.38, -8, 1, 0),
				Position = UDim2.new(0.62, 0, 0, 0),
				BackgroundTransparency = 1,
				Font = GUI_FONT,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextColor3 = Theme.TextDim,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Text = "@" .. player.Name,
				ZIndex = 21,
				Parent = row,
			})
			TrackConn(row.MouseEnter:Connect(function()
				if selectedListPlayer ~= player then row.BackgroundColor3 = Theme.ControlTop end
			end))
			TrackConn(row.MouseLeave:Connect(function()
				if selectedListPlayer ~= player then row.BackgroundColor3 = Theme.ControlBottom end
			end))
			TrackConn(row.MouseButton1Click:Connect(function() SetPlayerInfo(player) end))
			playerListRows[player] = row
		end
	end
	if selectedListPlayer and not selectedListPlayer.Parent then SetPlayerInfo(nil) end
end

PlayerRowsGroup:AddButton("Refresh players", RefreshPlayerList)
PlayerDetailsGroup:AddButton("Clear selection", function() SetPlayerInfo(nil) end)
RefreshPlayerList()
TrackThread(task.defer(function()
	task.wait()
	RefreshPlayerList()
end))
TrackConn(Players.PlayerAdded:Connect(function()
	TrackThread(task.defer(RefreshPlayerList))
end))
TrackConn(Players.PlayerRemoving:Connect(function(player)
	if player == selectedListPlayer then SetPlayerInfo(nil) end
	TrackThread(task.defer(RefreshPlayerList))
end))

VisualsTab.Select()

local espGui = Create("ScreenGui", { Parent = Window.Gui.Parent, ResetOnSpawn = false, DisplayOrder = 2147483647, IgnoreGuiInset = true })
espGui.Name = "InksenseLiveESP"
env._InksenseESP = espGui
local espObjects  = {}
local drawPools   = {}
local entityData = {}


local function GetHealthColor(pct)

	if ConfigState.ESP_HBarRainbow then return GetRainbowCol(ConfigState.ESP_HBarRainbowSpeed) end
	pct = math.clamp(pct, 0, 1)
	local low = ConfigState.ESP_HBarColLow or Color3.fromRGB(220,50,50)
	local mid = ConfigState.ESP_HBarColMid or Color3.fromRGB(220,180,0)
	local high = ConfigState.ESP_HBarColHigh or Color3.fromRGB(80,200,80)
	if pct <= 0.5 then return low:Lerp(mid, pct * 2)
	else return mid:Lerp(high, (pct - 0.5) * 2) end
end

local function GetESPTextSize(base)
	local b = tonumber(base) or 12
	local scale = math.clamp((ConfigState.ESP_TextScale or 100) / 100, 0.5, 2.5)
	return math.clamp(math.floor(b * scale + 0.5), 6, 72)
end

local function GetESPFont()
	local name = ConfigState.ESP_GlobalFont or "Code"
	local ok, font = pcall(function() return Enum.Font[name] end)
	if ok and font then return font end
	return Enum.Font.Code
end





local function UpdatePreviewOverlays()
	if not prevModel or not prevModel.Parent or not vpcam then
		HidePreviewBox()
		return
	end
	UpdatePreviewChams()
	local abs = vpf.AbsoluteSize
	if abs.X < 4 or abs.Y < 4 then return end

	local bounds = PrevModelBounds(abs)
	if not bounds then return end
	local pad = 1
	local bx, by = bounds.x - pad, bounds.y - pad
	local bw, bh = math.max(8, bounds.w + pad * 2), math.max(12, bounds.h + pad * 2)
	local bcx, bcy = bx + bw * 0.5, by + bh * 0.5
	local head = prevModel:FindFirstChild("Head")
	local root = prevModel:FindFirstChild("HumanoidRootPart") or prevModel:FindFirstChild("UpperTorso") or prevModel:FindFirstChild("Torso")
	local previewHumanoid = prevModel:FindFirstChildOfClass("Humanoid")
	local previewHP = previewHumanoid and math.max(0, math.floor(previewHumanoid.Health + 0.5)) or 100
	local previewMaxHP = previewHumanoid and math.max(1, math.floor(previewHumanoid.MaxHealth + 0.5)) or 100
	local previewHPPct = math.clamp(previewHP / previewMaxHP, 0, 1)
	local font = (GetESPFont and GetESPFont()) or Enum.Font.Code


	if PrevFlag("ESP_Nick", "GESP_Nick") then
		local nc
		if PrevFlag("ESP_NickRainbow", "GESP_NickRainbow") then
			nc = GetRainbowCol(ConfigState.ESP_NickRainbowSpeed or 50)
		else
			nc = PrevCol("ESP_NickColor", "GESP_NickColor", Color3.fromRGB(240,240,240))
		end
		local nm = PrevIsGuardMode() and "INKSENSEDD" or "inksense"
		local ts = PrevCol("ESP_NickSize", "GESP_NickSize", 14) or 14
		local rowY = by - ts - 14
		if ConfigState.ESP_NickShowHP then
			local hpCol = (GetHealthColor and GetHealthColor(previewHPPct)) or Color3.fromRGB(161,207,47)
			local hpStr = tostring(previewHP)
			local chipW = math.max(30, math.floor(ts * 2.6))
			local chipH = math.max(15, ts + 3)
			local nameW = math.clamp(math.floor(#tostring(nm) * ts * 0.62) + 12, 42, 180)
			local totalW = chipW + 4 + nameW
			local left = math.floor(bcx - totalW * 0.5)

			if prevHPChip then
				prevHPChip.Position = UDim2.fromOffset(left, rowY)
				prevHPChip.Size = UDim2.fromOffset(chipW, chipH)
				prevHPChip.BackgroundColor3 = Color3.fromRGB(18, 21, 18)
				prevHPChip.BackgroundTransparency = ConfigState.ESP_NickHPChip and math.clamp(ConfigState.ESP_NickHPChipTransp or 0.12, 0, 0.7) or 1
				prevHPChip.Visible = ConfigState.ESP_NickHPChip and true or false
				if prevHPChipStroke then
					prevHPChipStroke.Enabled = ConfigState.ESP_NickHPChipOutline ~= false
					prevHPChipStroke.Color = ConfigState.ESP_NickHPChipOutlineColor or hpCol
					prevHPChipStroke.Thickness = ConfigState.ESP_NickHPChipOutlineThick or 1
				end
				if prevHPChipCorner then
					prevHPChipCorner.CornerRadius = UDim.new(0, ConfigState.ESP_NickHPChipRound or 3)
				end
			end

			if prevNickHP then
				prevNickHP.RichText = true
				prevNickHP.Text = hpStr
				prevNickHP.TextColor3 = Color3.fromRGB(245,245,245)
				prevNickHP.TextSize = ts
				prevNickHP.Font = font
				prevNickHP.Position = UDim2.fromOffset(left, rowY)
				prevNickHP.Size = UDim2.fromOffset(chipW, chipH)
				prevNickHP.TextStrokeTransparency = 1
				prevNickHP.Visible = true
			end

			prevNickL.Text = nm
			prevNickL.Position = UDim2.fromOffset(left + chipW + 4, rowY)
			prevNickL.Size = UDim2.fromOffset(nameW, chipH)
			prevNickL.TextXAlignment = Enum.TextXAlignment.Left
		else
			if prevHPChip then prevHPChip.Visible = false end
			if prevNickHP then prevNickHP.Visible = false end
			prevNickL.Text = nm
			local nameW = math.clamp(math.floor(#tostring(nm) * ts * 0.62) + 12, 42, 200)
			prevNickL.Position = UDim2.fromOffset(math.floor(bcx - nameW * 0.5), rowY)
			prevNickL.Size = UDim2.fromOffset(nameW, 22)
			prevNickL.TextXAlignment = Enum.TextXAlignment.Center
		end
		prevNickL.TextSize = GetESPTextSize(ts)
		prevNickL.Font = font
		prevNickL.TextColor3 = nc
		prevNickL.TextStrokeColor3 = Color3.fromRGB(0,0,0)
		prevNickL.TextStrokeTransparency = ConfigState.ESP_NickOutline and 0 or 1
		prevNickL.Visible = true
	else
		prevNickL.Visible = false
		if prevHPChip then prevHPChip.Visible = false end
		if prevNickHP then prevNickHP.Visible = false end
	end


	if PrevFlag("ESP_Dist", "GESP_Dist") then
		local dc = ConfigState.ESP_DistRainbow and GetRainbowCol(ConfigState.ESP_DistRainbowSpeed) or (ConfigState.ESP_DistColor or Color3.fromRGB(200,200,200))
		prevDistL.Text = "12 st"
		prevDistL.TextSize = ConfigState.ESP_DistSize or 12
		prevDistL.Font = font
		prevDistL.TextColor3 = dc
		prevDistL.TextStrokeTransparency = 0
		prevDistL.TextXAlignment = Enum.TextXAlignment.Center
		prevDistL.Size = UDim2.fromOffset(100, 18)
		prevDistL.Position = UDim2.fromOffset(bcx - 50, by + bh + 4)
		prevDistL.Visible = true
	else prevDistL.Visible = false end


	if PrevFlag("ESP_HBar", "GESP_HBar") then
		local thick = math.max(2, ConfigState.ESP_HBarThick or 4)
		local gap = 4
		local pos = ConfigState.ESP_HBarPos or "Vertical Left"
		local orient = (pos == "Horizontal Top" or pos == "Horizontal Bottom" or pos == "Top" or pos == "Bottom") and "Horizontal" or "Vertical"
		local offX = ConfigState.ESP_HBarOffsetX or 0
		local offY = ConfigState.ESP_HBarOffsetY or 0
		local hpPct = previewHPPct
		local barX, barY, barW, barH
		if orient == "Horizontal" then
			barW = bw
			barH = thick
			barX = bx + offX
			if pos == "Horizontal Bottom" or pos == "Bottom" then
				barY = by + bh + gap + offY
			else
				barY = by - thick - gap + offY
			end
		else
			barW = thick
			barH = bh
			if pos == "Vertical Right" or pos == "Right" then
				barX = bx + bw + gap + offX
			else
				barX = bx - thick - gap + offX
			end
			barY = by + offY
		end
		prevHBarBg.Position = UDim2.fromOffset(barX, barY)
		prevHBarBg.Size = UDim2.fromOffset(barW, barH)
		prevHBarBg.BackgroundColor3 = ConfigState.ESP_HBarBgColor or Color3.fromRGB(12,12,12)
		prevHBarBg.BackgroundTransparency = ConfigState.ESP_HBarBgTransp or 0.35
		prevHBarBg.Visible = true
		if prevHBarBgStroke then
			prevHBarBgStroke.Enabled = ConfigState.ESP_HBarOutline == true
			prevHBarBgStroke.Color = ConfigState.ESP_HBarOutlineColor or Color3.fromRGB(0,0,0)
			prevHBarBgStroke.Thickness = math.max(1, ConfigState.ESP_HBarOutlineThick or 1)
		end

		if orient == "Horizontal" then
			local fillW = barW * hpPct
			prevHBarFill.Position = UDim2.fromOffset(barX, barY)
			prevHBarFill.Size = UDim2.fromOffset(fillW, barH)
		else
			local fillH = barH * hpPct
			prevHBarFill.Position = UDim2.fromOffset(barX, barY + barH - fillH)
			prevHBarFill.Size = UDim2.fromOffset(barW, fillH)
		end
		prevHBarFill.BackgroundTransparency = 0
		prevHBarFill.Visible = true
		if PrevFlag("ESP_HBarNumber", "GESP_HBarNumber") then
			prevHBarNumber.Text = tostring(previewHP)
			prevHBarNumber.Font = font
			prevHBarNumber.TextSize = PrevCol("ESP_HBarNumberSize", "GESP_HBarNumberSize", 11) or 11
			prevHBarNumber.TextColor3 = PrevCol("ESP_HBarNumberColor", "GESP_HBarNumberColor", Color3.fromRGB(240,240,240))
			prevHBarNumber.TextStrokeColor3 = PrevCol("ESP_HBarNumberOutlineColor", "GESP_HBarNumberOutlineColor", Color3.fromRGB(0,0,0))
			prevHBarNumber.TextStrokeTransparency = PrevFlag("ESP_HBarNumberOutline", "GESP_HBarNumberOutline") and 0 or 1
			if orient == "Horizontal" then
				prevHBarNumber.Position = UDim2.fromOffset(barX + barW * 0.5 - 24, barY - 16)
			else
				local nx = (pos == "Vertical Right" or pos == "Right") and (barX + barW + 2) or (barX - 30)
				prevHBarNumber.Position = UDim2.fromOffset(nx, barY + barH * (1 - hpPct) - 8)
			end
			prevHBarNumber.Size = UDim2.fromOffset(48, 16)
			prevHBarNumber.Visible = true
		else
			prevHBarNumber.Visible = false
		end

		local hbarMode = PrevCol("ESP_HBarMode", "GESP_HBarMode", "HealthBased")
		if hbarMode == "PermanentGradient" and prevHBarFillGrad then
			prevHBarFill.BackgroundColor3 = Color3.new(1,1,1)
			prevHBarFillGrad.Enabled = true
			prevHBarFillGrad.Rotation = (PrevCol("ESP_HBarGradDir", "GESP_HBarGradDir", "Vertical") == "Horizontal") and 0 or 90
			local g1 = PrevCol("ESP_HBarGrad1", "GESP_HBarGrad1", Color3.fromRGB(80,200,255))
			local g2 = PrevCol("ESP_HBarGrad2", "GESP_HBarGrad2", Color3.fromRGB(255,255,255))
			local g3 = PrevCol("ESP_HBarGrad3", "GESP_HBarGrad3", Color3.fromRGB(255,55,55))
			prevHBarFillGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, g1),
				ColorSequenceKeypoint.new(0.5, g2),
				ColorSequenceKeypoint.new(1, g3),
			})
		else
			if prevHBarFillGrad then prevHBarFillGrad.Enabled = false end
			if PrevFlag("ESP_HBarRainbow", "GESP_HBarRainbow") then
				prevHBarFill.BackgroundColor3 = GetRainbowCol(ConfigState.ESP_HBarRainbowSpeed or 50)
			elseif PrevIsGuardMode() then
				prevHBarFill.BackgroundColor3 = PrevCol("ESP_HBarColHigh", "GESP_HBarColHigh", Color3.fromRGB(80, 200, 255))
			else
				prevHBarFill.BackgroundColor3 = (GetHealthColor and GetHealthColor(hpPct)) or Color3.fromRGB(160,210,50)
			end
		end
	else
		prevHBarBg.Visible = false
		prevHBarFill.Visible = false
		prevHBarNumber.Visible = false
	end


	if PrevFlag("ESP_HeadDot", "GESP_HeadDot") and head then
		local sp, on = PrevProject(head.Position + Vector3.new(0, head.Size.Y * 0.65, 0), abs)
		if on then
			local sz = ConfigState.ESP_HeadDotSize or 6
			prevHeadDot.Size = UDim2.fromOffset(sz, sz)
			prevHeadDot.Position = UDim2.fromOffset(sp.X - sz/2, sp.Y - sz/2)
			prevHeadDot.BackgroundColor3 = ConfigState.ESP_HeadDotColor or Color3.new(1,1,1)
			prevHeadDot.Visible = true
		else prevHeadDot.Visible = false end
	else prevHeadDot.Visible = false end


	if ConfigState.ESP_State then
		prevStateL.Text = "Idle"
		prevStateL.TextSize = ConfigState.ESP_StateSize or 10
		prevStateL.Font = font
		prevStateL.TextColor3 = ConfigState.ESP_StateColor or Color3.fromRGB(200,200,200)
		prevStateL.TextStrokeTransparency = 0
		prevStateL.TextXAlignment = Enum.TextXAlignment.Center
		prevStateL.Size = UDim2.fromOffset(120, 16)
		prevStateL.Position = UDim2.fromOffset(bcx - 60, by - 42)
		prevStateL.Visible = true
	else prevStateL.Visible = false end
	if ConfigState.ESP_Rig then
		prevRigL.Text = prevModel:FindFirstChild("UpperTorso") and "R15" or "R6"
		prevRigL.TextSize = ConfigState.ESP_RigSize or 10
		prevRigL.Font = font
		prevRigL.TextColor3 = ConfigState.ESP_RigColor or Color3.fromRGB(200,200,200)
		prevRigL.TextStrokeTransparency = 0
		prevRigL.TextXAlignment = Enum.TextXAlignment.Center
		prevRigL.Size = UDim2.fromOffset(80, 16)
		prevRigL.Position = UDim2.fromOffset(bcx - 40, by - 56)
		prevRigL.Visible = true
	else prevRigL.Visible = false end


	if PrevFlag("ESP_Tracer", "GESP_Tracer") and root then
		local sp, on = PrevProject(root.Position, abs)
		local origin
		if ConfigState.ESP_TracerOrigin == "Top" then origin = Vector2.new(abs.X * 0.5, 2)
		elseif ConfigState.ESP_TracerOrigin == "Center" then origin = Vector2.new(abs.X * 0.5, abs.Y * 0.5)
		else origin = Vector2.new(abs.X * 0.5, abs.Y - 2) end
		local tc = ConfigState.ESP_TracerRainbow and GetRainbowCol(ConfigState.ESP_TracerRainbowSpeed) or (ConfigState.ESP_TracerColor or Theme.Accent)
		PrevDrawLine(prevTracer, origin, on and sp or Vector2.new(bcx, bcy), tc, ConfigState.ESP_TracerThick or 1)
	else prevTracer.Visible = false end


	if PrevFlag("ESP_Box3D", "GESP_Box3D") and root then
		local minP = root.Position + Vector3.new(-1.2, -2.5, -1.2)
		local maxP = root.Position + Vector3.new(1.2, (head and (head.Position.Y - root.Position.Y + 0.8) or 2.8), 1.2)
		local corners = {
			Vector3.new(minP.X,minP.Y,minP.Z), Vector3.new(maxP.X,minP.Y,minP.Z), Vector3.new(maxP.X,minP.Y,maxP.Z), Vector3.new(minP.X,minP.Y,maxP.Z),
			Vector3.new(minP.X,maxP.Y,minP.Z), Vector3.new(maxP.X,maxP.Y,minP.Z), Vector3.new(maxP.X,maxP.Y,maxP.Z), Vector3.new(minP.X,maxP.Y,maxP.Z),
		}
		local sc, allOn = {}, true
		for i, c in ipairs(corners) do
			local s, on = PrevProject(c, abs)
			sc[i] = s
			if not on then allOn = false end
		end
		local col3 = ConfigState.ESP_Box3DRainbow and GetRainbowCol(ConfigState.ESP_Box3DRainbowSpeed) or (ConfigState.ESP_Box3DColor or Theme.Accent)
		local t3 = ConfigState.ESP_Box3DThick or 1
		local edges = {{1,2},{2,3},{3,4},{4,1},{5,6},{6,7},{7,8},{8,5},{1,5},{2,6},{3,7},{4,8}}
		local onFlags = {}
		for i = 1, 8 do
			local _, on = PrevProject(
				(function()
					local hx,hy,hz = (maxP.X-minP.X)*0.5, (maxP.Y-minP.Y)*0.5, (maxP.Z-minP.Z)*0.5
					return corners[i]
				end)(), abs)
			onFlags[i] = sc[i] ~= nil
		end
		for i, e in ipairs(edges) do

			local a, b = e[1], e[2]
			if sc[a] and sc[b] then
				PrevDrawLine(prev3dLines[i], sc[a], sc[b], col3, t3)
			else
				prev3dLines[i].Visible = false
			end
		end
	else
		for i = 1, 12 do prev3dLines[i].Visible = false end
	end


	if ConfigState.ESP_Tool then
		local tc = ConfigState.ESP_ToolRainbow and GetRainbowCol(ConfigState.ESP_ToolRainbowSpeed or 50) or (ConfigState.ESP_ToolColor or Color3.fromRGB(200,200,200))
		local tsize = ConfigState.ESP_ToolSize or 11
		local ty
		if ConfigState.ESP_ToolPos == "Top" then
			ty = by - tsize - 22
		else
			ty = by + bh + 4 + (ConfigState.ESP_Dist and 16 or 0)
		end
		prevDistL.Text = "None"

		if not ConfigState.ESP_State then
			prevStateL.Text = "None"
			prevStateL.TextSize = tsize
			prevStateL.Font = font
			prevStateL.TextColor3 = tc
			prevStateL.TextStrokeTransparency = 0
			prevStateL.TextXAlignment = Enum.TextXAlignment.Center
			prevStateL.Size = UDim2.fromOffset(120, 16)
			prevStateL.Position = UDim2.fromOffset(bcx - 60, ty)
			prevStateL.Visible = true
		end
	end


	if PrevFlag("ESP_Skel", "GESP_Skel") then
		local isR15 = prevModel:FindFirstChild("UpperTorso") ~= nil
		local bones
		if isR15 then
			bones = {
				{"Head","UpperTorso"},
				{"UpperTorso","LowerTorso"},
				{"UpperTorso","LeftUpperArm"}, {"LeftUpperArm","LeftLowerArm"}, {"LeftLowerArm","LeftHand"},
				{"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"}, {"RightLowerArm","RightHand"},
				{"LowerTorso","LeftUpperLeg"}, {"LeftUpperLeg","LeftLowerLeg"}, {"LeftLowerLeg","LeftFoot"},
				{"LowerTorso","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"}, {"RightLowerLeg","RightFoot"},
			}
		else
			bones = {
				{"Head","Torso"},
				{"Torso","Left Arm"}, {"Torso","Right Arm"},
				{"Torso","Left Leg"}, {"Torso","Right Leg"},
			}
		end
		local skelColor = PrevCol("ESP_SkelColor", "GESP_SkelColor", Color3.new(1,1,1))
		if PrevFlag("ESP_SkelRainbow", "GESP_SkelRainbow") then
			skelColor = GetRainbowCol(PrevCol("ESP_SkelRainbowSpeed", "GESP_SkelRainbowSpeed", 50) or 50)
		end
		local thick = math.max(1, tonumber(PrevCol("ESP_SkelThick", "GESP_SkelThick", 1)) or 1)
		local lineIdx = 0
		for _, pair in ipairs(bones) do
			local a = prevModel:FindFirstChild(pair[1], true)
			local b = prevModel:FindFirstChild(pair[2], true)
			if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
				local pa, oa = PrevProject(a.Position, abs)
				local pb, ob = PrevProject(b.Position, abs)
				if oa and ob then
					lineIdx = lineIdx + 1
					local fr = prevSkel2d[lineIdx]
					if fr then PrevDrawLine(fr, pa, pb, skelColor, thick) end
				end
			end
		end
		for i = lineIdx + 1, 24 do
			if prevSkel2d[i] then prevSkel2d[i].Visible = false end
		end

		local headCircleEnabled = PrevFlag("ESP_SkelHead", "GESP_SkelHead") == true
		if headCircleEnabled and head then
			local half = head.Size * 0.5
			local projected = {}
			for _, sx in ipairs({-1, 1}) do
				for _, sy in ipairs({-1, 1}) do
					for _, sz in ipairs({-1, 1}) do
						local worldCorner = (head.CFrame * CFrame.new(half.X * sx, half.Y * sy, half.Z * sz)).Position
						local point, inFront = PrevProject(worldCorner, abs)
						if inFront then table.insert(projected, point) end
					end
				end
			end
			if #projected > 0 then
				local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
				for _, point in ipairs(projected) do
					minX, minY = math.min(minX, point.X), math.min(minY, point.Y)
					maxX, maxY = math.max(maxX, point.X), math.max(maxY, point.Y)
				end
				local configuredSize = math.clamp(tonumber(PrevCol("ESP_SkelHeadSize", "GESP_SkelHeadSize", 15)) or 15, 4, 48)
				local diameter = math.max(configuredSize, math.max(maxX - minX, maxY - minY) + 3)
				diameter = math.clamp(diameter, 6, 64)
				local cx, cy = (minX + maxX) * 0.5, (minY + maxY) * 0.5
				local hx = math.clamp(cx - diameter * 0.5, 1, math.max(1, abs.X - diameter - 1))
				local hy = math.clamp(cy - diameter * 0.5, 1, math.max(1, abs.Y - diameter - 1))
				prevSkelHead.Position = UDim2.fromOffset(hx, hy)
				prevSkelHead.Size = UDim2.fromOffset(diameter, diameter)
				prevSkelHeadStroke.Color = skelColor
				prevSkelHeadStroke.Thickness = math.clamp(thick, 1, 3)
				prevSkelHead.Visible = true
			else
				prevSkelHead.Visible = false
			end
		else
			prevSkelHead.Visible = false
		end
		for _, sp in ipairs(prevSkelParts) do
			if sp and sp.Parent then sp.Transparency = 1 end
		end
	else
		for i = 1, 24 do if prevSkel2d[i] then prevSkel2d[i].Visible = false end end
		prevSkelHead.Visible = false
		for _, sp in ipairs(prevSkelParts) do
			if sp and sp.Parent then sp.Transparency = 1 end
		end
	end
end


local function GetNickHPColor(hp, maxHp)
	local maxValue = math.max(tonumber(maxHp) or 100, 1)
	local hpValue = math.clamp(tonumber(hp) or 0, 0, maxValue)
	local pct = hpValue / maxValue
	if hpValue > 0 and hpValue <= 8 then
		return Color3.fromRGB(0, 0, 0), Color3.fromRGB(220, 30, 30), true
	elseif pct <= 0.20 then
		return Color3.fromRGB(220, 40, 40), Color3.fromRGB(0, 0, 0), false
	elseif pct <= 0.40 then
		return Color3.fromRGB(230, 120, 30), Color3.fromRGB(0, 0, 0), false
	elseif pct <= 0.60 then
		return Color3.fromRGB(235, 210, 45), Color3.fromRGB(0, 0, 0), false
	elseif pct <= 0.80 then
		return Color3.fromRGB(200, 225, 50), Color3.fromRGB(0, 0, 0), false
	else
		return Color3.fromRGB(50, 210, 75), Color3.fromRGB(0, 0, 0), false
	end
end

local function GetScreenPos(pos)
	local cam = workspace.CurrentCamera
	if not cam or typeof(pos) ~= "Vector3" then
		return Vector2.new(0, 0), false
	end
	local ok, sp, on = pcall(function()
		return cam:WorldToViewportPoint(pos)
	end)
	if not ok or not sp then
		return Vector2.new(0, 0), false
	end
	return Vector2.new(sp.X, sp.Y), on and sp.Z > 0
end


local function ClipToViewport(origin, target, vp)
	local x0, y0 = origin.X, origin.Y
	local x1, y1 = target.X, target.Y
	if x1 >= 0 and x1 <= vp.X and y1 >= 0 and y1 <= vp.Y then
		return target
	end
	local dx, dy = x1 - x0, y1 - y0
	if math.abs(dx) < 1e-8 and math.abs(dy) < 1e-8 then
		return origin
	end
	local tEnter, tExit = 0, 1
	local function clipAxis(p, d, minB, maxB)
		if math.abs(d) < 1e-8 then
			if p < minB or p > maxB then tEnter = 1; tExit = 0 end
			return
		end
		local t1 = (minB - p) / d
		local t2 = (maxB - p) / d
		if t1 > t2 then t1, t2 = t2, t1 end
		if t1 > tEnter then tEnter = t1 end
		if t2 < tExit then tExit = t2 end
	end
	clipAxis(x0, dx, 0, vp.X)
	clipAxis(y0, dy, 0, vp.Y)
	if tEnter > tExit or tExit < 0 or tEnter > 1 then

		local sx, sy = dx, dy
		local mag = math.sqrt(sx * sx + sy * sy)
		if mag < 1e-6 then return origin end
		sx, sy = sx / mag, sy / mag
		local margin = 2
		local scaleX = (vp.X/2 - margin) / math.max(1e-4, math.abs(sx))
		local scaleY = (vp.Y/2 - margin) / math.max(1e-4, math.abs(sy))
		local scale = math.min(scaleX, scaleY)
		return Vector2.new(vp.X/2 + sx * scale, vp.Y/2 + sy * scale)
	end
	local t = math.clamp(tExit, 0, 1)
	return Vector2.new(x0 + dx * t, y0 + dy * t)
end


local function IsGuardModel(char)
	if not char or not char:IsA("Model") then return false end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	local plr = Players:GetPlayerFromCharacter(char)
	if plr then
		return plr:GetAttribute("IsGuard") == true
	end
	if tostring(char.Name):match("Guard") then return true end
	if char:FindFirstChild("TypeOfGuard") then return true end
	if char:FindFirstChild("GuardCanKill") then return true end
	if hrp:FindFirstChild("GuardCanKillLockOut") or hrp:FindFirstChild("GuardCanKillLockOn") then return true end
	return false
end

local function CollectGuardModels()
	local list, seen = {}, {}
	local function consider(model)
		if not model or seen[model] then return end
		if not model:IsA("Model") then return end
		if model == (LocalPlayer.Character) then return end
		if not IsGuardModel(model) then return end
		local hum = model:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then return end
		seen[model] = true
		table.insert(list, model)
	end
	local live = workspace:FindFirstChild("Live")
	if live then for _, ch in ipairs(live:GetChildren()) do consider(ch) end end
	local chars = workspace:FindFirstChild("Characters")
	if chars then for _, ch in ipairs(chars:GetChildren()) do consider(ch) end end
	if ConfigState.GuardESP_IncludePlayers then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character and plr:GetAttribute("IsGuard") == true then
				consider(plr.Character)
			end
		end
	end
	return list
end

local function GetCharBounds(char)

	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return nil end
	local cam = workspace.CurrentCamera
	if not cam then return nil end
	local rootSP, rootOn = GetScreenPos(root.Position)
	if not rootOn then return nil end

	local core = char:FindFirstChild("Head") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
	if not core then return nil end
	local coreSP, coreOn = GetScreenPos(core.Position)
	if not coreOn then return nil end

	local bodyNames = {
		"Head", "Torso", "UpperTorso", "LowerTorso",
		"HumanoidRootPart",
		"LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg",
		"LeftFoot", "RightFoot", "Left Leg", "Right Leg",
		"LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
		"LeftHand", "RightHand", "Left Arm", "Right Arm"
	}
	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	local any = false
	for _, name in ipairs(bodyNames) do
		local part = char:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			local cf, sz = part.CFrame, part.Size
			local corners = {
				cf * Vector3.new(-sz.X*0.5, -sz.Y*0.5, 0),
				cf * Vector3.new( sz.X*0.5, -sz.Y*0.5, 0),
				cf * Vector3.new(-sz.X*0.5,  sz.Y*0.5, 0),
				cf * Vector3.new( sz.X*0.5,  sz.Y*0.5, 0),
				part.Position
			}
			for _, wp in ipairs(corners) do
				local sp, on = GetScreenPos(wp)
				if on then
					any = true
					if sp.X < minX then minX = sp.X end
					if sp.Y < minY then minY = sp.Y end
					if sp.X > maxX then maxX = sp.X end
					if sp.Y > maxY then maxY = sp.Y end
				end
			end
		end
	end
	if not any then

		local head = char:FindFirstChild("Head")
		local headSP, headOn = GetScreenPos(head and head.Position or root.Position + Vector3.new(0, 1.5, 0))
		local footSP, footOn = GetScreenPos(root.Position - Vector3.new(0, 3, 0))
		if not (headOn and footOn) then return nil end
		minY = math.min(headSP.Y, footSP.Y)
		maxY = math.max(headSP.Y, footSP.Y)
		local h0 = math.max(maxY - minY, 20)
		local w0 = h0 * 0.55
		minX = rootSP.X - w0/2
		maxX = rootSP.X + w0/2
	end

	local w = math.max(8, maxX - minX)
	local h = math.max(16, maxY - minY)
	local minW = h * 0.42
	if w < minW then
		local cx0 = (minX + maxX) * 0.5
		w = minW
		minX = cx0 - w * 0.5
		maxX = cx0 + w * 0.5
	end
	w = math.max(4, w + (ConfigState.ESP_Box2DWidthOffset or 0))
	h = math.max(4, h + (ConfigState.ESP_Box2DHeightOffset or 0))
	local vp = cam.ViewportSize

	if w > vp.X * 0.95 or h > vp.Y * 0.95 then return nil end
	if w < 4 or h < 8 then return nil end
	if not (minX < vp.X + 40 and maxX > -40 and minY < vp.Y + 40 and maxY > -40) then return nil end

	local cx0 = (minX + maxX) * 0.5
	local cy0 = (minY + maxY) * 0.5
	if math.abs(cx0 - rootSP.X) > math.max(w, 40) * 1.2 then return nil end
	if math.abs(cy0 - rootSP.Y) > math.max(h, 40) * 1.4 then return nil end
	local x = (minX + maxX) / 2 - w / 2
	local y = minY
	local cx = x + w / 2
	local cy = y + h / 2
	return { x = x, y = y, w = w, h = h, cx = cx, cy = cy }
end

local function HidePool(pool)
	if not pool then return end
	local function hideOne(d) if d then d.Visible = false end end
	hideOne(pool.box2d); if pool.box2dGradientEdges then for _, edge in ipairs(pool.box2dGradientEdges) do hideOne(edge) end end; hideOne(pool.box2dOutline); hideOne(pool.box2dOutlineInner); hideOne(pool.box2dFill)
	if pool.corners then for i = 1, 8 do hideOne(pool.corners[i]) end end
	if pool.cornerOut then for i = 1, 8 do hideOne(pool.cornerOut[i]) end end
	if pool.cornerIn then for i = 1, 8 do hideOne(pool.cornerIn[i]) end end
	for i = 1, 12 do hideOne(pool.box3d[i]) end
	for i = 1, 14 do hideOne(pool.skel[i]) end
	hideOne(pool.tracer); hideOne(pool.arrow); hideOne(pool.hbar_shadow); hideOne(pool.hbar_bg); hideOne(pool.hbar_text)
	hideOne(pool.nick); hideOne(pool.nickHP); hideOne(pool.nickHPChip); hideOne(pool.dist); hideOne(pool.tool); hideOne(pool.state); hideOne(pool.rig)
	hideOne(pool.headDot)
	hideOne(pool.skelHead)
end

local function MakePool()
	local pool = { skel = {}, box3d = {}, corners = {} }

	pool.box2dOutline = Create("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 24, Parent = espGui, Visible = false })
	pool.box2dOutlineStroke = Create("UIStroke", { Parent = pool.box2dOutline, Thickness = 3, Color = Color3.fromRGB(0,0,0) })

	pool.box2dOutlineInner = Create("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 27, Parent = espGui, Visible = false })
	pool.box2dOutlineInnerStroke = Create("UIStroke", { Parent = pool.box2dOutlineInner, Thickness = 3, Color = Color3.fromRGB(0,0,0) })
	pool.box2d = Create("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 25, Parent = espGui, Visible = false })
	pool.box2dStroke = Create("UIStroke", { Parent = pool.box2d, Thickness = 1, Enabled = true, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	pool.box2dGradientEdges = {}
	for i = 1, 4 do
		local edge = Create("Frame", { BorderSizePixel = 0, BackgroundColor3 = Color3.new(1,1,1), BackgroundTransparency = 1, Visible = false, ZIndex = 26, Parent = espGui })
		Create("UIGradient", { Rotation = 0, Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(70,70,70)), Parent = edge })
		pool.box2dGradientEdges[i] = edge
	end
	pool.box2dCorner = Create("UICorner", { Parent = pool.box2d })

	pool.box2dFill = Create("Frame", { BorderSizePixel = 0, Parent = espGui, Visible = false })
	pool.box2dFillCorner = Create("UICorner", { Parent = pool.box2dFill })
	pool.box2dFillGradient = Create("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(80,80,80)), Parent = pool.box2dFill })


	for i = 1, 8 do
		pool.corners[i] = Create("Frame", { BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0), ZIndex = 25, Parent = espGui, Visible = false })
		Create("UIGradient", { Rotation = (i % 2 == 1) and 0 or 90, Color = ColorSequence.new(Color3.new(1,1,1), Color3.new(0.5,0.5,0.5)), Parent = pool.corners[i] })
	end
	pool.cornerOut = {}
	pool.cornerIn = {}
	for i = 1, 8 do
		pool.cornerOut[i] = Create("Frame", { BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0), ZIndex = 24, Parent = espGui, Visible = false })
		pool.cornerIn[i] = Create("Frame", { BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0), ZIndex = 27, Parent = espGui, Visible = false })
	end

	for i = 1, 12 do pool.box3d[i] = Create("Frame", { BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Parent = espGui, Visible = false }) end
	for i = 1, 14 do pool.skel[i] = Create("Frame", { BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Parent = espGui, Visible = false }) end

	pool.tracer = Create("Frame", { BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Parent = espGui, Visible = false })
	pool.arrow = Create("TextLabel", { BackgroundTransparency = 1, Text = "▼", Font = Enum.Font.GothamBold, Parent = espGui, Visible = false })

	pool.hbar_shadow = Create("Frame", { BorderSizePixel = 0, Parent = espGui, Visible = false, ZIndex = 1 })
	pool.hbar_shadowCorner = Create("UICorner", { Parent = pool.hbar_shadow })
	pool.hbar_bg = Create("Frame", { BorderSizePixel = 0, Parent = espGui, Visible = false, ZIndex = 2 })
	pool.hbar_bgCorner = Create("UICorner", { Parent = pool.hbar_bg })
	pool.hbar_bgStroke = Create("UIStroke", { Thickness = 1, Color = Color3.fromRGB(0,0,0), Transparency = 1, Parent = pool.hbar_bg })
	pool.hbar_fill = Create("Frame", { BorderSizePixel = 0, Parent = pool.hbar_bg, Size = UDim2.fromScale(1, 1) })
	pool.hbar_fillCorner = Create("UICorner", { Parent = pool.hbar_fill })
	pool.hbar_fillGrad = Create("UIGradient", { Enabled = false, Parent = pool.hbar_fill })
	pool.hbar_text = Create("TextLabel", { BackgroundTransparency = 1, Parent = espGui, Visible = false })

	pool.nick = Create("TextLabel", { BackgroundTransparency = 1, Parent = espGui, Visible = false, TextStrokeTransparency = 0 })
	pool.nickHPChip = Create("Frame", { BorderSizePixel = 0, Parent = espGui, Visible = false, BackgroundColor3 = Color3.fromRGB(50,210,75) })
	pool.nickHPChipCorner = Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = pool.nickHPChip })
	pool.nickHPChipStroke = Create("UIStroke", { Thickness = 1, Color = Color3.fromRGB(0,0,0), Parent = pool.nickHPChip })
	pool.nickHP = Create("TextLabel", { BackgroundTransparency = 1, Parent = espGui, Visible = false, TextStrokeTransparency = 0, TextXAlignment = Enum.TextXAlignment.Center })
	pool.dist = Create("TextLabel", { BackgroundTransparency = 1, Parent = espGui, Visible = false, TextStrokeTransparency = 0 })
	pool.tool = Create("TextLabel", { BackgroundTransparency = 1, Parent = espGui, Visible = false, TextStrokeTransparency = 0 })
	pool.state = Create("TextLabel", { BackgroundTransparency = 1, Parent = espGui, Visible = false, TextStrokeTransparency = 0 })
	pool.rig = Create("TextLabel", { BackgroundTransparency = 1, Parent = espGui, Visible = false, TextStrokeTransparency = 0 })

	pool.headDot = Create("Frame", { BorderSizePixel = 0, Parent = espGui, Visible = false })
	pool.headDotCorner = Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = pool.headDot })
	pool.skelHead = Create("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Parent = espGui, Visible = false })
	Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = pool.skelHead })
	pool.skelHeadStroke = Create("UIStroke", { Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = pool.skelHead })

	return pool
end



local function TracerAimPoint(cam, worldPos, vp, origin)

	local sp = cam:WorldToViewportPoint(worldPos)
	local sx, sy, sz = sp.X, sp.Y, sp.Z
	if sz > 0.05 then
		local projected = Vector2.new(sx, sy)
		if sx >= 0 and sx <= vp.X and sy >= 0 and sy <= vp.Y then
			return projected
		end
		return ClipToViewport(origin, projected, vp)
	end

	local rel = cam.CFrame:PointToObjectSpace(worldPos)

	local dx = rel.X
	local dy = -rel.Y
	local mag = math.sqrt(dx * dx + dy * dy)
	if mag < 1e-3 then
		return nil
	end
	dx, dy = dx / mag, dy / mag

	local tHit = math.huge
	if dx > 1e-6 then tHit = math.min(tHit, (vp.X - 2 - origin.X) / dx)
	elseif dx < -1e-6 then tHit = math.min(tHit, (2 - origin.X) / dx) end
	if dy > 1e-6 then tHit = math.min(tHit, (vp.Y - 2 - origin.Y) / dy)
	elseif dy < -1e-6 then tHit = math.min(tHit, (2 - origin.Y) / dy) end
	if tHit == math.huge or tHit < 0 then
		return nil
	end
	return Vector2.new(
		math.clamp(origin.X + dx * tHit, 2, math.max(2, vp.X - 2)),
		math.clamp(origin.Y + dy * tHit, 2, math.max(2, vp.Y - 2))
	)
end

local function UpdateLine(frame, p1, p2, color, thickness)
	if not frame then return end
	local delta = p2 - p1
	local length = delta.Magnitude
	if length < 0.5 then
		frame.Visible = false
		return
	end
	local angle = math.deg(math.atan2(delta.Y, delta.X))

	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	local midX = (p1.X + p2.X) * 0.5
	local midY = (p1.Y + p2.Y) * 0.5
	frame.Position = UDim2.fromOffset(midX, midY)
	frame.Size = UDim2.fromOffset(length, math.max(1, thickness))
	frame.Rotation = angle
	frame.BackgroundColor3 = color
	frame.BackgroundTransparency = 0
	frame.Visible = true
end


local function UpdateCornerBoxOn(frames, x, y, w, h, color, thickness, transparency, gradientEnabled, gradientPrefix, cornerLength)
	if not frames then return end
	local t = math.max(1, thickness or 1)
	local ratio = math.clamp((tonumber(cornerLength) or ConfigState.ESP_Box2DCornerLen or 28) / 100, 0.08, 0.7)
	local len = math.clamp(math.floor(math.min(w, h) * ratio), 4, math.max(4, math.floor(math.min(w, h) * 0.5)))
	local function seg(i, px, py, sw, sh, vertical)
		local f = frames[i]
		if not f then return end
		f.Rotation = 0
		f.AnchorPoint = Vector2.new(0, 0)
		f.Position = UDim2.fromOffset(px, py)
		f.Size = UDim2.fromOffset(math.max(1, sw), math.max(1, sh))
		f.BackgroundColor3 = color
		f.BackgroundTransparency = transparency or 0
		local gradient = f:FindFirstChildOfClass("UIGradient")
		if gradient then
			gradient.Enabled = gradientEnabled == true
			if gradientEnabled then ApplyBoxGradientSegment(f, gradientPrefix, i, vertical, transparency, true) end
		end
		f.Visible = true
	end
	seg(1, x, y, len, t, false)
	seg(2, x, y, t, len, true)
	seg(3, x + w - len, y, len, t, false)
	seg(4, x + w - t, y, t, len, true)
	seg(5, x, y + h - t, len, t, false)
	seg(6, x, y + h - len, t, len, true)
	seg(7, x + w - len, y + h - t, len, t, false)
	seg(8, x + w - t, y + h - len, t, len, true)
end

local function HideCorners(pool)
	if not pool then return end
	if pool.corners then for i = 1, 8 do if pool.corners[i] then pool.corners[i].Visible = false end end end
	if pool.cornerOut then for i = 1, 8 do if pool.cornerOut[i] then pool.cornerOut[i].Visible = false end end end
	if pool.cornerIn then for i = 1, 8 do if pool.cornerIn[i] then pool.cornerIn[i].Visible = false end end end
end


local modelPools = {}
local function EnsurePoolModel(model)
	local key = tostring(model)
	if modelPools[key] then return modelPools[key] end

	local fake = { UserId = -math.abs(#modelPools + 1000), Name = model.Name, Character = model }
	local pool = EnsurePool(fake)
	modelPools[key] = pool
	pool._modelKey = key
	return pool
end
local function EnsurePool(player)
	if not drawPools[player] then drawPools[player] = MakePool() end
	return drawPools[player]
end

local R15_SKEL = {
	{"HumanoidRootPart","UpperTorso"}, {"UpperTorso","Head"},
	{"UpperTorso","LeftUpperArm"}, {"LeftUpperArm","LeftLowerArm"}, {"LeftLowerArm","LeftHand"},
	{"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"}, {"RightLowerArm","RightHand"},
	{"HumanoidRootPart","LeftUpperLeg"}, {"LeftUpperLeg","LeftLowerLeg"}, {"LeftLowerLeg","LeftFoot"},
	{"HumanoidRootPart","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"}, {"RightLowerLeg","RightFoot"},
}
local R6_SKEL = {
	{"Torso", "Head"},
	{"Torso", "Left Arm"},
	{"Torso", "Right Arm"},
	{"Torso", "Left Leg"},
	{"Torso", "Right Leg"},
}

local function GetSkelTable(char)
	if char:FindFirstChild("UpperTorso") then return R15_SKEL
	elseif char:FindFirstChild("Torso") then return R6_SKEL end
	return {}
end

local friendIds = {}
TrackThread(task.spawn(function()
	local ok, pages = pcall(function() return Players:GetFriendsAsync(LocalPlayer.UserId) end)
	if ok and pages then
		while ScriptActive do
			for _, item in ipairs(pages:GetCurrentPage()) do
				if not ScriptActive then break end
				friendIds[item.Id] = true
			end
			if pages.IsFinished or not ScriptActive then break end
			pages:AdvanceToNextPageAsync()
		end
	end
end))

local function GetStateString(humanoid)
	if not humanoid then return "Unknown" end
	local state = humanoid:GetState()
	local moveMag = humanoid.MoveDirection.Magnitude

	if state == Enum.HumanoidStateType.Dead then return "Dead"
	elseif state == Enum.HumanoidStateType.Jumping or state == Enum.HumanoidStateType.Freefall then return "Jumping"
	elseif state == Enum.HumanoidStateType.Climbing then return "Climbing"
	elseif state == Enum.HumanoidStateType.Swimming then return "Swimming"
	elseif state == Enum.HumanoidStateType.Seated then return "Sitting"
	elseif state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.Physics then return "Ragdoll"
	elseif moveMag > 0.1 then return "Running"
	else return "Idle" end
end

local function InitESP(player)
	if espObjects[player] then return end
	local data = { hl = nil, connections = {}, matSaved = {} }
	espObjects[player] = data
	local function setupHL(char)
		if not ScriptActive then return end
		if data.hl then pcall(function() data.hl:Destroy() end); data.hl = nil end
		if ConfigState.ESP_HLChams and char then
			local ok, hl = pcall(function()
				local h = Instance.new("Highlight"); h.Name = "InksensePlayerHighlight"; h.Adornee = char; h.Parent = char
				h.FillColor = ConfigState.ESP_HLFillColor; h.OutlineColor = ConfigState.ESP_HLOutColor
				h.FillTransparency    = ConfigState.ESP_HLFillOn  and ConfigState.ESP_HLFillTransp or 1
				h.OutlineTransparency = ConfigState.ESP_HLOutOn   and ConfigState.ESP_HLOutTransp  or 1
				return h
			end)
			if ok then data.hl = hl end
		end
	end
	local function onChar(char)
		if not ScriptActive then return end
		pcall(function() char:WaitForChild("HumanoidRootPart", 4) end)
		if not ScriptActive then return end
		setupHL(char)
	end
	if player.Character then TrackThread(task.spawn(onChar, player.Character)) end
	local cc = TrackConn(player.CharacterAdded:Connect(function(c) TrackThread(task.spawn(onChar, c)) end))
	table.insert(data.connections, cc)
end

local function RemoveESP(player)
	local data = espObjects[player]
	if data then
		for _, c in ipairs(data.connections) do pcall(function() c:Disconnect() end) end
		if data.hl then pcall(function() data.hl:Destroy() end) end
		if data.matHl then pcall(function() data.matHl:Destroy() end) end
		if data.matAdorn then
			for _, ad in pairs(data.matAdorn) do pcall(function() ad:Destroy() end) end
			data.matAdorn = nil
		end
		espObjects[player] = nil
	end
	local pool = drawPools[player]
	if pool then
		HidePool(pool)

		for k, v in pairs(pool) do
			if typeof(v) == "Instance" then pcall(function() v:Destroy() end)
			elseif type(v) == "table" then
				for _, inst in pairs(v) do
					if typeof(inst) == "Instance" then pcall(function() inst:Destroy() end) end
				end
			end
		end
		drawPools[player] = nil
	end
end

for _, p in ipairs(Players:GetPlayers()) do if p ~= LocalPlayer then InitESP(p) end end
TrackConn(Players.PlayerAdded:Connect(function(p) if p ~= LocalPlayer then InitESP(p) end end))
TrackConn(Players.PlayerRemoving:Connect(RemoveESP))

TrackConn(RunService.RenderStepped:Connect(function(dt)
	if not ScriptActive then return end
	do
		if ConfigState.ESP_PrevAutoRot then prevAngleH = prevAngleH + dt * (ConfigState.ESP_PrevRotSpeed * 0.001) end
		local cosH = math.cos(prevAngleH); local sinH = math.sin(prevAngleH)
		local cosV = math.cos(prevAngleV); local sinV = math.sin(prevAngleV)
		local pivotY = 1.3
		if prevModel then local root = prevModel:FindFirstChild("HumanoidRootPart") if root then pivotY = root.Position.Y end end
		vpcam.FieldOfView = 50
		vpcam.CFrame = CFrame.new(Vector3.new(cosH * cosV * prevDist, sinV * prevDist + pivotY, sinH * cosV * prevDist), Vector3.new(0, pivotY, 0))


		if ConfigState.ESP_Skel and prevModel and (#prevSkelParts == 0 or not (prevSkelParts[1] and prevSkelParts[1].Parent)) then
			pcall(function() BuildSkelLines(prevModel) end)
		end

		for _, sp in ipairs(prevSkelParts) do
			if sp and sp.Parent then
				sp.Transparency = 1
			end
		end
		pcall(UpdatePreviewBox2D)
		pcall(UpdatePreviewOverlays)

		if prevModel and prevModel.Parent and (not prevHBGui or not prevHBGui.Parent) then
			pcall(function() BuildBillboards(prevModel) end)
		end
		if prevHBGui then
			prevHBGui.Enabled = ConfigState.ESP_HBar == true
			if ConfigState.ESP_HBar and prevHBBg and prevHBFill then
				prevHBBg.BackgroundColor3 = ConfigState.ESP_HBarBgColor or Color3.fromRGB(12,12,12)
				prevHBFill.BackgroundColor3 = GetHealthColor(0.75)
			end
		end
		if prevNGui then
			prevNGui.Enabled = ConfigState.ESP_Nick == true
			if ConfigState.ESP_Nick and prevNLabel then
				local nc = ConfigState.ESP_NickRainbow and GetRainbowCol(ConfigState.ESP_NickRainbowSpeed) or ConfigState.ESP_NickColor
				local nm = "inksense"
				if ConfigState.ESP_NickShowHP then
					local hpCol = GetNickHPColor(100, 100)
					if type(hpCol) == "table" or typeof(hpCol) == "Color3" then end
					local hc = GetNickHPColor(100, 100)

					local hpc = select(1, GetNickHPColor(100, 100))
					prevNLabel.Text = string.format("[%d] %s", 100, nm)
					prevNLabel.TextColor3 = nc

					prevNLabel.TextStrokeColor3 = hpc
					prevNLabel.TextStrokeTransparency = 0
				else
					prevNLabel.Text = nm
					prevNLabel.TextColor3 = nc
					prevNLabel.TextStrokeTransparency = ConfigState.ESP_NickOutline and 0 or 1
				end
			end
		end
		if prevDGui then
			prevDGui.Enabled = ConfigState.ESP_Dist == true
			if ConfigState.ESP_Dist and prevDLabel then
				prevDLabel.TextColor3 = ConfigState.ESP_DistRainbow and GetRainbowCol(ConfigState.ESP_DistRainbowSpeed) or ConfigState.ESP_DistColor
				prevDLabel.Text = "12 st"
			end
		end
		if prevTGui then
			prevTGui.Enabled = ConfigState.ESP_Tool == true
			if ConfigState.ESP_Tool and prevTLabel then
				prevTLabel.TextColor3 = ConfigState.ESP_ToolRainbow and GetRainbowCol(ConfigState.ESP_ToolRainbowSpeed) or (ConfigState.ESP_ToolColor or Color3.new(1,1,1))
				prevTLabel.Text = "Tool"
			end
		end
	end

	if not ConfigState.ESP_Master and not ConfigState.GuardESP_Master then
		for _, pool in pairs(drawPools) do HidePool(pool) end
		return
	end

	local cam = workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	local localChar = LocalPlayer.Character
	local localRoot = localChar and localChar:FindFirstChild("HumanoidRootPart")

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local char = player.Character
			local pool = EnsurePool(player)
			local isGuardPlr = player:GetAttribute("IsGuard") == true

			if isGuardPlr and not ConfigState.GuardESP_Master then
				HidePool(pool)
			elseif isGuardPlr and ConfigState.GuardESP_Master and not ConfigState.ESP_Master then

			end
			if not char or not char.Parent then HidePool(pool)
			elseif isGuardPlr and not ConfigState.GuardESP_Master then
				HidePool(pool)
			elseif (not isGuardPlr) and not ConfigState.ESP_Master then
				HidePool(pool)
			else
				local root = char:FindFirstChild("HumanoidRootPart")
				if not root then HidePool(pool)
				else
					local humanoid = char:FindFirstChildOfClass("Humanoid")
					local hp    = humanoid and humanoid.Health    or 100
					local maxHp = humanoid and humanoid.MaxHealth or 100
					local hpPct = maxHp > 0 and math.clamp(hp / maxHp, 0, 1) or 0
					local distance = localRoot and (root.Position - localRoot.Position).Magnitude or 0
					local bounds = GetCharBounds(char)
					local onScreen = bounds ~= nil
					if not onScreen then
						HidePool(pool)
					end

					local isFriend = ConfigState.ESP_Friend and friendIds[player.UserId]
					local mainColor
					if isGuardPlr and ConfigState.GuardESP_Master then
						mainColor = ConfigState.GESP_Box2DColor or Color3.fromRGB(255, 55, 55)
					else
						mainColor = isFriend and ConfigState.ESP_FriendColor or ConfigState.ESP_Box2DColor
					end
					if humanoid and humanoid.Health <= 0 and humanoid:GetState() == Enum.HumanoidStateType.Dead then
						HidePool(pool)
						onScreen = false
					end

					if ConfigState.ESP_Box2D and onScreen then
						local bx,by,bw,bh = bounds.x, bounds.y, bounds.w, bounds.h
						local bc = ConfigState.ESP_Box2DRainbow and GetRainbowCol(ConfigState.ESP_Box2DRainbowSpeed) or mainColor
						local gradientPrefix = (isGuardPlr and ConfigState.GuardESP_Master) and "GESP_" or "ESP_"
						local gradientEnabled = ConfigState[gradientPrefix .. "Box2DGradient"] == true
						local strokeCol = ConfigState.ESP_Box2DOutline and (ConfigState.ESP_Box2DOutlineColor or Color3.fromRGB(0,0,0)) or bc
						local strokeThick = math.max(1, ConfigState.ESP_Box2DThick or 1)

						local style = ResolveBoxMode(ConfigState.ESP_Box2DStyle, ConfigState.ESP_CornerBoxEnabled, ConfigState.ESP_CornerBoxType)
						local cornerBoxEnabled = (style == "Corner Default" or style == "Corner Bounding")
						bx, by, bw, bh = ApplyFixedBoxRatio(bx, by, bw, bh, style)

						if ConfigState.ESP_Box2DFill then
							pool.box2dFill.Position = UDim2.fromOffset(bx, by)
							pool.box2dFill.Size = UDim2.fromOffset(bw, bh)
							pool.box2dFill.BackgroundColor3 = ConfigState.ESP_Box2DFillColor or bc
							pool.box2dFillGradient.Color = ColorSequence.new(bc:Lerp(Color3.new(1,1,1), 0.35), bc:Lerp(Color3.new(0,0,0), 0.45))
							pool.box2dFill.BackgroundTransparency = ConfigState.ESP_Box2DFillTransp or 0.8
							pool.box2dFillCorner.CornerRadius = UDim.new(0, ConfigState.ESP_Box2DRoundness or 0)
							pool.box2dFill.Visible = true
						else
							pool.box2dFill.Visible = false
						end

						if cornerBoxEnabled then
							for _, edge in ipairs(pool.box2dGradientEdges or {}) do edge.Visible = false end
							pool.box2d.Visible = false
							if pool.box2dOutline then pool.box2dOutline.Visible = false end
							if pool.box2dOutlineInner then pool.box2dOutlineInner.Visible = false end
							local oMode = ConfigState.ESP_Box2DOutlineMode or "Both"
							local oThickReq = math.clamp(math.floor(ConfigState.ESP_Box2DOutlineThick or 1), 1, 5)
							local oThick = math.min(oThickReq, math.max(1, math.floor(math.min(bw, bh) * 0.12)))
							local oTrans = ConfigState.ESP_Box2DOutlineTransp or 0
							local oCol = ConfigState.ESP_Box2DOutlineColor or Color3.fromRGB(0,0,0)
							if ConfigState.ESP_Box2DOutline then
								if oMode == "Outside" or oMode == "Both" then
									UpdateCornerBoxOn(pool.cornerOut, bx - 1, by - 1, bw + 2, bh + 2, oCol, oThick, oTrans)
								elseif pool.cornerOut then
									for i = 1, 8 do if pool.cornerOut[i] then pool.cornerOut[i].Visible = false end end
								end
								if oMode == "Inside" or oMode == "Both" then
									UpdateCornerBoxOn(pool.cornerIn or pool.cornerOut, bx + 1, by + 1, math.max(1, bw - 2), math.max(1, bh - 2), oCol, oThick, oTrans)
								elseif pool.cornerIn then
									for i = 1, 8 do if pool.cornerIn[i] then pool.cornerIn[i].Visible = false end end
								end
							else
								if pool.cornerOut then for i = 1, 8 do if pool.cornerOut[i] then pool.cornerOut[i].Visible = false end end end
								if pool.cornerIn then for i = 1, 8 do if pool.cornerIn[i] then pool.cornerIn[i].Visible = false end end end
							end
							UpdateCornerBoxOn(pool.corners, bx, by, bw, bh, bc, strokeThick, ConfigState.ESP_Box2DTransp or 0, gradientEnabled, gradientPrefix, ConfigState[gradientPrefix .. "Box2DCornerLen"])
						else

							HideCorners(pool)
							local oMode = ConfigState.ESP_Box2DOutlineMode or "Both"

							local oThickReq = math.clamp(math.floor(ConfigState.ESP_Box2DOutlineThick or 1), 1, 5)
							local oThick = math.min(oThickReq, math.max(1, math.floor(math.min(bw, bh) * 0.12)))
							local oTrans = ConfigState.ESP_Box2DOutlineTransp or 0
							local oCol = ConfigState.ESP_Box2DOutlineColor or Color3.fromRGB(0,0,0)
							local function applyStroke(stroke)
								if not stroke then return end
								stroke.Color = oCol
								stroke.Thickness = oThick
								stroke.Transparency = oTrans
								pcall(function() stroke.LineJoinMode = Enum.LineJoinMode.Miter end)
							end

							local function setOuter(fr, st)
								if not fr then return end
								fr.Position = UDim2.fromOffset(bx, by)
								fr.Size = UDim2.fromOffset(bw, bh)
								fr.ZIndex = (pool.box2d and pool.box2d.ZIndex or 20) - 1
								applyStroke(st)
								fr.Visible = true
							end

							local function setInner(fr, st)
								if not fr then return end
								local inset = 1
								local iw, ih = bw - inset * 2, bh - inset * 2
								if iw < 4 or ih < 4 then
									fr.Visible = false
									return
								end
								fr.Position = UDim2.fromOffset(bx + inset, by + inset)
								fr.Size = UDim2.fromOffset(iw, ih)
								fr.ZIndex = (pool.box2d and pool.box2d.ZIndex or 20) + 1
								applyStroke(st)
								fr.Visible = true
							end
							if ConfigState.ESP_Box2DOutline then
								if oMode == "Outside" then
									setOuter(pool.box2dOutline, pool.box2dOutlineStroke)
									if pool.box2dOutlineInner then pool.box2dOutlineInner.Visible = false end
								elseif oMode == "Inside" then
									if pool.box2dOutline then pool.box2dOutline.Visible = false end
									setInner(pool.box2dOutlineInner or pool.box2dOutline, pool.box2dOutlineInnerStroke or pool.box2dOutlineStroke)
								else
									setOuter(pool.box2dOutline, pool.box2dOutlineStroke)
									setInner(pool.box2dOutlineInner, pool.box2dOutlineInnerStroke)
								end
							else
								if pool.box2dOutline then pool.box2dOutline.Visible = false end
								if pool.box2dOutlineInner then pool.box2dOutlineInner.Visible = false end
							end
							pool.box2d.Position = UDim2.fromOffset(bx, by)
							pool.box2d.Size = UDim2.fromOffset(bw, bh)
							pool.box2dStroke.Color = bc
							pool.box2dStroke.Thickness = strokeThick
							pool.box2dStroke.Enabled = not gradientEnabled
							pool.box2dStroke.Transparency = ConfigState.ESP_Box2DTransp or 0
							pool.box2dCorner.CornerRadius = UDim.new(0, ConfigState.ESP_Box2DRoundness or 0)
							pool.box2d.Visible = true

							if gradientEnabled then
	DrawBoxGradientEdges(pool.box2dGradientEdges, bx, by, bw, bh, strokeThick, ConfigState.ESP_Box2DTransp or 0, gradientPrefix)
else
	for _, edge in ipairs(pool.box2dGradientEdges or {}) do edge.Visible = false end
end
						end
					else
						pool.box2d.Visible = false
						for _, edge in ipairs(pool.box2dGradientEdges or {}) do edge.Visible = false end
						if pool.box2dOutline then pool.box2dOutline.Visible = false end
						if pool.box2dOutlineInner then pool.box2dOutlineInner.Visible = false end
						pool.box2dFill.Visible = false
						HideCorners(pool)
					end

					if ConfigState.ESP_Box3D and onScreen then
						local head3 = char:FindFirstChild("Head")
						local minP = root.Position + Vector3.new(-1.4, -2.6, -1.4)
						local maxP = root.Position + Vector3.new(1.4, (head3 and head3.Position.Y - root.Position.Y + head3.Size.Y*0.5 + 0.1 or 3.1), 1.4)
						local c3 = { Vector3.new(minP.X,minP.Y,minP.Z), Vector3.new(maxP.X,minP.Y,minP.Z), Vector3.new(maxP.X,minP.Y,maxP.Z), Vector3.new(minP.X,minP.Y,maxP.Z), Vector3.new(minP.X,maxP.Y,minP.Z), Vector3.new(maxP.X,maxP.Y,minP.Z), Vector3.new(maxP.X,maxP.Y,maxP.Z), Vector3.new(minP.X,maxP.Y,maxP.Z), }
						local sc3 = {}; local vis3 = true
						for i, c in ipairs(c3) do
							local sp, on = GetScreenPos(c)
							sc3[i] = sp
							if not on then vis3 = false end
						end
						local col3 = ConfigState.ESP_Box3DRainbow and GetRainbowCol(ConfigState.ESP_Box3DRainbowSpeed) or (ConfigState.ESP_Box3DColor or mainColor)
						local t3 = ConfigState.ESP_Box3DThick

						local edges3 = { {1,2},{2,3},{3,4},{4,1}, {5,6},{6,7},{7,8},{8,5}, {1,5},{2,6},{3,7},{4,8} }
						for i, e in ipairs(edges3) do
							if vis3 then
								UpdateLine(pool.box3d[i], sc3[e[1]], sc3[e[2]], col3, math.max(1, t3))
								local stroke = pool.box3d[i]:FindFirstChild("EdgeOutline")
								if ConfigState.ESP_Box3DOutline then
									if not stroke then
										stroke = Instance.new("UIStroke")
										stroke.Name = "EdgeOutline"
										stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
										stroke.Parent = pool.box3d[i]
									end
									local layers = math.clamp(ConfigState.ESP_Box3DOutlineSides or 2, 1, 2)
									stroke.Enabled = true
									stroke.Color = ConfigState.ESP_Box3DOutlineColor or Color3.fromRGB(0, 0, 0)
									stroke.Thickness = layers
									stroke.Transparency = ConfigState.ESP_Box3DTransp or 0
								elseif stroke then
									stroke.Enabled = false
								end
							else
								pool.box3d[i].Visible = false
							end
						end
					else
						for i = 1, 12 do pool.box3d[i].Visible = false end
					end

					if ConfigState.ESP_HBar and onScreen and humanoid then
						local thick = math.max(1, ConfigState.ESP_HBarThick)
						local pos = ConfigState.ESP_HBarPos or "Vertical Left"

						local orient
						if pos == "Horizontal Top" or pos == "Horizontal Bottom" or pos == "Top" or pos == "Bottom" then
							orient = "Horizontal"
						else
							orient = "Vertical"
						end
						local hcol = GetHealthColor(hpPct)
						local offX = ConfigState.ESP_HBarOffsetX or 0
						local offY = ConfigState.ESP_HBarOffsetY or 0
						local gap = 6
						local barX, barY, barW, barH

						pool.hbar_bgCorner.CornerRadius = UDim.new(0, ConfigState.ESP_HBarRoundness)
						pool.hbar_fillCorner.CornerRadius = UDim.new(0, ConfigState.ESP_HBarRoundness)
						if pool.hbar_bgStroke then
							pool.hbar_bgStroke.Enabled = ConfigState.ESP_HBarOutline
							pool.hbar_bgStroke.Color = ConfigState.ESP_HBarOutlineColor
							pool.hbar_bgStroke.Thickness = math.max(1, ConfigState.ESP_HBarOutlineThick)
							pool.hbar_bgStroke.Transparency = ConfigState.ESP_HBarOutline and 0 or 1
						end

						if orient == "Vertical" then
							barW = thick
							barH = bounds.h
							if pos == "Vertical Right" or pos == "Right" then
								barX = bounds.x + bounds.w + gap + offX
							else
								barX = bounds.x - thick - gap + offX
							end
							barY = bounds.y + offY

							pool.hbar_bg.Position = UDim2.fromOffset(barX, barY)
							pool.hbar_bg.Size = UDim2.fromOffset(barW, barH)
							pool.hbar_bg.BackgroundColor3 = ConfigState.ESP_HBarBgColor
							pool.hbar_bg.BackgroundTransparency = ConfigState.ESP_HBarBgTransp
							pool.hbar_bg.Visible = true

							local fillH = barH * hpPct
							pool.hbar_fill.Position = UDim2.fromOffset(0, barH - fillH)
							pool.hbar_fill.Size = UDim2.fromOffset(barW, fillH)
							pool.hbar_fill.BackgroundTransparency = 0
							pool.hbar_fill.Visible = true
							if ConfigState.ESP_HBarMode == "PermanentGradient" and pool.hbar_fillGrad then
								pool.hbar_fill.BackgroundColor3 = Color3.new(1,1,1)
								pool.hbar_fillGrad.Enabled = true
								pool.hbar_fillGrad.Rotation = (ConfigState.ESP_HBarGradDir == "Horizontal") and 0 or 90
								local g1 = ConfigState.ESP_HBarGrad1 or Color3.fromRGB(80,200,80)
								local g2 = ConfigState.ESP_HBarGrad2 or Color3.fromRGB(220,180,0)
								local g3 = ConfigState.ESP_HBarGrad3 or Color3.fromRGB(220,50,50)
								pool.hbar_fillGrad.Color = ColorSequence.new({
									ColorSequenceKeypoint.new(0, g1),
									ColorSequenceKeypoint.new(0.5, g2),
									ColorSequenceKeypoint.new(1, g3)
								})
							else
								if pool.hbar_fillGrad then pool.hbar_fillGrad.Enabled = false end
								pool.hbar_fill.BackgroundColor3 = hcol
							end
						else
							barW = bounds.w
							barH = thick
							barX = bounds.x + offX
							if pos == "Horizontal Top" or pos == "Top" then
								barY = bounds.y - thick - 4 + offY
							else
								barY = bounds.y + bounds.h + 4 + offY
							end

							pool.hbar_bg.Position = UDim2.fromOffset(barX, barY)
							pool.hbar_bg.Size = UDim2.fromOffset(barW, barH)
							pool.hbar_bg.BackgroundColor3 = ConfigState.ESP_HBarBgColor
							pool.hbar_bg.BackgroundTransparency = ConfigState.ESP_HBarBgTransp
							pool.hbar_bg.Visible = true

							pool.hbar_fill.Position = UDim2.fromOffset(0, 0)
							pool.hbar_fill.Size = UDim2.fromOffset(barW * hpPct, barH)
							pool.hbar_fill.BackgroundTransparency = 0
							pool.hbar_fill.Visible = true
							if ConfigState.ESP_HBarMode == "PermanentGradient" and pool.hbar_fillGrad then
								pool.hbar_fill.BackgroundColor3 = Color3.new(1,1,1)
								pool.hbar_fillGrad.Enabled = true
								pool.hbar_fillGrad.Rotation = (ConfigState.ESP_HBarGradDir == "Horizontal") and 0 or 90
								local g1 = ConfigState.ESP_HBarGrad1 or Color3.fromRGB(80,200,80)
								local g2 = ConfigState.ESP_HBarGrad2 or Color3.fromRGB(220,180,0)
								local g3 = ConfigState.ESP_HBarGrad3 or Color3.fromRGB(220,50,50)
								pool.hbar_fillGrad.Color = ColorSequence.new({
									ColorSequenceKeypoint.new(0, g1),
									ColorSequenceKeypoint.new(0.5, g2),
									ColorSequenceKeypoint.new(1, g3)
								})
							else
								if pool.hbar_fillGrad then pool.hbar_fillGrad.Enabled = false end
								pool.hbar_fill.BackgroundColor3 = hcol
							end
						end



						if pool.hbar_shadow then pool.hbar_shadow.Visible = false end

						if (ConfigState.ESP_HBarGlow or ConfigState.ESP_HBarShadow) and pool.hbar_shadow then
							local inten = math.clamp((ConfigState.ESP_HBarGlowIntensity or ConfigState.ESP_HBarShadowIntensity or 50) / 100, 0.05, 1)
							local gcol = ConfigState.ESP_HBarGlowColor or ConfigState.ESP_HBarShadowColor or Color3.fromRGB(161, 207, 47)
							local pad = math.clamp(math.floor(2 + inten * 6), 2, 10)
							pool.hbar_shadow.Position = UDim2.fromOffset(barX - pad, barY - pad)
							pool.hbar_shadow.Size = UDim2.fromOffset(barW + pad * 2, barH + pad * 2)
							pool.hbar_shadow.BackgroundColor3 = gcol
							pool.hbar_shadow.BackgroundTransparency = math.clamp(ConfigState.ESP_HBarGlowTransp or (1 - inten * 0.65), 0.15, 0.9)
							pool.hbar_shadow.Visible = true
							if pool.hbar_shadowCorner then
								pool.hbar_shadowCorner.CornerRadius = UDim.new(0, (ConfigState.ESP_HBarRoundness or 0) + 1)
							end
						elseif pool.hbar_shadow then
							pool.hbar_shadow.Visible = false
						end

						if ConfigState.ESP_HBarNumber then
							pool.hbar_text.Text = tostring(math.floor(hp))
							pool.hbar_text.Position = UDim2.fromOffset(barX + barW/2 - 50, barY - 20)
							pool.hbar_text.Size = UDim2.fromOffset(100, 20)
							pool.hbar_text.TextSize = ConfigState.ESP_HBarNumberSize or 11
							pool.hbar_text.Font = GetESPFont()
							pool.hbar_text.TextColor3 = ConfigState.ESP_HBarNumberColor or Color3.fromRGB(230,230,230)
							pool.hbar_text.TextStrokeColor3 = ConfigState.ESP_HBarNumberOutlineColor or Color3.fromRGB(0,0,0)
							pool.hbar_text.TextStrokeTransparency = ConfigState.ESP_HBarNumberOutline and 0 or 1
							pool.hbar_text.Visible = true
						else
							pool.hbar_text.Visible = false
						end
					else
						if pool.hbar_shadow then pool.hbar_shadow.Visible = false end
						pool.hbar_bg.Visible = false
						pool.hbar_fill.Visible = false
						pool.hbar_text.Visible = false
					end

					if ConfigState.ESP_Skel then
						local bones = GetSkelTable(char)
						local sc = ConfigState.ESP_SkelRainbow and GetRainbowCol(ConfigState.ESP_SkelRainbowSpeed) or ConfigState.ESP_SkelColor
						for i, bone in ipairs(bones) do
							local pA = char:FindFirstChild(bone[1], true)
							local pB = char:FindFirstChild(bone[2], true)
							if pA and pB and pA:IsA("BasePart") and pB:IsA("BasePart") then
								local spA, onA = GetScreenPos(pA.Position)
								local spB, onB = GetScreenPos(pB.Position)
								if onA and onB then
									UpdateLine(pool.skel[i], spA, spB, sc, math.max(1, ConfigState.ESP_SkelThick or 1.5))
									pool.skel[i].BackgroundTransparency = ConfigState.ESP_SkelTransp or 0
								else
									pool.skel[i].Visible = false
								end
							else
								pool.skel[i].Visible = false
							end
						end
						for i = #bones + 1, 14 do
							if pool.skel[i] then pool.skel[i].Visible = false end
						end
					else
						for _, d in ipairs(pool.skel) do d.Visible = false end
					end



					if ConfigState.ESP_Skel and ConfigState.ESP_SkelHead and onScreen and pool.skelHead then
						local head = char:FindFirstChild("Head")
						if head then
							local sp, on = GetScreenPos(head.Position)
							if on then
								local hs = math.clamp((ConfigState.ESP_SkelHeadSize or 15) * 1.0, 4, 56)
								if bounds then hs = math.clamp(bounds.w * 0.39, hs * 0.75, hs * 2.6) end
								pool.skelHead.Position = UDim2.fromOffset(sp.X - hs/2, sp.Y - hs/2)
								pool.skelHead.Size = UDim2.fromOffset(hs, hs)
								pool.skelHead.BackgroundTransparency = 1
								local col = ConfigState.ESP_SkelRainbow and GetRainbowCol(ConfigState.ESP_SkelRainbowSpeed) or (ConfigState.ESP_SkelColor or Color3.new(1,1,1))
								if pool.skelHeadStroke then
									pool.skelHeadStroke.Color = col
									pool.skelHeadStroke.Thickness = math.clamp(math.floor(hs * 0.16), 1, 3)
									pool.skelHeadStroke.Transparency = ConfigState.ESP_SkelTransp or 0
								end
								pool.skelHead.Visible = true
							else
								pool.skelHead.Visible = false
							end
						end
					elseif pool.skelHead then
						pool.skelHead.Visible = false
					end

					if ConfigState.ESP_Tracer and distance <= (ConfigState.ESP_TracerMaxDist or 500) then
						local tc = ConfigState.ESP_TracerRainbow and GetRainbowCol(ConfigState.ESP_TracerRainbowSpeed)
							or (ConfigState.ESP_TracerColor or mainColor)
						local orig
						if ConfigState.ESP_TracerOrigin == "Top" then
							orig = Vector2.new(vp.X/2, 0)
						elseif ConfigState.ESP_TracerOrigin == "Center" then
							orig = Vector2.new(vp.X/2, vp.Y/2)
						else
							orig = Vector2.new(vp.X/2, vp.Y)
						end

						local aimPos = root.Position
						local enemyHead = char:FindFirstChild("Head")
						local upper = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
						if enemyHead then
							aimPos = enemyHead.Position
						elseif upper then
							aimPos = upper.Position
						end
						local cam = workspace.CurrentCamera
						local target
						if cam then
							target = TracerAimPoint(cam, aimPos, vp, orig)
						elseif onScreen and bounds then
							target = Vector2.new(bounds.cx, bounds.cy)
						end
						if target then
							UpdateLine(pool.tracer, orig, target, tc, math.max(1, ConfigState.ESP_TracerThick or 1))
							pool.tracer.BackgroundTransparency = ConfigState.ESP_TracerTransp or 0
						else
							pool.tracer.Visible = false
						end
					else
						pool.tracer.Visible = false
					end

					if ConfigState.ESP_Arrows then
						local cam = workspace.CurrentCamera
						local maxArrowDist = ConfigState.ESP_ArrowMaxDist or 500
						local ac = ConfigState.ESP_ArrowRainbow and GetRainbowCol(ConfigState.ESP_ArrowRainbowSpeed) or (ConfigState.ESP_ArrowColor or mainColor)
						if distance > maxArrowDist or not cam then
							pool.arrow.Visible = false
						else

							local aimWorld = root.Position
							local hd = char:FindFirstChild("Head")
							if hd then aimWorld = hd.Position end
							local sp3, _ = cam:WorldToViewportPoint(aimWorld)
							local sx, sy, sz = sp3.X, sp3.Y, sp3.Z

							if sz <= 0 then
								sx = vp.X - sx
								sy = vp.Y - sy
							end
							local cx2, cy2 = vp.X * 0.5, vp.Y * 0.5
							local dx, dy = sx - cx2, sy - cy2
							local mag = math.sqrt(dx * dx + dy * dy)
							if mag < 1e-4 then
								pool.arrow.Visible = false
							else
								dx, dy = dx / mag, dy / mag
								local margin = math.clamp(ConfigState.ESP_ArrowDist or 60, 12, 200)

								local scaleX = (cx2 - margin) / math.max(1e-4, math.abs(dx))
								local scaleY = (cy2 - margin) / math.max(1e-4, math.abs(dy))
								local scale = math.min(scaleX, scaleY)
								local edgeX = math.clamp(cx2 + dx * scale, margin, vp.X - margin)
								local edgeY = math.clamp(cy2 + dy * scale, margin, vp.Y - margin)

								local onScr = sz > 0 and sx >= margin and sx <= vp.X - margin and sy >= margin and sy <= vp.Y - margin
								if onScr then
									pool.arrow.Visible = false
								else
									local szA = math.clamp(ConfigState.ESP_ArrowSize or 32, 10, 96)

									local ang = math.deg(math.atan2(dy, dx)) - 90
									pool.arrow.AnchorPoint = Vector2.new(0.5, 0.5)
									pool.arrow.Position = UDim2.fromOffset(edgeX, edgeY)
									pool.arrow.Size = UDim2.fromOffset(szA, szA)
									pool.arrow.Rotation = ang
									pool.arrow.Text = "▼"
									pool.arrow.TextSize = szA
									pool.arrow.TextColor3 = ac
									local baseT = ConfigState.ESP_ArrowTransp or 0
									if ConfigState.ESP_ArrowBlink then
										local spd = math.clamp((ConfigState.ESP_ArrowBlinkSpeed or 50) / 50, 0.25, 3)

										local pulse = (math.sin(os.clock() * spd * 8) + 1) * 0.5
										pool.arrow.TextTransparency = math.clamp(baseT + (1 - baseT) * (0.15 + pulse * 0.85), 0, 1)
									else
										pool.arrow.TextTransparency = baseT
									end
									if ConfigState.ESP_ArrowOutline then
										pool.arrow.TextStrokeTransparency = 0
										pool.arrow.TextStrokeColor3 = ConfigState.ESP_ArrowOutlineColor or Color3.fromRGB(0, 0, 0)
									else
										pool.arrow.TextStrokeTransparency = 1
									end
									pool.arrow.Visible = true
								end
							end
						end
					else
						pool.arrow.Visible = false
					end

					if ConfigState.ESP_Nick and onScreen and distance <= ConfigState.ESP_NickMaxDist then
						local nm = ""; if ConfigState.ESP_NickUsername then nm = player.Name end
						if ConfigState.ESP_NickDisplay then nm = nm ~= "" and (nm .. " (" .. player.DisplayName .. ")") or player.DisplayName end
						if nm == "" then nm = player.Name end
						local nc = ConfigState.ESP_NickRainbow and GetRainbowCol(ConfigState.ESP_NickRainbowSpeed) or (ConfigState.ESP_NickColor or mainColor)
						local strokeCol = ConfigState.ESP_NickStrokeColor or Color3.fromRGB(0,0,0)
						local strokeTrans = ConfigState.ESP_NickOutline and 0 or 1
						local ts = ConfigState.ESP_NickSize or 14
						local font = GetESPFont()
						local npos = ConfigState.ESP_NickPos or "Top"
						local offX = ConfigState.ESP_NickOffsetX or 0
						local offY = ConfigState.ESP_NickOffsetY or 0

						local plateW = 220
						local nx, ny, align
						if npos == "Bottom" then
							nx = bounds.cx - plateW * 0.5 + offX
							ny = bounds.y + bounds.h + 6 + offY
							align = Enum.TextXAlignment.Center
						elseif npos == "Left" then

							nx = bounds.x - plateW - 6 + offX
							ny = bounds.y + bounds.h * 0.28 - ts * 0.5 + offY
							align = Enum.TextXAlignment.Right
						elseif npos == "Right" then
							nx = bounds.x + bounds.w + 6 + offX
							ny = bounds.y + bounds.h * 0.28 - ts * 0.5 + offY
							align = Enum.TextXAlignment.Left
						else
							local head = char:FindFirstChild("Head")
							local topY = bounds.y
							local cx = bounds.cx
							if head then
								local sp, on = GetScreenPos(head.Position + Vector3.new(0, head.Size.Y * 0.55 + 0.25, 0))
								if on then
									topY = sp.Y
									cx = sp.X
								end
							end
							nx = cx - plateW * 0.5 + offX
							ny = topY - ts - 10 + offY
							align = Enum.TextXAlignment.Center
						end

						if ConfigState.ESP_NickShowHP and pool.nickHP then
							local hpCol, hpStroke, forceOut = GetNickHPColor(hp, maxHp)
							local hpStr = string.format("[%d]", math.floor(hp + 0.5))
							local padX = ConfigState.ESP_NickHPChip and (ConfigState.ESP_NickHPChipPadX or 3) or 0
							local padY = ConfigState.ESP_NickHPChip and (ConfigState.ESP_NickHPChipPadY or 1) or 0
							local hpW = math.clamp(math.ceil(ts * (#hpStr * 0.52 + 0.35) + padX * 2), 22, 72)
							local hpH = math.max(14, ts + 2 + padY * 2)
							local nameStr = nm or player.DisplayName or player.Name or ""
							local nameW = math.clamp(math.ceil(ts * (#nameStr * 0.58 + 0.5)), 30, 160)
							local hpX, hpY
							if align == Enum.TextXAlignment.Center then

								local totalW = hpW + 4 + nameW
								local headCx = nx + plateW * 0.5
								local left = headCx - totalW * 0.5
								hpX, hpY = left, ny
								pool.nick.Position = UDim2.fromOffset(left + hpW + 4, ny)
								pool.nick.TextXAlignment = Enum.TextXAlignment.Left
								pool.nick.Size = UDim2.fromOffset(nameW + 8, math.max(18, ts + 4))
							elseif align == Enum.TextXAlignment.Right then
								hpX, hpY = nx + plateW - hpW, ny
								pool.nick.Position = UDim2.fromOffset(nx, ny)
								pool.nick.Size = UDim2.fromOffset(plateW - hpW - 4, 22)
								pool.nick.TextXAlignment = Enum.TextXAlignment.Right
							else
								hpX, hpY = nx, ny
								pool.nick.Position = UDim2.fromOffset(nx + hpW + 4, ny)
								pool.nick.Size = UDim2.fromOffset(plateW - hpW - 4, 22)
								pool.nick.TextXAlignment = Enum.TextXAlignment.Left
							end

							if typeof(hpCol) ~= "Color3" then
								hpCol = Color3.fromRGB(50, 210, 75)
							end
							local function colHex(c)
								return string.format("#%02X%02X%02X",
									math.floor(c.R * 255 + 0.5),
									math.floor(c.G * 255 + 0.5),
									math.floor(c.B * 255 + 0.5))
							end
							pool.nickHP.RichText = true
							pool.nickHP.Text = string.format('<font color="%s">%s</font>', colHex(hpCol), hpStr)
							pool.nickHP.Size = UDim2.fromOffset(hpW, hpH)
							pool.nickHP.Position = UDim2.fromOffset(hpX, hpY)
							pool.nickHP.TextSize = ts
							pool.nickHP.Font = font
							pool.nickHP.TextColor3 = hpCol
							pool.nickHP.TextTransparency = 0
							pool.nickHP.TextXAlignment = Enum.TextXAlignment.Center
							pool.nickHP.TextStrokeColor3 = Color3.fromRGB(0,0,0)
							pool.nickHP.TextStrokeTransparency = 0
							pool.nickHP.ZIndex = 50
							pool.nickHP.Visible = true
							if ConfigState.ESP_NickHPChip and pool.nickHPChip then

								local chipCol = Color3.new(
									math.clamp(hpCol.R * 0.85 + 0.08, 0, 1),
									math.clamp(hpCol.G * 0.85 + 0.08, 0, 1),
									math.clamp(hpCol.B * 0.85 + 0.08, 0, 1)
								)
								pool.nickHPChip.Position = UDim2.fromOffset(hpX, hpY)
								pool.nickHPChip.Size = UDim2.fromOffset(hpW, hpH)
								pool.nickHPChip.BackgroundColor3 = chipCol
								pool.nickHPChip.BackgroundTransparency = math.clamp(ConfigState.ESP_NickHPChipTransp or 0.12, 0, 0.85)
								pool.nickHPChip.ZIndex = 49
								if pool.nickHPChipCorner then
									pool.nickHPChipCorner.CornerRadius = UDim.new(0, math.clamp(ConfigState.ESP_NickHPChipRound or 4, 0, 12))
								end
								if pool.nickHPChipStroke then
									if ConfigState.ESP_NickHPChipOutline then
										local ot = math.clamp(ConfigState.ESP_NickHPChipOutlineThick or 1, 1, 4)
										local mode = ConfigState.ESP_NickHPChipOutlineMode or "Outside"
										pool.nickHPChipStroke.Enabled = true
										pool.nickHPChipStroke.Color = Color3.fromRGB(0, 0, 0)
										pool.nickHPChipStroke.Thickness = ot
										pool.nickHPChipStroke.Transparency = 0
										pcall(function()
											if mode == "Inside" then
												pool.nickHPChipStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
											else
												pool.nickHPChipStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
											end
										end)

										if mode == "Both" then
											pool.nickHPChipStroke.Thickness = ot + 1
										end
									else
										pool.nickHPChipStroke.Enabled = false
									end
								end

								local lum = hpCol.R * 0.3 + hpCol.G * 0.6 + hpCol.B * 0.1
								pool.nickHP.TextColor3 = lum > 0.55 and Color3.fromRGB(10, 10, 10) or Color3.fromRGB(255, 255, 255)
								pool.nickHP.TextStrokeColor3 = Color3.fromRGB(0,0,0)
								pool.nickHP.TextStrokeTransparency = 0.4
								pool.nickHPChip.Visible = true
							elseif pool.nickHPChip then
								pool.nickHPChip.Visible = false
							end
							pool.nick.Text = nm
						else
							if pool.nickHP then pool.nickHP.Visible = false end
							if pool.nickHPChip then pool.nickHPChip.Visible = false end
							pool.nick.Text = nm
							pool.nick.Position = UDim2.fromOffset(nx, ny)
							pool.nick.Size = UDim2.fromOffset(plateW, 22)
							pool.nick.TextXAlignment = align
						end
						pool.nick.TextSize = GetESPTextSize(ts)
						pool.nick.Font = font
						pool.nick.TextColor3 = nc
						pool.nick.TextStrokeColor3 = strokeCol
						pool.nick.TextStrokeTransparency = strokeTrans
						pool.nick.Visible = true
					else
						pool.nick.Visible = false
						if pool.nickHP then pool.nickHP.Visible = false end
					end

					if ConfigState.ESP_Dist and onScreen and distance <= ConfigState.ESP_DistMaxDist then
						local fmt = "%." .. tostring(ConfigState.ESP_DistDecimals) .. "f"
						local dc = ConfigState.ESP_DistRainbow and GetRainbowCol(ConfigState.ESP_DistRainbowSpeed) or (ConfigState.ESP_DistColor or mainColor)

						local dpos = ConfigState.ESP_DistPos or "Bottom"
						local dx, dy = bounds.cx - 100 + (ConfigState.ESP_DistOffsetX or 0), bounds.y + bounds.h + 2 + (ConfigState.ESP_DistOffsetY or 0)
						if dpos == "Top" then
							dy = bounds.y - (ConfigState.ESP_DistSize or 12) - 4 + (ConfigState.ESP_DistOffsetY or 0)
						elseif dpos == "Left" then
							dx = bounds.x - 200 + (ConfigState.ESP_DistOffsetX or 0)
							dy = bounds.cy + (ConfigState.ESP_DistOffsetY or 0)
						elseif dpos == "Right" then
							dx = bounds.x + bounds.w + 4 + (ConfigState.ESP_DistOffsetX or 0)
							dy = bounds.cy + (ConfigState.ESP_DistOffsetY or 0)
						end
						pool.dist.Text = string.format(fmt, distance) .. " st"
						pool.dist.Position = UDim2.fromOffset(dx, dy)
						pool.dist.Size = UDim2.fromOffset(200, 20)
						pool.dist.TextSize = ConfigState.ESP_DistSize
						pool.dist.Font = GetESPFont()
						pool.dist.TextColor3 = dc
						pool.dist.TextStrokeColor3 = ConfigState.ESP_DistStrokeColor
						pool.dist.TextStrokeTransparency = 0
						pool.dist.Visible = true
					else pool.dist.Visible = false end

					if ConfigState.ESP_Tool and onScreen then
						local tool = char:FindFirstChildOfClass("Tool")
						local tc = ConfigState.ESP_ToolRainbow and GetRainbowCol(ConfigState.ESP_ToolRainbowSpeed) or (ConfigState.ESP_ToolColor or mainColor)
						local distOffset = ConfigState.ESP_Dist and (ConfigState.ESP_DistSize + 2) or 0
						local tyOff
						if ConfigState.ESP_ToolPos == "Top" then
							tyOff = bounds.y - (ConfigState.ESP_ToolSize or 11) - 4 - (ConfigState.ESP_Nick and ConfigState.ESP_NickSize or 0)
						else
							tyOff = bounds.y + bounds.h + 2 + distOffset
						end
						pool.tool.Text = tool and tool.Name or "None"
						pool.tool.Position = UDim2.fromOffset(bounds.cx - 100, tyOff)
						pool.tool.Size = UDim2.fromOffset(200, 20)
						pool.tool.TextSize = ConfigState.ESP_ToolSize or 11
						pool.tool.Font = GetESPFont()
						pool.tool.TextColor3 = tc
						pool.tool.TextStrokeColor3 = ConfigState.ESP_ToolStrokeColor
						pool.tool.TextStrokeTransparency = 0
						pool.tool.Visible = true
					else pool.tool.Visible = false end

					local headPos = char:FindFirstChild("Head")
					if ConfigState.ESP_HeadDot and onScreen and headPos then
						local sp, on = GetScreenPos(headPos.Position + Vector3.new(0, headPos.Size.Y/2 + 0.5, 0))
						if on then
							local sz = ConfigState.ESP_HeadDotSize
							pool.headDot.Position = UDim2.fromOffset(sp.X - sz/2, sp.Y - sz/2)
							pool.headDot.Size = UDim2.fromOffset(sz, sz)
							pool.headDot.BackgroundColor3 = ConfigState.ESP_HeadDotColor
							pool.headDot.Visible = true
						else pool.headDot.Visible = false end
					else pool.headDot.Visible = false end



					if ConfigState.ESP_State and onScreen and humanoid then
						local stateStr = GetStateString(humanoid)
						pool.state.Text = stateStr
						pool.state.Position = UDim2.fromOffset(bounds.cx - 100, bounds.y - 30)
						pool.state.Size = UDim2.fromOffset(200, 20)
						pool.state.TextSize = ConfigState.ESP_StateSize
						pool.state.Font = GetESPFont()
						pool.state.TextColor3 = ConfigState.ESP_StateColor
						pool.state.Visible = true
					else pool.state.Visible = false end

					if ConfigState.ESP_Rig and onScreen then
						local rigStr = (char:FindFirstChild("LowerTorso") or char:FindFirstChild("UpperTorso")) and "R15" or "R6"
						pool.rig.Text = rigStr
						pool.rig.Position = UDim2.fromOffset(bounds.cx - 100, bounds.y - 45)
						pool.rig.Size = UDim2.fromOffset(200, 20)
						pool.rig.TextSize = ConfigState.ESP_RigSize
						pool.rig.Font = GetESPFont()
						pool.rig.TextColor3 = ConfigState.ESP_RigColor
						pool.rig.Visible = true
					else pool.rig.Visible = false end
					AutoStackTextLabels(pool, ConfigState.ESP_TextAutoStack ~= false)

					local edata = espObjects[player]
					if edata then
						if ConfigState.ESP_HLChams then
							if not edata.hl and char then pcall(function() local h = Instance.new("Highlight"); h.Name = "InksensePlayerHighlight"; h.Adornee = char; h.Parent = char; edata.hl = h end) end
							if edata.hl then
								local fc = isFriend and ConfigState.ESP_FriendColor or (ConfigState.ESP_HLRainbow and GetRainbowCol(ConfigState.ESP_HLRainbowSpeed) or ConfigState.ESP_HLFillColor)

								local outCol = ConfigState.ESP_HLOutColor or ConfigState.ESP_ChamsOutlineColor or Color3.fromRGB(0,0,0)
								local outOn = ConfigState.ESP_HLOutOn
								if outOn == nil then outOn = ConfigState.ESP_ChamsOutlineEnabled end
								local outTr = ConfigState.ESP_HLOutTransp
								if outTr == nil then outTr = ConfigState.ESP_ChamsOutlineTransp or 0 end
								edata.hl.FillColor = fc
								edata.hl.OutlineColor = outCol
								edata.hl.FillTransparency    = ConfigState.ESP_HLFillOn and ConfigState.ESP_HLFillTransp or 1
								edata.hl.OutlineTransparency  = outOn and outTr or 1
							end
						elseif edata.hl then edata.hl.FillTransparency = 1; edata.hl.OutlineTransparency = 1 end
					end

					if ConfigState.ESP_MatChams and char then
						local matEnum = Enum.Material.ForceField
						local mc = isFriend and ConfigState.ESP_FriendColor or (ConfigState.ESP_MatChamsRainbow and GetRainbowCol(ConfigState.ESP_MatChamsRainbowSpeed) or ConfigState.ESP_MatChamsColor)
						local mt = ConfigState.ESP_MatChamsTransp or 0.5
						if edata and not edata.matAdorn then edata.matAdorn = {} end
						local seen = {}
						for _, part in ipairs(char:GetDescendants()) do
							if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and not part:FindFirstAncestorOfClass("Accessory") then
								if not part:GetAttribute("OrigMaterial") then
									pcall(function()
										part:SetAttribute("OrigMaterial", part.Material.Name)
										part:SetAttribute("OrigColor", part.Color)
										part:SetAttribute("OrigTransp", part.Transparency)
									end)
								end
								pcall(function()
									part.Material = matEnum
									part.Color = mc
									part.Transparency = mt
								end)

								if edata and edata.matAdorn then
									local ad = edata.matAdorn[part]
									if not ad or not ad.Parent then
										pcall(function()
											ad = Instance.new("BoxHandleAdornment")
											ad.Name = "InksenseMatXray"
											ad.Adornee = part
											ad.AlwaysOnTop = true
											ad.ZIndex = 10
											ad.Size = part.Size
											ad.Parent = part
											edata.matAdorn[part] = ad
										end)
									end
									if ad then
										ad.Color3 = mc
										ad.Transparency = math.clamp(mt * 0.55 + 0.2, 0.15, 0.75)
										ad.Visible = true
										ad.Size = part.Size
										seen[part] = true
									end
								end
							end
						end
						if edata and edata.matAdorn then
							for part, ad in pairs(edata.matAdorn) do
								if not seen[part] then
									pcall(function() ad:Destroy() end)
									edata.matAdorn[part] = nil
								end
							end
						end

						if edata then
							if not edata.matHl or not edata.matHl.Parent then
								pcall(function()
									local h = Instance.new("Highlight")
									h.Name = "InksenseMatChams"
									h.Adornee = char
									h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
									h.Parent = char
									edata.matHl = h
								end)
							end
							if edata.matHl then
								edata.matHl.Adornee = char
								edata.matHl.FillColor = mc
								edata.matHl.OutlineColor = mc
								edata.matHl.FillTransparency = math.clamp(0.45 + mt * 0.4, 0.4, 0.9)
								edata.matHl.OutlineTransparency = math.clamp(0.2 + mt * 0.3, 0.15, 0.7)
								pcall(function() edata.matHl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end)
							end
						end
					else
						if char then
							for _, part in ipairs(char:GetDescendants()) do
								if part:IsA("BasePart") and part:GetAttribute("OrigMaterial") then
									pcall(function()
										local matName = part:GetAttribute("OrigMaterial")
										part.Material = Enum.Material[matName] or Enum.Material.Plastic
										part.Color = part:GetAttribute("OrigColor") or part.Color
										part.Transparency = part:GetAttribute("OrigTransp") or 0
										part:SetAttribute("OrigMaterial", nil)
										part:SetAttribute("OrigColor", nil)
										part:SetAttribute("OrigTransp", nil)
									end)
								end
							end
						end
						if edata then
							if edata.matAdorn then
								for part, ad in pairs(edata.matAdorn) do
									pcall(function() ad:Destroy() end)
								end
								edata.matAdorn = nil
							end
							if edata.matHl then
								pcall(function() edata.matHl:Destroy() end)
								edata.matHl = nil
							end
						end
					end
				end
			end
		end
	end


	if ConfigState.GuardESP_Master and ConfigState.GuardESP_IncludeNPCs then
		local guards = CollectGuardModels()
		local active = {}
		for _, model in ipairs(guards) do

			if Players:GetPlayerFromCharacter(model) then

			else
				local pool = EnsurePoolModel(model)
				active[pool._modelKey] = true
				local root = model:FindFirstChild("HumanoidRootPart")
				local humanoid = model:FindFirstChildOfClass("Humanoid")
				if not root or not humanoid then
					HidePool(pool)
				else
					local hp = humanoid.Health
					local maxHp = math.max(humanoid.MaxHealth, 1)
					local hpPct = math.clamp(hp / maxHp, 0, 1)
					local distance = localRoot and (root.Position - localRoot.Position).Magnitude or 0
					local bounds = GetCharBounds(model)
					local onScreen = bounds ~= nil
					if not onScreen then
						HidePool(pool)
					else
						if distance > (ConfigState.GESP_MaxDist or 500) then
							HidePool(pool)
						else
						local mainColor = ConfigState.GESP_Box2DColor or Color3.fromRGB(255, 55, 55)

						if ConfigState.GESP_Box2D then
							local bx,by,bw,bh = bounds.x, bounds.y, bounds.w, bounds.h
							local mode = ResolveBoxMode(ConfigState.GESP_Box2DStyle, ConfigState.GESP_CornerBoxEnabled, ConfigState.GESP_CornerBoxType)
							local cornerMode = (mode == "Corner Default" or mode == "Corner Bounding")
							bx, by, bw, bh = ApplyFixedBoxRatio(bx, by, bw, bh, mode)
							local bc = ConfigState.GESP_Box2DRainbow and GetRainbowCol(ConfigState.GESP_Box2DRainbowSpeed or 50) or mainColor
							local thick = math.max(1, ConfigState.GESP_Box2DThick or 1)
							if cornerMode then
								for _, edge in ipairs(pool.box2dGradientEdges or {}) do edge.Visible = false end
								pool.box2d.Visible = false
								if pool.box2dOutline then pool.box2dOutline.Visible = false end
								if pool.box2dOutlineInner then pool.box2dOutlineInner.Visible = false end
								local len = math.clamp(math.floor(math.min(bw, bh) * math.clamp((ConfigState.GESP_Box2DCornerLen or 28) / 100, 0.08, 0.7)), 4, math.floor(math.min(bw, bh) * 0.5))
								if ConfigState.GESP_Box2DOutline then
									UpdateCornerBoxOn(pool.cornerOut, bx - 1, by - 1, bw + 2, bh + 2, ConfigState.GESP_Box2DOutlineColor or Color3.new(0,0,0), math.max(1, ConfigState.GESP_Box2DOutlineThick or 1), ConfigState.GESP_Box2DOutlineTransp or 0)
								else
									HideCorners({cornerOut = pool.cornerOut, cornerIn = pool.cornerIn, corners = {}})
								end
								UpdateCornerBoxOn(pool.corners, bx, by, bw, bh, bc, thick, ConfigState.GESP_Box2DTransp or 0, ConfigState.GESP_Box2DGradient == true, "GESP_", ConfigState.GESP_Box2DCornerLen)
								pool.box2dFill.Visible = ConfigState.GESP_Box2DFill == true
								if pool.box2dFill.Visible then
									pool.box2dFill.Position = UDim2.fromOffset(bx, by)
									pool.box2dFill.Size = UDim2.fromOffset(bw, bh)
										pool.box2dFill.BackgroundColor3 = ConfigState.GESP_Box2DFillColor or bc
									pool.box2dFillGradient.Color = ColorSequence.new(bc:Lerp(Color3.new(1,1,1), 0.35), bc:Lerp(Color3.new(0,0,0), 0.45))
									pool.box2dFill.BackgroundTransparency = ConfigState.GESP_Box2DFillTransp or 0.8
								end
							else
								HideCorners(pool)
								if pool.box2dOutline then pool.box2dOutline.Visible = false end
								if pool.box2dOutlineInner then pool.box2dOutlineInner.Visible = false end
								pool.box2d.Position = UDim2.fromOffset(bx, by)
								pool.box2d.Size = UDim2.fromOffset(bw, bh)
								pool.box2d.BackgroundTransparency = 1
								if pool.box2dStroke then
									pool.box2dStroke.Color = bc
									pool.box2dStroke.Thickness = thick
									pool.box2dStroke.Enabled = ConfigState.GESP_Box2DGradient ~= true
									pool.box2dStroke.Transparency = ConfigState.GESP_Box2DTransp or 0
								end
								pool.box2d.Visible = true
								if ConfigState.GESP_Box2DGradient == true then
	DrawBoxGradientEdges(pool.box2dGradientEdges, bx, by, bw, bh, thick, ConfigState.GESP_Box2DTransp or 0, "GESP_")
else
	for _, edge in ipairs(pool.box2dGradientEdges or {}) do edge.Visible = false end
end
								pool.box2dFill.Visible = ConfigState.GESP_Box2DFill == true
								if pool.box2dFill.Visible then
									pool.box2dFill.Position = UDim2.fromOffset(bx, by)
									pool.box2dFill.Size = UDim2.fromOffset(bw, bh)
									pool.box2dFill.BackgroundColor3 = ConfigState.GESP_Box2DFillColor or bc
									pool.box2dFill.BackgroundTransparency = ConfigState.GESP_Box2DFillTransp or 0.8
								end
							end
						else
							pool.box2d.Visible = false
							for _, edge in ipairs(pool.box2dGradientEdges or {}) do edge.Visible = false end
							pool.box2dFill.Visible = false
							HideCorners(pool)
						end

						if ConfigState.GESP_HBar then
							local thick = math.max(1, ConfigState.GESP_HBarThick or 3)
							local gap = 6
							local pos = ConfigState.GESP_HBarPos or "Vertical Left"
							local barX, barY, barW, barH
							if pos == "Vertical Right" then
								barW, barH = thick, bounds.h
								barX = bounds.x + bounds.w + gap
								barY = bounds.y
							elseif pos == "Horizontal Top" then
								barW, barH = bounds.w, thick
								barX = bounds.x
								barY = bounds.y - thick - gap
							elseif pos == "Horizontal Bottom" then
								barW, barH = bounds.w, thick
								barX = bounds.x
								barY = bounds.y + bounds.h + gap
							else
								barW, barH = thick, bounds.h
								barX = bounds.x - thick - gap
								barY = bounds.y
							end
							pool.hbar_bg.Position = UDim2.fromOffset(barX, barY)
							pool.hbar_bg.Size = UDim2.fromOffset(barW, barH)
							pool.hbar_bg.BackgroundColor3 = Color3.fromRGB(12,12,12)
							pool.hbar_bg.BackgroundTransparency = 0.35
							pool.hbar_bg.Visible = true
							if pos:find("Horizontal") then
								pool.hbar_fill.Position = UDim2.fromOffset(0, 0)
								pool.hbar_fill.Size = UDim2.fromOffset(barW * hpPct, barH)
							else
								local fillH = barH * hpPct
								pool.hbar_fill.Position = UDim2.fromOffset(0, barH - fillH)
								pool.hbar_fill.Size = UDim2.fromOffset(barW, fillH)
							end
							pool.hbar_fill.BackgroundColor3 = ConfigState.GESP_HBarColor or Color3.fromRGB(80, 200, 255)
							pool.hbar_fill.Visible = true
						else
							pool.hbar_bg.Visible = false
							pool.hbar_fill.Visible = false
						end

						if ConfigState.GESP_Nick then
							local ts = ConfigState.GESP_NickSize or 12
							local gname = model.Name
							local typeG = model:FindFirstChild("TypeOfGuard")
							if typeG and typeG:IsA("StringValue") then gname = typeG.Value
							elseif typeG and typeG:IsA("ValueBase") then gname = tostring(typeG.Value) end
							local nickCol = ConfigState.GESP_NickColor or Color3.fromRGB(255,255,255)
							if ConfigState.GESP_NickShowHP then
								pool.nick.Text = string.format("[%d] %s", math.floor(hp + 0.5), gname)
							else
								pool.nick.Text = gname
							end
							pool.nick.TextSize = GetESPTextSize(ts)
							pool.nick.Font = GetESPFont and GetESPFont() or Enum.Font.Code
							pool.nick.TextColor3 = nickCol
							pool.nick.TextStrokeTransparency = 0
							pool.nick.TextXAlignment = Enum.TextXAlignment.Center
							pool.nick.Size = UDim2.fromOffset(180, 18)
							pool.nick.Position = UDim2.fromOffset(bounds.cx - 90, bounds.y - ts - 8)
							pool.nick.Visible = true
						else
							pool.nick.Visible = false
						end

						if ConfigState.GESP_Dist then
							pool.dist.Text = string.format("%d st", math.floor(distance + 0.5))
							pool.dist.TextSize = 11
							pool.dist.Font = GetESPFont and GetESPFont() or Enum.Font.Code
							pool.dist.TextColor3 = ConfigState.GESP_DistColor or Color3.fromRGB(80, 200, 255)
							pool.dist.TextStrokeTransparency = 0
							pool.dist.Size = UDim2.fromOffset(80, 16)
							pool.dist.Position = UDim2.fromOffset(bounds.cx - 40, bounds.y + bounds.h + 4)
							pool.dist.Visible = true
						else
							pool.dist.Visible = false
						end
						AutoStackTextLabels(pool, ConfigState.GESP_TextAutoStack ~= false)

						if ConfigState.GESP_HLChams then
							entityData = entityData or {}
							local edata = entityData[model]
							if not edata then
								entityData[model] = {}
								edata = entityData[model]
							end
							if not edata.hl or not edata.hl.Parent then
								local hl = Instance.new("Highlight")
								hl.Name = "InksenseGuardHighlight"
								hl.Adornee = model
								hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								hl.Parent = espGui or model
								edata.hl = hl
							end
							edata.hl.FillColor = ConfigState.GESP_HLFillColor or mainColor
							edata.hl.OutlineColor = ConfigState.GESP_HLOutColor or Color3.fromRGB(255,255,255)
							edata.hl.FillTransparency = ConfigState.GESP_HLFillTransp or 0.55
							edata.hl.OutlineTransparency = 0
						end

						if ConfigState.GESP_HeadDot then
							local head = model:FindFirstChild("Head")
							if head and pool.headDot then
								local sp, on = GetScreenPos(head.Position)
								if on then
									local sz = 6
									pool.headDot.Size = UDim2.fromOffset(sz, sz)
									pool.headDot.Position = UDim2.fromOffset(sp.X - sz/2, sp.Y - sz/2)
									pool.headDot.BackgroundColor3 = ConfigState.GESP_HeadDotColor or Color3.fromRGB(80,200,255)
									pool.headDot.Visible = true
								else pool.headDot.Visible = false end
							end
						elseif pool.headDot then
							pool.headDot.Visible = false
						end
						end
					end
				end
			end
		end

		for key, pool in pairs(modelPools) do
			if not active[key] then HidePool(pool) end
		end
	elseif modelPools then
		for key, pool in pairs(modelPools) do HidePool(pool) end
	end

	for player in pairs(drawPools) do
		if typeof(player) == "Instance" and not player.Parent then HidePool(drawPools[player]); drawPools[player] = nil end
	end
end))

PerformFullUnload = function(showNotification)
	if not ScriptActive then return end
	local toastParent = nil
	pcall(function() toastParent = Window and Window.Gui and Window.Gui.Parent end)

	DisconnectAllOwned()
	pcall(function() RunService:UnbindFromRenderStep("InksenseFog") end)
	pcall(function() RunService:UnbindFromRenderStep("InksenseFogLate") end)

	for key, value in pairs(ConfigState) do
		if type(value) == "boolean" and (key:match("^ESP_") or key:match("^GESP_") or key == "GuardESP_Master") then
			ConfigState[key] = false
		end
	end
	ConfigState.ESP_Master = false
	ConfigState.GuardESP_Master = false
	ConfigState.FogEnabled = false
	ConfigState.RainEnabled = false
	ConfigState.SnowEnabled = false
	ConfigState.WorldChangerEnabled = false
	ConfigState.Fullbright = false
	ConfigState.NightMode = false
	ConfigState.LightingEnabled = false
	ConfigState.SunlightEnabled = false
	ConfigState.VignetteEnabled = false
	ConfigState.FOVEnabled = false
	ConfigState.CameraNoclip = false
	ConfigState.UnlockMaxZoom = false
	ConfigState.ExposureValue = 0
	ConfigState.ContrastValue = 0
	ConfigState.SaturationValue = 0

	pcall(function() StopPreviewIdle() end)
	pcall(function() RestorePreviewVisuals() end)
	pcall(function() ClearPreviewOutline() end)
	for _, guiObject in ipairs({prevHBGui, prevNGui, prevDGui, prevTGui}) do
		if guiObject then pcall(function() guiObject:Destroy() end) end
	end
	if prevModel then pcall(function() prevModel:Destroy() end); prevModel = nil end
	if previewOutlineModel then pcall(function() previewOutlineModel:Destroy() end); previewOutlineModel = nil end

	for player in pairs(espObjects) do
		pcall(function() RemoveESP(player) end)
	end
	for _, pool in pairs(drawPools) do
		if type(pool) == "table" then
			for _, item in pairs(pool) do
				if typeof(item) == "Instance" then
					pcall(function() item:Destroy() end)
				elseif type(item) == "table" then
					for _, inst in pairs(item) do
						if typeof(inst) == "Instance" then pcall(function() inst:Destroy() end) end
					end
				end
			end
		end
	end
	table.clear(drawPools)
	table.clear(modelPools)
	for model, data in pairs(entityData) do
		if type(data) == "table" then
			for _, key in ipairs({"hl", "matHl"}) do
				if data[key] then pcall(function() data[key]:Destroy() end); data[key] = nil end
			end
			if type(data.matAdorn) == "table" then
				for _, adornment in pairs(data.matAdorn) do pcall(function() adornment:Destroy() end) end
				data.matAdorn = nil
			end
		end
	end
	table.clear(entityData)

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") and obj:GetAttribute("OrigMaterial") ~= nil then
			pcall(function()
				local materialName = obj:GetAttribute("OrigMaterial")
				local originalColor = obj:GetAttribute("OrigColor")
				local originalTransparency = obj:GetAttribute("OrigTransp")
				obj.Material = Enum.Material[materialName] or obj.Material
				if typeof(originalColor) == "Color3" then obj.Color = originalColor end
				if originalTransparency ~= nil then obj.Transparency = originalTransparency end
				obj:SetAttribute("OrigMaterial", nil)
				obj:SetAttribute("OrigColor", nil)
				obj:SetAttribute("OrigTransp", nil)
			end)
		end
		if obj.Name == "InksenseMatXray" or obj.Name == "InksenseMatChams" or obj.Name == "InksensePlayerHighlight" or obj.Name == "InksenseGuardHighlight" then
			pcall(function() obj:Destroy() end)
		end
	end

	for _, pData in ipairs(Local3DParticles) do
		if pData.Obj then pcall(function() pData.Obj:Destroy() end) end
	end
	Local3DParticles = {}
	local weatherFolder = workspace:FindFirstChild("Inksense3DClientWeather")
	if weatherFolder then pcall(function() weatherFolder:Destroy() end) end
	Local3DWeatherFolder = nil

	for obj, state in pairs(SavedWorldStates) do
		if obj and obj.Parent and state then
			pcall(function() obj.Color = state.Color; obj.Material = state.Material end)
		end
	end
	SavedWorldStates = {}

	for atmosphere, snap in pairs(StashedAtmospheres) do
		if atmosphere and atmosphere.Parent and snap then
			pcall(function()
				atmosphere.Density = snap.Density
				atmosphere.Haze = snap.Haze
				atmosphere.Glare = snap.Glare
				atmosphere.Offset = snap.Offset
				atmosphere.Color = snap.Color
				atmosphere.Decay = snap.Decay
			end)
		end
	end
	StashedAtmospheres = {}
	pcall(function() UpdateEverywhereFog() end)
	pcall(function() UpdateColorCorrection() end)
	if VignetteGui then pcall(function() VignetteGui:Destroy() end); VignetteGui = nil end
	local namedAtmosphere = Lighting:FindFirstChild("InksenseEverywhereAtmosphere")
	if namedAtmosphere then pcall(function() namedAtmosphere:Destroy() end) end
	if OriginalAtmosphere and OriginalAtmosphere.Parent and OriginalAtmosphereData then
		pcall(function()
			OriginalAtmosphere.Density = OriginalAtmosphereData.Density
			OriginalAtmosphere.Haze = OriginalAtmosphereData.Haze
			OriginalAtmosphere.Color = OriginalAtmosphereData.Color
			OriginalAtmosphere.Decay = OriginalAtmosphereData.Decay
			OriginalAtmosphere.Glare = OriginalAtmosphereData.Glare
			OriginalAtmosphere.Offset = OriginalAtmosphereData.Offset
		end)
	end
	pcall(function()
		Lighting.Ambient = OriginalLightingSettings.Ambient
		Lighting.OutdoorAmbient = OriginalLightingSettings.OutdoorAmbient
		Lighting.ClockTime = OriginalLightingSettings.ClockTime
		Lighting.ColorShift_Top = OriginalLightingSettings.ColorShift_Top
		Lighting.FogStart = OriginalLightingSettings.FogStart
		Lighting.FogEnd = OriginalLightingSettings.FogEnd
		Lighting.FogColor = OriginalLightingSettings.FogColor
	end)
	local colorCorrection = Lighting:FindFirstChild("InksenseWorldColorCorrection")
	if colorCorrection then pcall(function() colorCorrection:Destroy() end) end

	local camera = workspace.CurrentCamera or OriginalCamera
	if camera then
		pcall(function() camera.FieldOfView = OriginalCameraSettings.FieldOfView end)
		pcall(function() camera.CameraType = OriginalCameraSettings.CameraType end)
	end
	pcall(function() LocalPlayer.DevCameraOcclusionMode = OriginalCameraSettings.DevCameraOcclusionMode end)
	pcall(function() LocalPlayer.CameraMaxZoomDistance = OriginalCameraSettings.CameraMaxZoomDistance end)

	if espGui then pcall(function() espGui:Destroy() end) end
	if env._InksenseESP == espGui then env._InksenseESP = nil end
	if Window and Window.Gui then pcall(function() Window.Gui:Destroy() end) end
	if env._InksenseUI then pcall(function() env._InksenseUI:Destroy() end); env._InksenseUI = nil end
	env._InksenseUnload = nil

	if showNotification ~= false then
		pcall(function() Window:ShowUnloadNotification(toastParent) end)
	end
end

env._InksenseUnload = function(showNotification)
	if PerformFullUnload then PerformFullUnload(showNotification) end
end

