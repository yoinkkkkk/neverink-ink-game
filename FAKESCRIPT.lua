local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local CoreGui = game:GetService("CoreGui");

local env = (getgenv and getgenv()) or _G;
if env._InksenseUI and env._InksenseUI.Parent then
	pcall(function() env._InksenseUI:Destroy(); end);
end;

local function RandomName(len)
	local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
	local res = "";
	for i = 1, (len or 16) do
		local r = math.random(1, #chars);
		res = res .. chars:sub(r, r);
	end;
	return res;
end;

local function ProtectAndParent(gui)
	local p = (syn and syn.protect_gui) or protect_gui or protectgui;
	if type(p) == "function" then
		pcall(p, gui);
	end;
	local ok, hui = pcall(function() return gethui and gethui(); end);
	if ok and hui then
		gui.Parent = hui;
	else
		gui.Parent = CoreGui;
	end;
	env._InksenseUI = gui;
end;

local function ShieldTextBox(tb)
	if type(getconnections) == "function" then
		for _, conn in ipairs(getconnections(UserInputService.TextBoxFocused)) do
			pcall(function()
				if conn.Function and not isexecutorclosure(conn.Function) then
					conn:Disable();
				end;
			end);
		end;
	end;
	return tb;
end;

local function Create(class, props)
	local inst = Instance.new(class);
	inst.Name = RandomName(14);
	for k, v in pairs(props or {}) do
		if k ~= "Parent" then inst[k] = v; end;
	end;
	if class == "TextBox" then
		ShieldTextBox(inst);
	end;
	if props and props.Parent then inst.Parent = props.Parent; end;
	return inst;
end;

local Theme = {
	Black = Color3.fromRGB(0, 0, 0),
	OuterBorder = Color3.fromRGB(60, 60, 60),
	MidBorder = Color3.fromRGB(40, 40, 40),
	MainBg = Color3.fromRGB(23, 23, 23),
	GroupBg = Color3.fromRGB(19, 19, 19),
	SidebarBg = Color3.fromRGB(12, 12, 12),
	Accent = Color3.fromRGB(155, 200, 43),
	AccentDark = Color3.fromRGB(110, 152, 23),
	Text = Color3.fromRGB(210, 210, 210),
	TextDim = Color3.fromRGB(130, 130, 130),
	ControlTop = Color3.fromRGB(36, 36, 36),
	ControlBottom = Color3.fromRGB(27, 27, 27),
	CheckOffTop = Color3.fromRGB(74, 74, 74),
	CheckOffBottom = Color3.fromRGB(50, 50, 50)
};

local Library = {};
Library.__index = Library;

local function BuildTabIcon(parent, kind)
	local holder = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.42, 0), Size = UDim2.fromOffset(36, 36), BackgroundTransparency = 1, ZIndex = 25, Parent = parent });
	local parts = { frames = {}, strokes = {} };
	local grey = Color3.fromRGB(155, 155, 155);
	local function line(x, y, w, h, rot)
		local f = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = grey, BorderSizePixel = 0, Rotation = rot or 0, ZIndex = 26, Parent = holder });
		table.insert(parts.frames, f);
		return f;
	end;
	local function ring(x, y, w, h, thickness)
		local r = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, ZIndex = 26, Parent = holder });
		Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = r });
		local st = Create("UIStroke", { Color = grey, Thickness = thickness or 1.6, Parent = r });
		table.insert(parts.strokes, st);
		return r;
	end;
	if kind == "Rebell" then
		line(19, 13, 19, 5, 0);
		line(29, 13.5, 2, 3, 0);
		line(11, 10, 2, 1, 0);
		line(26, 10, 2, 1, 0);
		line(13, 16.5, 5, 2, 0);
		line(12.5, 18.5, 5, 2, 0);
		line(12, 20.5, 5, 2, 0);
		line(11.5, 22.5, 5, 2, 0);
		line(11, 24.5, 6, 2, 0);
		ring(18.5, 17.5, 5, 4, 1.3);
		line(18.5, 17, 1, 2, 0);
	elseif kind == "Visuals" then
		ring(18, 18, 12, 12, 1.8);
		for angle = 0, 7 do
			local a = math.rad(angle * 45);
			line(18 + math.cos(a) * 11.5, 18 + math.sin(a) * 11.5, 5, 1.8, angle * 45);
		end;
	elseif kind == "Settings" then
		ring(18, 18, 15, 15, 1.8);
		ring(18, 18, 6, 6, 1.5);
		for angle = 0, 7 do
			local a = math.rad(angle * 45);
			line(18 + math.cos(a) * 10.5, 18 + math.sin(a) * 10.5, 4.5, 2.2, angle * 45);
		end;
	elseif kind == "Configs" then
		for i = 0, 2 do
			local card = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(15 + i * 2.5, 15 + i * 2.5), Size = UDim2.fromOffset(15, 18), BackgroundColor3 = Theme.SidebarBg, BorderSizePixel = 0, Rotation = -5 + i * 5, ZIndex = 26 + i, Parent = holder });
			local st = Create("UIStroke", { Color = grey, Thickness = 1.4, Parent = card });
			table.insert(parts.strokes, st);
		end;
		line(19, 17, 8, 1.5, 5);
		line(19, 20, 8, 1.5, 5);
	elseif kind == "Games" then
		local body = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(18, 18), Size = UDim2.fromOffset(26, 16), BackgroundTransparency = 1, ZIndex = 26, Parent = holder });
		Create("UICorner", { CornerRadius = UDim.new(0, 6), Parent = body });
		local st = Create("UIStroke", { Color = grey, Thickness = 1.8, Parent = body });
		table.insert(parts.strokes, st);
		line(11, 18, 6, 2, 0);
		line(11, 18, 2, 6, 0);
		local b1 = line(24, 16, 3, 3, 0);
		Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = b1 });
		local b2 = line(27, 20, 3, 3, 0);
		Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = b2 });
	end;
	return parts;
end;

function Library.new()
	local self = setmetatable({}, Library);
	self.Tabs = {};
	self.ActiveTab = nil;
	self.OpenPicker = nil;
	
	local gui = Create("ScreenGui", { ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Global, DisplayOrder = 2147483647, IgnoreGuiInset = true });
	ProtectAndParent(gui);
	self.Gui = gui;
    
	local outerFrame = Create("Frame", { Size = UDim2.new(0, 730, 0, 580), Position = UDim2.new(0.5, -365, 0.5, -290), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 1, Parent = gui });
	self.MainFrame = outerFrame;
	local border1 = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 2, Parent = outerFrame });
	local border2 = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.MidBorder, BorderSizePixel = 0, ZIndex = 3, Parent = border1 });
	local border3 = Create("Frame", { Size = UDim2.new(1, -6, 1, -6), Position = UDim2.new(0, 3, 0, 3), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 4, Parent = border2 });
	local mainInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.MainBg, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5, Parent = border3 });
	
	local rainbowClip = Create("Frame", { Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, ClipsDescendants = true, BorderSizePixel = 0, ZIndex = 50, Parent = mainInner });
	local rainbowStrip = Create("Frame", { Position = UDim2.new(-1, 0, 0, 0), Size = UDim2.new(2, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 51, Parent = rainbowClip });
	Create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(55, 177, 218)),
			ColorSequenceKeypoint.new(0.16, Color3.fromRGB(204, 70, 188)),
			ColorSequenceKeypoint.new(0.33, Color3.fromRGB(204, 227, 53)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(55, 177, 218)),
			ColorSequenceKeypoint.new(0.66, Color3.fromRGB(204, 70, 188)),
			ColorSequenceKeypoint.new(0.83, Color3.fromRGB(204, 227, 53)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(55, 177, 218))
		}),
		Parent = rainbowStrip
	});
	Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 2), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 52, Parent = mainInner });
	local rbProgress = 0;
	RunService.RenderStepped:Connect(function(dt)
		if outerFrame.Parent and outerFrame.Visible then
			rbProgress = (rbProgress + dt * 0.25) % 1;
			rainbowStrip.Position = UDim2.new(-1 + rbProgress, 0, 0, 0);
		end;
	end);
	
	local dragging, dragStart, startPos;
	mainInner.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			local relY = input.Position.Y - outerFrame.AbsolutePosition.Y;
			if relY > 6 and relY <= 28 then
				dragging = true;
				dragStart = input.Position;
				startPos = outerFrame.Position;
			end;
		end;
	end);
	
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position - dragStart;
			TweenService:Create(outerFrame, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) }):Play();
		end;
	end);
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false; end;
	end);
	
	local minSize = Vector2.new(420, 340);
	local maxSize = Vector2.new(1800, 1300);
	local activeResize = nil;
	local resizeStartMouse, resizeStartSize, resizeStartPos;
	local function AddCornerResize(pos, dirX, dirY)
		local zone = Create("TextButton", { Position = pos, Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 90, Parent = outerFrame });
		zone.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				activeResize = { x = dirX, y = dirY };
				resizeStartMouse = input.Position;
				resizeStartSize = outerFrame.AbsoluteSize;
				resizeStartPos = outerFrame.Position;
			end;
		end);
		return zone;
	end;
	AddCornerResize(UDim2.new(0, -6, 0, -6), -1, -1);
	AddCornerResize(UDim2.new(1, -10, 0, -6), 1, -1);
	AddCornerResize(UDim2.new(0, -6, 1, -10), -1, 1);
	local brCorner = AddCornerResize(UDim2.new(1, -10, 1, -10), 1, 1);
	Create("Frame", { Position = UDim2.new(1, -8, 1, -4), Size = UDim2.fromOffset(6, 1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 91, Parent = brCorner });
	Create("Frame", { Position = UDim2.new(1, -4, 1, -8), Size = UDim2.fromOffset(1, 6), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 91, Parent = brCorner });
	
	UserInputService.InputChanged:Connect(function(input)
		if activeResize and input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position - resizeStartMouse;
			local newW = math.clamp(resizeStartSize.X + delta.X * activeResize.x, minSize.X, maxSize.X);
			local newH = math.clamp(resizeStartSize.Y + delta.Y * activeResize.y, minSize.Y, maxSize.Y);
			local newPosX = resizeStartPos.X.Offset;
			local newPosY = resizeStartPos.Y.Offset;
			if activeResize.x == -1 then newPosX = resizeStartPos.X.Offset - (newW - resizeStartSize.X); end;
			if activeResize.y == -1 then newPosY = resizeStartPos.Y.Offset - (newH - resizeStartSize.Y); end;
			outerFrame.Size = UDim2.fromOffset(newW, newH);
			outerFrame.Position = UDim2.new(resizeStartPos.X.Scale, newPosX, resizeStartPos.Y.Scale, newPosY);
		end;
	end);
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then activeResize = nil; end;
	end);

	-- ===== РАЗБЛОКИРОВКА МЫШКИ =====
	local savedMouseBehavior = nil
	local savedMouseIcon = nil

	local function ForceUnlockMouse()
		if UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end
		if not UserInputService.MouseIconEnabled then
			UserInputService.MouseIconEnabled = true
		end
	end

	local function RestoreMouse()
		if savedMouseBehavior ~= nil then
			UserInputService.MouseBehavior = savedMouseBehavior
			savedMouseBehavior = nil
		end
		if savedMouseIcon ~= nil then
			UserInputService.MouseIconEnabled = savedMouseIcon
			savedMouseIcon = nil
		end
	end

	UserInputService.InputBegan:Connect(function(input, gpe)
		if not gpe and (input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.Delete) then
			outerFrame.Visible = not outerFrame.Visible;
			if self.OpenPicker then self.OpenPicker.Visible = false; end

			if outerFrame.Visible then
				if savedMouseBehavior == nil then
					savedMouseBehavior = UserInputService.MouseBehavior
					savedMouseIcon = UserInputService.MouseIconEnabled
				end
				ForceUnlockMouse()
			else
				RestoreMouse()
			end
		end;
	end);

	RunService.RenderStepped:Connect(function()
		if outerFrame.Visible then ForceUnlockMouse() end
	end)

	UserInputService:GetPropertyChangedSignal("MouseBehavior"):Connect(function()
		if outerFrame.Visible and UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end
	end)

	UserInputService:GetPropertyChangedSignal("MouseIconEnabled"):Connect(function()
		if outerFrame.Visible and not UserInputService.MouseIconEnabled then
			UserInputService.MouseIconEnabled = true
		end
	end)

	local sidebar = Create("Frame", { Size = UDim2.new(0, 96, 1, -3), Position = UDim2.new(0, 0, 0, 3), BackgroundColor3 = Theme.SidebarBg, BorderSizePixel = 0, ZIndex = 10, Parent = mainInner });
	self.Sidebar = sidebar;
	Create("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 15, Parent = sidebar });
	Create("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -2, 0, 0), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 15, Parent = sidebar });
	local pagesHolder = Create("Frame", { Size = UDim2.new(1, -96, 1, -3), Position = UDim2.new(0, 96, 0, 3), BackgroundTransparency = 1, ZIndex = 8, Parent = mainInner });
	self.PagesHolder = pagesHolder;
	self:CreateColorPickerPopup();
	self:ShowLoadNotification();
	return self;
end;

function Library:ShowLoadNotification()
local notification = Create("CanvasGroup", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 330, 0, 18), Size = UDim2.fromOffset(292, 70), BackgroundColor3 = Color3.fromRGB(16, 17, 17), BorderSizePixel = 0, ZIndex = 300, Parent = self.Gui });
Create("UICorner", { CornerRadius = UDim.new(0, 3), Parent = notification });
Create("UIStroke", { Color = Color3.fromRGB(61, 64, 63), Thickness = 1, Parent = notification });
Create("Frame", { Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 302, Parent = notification });
local notifIcon = Create("Frame", { Position = UDim2.fromOffset(16, 20), Size = UDim2.fromOffset(29, 29), BackgroundColor3 = Color3.fromRGB(31, 40, 23), BorderSizePixel = 0, ZIndex = 302, Parent = notification });
Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = notifIcon });
Create("UIStroke", { Color = Color3.fromRGB(87, 118, 49), Thickness = 1, Parent = notifIcon });
Create("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = Theme.Accent, Text = "✓", ZIndex = 303, Parent = notifIcon });
Create("TextLabel", { Position = UDim2.fromOffset(56, 10), Size = UDim2.new(1, -65, 0, 19), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Accent, Text = "inksense", ZIndex = 303, Parent = notification });
Create("TextLabel", { Position = UDim2.fromOffset(56, 30), Size = UDim2.new(1, -65, 0, 15), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = "script has loaded!", ZIndex = 303, Parent = notification });
Create("TextLabel", { Position = UDim2.fromOffset(56, 47), Size = UDim2.new(1, -65, 0, 13), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.TextDim, Text = "press INSERT or DELETE to toggle", ZIndex = 303, Parent = notification });
TweenService:Create(notification, TweenInfo.new(0.48, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = UDim2.new(1, -18, 0, 18) }):Play();
task.delay(3.8, function()
if notification.Parent then
local out = TweenService:Create(notification, TweenInfo.new(0.38, Enum.EasingStyle.Quart, Enum.EasingDirection.In), { Position = UDim2.new(1, 330, 0, 18), GroupTransparency = 1 });
out:Play();
out.Completed:Connect(function() if notification.Parent then notification:Destroy(); end; end);
end;
end);
end;
function Library:CreateColorPickerPopup()
local popup = Create("Frame", { Size = UDim2.fromOffset(248, 226), Position = UDim2.fromOffset(300, 200), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Visible = false, ZIndex = 100, Parent = self.Gui });
self.OpenPicker = popup;
local pBorder1 = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.fromOffset(1, 1), BackgroundColor3 = Color3.fromRGB(75, 78, 77), BorderSizePixel = 0, ZIndex = 101, Parent = popup });
local pInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.fromOffset(1, 1), BackgroundColor3 = Color3.fromRGB(16, 17, 17), BorderSizePixel = 0, ZIndex = 102, Parent = pBorder1 });
local pHeader = Create("Frame", { Size = UDim2.new(1, 0, 0, 22), BackgroundColor3 = Color3.fromRGB(23, 24, 24), BorderSizePixel = 0, ZIndex = 103, Parent = pInner });
Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 104, Parent = pHeader });
Create("TextLabel", { Size = UDim2.new(1, -26, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = "Color picker", ZIndex = 104, Parent = pHeader });
local pClose = Create("TextButton", { Size = UDim2.fromOffset(22, 21), Position = UDim2.new(1, -22, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 15, TextColor3 = Theme.TextDim, Text = "×", ZIndex = 104, Parent = pHeader });
pClose.MouseEnter:Connect(function() pClose.TextColor3 = Color3.fromRGB(225, 88, 82); end);
pClose.MouseLeave:Connect(function() pClose.TextColor3 = Theme.TextDim; end);
pClose.MouseButton1Click:Connect(function() popup.Visible = false; end);
local pDrag, pDragStart, pStartPos;
pHeader.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
pDrag = true;
pDragStart = input.Position;
pStartPos = popup.Position;
end;
end);
UserInputService.InputChanged:Connect(function(input)
if pDrag and input.UserInputType == Enum.UserInputType.MouseMovement then
local delta = input.Position - pDragStart;
TweenService:Create(popup, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(pStartPos.X.Scale, pStartPos.X.Offset + delta.X, pStartPos.Y.Scale, pStartPos.Y.Offset + delta.Y) }):Play();
end;
end);
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then pDrag = false; end;
end);
local svBox = Create("ImageButton", { Size = UDim2.fromOffset(226, 122), Position = UDim2.fromOffset(9, 30), BackgroundColor3 = Color3.fromHSV(0, 1, 1), AutoButtonColor = false, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(65, 68, 67), ZIndex = 103, Parent = pInner });
local satGradFrame = Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 104, Parent = svBox });
Create("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }), Parent = satGradFrame });
local valGradFrame = Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 105, Parent = svBox });
Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }), Parent = valGradFrame });
local svMarker = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(9, 9), Position = UDim2.fromScale(1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 107, Parent = svBox });
Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = svMarker });
Create("UIStroke", { Color = Color3.fromRGB(15, 15, 15), Thickness = 1.2, Parent = svMarker });
local hueBar = Create("ImageButton", { Size = UDim2.fromOffset(226, 13), Position = UDim2.fromOffset(9, 160), BackgroundColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, BorderSizePixel = 1, BorderColor3 = Color3.fromRGB(65, 68, 67), ZIndex = 103, Parent = pInner });
Create("UIGradient", {
Rotation = 0,
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0))
}),
Parent = hueBar
});
local hueMarker = Create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 17), Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = Color3.fromRGB(245, 245, 245), BorderSizePixel = 0, ZIndex = 106, Parent = hueBar });
Create("UIStroke", { Color = Color3.fromRGB(20, 20, 20), Thickness = 1, Parent = hueMarker });
local previewBox = Create("Frame", { Position = UDim2.fromOffset(9, 184), Size = UDim2.fromOffset(28, 22), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 103, Parent = pInner });
Create("UIStroke", { Color = Theme.OuterBorder, Thickness = 1, Parent = previewBox });
Create("TextLabel", { Position = UDim2.fromOffset(42, 184), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 9, TextColor3 = Theme.TextDim, Text = "HEX", ZIndex = 103, Parent = pInner });
local hexBox = Create("TextBox", { Size = UDim2.fromOffset(62, 22), Position = UDim2.fromOffset(65, 184), BackgroundColor3 = Color3.fromRGB(10, 11, 11), BorderSizePixel = 0, Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.Text, Text = "#FFFFFF", ClearTextOnFocus = false, ZIndex = 103, Parent = pInner });
Create("UIStroke", { Color = Color3.fromRGB(45, 48, 47), Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = hexBox });
local function MakeRgbField(lbl, posX)
Create("TextLabel", { Position = UDim2.fromOffset(posX, 184), Size = UDim2.fromOffset(10, 22), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 9, TextColor3 = Theme.TextDim, Text = lbl, ZIndex = 103, Parent = pInner });
local b = Create("TextBox", { Position = UDim2.fromOffset(posX + 10, 184), Size = UDim2.fromOffset(23, 22), BackgroundColor3 = Color3.fromRGB(10, 11, 11), BorderSizePixel = 0, Font = Enum.Font.Code, TextSize = 9, TextColor3 = Theme.Text, Text = "255", ClearTextOnFocus = false, ZIndex = 103, Parent = pInner });
Create("UIStroke", { Color = Color3.fromRGB(45, 48, 47), Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = b });
return b;
end;
local rBox = MakeRgbField("R", 132);
local gBox = MakeRgbField("G", 167);
local bBox = MakeRgbField("B", 202);
local rgbList = { rBox, gBox, bBox };
local h, s, v = 0, 1, 1;
local currentCallback = nil;
local currentSwatch = nil;
local function UpdateColor()
local col = Color3.fromHSV(h, s, v);
local r = math.floor(col.R * 255 + 0.5);
local g = math.floor(col.G * 255 + 0.5);
local b = math.floor(col.B * 255 + 0.5);
svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1);
svMarker.Position = UDim2.fromScale(s, 1 - v);
hueMarker.Position = UDim2.new(h, 0, 0.5, 0);
previewBox.BackgroundColor3 = col;
if not hexBox:IsFocused() then hexBox.Text = string.format("#%02X%02X%02X", r, g, b); end;
if not rBox:IsFocused() then rBox.Text = tostring(r); end;
if not gBox:IsFocused() then gBox.Text = tostring(g); end;
if not bBox:IsFocused() then bBox.Text = tostring(b); end;
if currentSwatch then currentSwatch.BackgroundColor3 = col; end;
if currentCallback then currentCallback(col); end;
end;
local draggingSV, draggingHue = false, false;
local function ProcessSV(pos)
s = math.clamp((pos.X - svBox.AbsolutePosition.X) / math.max(1, svBox.AbsoluteSize.X), 0, 1);
v = 1 - math.clamp((pos.Y - svBox.AbsolutePosition.Y) / math.max(1, svBox.AbsoluteSize.Y), 0, 1);
UpdateColor();
end;
local function ProcessHue(pos)
h = math.clamp((pos.X - hueBar.AbsolutePosition.X) / math.max(1, hueBar.AbsoluteSize.X), 0, 1);
UpdateColor();
end;
svBox.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
draggingSV = true;
ProcessSV(input.Position);
end;
end);
hueBar.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
draggingHue = true;
ProcessHue(input.Position);
end;
end);
UserInputService.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement then
if draggingSV then ProcessSV(input.Position);
elseif draggingHue then ProcessHue(input.Position); end;
end;
end);
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
draggingSV = false;
draggingHue = false;
end;
end);
hexBox.FocusLost:Connect(function()
local txt = hexBox.Text:gsub("#", "");
if #txt == 6 then
local r = tonumber(txt:sub(1, 2), 16);
local g = tonumber(txt:sub(3, 4), 16);
local b = tonumber(txt:sub(5, 6), 16);
if r and g and b then
h, s, v = Color3.fromRGB(r, g, b):ToHSV();
UpdateColor();
end;
end;
end);
for _, box in ipairs(rgbList) do
box.FocusLost:Connect(function()
local r = tonumber(rBox.Text);
local g = tonumber(gBox.Text);
local b = tonumber(bBox.Text);
if r and g and b then
h, s, v = Color3.fromRGB(math.clamp(math.floor(r + 0.5), 0, 255), math.clamp(math.floor(g + 0.5), 0, 255), math.clamp(math.floor(b + 0.5), 0, 255)):ToHSV();
UpdateColor();
end;
end);
end;
self.BindPicker = function(swatchBtn, initialColor, callback)
swatchBtn.MouseButton1Click:Connect(function()
if popup.Visible and currentSwatch == swatchBtn then
popup.Visible = false;
return;
end;
currentSwatch = swatchBtn;
currentCallback = callback;
h, s, v = swatchBtn.BackgroundColor3:ToHSV();
UpdateColor();
popup.Position = UDim2.fromOffset(swatchBtn.AbsolutePosition.X - 220, swatchBtn.AbsolutePosition.Y + 14);
popup.Visible = true;
end);
end;
end;
function Library:AddTab(name, iconType)
local libRef = self;
local tabIdx = #self.Tabs + 1;
local tabHeight = 88;
local yOffset = 14 + (tabIdx - 1) * tabHeight;
local tabBtn = Create("TextButton", { Size = UDim2.new(1, -2, 0, tabHeight), Position = UDim2.new(0, 0, 0, yOffset), BackgroundColor3 = Theme.SidebarBg, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 20, Parent = self.Sidebar });
local topLine = Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, Visible = false, ZIndex = 22, Parent = tabBtn });
local botLine = Create("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, Visible = false, ZIndex = 22, Parent = tabBtn });
local iconParts = BuildTabIcon(tabBtn, iconType);
local hoverLabel = Create("TextLabel", { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -6), Size = UDim2.new(1, -8, 0, 14), BackgroundTransparency = 1, Font = Enum.Font.SourceSansBold, TextSize = 12, TextColor3 = Theme.Accent, TextTransparency = 1, Text = name, ZIndex = 30, Parent = tabBtn });
tabBtn.MouseEnter:Connect(function() TweenService:Create(hoverLabel, TweenInfo.new(0.14), { TextTransparency = 0 }):Play(); end);
tabBtn.MouseLeave:Connect(function() TweenService:Create(hoverLabel, TweenInfo.new(0.14), { TextTransparency = 1 }):Play(); end);
local page = Create("Frame", { Size = UDim2.new(1, -24, 1, -24), Position = UDim2.new(0, 12, 0, 12), BackgroundTransparency = 1, Visible = false, ZIndex = 9, Parent = self.PagesHolder });
local leftCol = Create("Frame", { Size = UDim2.new(0.5, -6, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, ZIndex = 9, Parent = page });
Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 12), Parent = leftCol });
local rightCol = Create("Frame", { Size = UDim2.new(0.5, -6, 1, 0), Position = UDim2.new(0.5, 6, 0, 0), BackgroundTransparency = 1, ZIndex = 9, Parent = page });
Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 12), Parent = rightCol });
local tabData = { Button = tabBtn, TopLine = topLine, BotLine = botLine, Page = page, Left = leftCol, Right = rightCol, IconParts = iconParts };
table.insert(self.Tabs, tabData);
local function SelectTab()
for _, t in ipairs(self.Tabs) do
t.Page.Visible = false;
t.Button.BackgroundColor3 = Theme.SidebarBg;
t.Button.Size = UDim2.new(1, -2, 0, tabHeight);
t.TopLine.Visible = false;
t.BotLine.Visible = false;
for _, f in ipairs(t.IconParts.frames) do f.BackgroundColor3 = Color3.fromRGB(155, 155, 155); end;
for _, s in ipairs(t.IconParts.strokes) do s.Color = Color3.fromRGB(155, 155, 155); end;
end;
page.Visible = true;
tabBtn.BackgroundColor3 = Theme.MainBg;
tabBtn.Size = UDim2.new(1, 0, 0, tabHeight);
topLine.Visible = true;
botLine.Visible = true;
for _, f in ipairs(iconParts.frames) do f.BackgroundColor3 = Color3.fromRGB(240, 240, 240); end;
for _, s in ipairs(iconParts.strokes) do s.Color = Color3.fromRGB(240, 240, 240); end;
self.ActiveTab = tabData;
if self.OpenPicker then self.OpenPicker.Visible = false; end;
end;
tabBtn.MouseButton1Click:Connect(SelectTab);
if tabIdx == 1 then SelectTab(); end;
local TabMethods = { Select = SelectTab };
function TabMethods:AddGroupbox(title, side, heightScale)
local parentCol = (side == "Right") and rightCol or leftCol;
local gOuter = Create("Frame", { Size = UDim2.new(1, 0, heightScale or 0.48, -6), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 10, Parent = parentCol });
local gBorder = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.OuterBorder, BorderSizePixel = 0, ZIndex = 11, Parent = gOuter });
local gInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.GroupBg, BorderSizePixel = 0, ZIndex = 12, Parent = gBorder });
local titleBg = Create("Frame", { Size = UDim2.new(0, #title * 7 + 10, 0, 14), Position = UDim2.new(0, 10, 0, -7), BackgroundColor3 = Theme.MainBg, BorderSizePixel = 0, ZIndex = 15, Parent = gOuter });
Create("TextLabel", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.SourceSansBold, TextSize = 13, TextColor3 = Theme.Text, Text = title, ZIndex = 16, Parent = titleBg });
local scroll = Create("ScrollingFrame", { Size = UDim2.new(1, -12, 1, -16), Position = UDim2.new(0, 8, 0, 10), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.OuterBorder, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 13, Parent = gInner });
Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = scroll });
local GroupMethods = {};
function GroupMethods:AddCheckbox(text, default, callback, colorOptions)
local state = default or false;
local row = Create("Frame", { Size = UDim2.new(1, -6, 0, 15), BackgroundTransparency = 1, ZIndex = 14, Parent = scroll });
local btn = Create("TextButton", { Size = UDim2.new(1, -24, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 15, Parent = row });
local boxOuter = Create("Frame", { Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(0, 2, 0.5, -4), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 16, Parent = btn });
local boxFill = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 17, Parent = boxOuter });
local boxGrad = Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, state and Theme.Accent or Theme.CheckOffTop), ColorSequenceKeypoint.new(1, state and Theme.AccentDark or Theme.CheckOffBottom) }), Parent = boxFill });
Create("TextLabel", { Size = UDim2.new(1, -18, 1, 0), Position = UDim2.new(0, 18, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.SourceSans, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = text, ZIndex = 16, Parent = btn });
local function UpdateVisual()
boxGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, state and Theme.Accent or Theme.CheckOffTop), ColorSequenceKeypoint.new(1, state and Theme.AccentDark or Theme.CheckOffBottom) });
end;
btn.MouseButton1Click:Connect(function()
state = not state;
UpdateVisual();
if callback then callback(state); end;
end);
if colorOptions then
local cOuter = Create("Frame", { Size = UDim2.new(0, 16, 0, 9), Position = UDim2.new(1, -18, 0.5, -4), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, ZIndex = 16, Parent = row });
local cBtn = Create("TextButton", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = colorOptions.Default or Color3.new(1, 1, 1), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 17, Parent = cOuter });
libRef.BindPicker(cBtn, colorOptions.Default, colorOptions.Callback);
end;
end;
function GroupMethods:AddSlider(text, min, max, default, suffix, callback)
local val = math.clamp(default or min, min, max);
local holder = Create("Frame", { Size = UDim2.new(1, -6, 0, 26), BackgroundTransparency = 1, ZIndex = 14, Parent = scroll });
Create("TextLabel", { Size = UDim2.new(1, -18, 0, 14), Position = UDim2.new(0, 18, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.SourceSans, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = text, ZIndex = 15, Parent = holder });
local barOuter = Create("TextButton", { Size = UDim2.new(1, -36, 0, 7), Position = UDim2.new(0, 18, 0, 16), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 15, Parent = holder });
local barBg = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.CheckOffBottom, BorderSizePixel = 0, ZIndex = 16, Parent = barOuter });
local fill = Create("Frame", { Size = UDim2.new((val - min) / (max - min), 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 17, Parent = barBg });
Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.Accent), ColorSequenceKeypoint.new(1, Theme.AccentDark) }), Parent = fill });
local valText = Create("TextLabel", { Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 0.5, -4), BackgroundTransparency = 1, Font = Enum.Font.SourceSansBold, TextSize = 12, TextColor3 = Theme.Text, TextStrokeColor3 = Theme.Black, TextStrokeTransparency = 0, Text = tostring(val) .. (suffix or ""), ZIndex = 18, Parent = barOuter });
local dragging = false;
local function UpdateSlider(inputPos)
local pct = math.clamp((inputPos.X - barBg.AbsolutePosition.X) / barBg.AbsoluteSize.X, 0, 1);
val = math.floor(min + (max - min) * pct + 0.5);
fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0);
valText.Text = tostring(val) .. (suffix or "");
if callback then callback(val); end;
end;
barOuter.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
dragging = true;
UpdateSlider(input.Position);
end;
end);
UserInputService.InputChanged:Connect(function(input)
if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then UpdateSlider(input.Position); end;
end);
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false; end;
end);
end;
function GroupMethods:AddDropdown(text, optionsList, default, callback)
local selected = default or rawget(optionsList, 1) or "None";
local open = false;
local holder = Create("Frame", { Size = UDim2.new(1, -6, 0, 36), BackgroundTransparency = 1, ZIndex = 20, Parent = scroll });
Create("TextLabel", { Size = UDim2.new(1, -18, 0, 14), Position = UDim2.new(0, 18, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.SourceSans, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = text, ZIndex = 21, Parent = holder });
local boxOuter = Create("TextButton", { Size = UDim2.new(1, -36, 0, 19), Position = UDim2.new(0, 18, 0, 16), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 21, Parent = holder });
local boxInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 22, Parent = boxOuter });
Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.ControlTop), ColorSequenceKeypoint.new(1, Theme.ControlBottom) }), Parent = boxInner });
local selLabel = Create("TextLabel", { Size = UDim2.new(1, -18, 1, 0), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.SourceSans, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.Text, Text = selected, ZIndex = 23, Parent = boxInner });
Create("TextLabel", { Size = UDim2.new(0, 14, 1, 0), Position = UDim2.new(1, -14, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.SourceSans, TextSize = 10, TextColor3 = Theme.TextDim, Text = "▼", ZIndex = 23, Parent = boxInner });
local dropList = Create("Frame", { Size = UDim2.new(1, 0, 0, #optionsList * 18 + 2), Position = UDim2.new(0, 0, 1, 1), BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Visible = false, ZIndex = 70, Parent = boxOuter });
local dropInner = Create("Frame", { Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), BackgroundColor3 = Theme.ControlBottom, BorderSizePixel = 0, ZIndex = 71, Parent = dropList });
Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = dropInner });
local itemLabels = {};
for _, opt in ipairs(optionsList) do
local optBtn = Create("TextButton", { Size = UDim2.new(1, 0, 0, 18), BackgroundColor3 = Theme.ControlBottom, BorderSizePixel = 0, Font = (opt == selected) and Enum.Font.SourceSansBold or Enum.Font.SourceSans, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = (opt == selected) and Theme.Accent or Theme.Text, Text = "  " .. opt, ZIndex = 72, Parent = dropInner });
rawset(itemLabels, opt, optBtn);
optBtn.MouseButton1Click:Connect(function()
selected = opt;
selLabel.Text = opt;
for k, v in pairs(itemLabels) do
v.TextColor3 = (k == selected) and Theme.Accent or Theme.Text;
v.Font = (k == selected) and Enum.Font.SourceSansBold or Enum.Font.SourceSans;
end;
open = false;
dropList.Visible = false;
holder.Size = UDim2.new(1, -6, 0, 36);
if callback then callback(selected); end;
end);
end;
boxOuter.MouseButton1Click:Connect(function()
open = not open;
dropList.Visible = open;
if open then
    local screenY = boxOuter.AbsolutePosition.Y
    local dropHeight = #optionsList * 18 + 2
    if screenY + dropHeight > 1000 then
        dropList.Position = UDim2.new(0, 0, 0, -dropHeight - 2)
    else
        dropList.Position = UDim2.new(0, 0, 1, 1)
    end
end
holder.Size = open and UDim2.new(1, -6, 0, 38 + #optionsList * 18) or UDim2.new(1, -6, 0, 36);
end);
end;
return GroupMethods;
end;
return TabMethods;
end;
local Window = Library.new();
local RebellTab = Window:AddTab("Rebell", "Rebell");
local CombatGroup = RebellTab:AddGroupbox("Rebell Combat", "Left", 1.0);
CombatGroup:AddCheckbox("Enabled", false);
CombatGroup:AddDropdown("Target selection", { "Cycle", "Near crosshair", "Highest damage", "Lowest ping" }, "Highest damage");
CombatGroup:AddDropdown("Target hitbox", { "Head", "Chest", "Stomach", "Arms", "Legs" }, "Head");
CombatGroup:AddCheckbox("Multi-point", false);
CombatGroup:AddSlider("Multi-point scale", 24, 100, 50, "%");
CombatGroup:AddCheckbox("Automatic fire", true);
CombatGroup:AddCheckbox("Silent aim", true);
CombatGroup:AddSlider("Minimum hit chance", 0, 100, 60, "%");
CombatGroup:AddSlider("Minimum damage", 0, 126, 20, "");
CombatGroup:AddSlider("Maximum FOV", 1, 180, 180, "°");
local WeaponGroup = RebellTab:AddGroupbox("Weapon", "Right", 1.0);
WeaponGroup:AddCheckbox("Remove recoil", true);
WeaponGroup:AddDropdown("Accuracy boost", { "Off", "Low", "Medium", "High", "Maximum" }, "High");
WeaponGroup:AddCheckbox("Quick stop", false);
WeaponGroup:AddCheckbox("Double tap", false);
WeaponGroup:AddDropdown("Double tap mode", { "Offensive", "Defensive" }, "Offensive");
task.wait();
local VisualsTab = Window:AddTab("Visuals", "Visuals");
local PlayerESP = VisualsTab:AddGroupbox("Player ESP", "Left", 0.64);
PlayerESP:AddCheckbox("Teammates", false);
PlayerESP:AddCheckbox("Dormant", true);
PlayerESP:AddCheckbox("Bounding box", true, nil, { Default = Color3.fromRGB(255, 255, 255) });
PlayerESP:AddCheckbox("Health bar", true);
PlayerESP:AddCheckbox("Name", true, nil, { Default = Color3.fromRGB(235, 235, 235) });
PlayerESP:AddCheckbox("Flags", true);
PlayerESP:AddCheckbox("Weapon text", false);
PlayerESP:AddCheckbox("Weapon icon", true, nil, { Default = Color3.fromRGB(255, 255, 255) });
PlayerESP:AddCheckbox("Ammo", true, nil, { Default = Color3.fromRGB(65, 130, 215) });
PlayerESP:AddCheckbox("Distance", false);
PlayerESP:AddCheckbox("Glow", true, nil, { Default = Color3.fromRGB(210, 45, 210) });
PlayerESP:AddCheckbox("Hit marker", true);
PlayerESP:AddCheckbox("Hit marker sound", false);
PlayerESP:AddCheckbox("Visualize sounds", true, nil, { Default = Color3.fromRGB(220, 60, 60) });
PlayerESP:AddCheckbox("Line of sight", true, nil, { Default = Color3.fromRGB(210, 30, 30) });
PlayerESP:AddCheckbox("Money", false);
PlayerESP:AddCheckbox("Skeleton", true, nil, { Default = Color3.fromRGB(235, 240, 175) });
PlayerESP:AddCheckbox("Out of FOV arrow", true, nil, { Default = Color3.fromRGB(255, 255, 255) });
local ColoredModels = VisualsTab:AddGroupbox("Colored models", "Left", 0.36);
ColoredModels:AddCheckbox("Player", true, nil, { Default = Color3.fromRGB(60, 125, 215) });
ColoredModels:AddCheckbox("Player behind wall", true, nil, { Default = Color3.fromRGB(165, 95, 55) });
ColoredModels:AddDropdown("Model material", { "Solid", "Flat", "Metallic", "Glow" }, "Solid");
ColoredModels:AddCheckbox("Show teammates", false, nil, { Default = Color3.fromRGB(150, 45, 45) });
ColoredModels:AddCheckbox("Hands", true, nil, { Default = Color3.fromRGB(55, 120, 220) });
ColoredModels:AddCheckbox("Weapons", true, nil, { Default = Color3.fromRGB(225, 155, 45) });
ColoredModels:AddCheckbox("Disable model occlusion", true);
local OtherESP = VisualsTab:AddGroupbox("Other ESP", "Right", 0.44);
OtherESP:AddCheckbox("Inaccuracy overlay", false, nil, { Default = Color3.fromRGB(180, 180, 180) });
OtherESP:AddCheckbox("Recoil overlay", false);
OtherESP:AddCheckbox("Crosshair", false);
OtherESP:AddCheckbox("Bomb", true, nil, { Default = Color3.fromRGB(235, 235, 235) });
OtherESP:AddCheckbox("Grenade trajectory", true, nil, { Default = Color3.fromRGB(235, 235, 235) });
OtherESP:AddCheckbox("Grenade proximity warning", true);
OtherESP:AddCheckbox("Spectators", false);
OtherESP:AddCheckbox("Penetration reticle", false);
OtherESP:AddCheckbox("Hostages", false);
OtherESP:AddCheckbox("Upgrade tablet", false);
OtherESP:AddCheckbox("Danger Zone items", false);
local Effects = VisualsTab:AddGroupbox("Effects", "Right", 0.56);
Effects:AddCheckbox("Remove flashbang effects", true);
Effects:AddCheckbox("Remove smoke grenades", true);
Effects:AddCheckbox("Remove fog", true);
Effects:AddCheckbox("Remove grass", true);
Effects:AddCheckbox("Remove skybox", true);
Effects:AddDropdown("Visual recoil adjustment", { "Remove all", "Remove shake", "Off" }, "Remove all");
Effects:AddSlider("Transparent walls", 0, 100, 50, "%");
Effects:AddSlider("Transparent props", 0, 100, 50, "%");
Effects:AddDropdown("Brightness adjustment", { "Night mode, Full bright", "Night mode", "Full bright", "Off" }, "Night mode, Full bright");
Effects:AddCheckbox("Remove scope overlay", true);
Effects:AddCheckbox("Disable post processing", true);
task.wait();
local SettingsTab = Window:AddTab("Settings", "Settings");
local MiscGroup = SettingsTab:AddGroupbox("Miscellaneous", "Left", 1.0);
MiscGroup:AddSlider("Override FOV", 30, 150, 90, "°");
MiscGroup:AddCheckbox("Bunny hop", true);
MiscGroup:AddDropdown("Air strafe", { "Off", "Default", "Directional" }, "Directional");
MiscGroup:AddSlider("Air strafe smoothing", 0, 100, 50, "%");
MiscGroup:AddCheckbox("Infinite duck", false);
MiscGroup:AddCheckbox("Clan tag spammer", false);
MiscGroup:AddCheckbox("Persistent kill feed", false);
local MenuSettings = SettingsTab:AddGroupbox("Menu Settings", "Right", 1.0);
MenuSettings:AddCheckbox("Menu key", true);
MenuSettings:AddCheckbox("Menu color", true, nil, { Default = Color3.fromRGB(155, 200, 43) });
MenuSettings:AddDropdown("DPI scale", { "100%", "125%", "150%", "175%", "200%" }, "100%");
MenuSettings:AddCheckbox("Anti-untrusted", true);
MenuSettings:AddCheckbox("Hide from OBS", false);
MenuSettings:AddCheckbox("Low FPS warning", true);
task.wait();
local ConfigsTab = Window:AddTab("Configs", "Configs");
local Presets = ConfigsTab:AddGroupbox("Presets", "Left", 1.0);
Presets:AddDropdown("Config list", { "Legit", "Rage", "HvH", "Semirage", "Ink Game" }, "Ink Game");
Presets:AddCheckbox("Auto-load on inject", true);
local LuaScripts = ConfigsTab:AddGroupbox("Lua Scripts", "Right", 1.0);
LuaScripts:AddCheckbox("Enabled", true);
LuaScripts:AddCheckbox("Allow unsafe scripts", false);
LuaScripts:AddDropdown("Active script", { "indicators.lua", "clantag.lua", "inkgame_helper.lua" }, "inkgame_helper.lua");
task.wait();
local GamesTab = Window:AddTab("Games", "Games");
local InkGameMain = GamesTab:AddGroupbox("Ink Game", "Left", 1.0);
InkGameMain:AddCheckbox("Red Light Green Light Auto-Stop", false);
InkGameMain:AddCheckbox("Glass Bridge Safe Path ESP", false, nil, { Default = Color3.fromRGB(155, 200, 43) });
InkGameMain:AddCheckbox("Dalgona Auto-Complete", false);
InkGameMain:AddCheckbox("Tug of War Auto-Pull", false);
InkGameMain:AddSlider("WalkSpeed multiplier", 16, 100, 16, "");
InkGameMain:AddSlider("JumpPower multiplier", 50, 150, 50, "");
local GameVisuals = GamesTab:AddGroupbox("Game Visuals", "Right", 1.0);
GameVisuals:AddCheckbox("Show Guard ESP", true, nil, { Default = Color3.fromRGB(220, 60, 60) });
GameVisuals:AddCheckbox("Show Player Roles", true);
GameVisuals:AddCheckbox("Fullbright", true);
VisualsTab.Select();