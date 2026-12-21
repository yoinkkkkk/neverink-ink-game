local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local CAS = game:GetService("ContextActionService")
local RS = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer
local ENV = (getgenv and getgenv()) or _G

-- V26 lifecycle repair: older builds left permanent hooks behind.  Before
-- invalidating their session, turn their feature flags off and repair the old
-- s.dr.Step hook's stale-session branch (V25 called the hooked target again).
local function repairPreviousPBSession()
    local oldToken = tonumber(ENV.PB_SESSION) or 0
    local oldClean = ENV.PB_BHOP_CLEAN
    if oldToken == 0 and typeof(oldClean) ~= "function" then return 0, oldToken, false end

    local dbg = debug
    local getUp = dbg and dbg.getupvalue
    local setUp = (dbg and dbg.setupvalue) or ENV.setupvalue or setupvalue
    local gc = ENV.getgc or getgc
    local repaired = 0
    local reset = 0

    if typeof(gc) == "function" and typeof(getUp) == "function" then
        local ok, objects = pcall(gc, true)
        if ok and typeof(objects) == "table" then
            for _, fn in pairs(objects) do
                if typeof(fn) == "function" then
                    local values, indexes = {}, {}
                    for i = 1, 96 do
                        local readOk, name, value = pcall(getUp, fn, i)
                        if not readOk or name == nil then break end
                        values[name] = value
                        indexes[name] = i
                    end

                    local oldCfg = values.CFG
                    if typeof(oldCfg) == "table" and typeof(rawget(oldCfg, "On")) == "table"
                        and values.ENV == ENV and typeof(values.SESSION) == "number" then
                        for id in pairs(oldCfg.On) do oldCfg.On[id] = false end
                        oldCfg.Floor = false
                        oldCfg.XRay = 0
                        reset += 1
                    end

                    -- Exact signature of the legacy s.dr.Step hook callback.
                    if values.ENV == ENV
                        and typeof(values.SESSION) == "number"
                        and typeof(values.step) == "function"
                        and typeof(values.oldStep) == "function"
                        and typeof(values.needsStepRewrite) == "function"
                        and indexes.step and typeof(setUp) == "function"
                        and values.step ~= values.oldStep then
                        local writeOk = pcall(setUp, fn, indexes.step, values.oldStep)
                        if writeOk then
                            local verifyOk, verifyName, verifyValue = pcall(getUp, fn, indexes.step)
                            if verifyOk and verifyName == "step" and verifyValue == values.oldStep then
                                repaired += 1
                            end
                        end
                    end
                end
            end
        end
    end

    -- Keep old cleanup from changing the session token itself. We decide below
    -- whether old hooks can be invalidated safely; otherwise they stay on the
    -- same token with every prior feature forced OFF and simply pass through.
    local cleanSessionPatched = false
    if typeof(oldClean) == "function" and typeof(getUp) == "function" and typeof(setUp) == "function" then
        for i = 1, 96 do
            local readOk, name = pcall(getUp, oldClean, i)
            if not readOk or name == nil then break end
            if name == "SESSION" then
                local writeOk = pcall(setUp, oldClean, i, oldToken + 1)
                if writeOk then
                    local verifyOk, verifyName, verifyValue = pcall(getUp, oldClean, i)
                    cleanSessionPatched = verifyOk and verifyName == "SESSION" and verifyValue == oldToken + 1
                end
                break
            end
        end
    end

    if typeof(oldClean) == "function" and cleanSessionPatched then
        pcall(oldClean)
    end

    if repaired > 0 then
        print("[PB V33] repaired legacy Step hook(s): " .. tostring(repaired))
    elseif oldToken > 0 then
        warn("[PB V33] no legacy Step hook repaired; previous session will remain pass-through")
    end
    if reset > 0 then
        print("[PB V33] disabled previous feature state(s): " .. tostring(reset))
    end
    return repaired, oldToken, typeof(oldClean) == "function"
end

local repairedLegacyHooks, previousToken, hadPreviousSession = repairPreviousPBSession()
if previousToken == 0 and not hadPreviousSession then
    ENV.PB_SESSION = 1
elseif repairedLegacyHooks > 0 then
    ENV.PB_SESSION = previousToken + 1
else
    -- Do not invalidate an un-repaired permanent hook: V25's old branch would
    -- call its own hooked target on token mismatch. Its flags were cleared above.
    ENV.PB_SESSION = previousToken
end
local SESSION = ENV.PB_SESSION

pcall(function()
	if ENV.PB_INPUT_CONN then ENV.PB_INPUT_CONN:Disconnect() end
	ENV.PB_INPUT_CONN = nil
end)
pcall(function()
	if ENV.PB_MOVE_BEGIN_CONN then ENV.PB_MOVE_BEGIN_CONN:Disconnect() end
	if ENV.PB_MOVE_END_CONN then ENV.PB_MOVE_END_CONN:Disconnect() end
	ENV.PB_MOVE_BEGIN_CONN = nil
	ENV.PB_MOVE_END_CONN = nil
end)
pcall(function() RunService:UnbindFromRenderStep("PB_AUTOSTOP") end)
pcall(function() RunService:UnbindFromRenderStep("PB_LOCK") end)
pcall(function()
	for _, name in ipairs({ "PB_BHOP", "PB_BHOP_GUI", "PB_VIP" }) do
		local o = CoreGui:FindFirstChild(name); if o then o:Destroy() end
		local p = LP:FindFirstChild(name); if p then p:Destroy() end
	end
	local f = workspace:FindFirstChild("PB_FLOOR"); if f then f:Destroy() end
end)
pcall(function() ENV.PB_BHOP_CLEAN = nil end)
pcall(function()
    LP:SetAttribute("AdminNoclip", false)
    LP:SetAttribute("FriendlyFire", false)
    LP:SetAttribute("ServerVisualizers", false)
    LP:SetAttribute("AdminMinify", false)
end)
task.wait(0.15)
if SESSION ~= ENV.PB_SESSION then return end

local TOGGLES = {
	{ id = "custombhop", label = "Custom Bhop" },
	{ id = "customspeed", label = "Custom Speed" },
	{ id = "customjump", label = "Custom Jump" },
	{ id = "infjump", label = "Infinite Jump" },
	{ id = "autostop", label = "Auto Stop" },
	{ id = "forcestop", label = "Force Stop" },
	{ id = "nospread", label = "Nospread" },
	{ id = "x2bhop", label = "X2 Bhop" },
	{ id = "friendly", label = "Friendly Fire" },
	{ id = "servervis", label = "Server Visualizers" },
	{ id = "minify", label = "Minify" },
	{ id = "noclip", label = "Noclip" },
	{ id = "fallmap", label = "Fall Under Map" },
}

local CFG = {
	Floor = false, Drop = 90, BhopSpeed = 80, WalkSpeed = 16, JumpPower = 50,
    XRay = 0, AS_Reaction = 0.035, AutoStopRange = 350,
    AutoStopPhase = "idle", AutoStopSpeed = 0,
    On = {}, Binds = {}, SliderBinds = {},
	Pref = { BhopSpeed = 80, WalkSpeed = 16, JumpPower = 50, Drop = 90, XRay = 0, AS_Reaction = 0.035 },
	BindVal = { bhop = 80, walk = 16, jump = 50, drop = 90, xray = 0, asr = 0.035 },
}
for _, t in ipairs(TOGGLES) do CFG.On[t.id] = false; CFG.Binds[t.id] = nil end
local BASE_WALK, BASE_JUMP = 16, 50

local keyToId = {}
-- forward decls (sliders/UI call these before their definitions)
local refreshAnyFeature, applyXRay, syncUI, showSliderVal, paintHud, toggleFlag

local function rebuildKeys()
	if table.clear then table.clear(keyToId) else for k in pairs(keyToId) do keyToId[k] = nil end end
	for id, key in pairs(CFG.Binds) do
		if typeof(key) == "string" and key ~= "" then keyToId[key] = id end
	end
end

local SLIDER_FIELD = {
	bhop = "BhopSpeed", walk = "WalkSpeed", jump = "JumpPower",
	drop = "Drop", xray = "XRay", asr = "AS_Reaction",
}
local sliderHot = {}
local sliderBefore = {}
local sliderKeyToId = {}

local function writeLive(id, v)
	CFG[SLIDER_FIELD[id]] = v
	if id == "drop" then floorLockY = nil end
	if id == "xray" then
		if refreshAnyFeature then refreshAnyFeature() end
		if applyXRay then applyXRay() end
	end
end

local SLIDERS = {
	{ id = "bhop", label = "Bhop Speed", field = "BhopSpeed", get = function() return CFG.Pref.BhopSpeed end, set = function(v)
		if sliderBefore.bhop == nil then sliderBefore.bhop = CFG.BhopSpeed end
		CFG.Pref.BhopSpeed = v
		if sliderHot.bhop ~= false then CFG.BhopSpeed = v end
	end, step = 10, minv = 40, maxv = 800, base = 80 },
	{ id = "walk", label = "Walk Speed", field = "WalkSpeed", get = function() return CFG.Pref.WalkSpeed end, set = function(v)
		if sliderBefore.walk == nil then sliderBefore.walk = CFG.WalkSpeed end
		CFG.Pref.WalkSpeed = v
		if sliderHot.walk ~= false then CFG.WalkSpeed = v end
	end, step = 5, minv = 0, maxv = 250, base = 16 },
	{ id = "jump", label = "Jump Power", field = "JumpPower", get = function() return CFG.Pref.JumpPower end, set = function(v)
		if sliderBefore.jump == nil then sliderBefore.jump = CFG.JumpPower end
		CFG.Pref.JumpPower = v
		if sliderHot.jump ~= false then CFG.JumpPower = v end
	end, step = 5, minv = 10, maxv = 250, base = 50 },
	{ id = "drop", label = "Floor drop", field = "Drop", get = function() return CFG.Pref.Drop end, set = function(v)
		if sliderBefore.drop == nil then sliderBefore.drop = CFG.Drop end
		CFG.Pref.Drop = v
		if sliderHot.drop ~= false then CFG.Drop = v; floorLockY = nil end
	end, step = 10, minv = 25, maxv = 500, base = 90 },
	{ id = "xray", label = "X-Ray %", field = "XRay", get = function() return CFG.Pref.XRay end, set = function(v)
		if sliderBefore.xray == nil then sliderBefore.xray = CFG.XRay end
		CFG.Pref.XRay = v
		if sliderHot.xray ~= false then
			CFG.XRay = v
			if refreshAnyFeature then refreshAnyFeature() end
			if applyXRay then applyXRay() end
		end
	end, step = 5, minv = 0, maxv = 100, base = 0 },
	{ id = "asr", label = "AS Release", field = "AS_Reaction", get = function() return CFG.Pref.AS_Reaction end, set = function(v)
		if sliderBefore.asr == nil then sliderBefore.asr = CFG.AS_Reaction end
		CFG.Pref.AS_Reaction = v
		if sliderHot.asr ~= false then CFG.AS_Reaction = v end
	end, step = 0.005, minv = 0.025, maxv = 0.06, fmt = "sec", base = 0.035 },
}
local function rebuildSliderKeys()
	if table.clear then table.clear(sliderKeyToId) else for k in pairs(sliderKeyToId) do sliderKeyToId[k] = nil end end
	for id, key in pairs(CFG.SliderBinds) do
		if typeof(key) == "string" and key ~= "" then sliderKeyToId[key] = id end
	end
end
local waitingSliderBind = nil
local sliderBindBtns = {}
local sliderNumBoxes = {}
local sliderValLabels = {}


local hooked, oldStep, hookHits = false, nil, 0
local lastInstallAttempt = 0
local status, liveSpd = "", 0
local waitingBind, floorLockY = nil, nil
local speedLabel, walkLabel, jumpLabel, xrayLabel, asReactLabel
local currentFrame = 0
local visFrame, visResult = -1, false
local autoStopActive = false
local stopHoldUntil = 0
local autoStopTargetLatched = false
local autoStopLastTargetAt = 0
local stopReleaseUntil = 0 -- very short movement-tail guard after the brake pulse
local lastWriteFlags, flagsDirty = 0, true
local lastFloorX, lastFloorZ
local FLOOR_MOVE_THRESHOLD = 12
local attrQueue, attrQueueLast = {}, 0
local lastNoclipWrite = 0
local bindDebounce = {}
local stopEngaged, stopZeroCount = false, 0
local jumpArmed = true
local jumpBoosted = false
local prevOnGround = true
local jumpHeldUntil = 0
local sliderUndo = {}

-- One-tick rollback for impulses / movement modifiers already written by a
-- custom feature.  Turning a toggle off clears the feature immediately and
-- cancels its last applied delta on the next physics update.
local customJumpBoostDeltaY = 0
local pendingCustomJumpUndo = false
local customBhopBoostDelta = Vector3.zero
local pendingCustomBhopUndo = false
local pendingCustomSpeedReset = false

local namecallHooked = false
local xrayParts, xrayOrig, xrayApplying = {}, {}, false
local lastXRayPos, lastXRayMoveCheck = nil, 0
local noTargetFrames = 0
local spawnUnlockUntil = 0
local anyFeatureOn = false
local plantPos = nil
local stopLockPos = nil
local hiddenWalls = {}
local lastHiddenRebuild = 0
local lastHitName = "-"

local paramsQ = RaycastParams.new()
paramsQ.FilterType = Enum.RaycastFilterType.Exclude
paramsQ.IgnoreWater = true
pcall(function() paramsQ.RespectCanCollide = false end)

local function xz(v) return Vector3.new(v.X, 0, v.Z) end
local function wantNospread() return CFG.On.nospread == true end
local function wantAutoStopNoSpread()
    if os.clock() < spawnUnlockUntil then return false end
    return CFG.On.forcestop == true
        or (CFG.On.autostop == true and (autoStopActive or os.clock() < stopHoldUntil))
end
local function wantClientNoSpread()
    return wantNospread() or wantAutoStopNoSpread()
end
local function wantNoclip()
	return CFG.On.noclip == true or CFG.On.fallmap == true
end

-- NoSpread V7 integration.
-- The live PlayerScripts.cf fire closure YI owns u17/u3070 as upvalues.
-- We identify it by the exact back-reference u17.ExecutePrimaryFire == YI,
-- then change only u17.AdminModifiers.NoSpread while the UI toggle OR an
-- Auto Stop / Force Stop window is active. This changes local fire calculation,
-- not replicated server attributes.
local nsAdminModifiers = nil
local nsCombatOwner = nil
local nsFireFunction = nil
local nsNextScan = 0
local nsScanStartedAt = 0
local nsLastNotice = ""
local nsAppliedLocal = false

local function isAdminModifiersTable(t)
	if typeof(t) ~= "table" then return false end
	local keys = { "NoSpread", "RapidFire", "UnhitableHitboxes", "AlwaysResolve", "InfWallbang", "InfAmmo", "X2Bhop" }
	for i = 1, #keys do
		if typeof(rawget(t, keys[i])) ~= "boolean" then return false end
	end
	return true
end

local function readFunctionUpvalues(fn)
	local getter = ENV.getupvalues or getupvalues
	if typeof(getter) == "function" then
		local ok, values = pcall(getter, fn)
		if ok and typeof(values) == "table" then return values end
	end
	local out = {}
	local dbg = debug
	if dbg and typeof(dbg.getupvalue) == "function" then
		for i = 1, 96 do
			local ok, name, value = pcall(dbg.getupvalue, fn, i)
			if not ok or name == nil then break end
			out[i] = value
		end
	end
	return out
end

local function hasNoSpreadFireConstants(fn)
	local getter = ENV.getconstants or getconstants
	-- The exact ExecutePrimaryFire back-reference below is the primary filter.
	-- If this executor has no constants API, still allow that identity check.
	if typeof(getter) ~= "function" then return true end
	local ok, constants = pcall(getter, fn)
	if not ok or typeof(constants) ~= "table" then return true end
	local found = {}
	for _, value in pairs(constants) do
		if typeof(value) == "string" then found[value] = true end
	end
	-- The exact ExecutePrimaryFire owner back-reference and AdminModifiers
	-- identity are checked below. Constants differ between compiler builds,
	-- so accept any one of the distinctive weapon-spread markers.
	return found.CalculateSpreadOffset == true
		or found.GetInaccuracy == true
		or found.GetSpread == true
		or found.SpreadSeed == true
end

local function discoverNoSpreadController()
	local gc = ENV.getgc or getgc
	if typeof(gc) ~= "function" then return nil end
	local ok, objects = pcall(gc, true)
	if not ok or typeof(objects) ~= "table" then return nil end

	for _, fn in pairs(objects) do
		if typeof(fn) == "function" and hasNoSpreadFireConstants(fn) then
			local ups = readFunctionUpvalues(fn)
			-- Dump V7: upvalue #2 is u17 and #8 is u3070.
			local combat = ups[2]
			local mods = ups[8]
			if typeof(combat) == "table"
				and rawget(combat, "ExecutePrimaryFire") == fn
				and isAdminModifiersTable(mods)
				and rawget(combat, "AdminModifiers") == mods then
				return mods, combat, fn
			end

			-- Fallback for executors that return upvalues in a nonstandard shape.
			for _, owner in pairs(ups) do
				if typeof(owner) == "table" and rawget(owner, "ExecutePrimaryFire") == fn then
					local candidate = rawget(owner, "AdminModifiers")
					if isAdminModifiersTable(candidate) then
						return candidate, owner, fn
					end
				end
			end
		end
	end
	return nil
end

local function serverNoSpreadActive()
	local stats = RS:FindFirstChild("GameStats")
	local roundFlag = false
	pcall(function() roundFlag = stats and stats:GetAttribute("NoSpreadRound") == true end)
	local allMods
	pcall(function() allMods = workspace:GetAttribute("AllAdminMods") end)
	local bitFlag = typeof(allMods) == "number" and bit32.band(allMods, 1) ~= 0
	return roundFlag or bitFlag
end

local function nsControllerIsCurrent()
	return isAdminModifiersTable(nsAdminModifiers)
		and typeof(nsCombatOwner) == "table"
		and typeof(nsFireFunction) == "function"
		and rawget(nsCombatOwner, "AdminModifiers") == nsAdminModifiers
		and rawget(nsCombatOwner, "ExecutePrimaryFire") == nsFireFunction
end

local function syncGameNoSpread()
	if not wantClientNoSpread() then return end
	if not nsControllerIsCurrent() and os.clock() >= nsNextScan then
		if nsScanStartedAt == 0 then nsScanStartedAt = os.clock() end
		nsNextScan = os.clock() + 2
		local found, owner, fireFn = discoverNoSpreadController()
		if found then
			nsAdminModifiers, nsCombatOwner, nsFireFunction = found, owner, fireFn
		end
	end

	if nsControllerIsCurrent() then
		local ok = pcall(rawset, nsAdminModifiers, "NoSpread", true)
		if ok and rawget(nsAdminModifiers, "NoSpread") == true then
			nsAppliedLocal = true
			if nsLastNotice ~= "active" then
				print("[PB NS] live PlayerScripts.cf fire path: NoSpread enabled locally")
				nsLastNotice = "active"
			end
		else
			nsAppliedLocal = false
			nsAdminModifiers = nil
			nsCombatOwner = nil
			nsFireFunction = nil
			nsLastNotice = "write-failed"
		end
	elseif nsScanStartedAt > 0 and os.clock() - nsScanStartedAt >= 8 and nsLastNotice ~= "not-found" then
		warn("[PB NS] live ExecutePrimaryFire/AdminModifiers not found; retrying every 2 seconds")
		nsLastNotice = "not-found"
	end
end

local function releaseGameNoSpread(clearCache)
	if nsControllerIsCurrent() and nsAppliedLocal then
		local authoritative = serverNoSpreadActive()
		pcall(rawset, nsAdminModifiers, "NoSpread", authoritative)
	end
	nsAppliedLocal = false
	if clearCache == true then
		nsAdminModifiers = nil
		nsCombatOwner = nil
		nsFireFunction = nil
		nsNextScan = 0
		nsScanStartedAt = 0
		nsLastNotice = ""
	end
end

local function updateGameNoSpreadForState()
	if wantClientNoSpread() then
		pcall(syncGameNoSpread)
	elseif nsAppliedLocal then
		-- Restore the replicated state but retain the verified controller
		-- reference as a warm cache for the next Auto Stop engagement.
		pcall(releaseGameNoSpread, false)
	end
end

local function warmGameNoSpreadController()
	if nsControllerIsCurrent() or os.clock() < nsNextScan then return end
	nsNextScan = os.clock() + 2
	local found, owner, fireFn = discoverNoSpreadController()
	if found then
		nsAdminModifiers, nsCombatOwner, nsFireFunction = found, owner, fireFn
	end
end

local IS_MOBILE = UIS.TouchEnabled

local function isJumpDown()
	if UIS:IsKeyDown(Enum.KeyCode.Space) then return true end
	if UIS:IsKeyDown(Enum.KeyCode.ButtonA) then return true end -- gamepad
	if os.clock() < jumpHeldUntil then return true end -- mobile JumpRequest / touch jump
	return false
end

-- mobile jump hold window
pcall(function()
	UIS.JumpRequest:Connect(function()
		if SESSION ~= ENV.PB_SESSION then return end
		jumpHeldUntil = os.clock() + 0.35
	end)
end)


local restoreStopCharacter -- assigned with the character stop helpers below

local function hardUnlock(clearForce)
	autoStopActive = false
	stopHoldUntil = 0
	CFG.AutoStopPhase = "idle"
	autoStopTargetLatched = false
	autoStopLastTargetAt = 0
	stopReleaseUntil = 0
    stopEngaged = false
    noTargetFrames = 0
	plantPos = nil
	stopLockPos = nil
	if clearForce ~= false then CFG.On.forcestop = false end
end

refreshAnyFeature = function()
	anyFeatureOn = CFG.On.custombhop or CFG.On.customspeed or CFG.On.customjump
		or CFG.On.infjump or CFG.On.autostop or CFG.On.forcestop
		or CFG.On.nospread or CFG.On.noclip or CFG.On.fallmap
		or CFG.On.friendly or CFG.On.servervis or CFG.On.minify
		or CFG.Floor or (CFG.XRay or 0) > 0
end

local function isStopping()
	if os.clock() < spawnUnlockUntil then return false end
	if CFG.On.forcestop then return true end
	if CFG.On.autostop and (autoStopActive or os.clock() < stopHoldUntil) then return true end
	return false
end

local MOVE_KEYS = {
	[Enum.KeyCode.W] = true,
	[Enum.KeyCode.A] = true,
	[Enum.KeyCode.S] = true,
	[Enum.KeyCode.D] = true,
	[Enum.KeyCode.Up] = true,
	[Enum.KeyCode.Down] = true,
	[Enum.KeyCode.Left] = true,
	[Enum.KeyCode.Right] = true,
	[Enum.KeyCode.Thumbstick1] = true,
}
-- Movement input blocking is installed in independent pieces. A failed hook
-- must not mark the whole system as installed; missing pieces are retried.
local MOVE_SINK_ACTION = "PB_AUTOSTOP_MOVE_SINK"
local MOVE_SINK_PRIORITY = 10000
local MOVE_INPUTS = {
	Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
	Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right,
	Enum.KeyCode.Thumbstick1,
}
local KEYBOARD_MOVE_KEYS = {
	[Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
	[Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
	[Enum.KeyCode.Up] = true, [Enum.KeyCode.Down] = true,
	[Enum.KeyCode.Left] = true, [Enum.KeyCode.Right] = true,
}
local KEYBOARD_MOVE_LIST = {
	Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
	Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right,
}
local moveSinkBound = false
local moveHookState = {
	isKeyDown = false,
	getKeysPressed = false,
	humanoidMove = false,
	playerModule = false,
	stepTick = false,
	stepTickAttempt = 0,
	stepTickFreezeSeen = false,	stepFreezeSeen = false,	ddStep = false,	ddStepAttempt = 0,	ddStepCalls = 0,	ddStepHeldCalls = 0,	dpFreeze = false,	dpFreezeAttempt = 0,	dpFreezeHits = 0,	dpFreezeSeen = false,
}
local moveWrappedMethods = setmetatable({}, { __mode = "k" })
local moveHookedHumanoids = setmetatable({}, { __mode = "k" })
local lastMoveHookAttempt = 0

local moveOriginalIsKeyDown = nil
local moveVirtualInput = nil
local moveVirtualInputManager = nil
local executorKeyPress = nil
local executorKeyRelease = nil
local moveVirtualMode = "NO"
local moveVirtualLastError = ""
local moveSuppressionActive = false
local moveSuppressionWasActive = false
local deferredMoveKeys = {}
local syntheticKeyUpPending = {}
local moveKeyReleaseCount = 0
local moveKeyRestoreCount = 0
local moveKeyUpEventCount = 0

-- Input injection varies by executor/client build. Prefer executor key-up,
-- then the legacy CoreScript API if the executor exposes it. Roblox's newer
-- VirtualInput object is Studio-only, so only initialize it in Studio sessions.
pcall(function()
	executorKeyPress = ENV.keypress or _G.keypress
	executorKeyRelease = ENV.keyrelease or _G.keyrelease
	if typeof(executorKeyPress) == "function" and typeof(executorKeyRelease) == "function" then
		moveVirtualMode = "EX"
	end
end)
pcall(function()
	local candidate = game:GetService("VirtualInputManager")
	if candidate and typeof(candidate.SendKeyEvent) == "function" then
		moveVirtualInputManager = candidate
		if moveVirtualMode == "NO" then moveVirtualMode = "VIM" end
	end
end)
local runningInStudio = false
pcall(function() runningInStudio = RunService:IsStudio() end)
if runningInStudio then
	pcall(function()
		if typeof(UIS.CreateVirtualInput) == "function" then
			moveVirtualInput = UIS:CreateVirtualInput()
			if moveVirtualInput and typeof(moveVirtualInput.SendKey) == "function" and moveVirtualMode == "NO" then
				moveVirtualMode = "VI"
			end
		end
	end)
end

local MOVE_VK = {
	[Enum.KeyCode.W] = 0x57, [Enum.KeyCode.A] = 0x41,
	[Enum.KeyCode.S] = 0x53, [Enum.KeyCode.D] = 0x44,
	[Enum.KeyCode.Up] = 0x26, [Enum.KeyCode.Down] = 0x28,
	[Enum.KeyCode.Left] = 0x25, [Enum.KeyCode.Right] = 0x27,
}

local function wantMoveBlock()
	return isStopping() or os.clock() < stopReleaseUntil
end

local function sendVirtualMoveKey(key, pressed)
	local ok, err = false, nil
	local vk = MOVE_VK[key]
	if vk and typeof(executorKeyPress) == "function" and typeof(executorKeyRelease) == "function" then
		ok, err = pcall(function()
			if pressed then executorKeyPress(vk) else executorKeyRelease(vk) end
		end)
		if ok then moveVirtualMode = "EX"; return true end
	end
	if moveVirtualInput then
		ok, err = pcall(function()
			moveVirtualInput:SendKey(pressed, key, false)
		end)
		if ok then moveVirtualMode = "VI"; return true end
		moveVirtualInput = nil
	end
	if moveVirtualInputManager then
		ok, err = pcall(function()
			moveVirtualInputManager:SendKeyEvent(pressed, key, false, game)
		end)
		if ok then moveVirtualMode = "VIM"; return true end
		moveVirtualInputManager = nil
	end
	moveVirtualMode = "NO"
	moveVirtualLastError = tostring(err or "virtual input unavailable")
	return false
end

local function scheduleSyntheticKeyUp(key)
	if not KEYBOARD_MOVE_KEYS[key] or syntheticKeyUpPending[key] then return false end
	syntheticKeyUpPending[key] = true
	local ok = sendVirtualMoveKey(key, false)
	if not ok then
		syntheticKeyUpPending[key] = nil
		return false
	end
	moveKeyReleaseCount += 1
	-- InputEnded is normally delivered synchronously; expiry also handles clients
	-- that dispatch the virtual event on the next input step.
	task.delay(0.15, function()
		if syntheticKeyUpPending[key] then syntheticKeyUpPending[key] = nil end
	end)
	return true
end

local function rawMoveKeyDown(key)
	if typeof(moveOriginalIsKeyDown) == "function" then
		local ok, value = pcall(moveOriginalIsKeyDown, UIS, key)
		if ok then return value == true end
	end
	local ok, value = pcall(function() return UIS:IsKeyDown(key) end)
	return ok and value == true
end

local function syncMoveKeySuppression()
	local shouldSuppress = wantMoveBlock()
	if shouldSuppress then
		moveSuppressionActive = true
		if not moveSuppressionWasActive then
			-- Release only keys physically held at the stop edge. Never synthesize
			-- a key-down on exit: that was the source of ghost movement before.
			for _, key in ipairs(KEYBOARD_MOVE_LIST) do
				if rawMoveKeyDown(key) then scheduleSyntheticKeyUp(key) end
			end
		end
		moveSuppressionWasActive = true
	else
		moveSuppressionActive = false
		moveSuppressionWasActive = false
		for key in pairs(deferredMoveKeys) do deferredMoveKeys[key] = nil end
		for key in pairs(syntheticKeyUpPending) do syntheticKeyUpPending[key] = nil end
		if restoreStopCharacter then pcall(restoreStopCharacter) end
	end
end

-- Sink movement input while stopped; engine movement hooks below also neutralize cached input.
local function moveSinkCallback(_, inputState, inputObject)
	if not wantMoveBlock() then return Enum.ContextActionResult.Pass end
	local key = inputObject and inputObject.KeyCode
	if KEYBOARD_MOVE_KEYS[key] and inputState == Enum.UserInputState.Begin then
		deferredMoveKeys[key] = true
	end
	return Enum.ContextActionResult.Sink
end

local function wrapMoveMethods(obj)
	if typeof(obj) ~= "table" then return false end
	local names = { "GetMoveVector", "getMoveVector", "GetMoveVector2" }
	local wrappedAny = false
	local state = moveWrappedMethods[obj]
	if not state then
		state = {}
		moveWrappedMethods[obj] = state
	end
	for _, name in ipairs(names) do
		if not state[name] then
			local original
			original = rawget(obj, name) or obj[name]
			if typeof(original) == "function" then
				local ok = pcall(function()
					obj[name] = function(...)
						if wantMoveBlock() then return Vector3.zero end
						return original(...)
					end
				end)
				if ok and typeof(obj[name]) == "function" then
					state[name] = true
					wrappedAny = true
				end
			end
		end
	end

	local active = obj.activeController or obj.ActiveController
	if typeof(active) == "table" and active ~= obj then
		local activeState = moveWrappedMethods[active]
		if not activeState then
			activeState = {}
			moveWrappedMethods[active] = activeState
		end
		for _, name in ipairs({ "GetMoveVector", "getMoveVector" }) do
			if not activeState[name] then
				local original
				original = rawget(active, name) or active[name]
				if typeof(original) == "function" then
					local ok = pcall(function()
						active[name] = function(...)
							if wantMoveBlock() then return Vector3.zero end
							return original(...)
						end
					end)
					if ok and typeof(active[name]) == "function" then
						activeState[name] = true
						wrappedAny = true
					end
				end
			end
		end
	end
	return wrappedAny
end

local function installMoveKeyBlock(force)
	local now = os.clock()
	if not force and now - lastMoveHookAttempt < 1 then return end
	lastMoveHookAttempt = now

	-- High-priority pass-through keeps input state synchronized; output is blocked below.
	if not moveSinkBound then
		local ok = pcall(function()
			CAS:BindActionAtPriority(
				MOVE_SINK_ACTION,
				moveSinkCallback,
				false,
				MOVE_SINK_PRIORITY,
				unpack(MOVE_INPUTS)
			)
		end)
		if ok then moveSinkBound = true end
	end

	local hf = hookfunction or ENV.hookfunction
	if typeof(hf) == "function" then
		if not moveHookState.isKeyDown then
			local original
			local ok = pcall(function()
				original = hf(UIS.IsKeyDown, function(self, key)
					if wantMoveBlock() and MOVE_KEYS[key] then return false end
					return original(self, key)
				end)
			end)
			if ok and typeof(original) == "function" then
				moveOriginalIsKeyDown = original
				moveHookState.isKeyDown = true
			end
		end

		if not moveHookState.getKeysPressed then
			local original
			local ok = pcall(function()
				original = hf(UIS.GetKeysPressed, function(self)
					local keys = original(self)
					if not wantMoveBlock() or typeof(keys) ~= "table" then return keys end
					local filtered = {}
					for i = 1, #keys do
						local entry = keys[i]
						if not (entry and MOVE_KEYS[entry.KeyCode]) then
							filtered[#filtered + 1] = entry
						end
					end
					return filtered
				end)
			end)
			if ok and typeof(original) == "function" then
				moveHookState.getKeysPressed = true
			end
		end

		-- Humanoid:Move fallback. Hook one recursively found Humanoid method;
		-- Move is a shared engine method in the standard rig. The per-frame
		-- neutralizer below explicitly clears Humanoids in BOTH local rig trees.
		local hum = LP.Character and LP.Character:FindFirstChildWhichIsA("Humanoid", true)
		if not hum then
			local chars = workspace:FindFirstChild("Characters")
			local gameCharacter = chars and chars:FindFirstChild(LP.Name)
			hum = gameCharacter and gameCharacter:FindFirstChildWhichIsA("Humanoid", true)
		end
		if hum and not moveHookedHumanoids[hum] then
			local original
			local ok = pcall(function()
				original = hf(hum.Move, function(self, direction, relativeToCamera)
					if wantMoveBlock() then
						return original(self, Vector3.zero, relativeToCamera)
					end
					return original(self, direction, relativeToCamera)
				end)
			end)
			if ok and typeof(original) == "function" then
				moveHookedHumanoids[hum] = true
				moveHookState.humanoidMove = true
			end
		end
	end

	-- PlayerModule may not exist when the script first starts. Retry later;
	-- wrappedMethods prevents wrapping the same function more than once.
	pcall(function()
		local scripts = LP:FindFirstChild("PlayerScripts")
		local playerModule = scripts and (scripts:FindFirstChild("PlayerModule")
			or scripts:FindFirstChild("PlayerModule", true))
		if not playerModule then return end
		local ok, module = pcall(require, playerModule)
		if not ok or typeof(module) ~= "table" then return end
		local controls = module
		if typeof(module.GetControls) == "function" then
			local okControls, result = pcall(function() return module:GetControls() end)
			if okControls and typeof(result) == "table" then controls = result end
		elseif typeof(module.controls) == "table" then
			controls = module.controls
		end
		local wrapped = wrapMoveMethods(controls)
		if typeof(controls.GetActiveController) == "function" then
			local okController, controller = pcall(function()
				return controls:GetActiveController()
			end)
			if okController and wrapMoveMethods(controller) then wrapped = true end
		end
		if wrapped then moveHookState.playerModule = true end
	end)
end

-- Track real key state only. No synthetic key events are generated during Auto Stop.
ENV.PB_MOVE_BEGIN_CONN = UIS.InputBegan:Connect(function(input)
	if SESSION ~= ENV.PB_SESSION or not moveSuppressionActive then return end
	local key = input and input.KeyCode
	if not KEYBOARD_MOVE_KEYS[key] then return end
	deferredMoveKeys[key] = true
end)
ENV.PB_MOVE_END_CONN = UIS.InputEnded:Connect(function(input)
	if SESSION ~= ENV.PB_SESSION or not moveSuppressionActive then return end
	local key = input and input.KeyCode
	if not KEYBOARD_MOVE_KEYS[key] then return end
	if syntheticKeyUpPending[key] then
		syntheticKeyUpPending[key] = nil
		moveKeyUpEventCount += 1
		return
	end
	deferredMoveKeys[key] = nil
end)

local function countDeferredMoveKeys()
	local count = 0
	for _ in pairs(deferredMoveKeys) do count += 1 end
	return count
end

local function needsStepRewrite()
	if os.clock() < spawnUnlockUntil then return false end
	return isStopping()
		or CFG.On.autostop
		or CFG.On.custombhop or CFG.On.customspeed or CFG.On.customjump
		or CFG.On.infjump or wantNoclip()
        or pendingCustomJumpUndo or pendingCustomBhopUndo or pendingCustomSpeedReset
end

local floorPart = Instance.new("Part")
floorPart.Name = "PB_FLOOR"
floorPart.Anchored = true
floorPart.CanCollide = false
floorPart.CanQuery = false
floorPart.CanTouch = false
floorPart.Transparency = 0.25
floorPart.CastShadow = false
floorPart.Color = Color3.fromRGB(40, 120, 70)
floorPart.Material = Enum.Material.Neon
floorPart.Size = Vector3.new(4000, 120, 4000)
floorPart.CFrame = CFrame.new(0, -8000, 0)
floorPart.Parent = workspace

local function getChar()
	local chars = workspace:FindFirstChild("Characters")
	if chars then
		local c = chars:FindFirstChild(LP.Name)
		if c then return c end
	end
	return LP.Character
end
local function getRoot()
	local char = getChar()
	if not char then return nil end
	return char:FindFirstChild("Collide") or char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
end

local VEL_KEYS = { "vel", "velocity", "wishvel", "wishdir", "movedir", "accel", "dtSavedVel", "airvel" }
local function zeroVelOnly(st)
	if typeof(st) ~= "table" then return false end
	local hit = false
	for i = 1, #VEL_KEYS do
		local v = rawget(st, VEL_KEYS[i])
		if typeof(v) == "Vector3" and v ~= Vector3.zero then
			rawset(st, VEL_KEYS[i], Vector3.zero)
			hit = true
		end
	end
	return hit
end
local function scrubPacketArgs(...)
	-- Auto Stop still zeros movement vectors in outgoing state tables.
	-- NoSpread is NOT packet-key scrubbing: it is applied to the game's fire calculation below.
	if not isStopping() then return end
	for i = 1, select("#", ...) do
		local a = select(i, ...)
		if typeof(a) == "table" then zeroVelOnly(a) end
	end
end

local function getTeamOf(obj)
	if not obj then return nil end
	local t
	pcall(function() t = obj:GetAttribute("Team") end)
	if t ~= nil and t ~= "" and t ~= "None" then return tostring(t) end
	local plr = nil
	pcall(function()
		plr = obj:IsA("Player") and obj or Players:FindFirstChild(obj.Name)
	end)
	if plr then
		t = plr:GetAttribute("Team")
		if t ~= nil and t ~= "" and t ~= "None" then return tostring(t) end
		local team
		pcall(function() team = plr.Team end)
		if team then return tostring(team.Name) end
		local neutral = true
		pcall(function() neutral = plr.Neutral end)
		if neutral == false then
			local color
			pcall(function() color = plr.TeamColor end)
			if color then return "TeamColor:" .. tostring(color.Name) end
		end
	end
	return nil
end

local function isDeadOrProtected(char)
	if not char or not char.Parent then return true end
	local plr = Players:FindFirstChild(char.Name)
	if plr then
		if plr:GetAttribute("IsDead") == true or plr:GetAttribute("Protected") == true then return true end
		local hp = plr:GetAttribute("Health")
		if typeof(hp) == "number" and hp <= 0 then return true end
	end
	if char:GetAttribute("Protected") == true or char:GetAttribute("IsDead") == true then return true end
	local chp = char:GetAttribute("Health")
	if typeof(chp) == "number" and chp <= 0 then return true end
	local hum = char:FindFirstChildWhichIsA("Humanoid", true)
	if hum and (hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead) then return true end
	return false
end

local function isTeammateChar(char)
	if not char or char.Name == LP.Name then return true end
	local myT, ot = getTeamOf(LP), getTeamOf(char)
	-- Penablox is team-based: fail closed when either side's team is unresolved.
	-- Auto Stop may target only a player whose team is positively identified
	-- and differs from the local player's team. Never assume FFA.
	if myT == nil or ot == nil then return true end
	return myT == ot
end

local function rebuildFilter()
	local list = {}
	local myChar = getChar()
	if myChar then list[#list + 1] = myChar end
	list[#list + 1] = floorPart
	paramsQ.FilterDescendantsInstances = list
end

local function rebuildHiddenWalls()
	hiddenWalls = {}
	local root = getRoot()
	local myPos = root and root.Position or Vector3.new()
	local chars = workspace:FindFirstChild("Characters")
	local myChar = getChar()
	local count = 0
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("BasePart") and not d.CanQuery and d ~= floorPart then
			if not (chars and d:IsDescendantOf(chars)) and not (myChar and d:IsDescendantOf(myChar)) then
				local p = d.Position
				local pdx, pdy, pdz = p.X - myPos.X, p.Y - myPos.Y, p.Z - myPos.Z
				if pdx * pdx + pdy * pdy + pdz * pdz < 250000 then -- 500^2
					local cf = d.CFrame
					local rv, uv, fv = cf.RightVector, cf.UpVector, cf.LookVector
					local sz = d.Size
					hiddenWalls[#hiddenWalls + 1] = {
						part = d,
						px = p.X, py = p.Y, pz = p.Z,
						rx = rv.X, ry = rv.Y, rz = rv.Z,
						ux = uv.X, uy = uv.Y, uz = uv.Z,
						fx = fv.X, fy = fv.Y, fz = fv.Z,
						hx = sz.X * 0.5, hy = sz.Y * 0.5, hz = sz.Z * 0.5,
					}
					count += 1
					if count >= 40 then break end
				end
			end
		end
	end
end

local function rayAABBEntry(ox, oy, oz, dx, dy, dz, e)
	local px, py, pz = ox - e.px, oy - e.py, oz - e.pz
	local lox = px * e.rx + py * e.ry + pz * e.rz
	local loy = px * e.ux + py * e.uy + pz * e.uz
	local loz = px * e.fx + py * e.fy + pz * e.fz
	local ldx = dx * e.rx + dy * e.ry + dz * e.rz
	local ldy = dx * e.ux + dy * e.uy + dz * e.uz
	local ldz = dx * e.fx + dy * e.fy + dz * e.fz
	local hx, hy, hz = e.hx, e.hy, e.hz
	local tmin, tmax = 0, 1.0
	if math.abs(ldx) < 1e-8 then if lox < -hx or lox > hx then return false end
	else local t1, t2 = (-hx - lox) / ldx, (hx - lox) / ldx
		if t1 > t2 then t1, t2 = t2, t1 end
		if t1 > tmin then tmin = t1 end; if t2 < tmax then tmax = t2 end
		if tmin > tmax then return false end end
	if math.abs(ldy) < 1e-8 then if loy < -hy or loy > hy then return false end
	else local t1, t2 = (-hy - loy) / ldy, (hy - loy) / ldy
		if t1 > t2 then t1, t2 = t2, t1 end
		if t1 > tmin then tmin = t1 end; if t2 < tmax then tmax = t2 end
		if tmin > tmax then return false end end
	if math.abs(ldz) < 1e-8 then if loz < -hz or loz > hz then return false end
	else local t1, t2 = (-hz - loz) / ldz, (hz - loz) / ldz
		if t1 > t2 then t1, t2 = t2, t1 end
		if t1 > tmin then tmin = t1 end; if t2 < tmax then tmax = t2 end
		if tmin > tmax then return false end end
	return tmax > 0
end

local function rayHitsHiddenWall(ox, oy, oz, dx, dy, dz)
	for i = 1, #hiddenWalls do
		local e = hiddenWalls[i]
		if e.part and e.part.Parent then
			if rayAABBEntry(ox, oy, oz, dx, dy, dz, e) then return true end
		end
	end
	return false
end

local function shootOrigin()
	local my = getChar()
	if my then
		local skin = my:FindFirstChild("VisualSkin")
		if skin then
			local h = skin:FindFirstChild("Head")
			if h and h:IsA("BasePart") then return h.Position end
		end
		local h = my:FindFirstChild("Head")
		if h and h:IsA("BasePart") then return h.Position end
		local col = my:FindFirstChild("Collide") or my.PrimaryPart
		if col then return col.Position + Vector3.new(0, 1.4, 0) end
	end
	local cam = workspace.CurrentCamera
	return cam and cam.CFrame.Position or nil
end

local function rayClearToCharacter(origin, targetPos, enemyChar)
	local to = targetPos - origin
	local len = to.Magnitude
	if len < 1e-4 then return false end
	local hit = workspace:Raycast(origin, to, paramsQ)
	if hit then
		return hit.Instance ~= nil and hit.Instance:IsDescendantOf(enemyChar)
	end
	-- Some game hitboxes are non-queryable. In that case accept the clean
	-- segment only when the hidden-wall cache also reports no obstruction.
	local n = #hiddenWalls
	if n > 0 then
		local u = to.Unit
		local dx, dy, dz = u.X * len, u.Y * len, u.Z * len
		for i = 1, n do
			local e = hiddenWalls[i]
			if e.part and e.part.Parent
				and rayAABBEntry(origin.X, origin.Y, origin.Z, dx, dy, dz, e) then
				return false
			end
		end
	end
	return true
end

local function isEnemyShootable(enemyChar, eye, cam)
	local range = CFG.AutoStopRange or 350
	local look = cam.CFrame.LookVector
	local candidates, seen = {}, {}
	local function addPart(part)
		if part and part:IsA("BasePart") and not seen[part] then
			seen[part] = true
			candidates[#candidates + 1] = part
		end
	end
	local skin = enemyChar:FindFirstChild("VisualSkin")
	if skin then addPart(skin:FindFirstChild("Head")) end
	for _, name in ipairs({ "Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart", "Collide", "RootPart" }) do
		addPart(enemyChar:FindFirstChild(name, true))
	end
	addPart(enemyChar.PrimaryPart)

	for _, part in ipairs(candidates) do
		local delta = part.Position - eye
		local dist = delta.Magnitude
		if dist > 0.75 and dist <= range then
			local camDelta = part.Position - cam.CFrame.Position
			if camDelta.Magnitude > 0.1 then
				local needDot = dist > 140 and 0.82 or 0.90
				if look:Dot(camDelta.Unit) >= needDot
					and rayClearToCharacter(eye, part.Position, enemyChar) then
					lastHitName = "aim-" .. part.Name
					return true
				end
			end
		end
	end
	lastHitName = "no-visible-aimpart"
	return false
end

local function hasTargetableEnemy()
	local chars = workspace:FindFirstChild("Characters")
	if not chars then return false end
	local myRoot = getRoot()
	if not myRoot then return false end
	local cam = workspace.CurrentCamera
	if not cam then return false end
	local eye = shootOrigin()
	if not eye then return false end

	local myPos = myRoot.Position
	local range = CFG.AutoStopRange or 350
	local range2 = range * range

	-- Inspect all live candidates. A fixed nearest-five cap skipped the
	-- actual visible target whenever the closest models were behind cover.
	local cands = {}
	for _, c in ipairs(chars:GetChildren()) do
		if c.Name == LP.Name or c.Name == "PlantedBomb" then continue end
		if isTeammateChar(c) or isDeadOrProtected(c) then continue end
		local root = c:FindFirstChild("Collide") or c.PrimaryPart
		if not root then continue end
		local d = root.Position - myPos
		local d2 = d.X * d.X + d.Y * d.Y + d.Z * d.Z
		if d2 <= 0.25 or d2 > range2 then continue end
		cands[#cands + 1] = { c = c, d2 = d2 }
	end
	table.sort(cands, function(a, b) return a.d2 < b.d2 end)
	for i = 1, #cands do
		if isEnemyShootable(cands[i].c, eye, cam) then
			return true
		end
	end
	return false
end

local lastVisAt = 0
local function hasTargetableEnemyCached()
	if visFrame == currentFrame then return visResult end
	-- ~120 Hz LOS for faster engage
	local now = os.clock()
	if now - lastVisAt < 0.008 and visFrame >= 0 then
		return visResult
	end
	lastVisAt = now
	visFrame = currentFrame
	visResult = hasTargetableEnemy()
	return visResult
end

local SKIP_MAT = {
	[Enum.Material.Glass] = true,
	[Enum.Material.Neon] = true,
	[Enum.Material.ForceField] = true,
}
local function paintPart(p, t)
	if xrayOrig[p] == nil then xrayOrig[p] = p.LocalTransparencyModifier end
	p.LocalTransparencyModifier = t
end
local function rebuildXRayCache()
	xrayParts = {}
	local root = getRoot()
	local cam = workspace.CurrentCamera
	lastXRayPos = (root and root.Position) or (cam and cam.CFrame.Position) or Vector3.zero
	local chars = workspace:FindFirstChild("Characters")
	local myChar = getChar()
	local r2 = 150 * 150
	local origin = lastXRayPos
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("BasePart") and d.Name ~= "PB_FLOOR" and d.Transparency <= 0.02
			and not SKIP_MAT[d.Material] and d.Size.Magnitude >= 2 then
			if chars and d:IsDescendantOf(chars) then
			elseif myChar and d:IsDescendantOf(myChar) then
			else
				local p = d.Position
				local dx, dy, dz = p.X - origin.X, p.Y - origin.Y, p.Z - origin.Z
				if dx * dx + dy * dy + dz * dz <= r2 then
					xrayParts[#xrayParts + 1] = d
				end
			end
		end
	end
end
applyXRay = function()
	local t = math.clamp((CFG.XRay or 0) / 100, 0, 1)
	if t <= 0 then
		xrayApplying = false
		local list = xrayOrig
		xrayOrig, xrayParts, lastXRayPos = {}, {}, nil
		task.spawn(function()
			local n = 0
			for p, o in pairs(list) do
				if typeof(p) == "Instance" and p.Parent then
					pcall(function() p.LocalTransparencyModifier = (typeof(o) == "number") and o or 0 end)
				end
				n += 1
				if n % 500 == 0 then task.wait() end
			end
		end)
		return
	end
	if xrayApplying then return end
	xrayApplying = true
	task.spawn(function()
		pcall(function()
			rebuildXRayCache()
			local keep = {}
			local n = 0
			for i = 1, #xrayParts do
				if (CFG.XRay or 0) <= 0 then return end
				local p = xrayParts[i]
				if p and p.Parent then paintPart(p, t); keep[p] = true end
				n += 1
				if n % 400 == 0 then task.wait() end
			end
			for p in pairs(xrayOrig) do
				if not keep[p] then
					local o = xrayOrig[p]
					if typeof(p) == "Instance" and p.Parent then
						pcall(function() p.LocalTransparencyModifier = (typeof(o) == "number") and o or 0 end)
					end
					xrayOrig[p] = nil
				end
			end
		end)
		xrayApplying = false
	end)
end
local function maybeRefreshXRay()
	if (CFG.XRay or 0) <= 0 or xrayApplying then return end
	local now = os.clock()
	if now - lastXRayMoveCheck < 0.4 then return end
	lastXRayMoveCheck = now
	local root = getRoot()
	local pos = root and root.Position
	if not pos then return end
	if not lastXRayPos or (pos - lastXRayPos).Magnitude > 20 then applyXRay() end
end

local function boostVel(vel, onGround)
	if isStopping() or os.clock() < stopReleaseUntil then
		return Vector3.zero
	end
	if typeof(vel) ~= "Vector3" or onGround == true or CFG.On.custombhop ~= true then return vel end
	local cap = CFG.BhopSpeed
	if typeof(cap) ~= "number" or cap < 1 then return vel end
	local flat = xz(vel)
	if flat.Magnitude > 0.35 then
		local n = flat.Unit * cap
		return Vector3.new(n.X, vel.Y, n.Z)
	end
	local cam = workspace.CurrentCamera
	local look = cam and xz(cam.CFrame.LookVector) or Vector3.new(0, 0, -1)
	if look.Magnitude < 0.05 then look = Vector3.new(0, 0, -1) else look = look.Unit end
	local right = cam and xz(cam.CFrame.RightVector) or Vector3.new(1, 0, 0)
	if right.Magnitude > 0.05 then right = right.Unit end
	local dir = Vector3.zero
	local function down(k) return UIS:IsKeyDown(k) end
	if down(Enum.KeyCode.W) then dir += look end
	if down(Enum.KeyCode.S) then dir -= look end
	if down(Enum.KeyCode.A) then dir -= right end
	if down(Enum.KeyCode.D) then dir += right end
	if dir.Magnitude < 0.05 then return vel end
	dir = dir.Unit * cap
	return Vector3.new(dir.X, vel.Y, dir.Z)
end

local function findDrModule()
	local se = RS:FindFirstChild("SharedEngine")
	if not se then return nil end
	local ev = se:FindFirstChild("ev")
	if not ev then return nil end
	local s = ev:FindFirstChild("s")
	if not s then return nil end
	local dr = s:FindFirstChild("dr")
	if dr and dr:IsA("ModuleScript") then return dr end
	return nil
end

-- V33 rewritten Auto Stop state machine.
-- Keep one stable stop state while a verified enemy remains inside the aim cone.
-- The old pulse logic repeatedly turned input blocking ON/OFF as velocity crossed
-- two thresholds; that produced the visible jitter and let held WASD through.
local AUTO_STOP_TAIL = 0.010

local function engageAutoStopNow()
    local now = os.clock()
    local wasActive = autoStopActive
    autoStopActive = true
    autoStopTargetLatched = true
    autoStopLastTargetAt = now
    stopHoldUntil = now + math.clamp(tonumber(CFG.AS_Reaction) or 0.035, 0.025, 0.06)
    stopReleaseUntil = 0
    stopEngaged = true
    CFG.AutoStopPhase = "tracking"
    local root = getRoot()
    local velocity = root and root.AssemblyLinearVelocity or Vector3.zero
    CFG.AutoStopSpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
    if not wasActive then
        nsNextScan = 0
        pcall(syncGameNoSpread)
    end
end

local function updateAutoStopTargetState(sawTarget)
    local now = os.clock()
    if sawTarget then
        -- Do not use a low-speed threshold to release the stop. Doing so causes
        -- the stop to disengage the instant velocity reaches zero, then re-engage
        -- when the held movement key accelerates again (the old run-in-place loop).
        engageAutoStopNow()
        return
    end

    local timeSinceTarget = now - (autoStopLastTargetAt or 0)
    if autoStopActive and timeSinceTarget <= math.clamp(tonumber(CFG.AS_Reaction) or 0.035, 0.025, 0.06) then
        CFG.AutoStopPhase = "release-grace"
        return
    end

    if autoStopActive then
        autoStopActive = false
        autoStopTargetLatched = false
        stopEngaged = false
        stopHoldUntil = now + AUTO_STOP_TAIL
        stopReleaseUntil = now + AUTO_STOP_TAIL
        CFG.AutoStopPhase = "tail"
    elseif now >= stopHoldUntil then
        stopHoldUntil = 0
        autoStopTargetLatched = false
        CFG.AutoStopPhase = "idle"
    end
end

-- The dumped dd.u source confirms that Step(a1, a2, a3, ...) uses:
--   a2 = moving boolean, a3 = movement direction angle.
-- It copies these directly into v24.moving / v24.dirByte and serializes
-- FLAG_MOVING. Neutralize them BEFORE history and command packing, not just
-- inside s.dr.Step after the moving state has already been recorded.
local function refreshAutoStopFromCachedTarget()
	if CFG.On.autostop and not CFG.On.forcestop and os.clock() >= spawnUnlockUntil then
		updateAutoStopTargetState(hasTargetableEnemyCached())
	end
end

local function installDDMoveInputHook()
	if moveHookState.ddStep then return true end
	local now = os.clock()
	if now - (moveHookState.ddStepAttempt or 0) < 1 then return false end
	moveHookState.ddStepAttempt = now
	local hf = hookfunction or ENV.hookfunction
	if typeof(hf) ~= "function" then return false end
	local se = RS:FindFirstChild("SharedEngine")
	local ev = se and se:FindFirstChild("ev")
	local dd = ev and ev:FindFirstChild("dd")
	local mod = dd and dd:FindFirstChild("u")
	if not (mod and mod:IsA("ModuleScript")) then return false end
	local okApi, api = pcall(require, mod)
	if not okApi or typeof(api) ~= "table" then return false end
	local target = rawget(api, "Step")
	if typeof(target) ~= "function" then return false end
	local original
	local okHook = pcall(function()
		original = hf(target, function(...)
			if SESSION ~= ENV.PB_SESSION then return original(...) end
            -- Refresh the cached target before the game serializes this movement step.
            if CFG.On.autostop and not CFG.On.forcestop then
                refreshAutoStopFromCachedTarget()
            end
			if not wantMoveBlock() then return original(...) end
			local n = select("#", ...)
			local args = { ... }
			-- Exact signature verified from dd.u: a2 is moving; a3 is yaw/dir angle.
			if n >= 3 and typeof(args[2]) == "boolean" and typeof(args[3]) == "number" then
				if args[2] == true then moveHookState.ddStepHeldCalls += 1 end
				args[2] = false
				args[3] = 0
				moveHookState.ddStepCalls += 1
			end
			return original(unpack(args, 1, n))
		end)
	end)
	if okHook and typeof(original) == "function" then
		moveHookState.ddStep = true
	end
	return moveHookState.ddStep
end

-- The supplied dp.cl dump confirms StepTick(a1..a27), with a26 == true
-- returning zero velocity immediately. This is the outer engine freeze gate.
local function installDPFreezeHook()
	if moveHookState.dpFreeze then return true end
	local now = os.clock()
	if now - (moveHookState.dpFreezeAttempt or 0) < 1 then return false end
	moveHookState.dpFreezeAttempt = now
	local hf = hookfunction or ENV.hookfunction
	if typeof(hf) ~= "function" then return false end
	local se = RS:FindFirstChild("SharedEngine")
	local ev = se and se:FindFirstChild("ev")
	local dp = ev and ev:FindFirstChild("dp")
	local mod = dp and dp:FindFirstChild("cl")
	if not (mod and mod:IsA("ModuleScript")) then return false end
	local okApi, api = pcall(require, mod)
	if not okApi or typeof(api) ~= "table" then return false end
	local target = rawget(api, "StepTick")
	if typeof(target) ~= "function" then return false end
	local original
	local okHook = pcall(function()
		original = hf(target, function(...)
			if SESSION ~= ENV.PB_SESSION then return original(...) end
			if not wantMoveBlock() then return original(...) end
			local n = select("#", ...)
			local args = { ... }
			if n >= 26 and typeof(args[26]) == "boolean" then
				args[26] = true
				moveHookState.dpFreezeSeen = true
				moveHookState.dpFreezeHits += 1
			end
			return original(unpack(args, 1, n))
		end)
	end)
	if okHook and typeof(original) == "function" then
		moveHookState.dpFreeze = true
	end
	return moveHookState.dpFreeze
end

local function installStepHook()
	-- Retry independently: the caller module may not be required yet when this script starts.
	pcall(installDDMoveInputHook)
	if hooked then return true end
	local now = os.clock()
	if now - lastInstallAttempt < 3 then return false end
	lastInstallAttempt = now
	local hf = hookfunction or ENV.hookfunction
	if typeof(hf) ~= "function" then status = "no hookfunction"; return false end
	local mod = findDrModule()
	if not mod then status = "no s.dr"; return false end
	local ok, api = pcall(require, mod)
	if not ok or typeof(api) ~= "table" then status = "require fail"; return false end
	local step = rawget(api, "Step")
	if typeof(step) ~= "function" then status = "no Step"; return false end

	oldStep = hf(step, function(...)
		if SESSION ~= ENV.PB_SESSION then
            -- Never call `step` here: it is the hooked target and can recurse.
			return oldStep(...)
		end
        -- Update target state at the movement/weapon simulation boundary to avoid one-frame lag.
        if CFG.On.autostop and not CFG.On.forcestop and os.clock() >= spawnUnlockUntil then
            refreshAutoStopFromCachedTarget()
        end
		if not needsStepRewrite() then
			plantPos = nil
			stopEngaged = false
			local rets = { oldStep(...) }
			if #rets >= 3 and typeof(rets[3]) == "boolean" then
				prevOnGround = rets[3]
				if rets[3] then jumpArmed = true end
			end
			return unpack(rets, 1, #rets)
		end

		local n = select("#", ...)
		local args = { ... }
		-- same-tick engage from cached LOS (RenderStep updates cache fast)
		local stopNow = isStopping()
		local fall = CFG.On.fallmap == true
		local postStop = (not stopNow) and os.clock() < stopReleaseUntil

		if n >= 16 then
            if pendingCustomSpeedReset then
                -- Custom Speed stores a ratio in arg 16; neutralize that ratio
                -- once after OFF so the next native step starts at base speed.
                args[16] = 1
                pendingCustomSpeedReset = false
			elseif wantNoclip() then
				args[16] = 1
			elseif CFG.On.customspeed then
				local w = CFG.WalkSpeed
				if typeof(w) == "number" then
					args[16] = (w <= 0) and 0 or (w / BASE_WALK)
				end
			end
		end

		if not stopNow and CFG.On.infjump then
			jumpArmed = true
			if isJumpDown() and n >= 12 then
				args[12] = true
			end
		end

		if stopNow then
            -- V33 native movement neutralization:
            -- * args[23] is the verified s.dr native freeze gate (no CFrame pinning).
            -- * args[16] is the movement multiplier; setting it to zero prevents
            --   held WASD from adding fresh horizontal speed during the brake.
            -- * Preserve Y velocity when airborne; use the native freeze flag only
            --   when the previous movement step says the character was grounded.
            if n >= 16 and typeof(args[16]) == "number" then
                args[16] = 0
            end
            if n >= 23 and typeof(args[23]) == "boolean" and prevOnGround then
                args[23] = true
                moveHookState.stepFreezeSeen = true
            end
            if n >= 9 and typeof(args[9]) == "boolean" then args[9] = false end
            if n >= 12 and typeof(args[12]) == "boolean" and prevOnGround then args[12] = false end
            if typeof(args[2]) == "Vector3" then
                local v = args[2]
                args[2] = Vector3.new(0, v.Y, 0)
            end
		else
			stopLockPos = nil
		end
		if not stopNow and fall and typeof(args[2]) == "Vector3" then
			local v = args[2]
			if v.Y > -90 then
				args[2] = Vector3.new(v.X * 0.35, -110, v.Z * 0.35)
			end
		end

		local rets = { oldStep(unpack(args, 1, n)) }
		hookHits += 1

        -- Undo the last custom movement deltas exactly once after a feature is
        -- switched OFF.  This prevents the previous boosted value being carried
        -- into another movement tick while allowing native movement to resume.
        if not stopNow and typeof(rets[2]) == "Vector3" then
            if pendingCustomJumpUndo then
                if rets[3] ~= true and customJumpBoostDeltaY ~= 0 then
                    rets[2] = Vector3.new(rets[2].X, rets[2].Y - customJumpBoostDeltaY, rets[2].Z)
                end
                pendingCustomJumpUndo = false
                customJumpBoostDeltaY = 0
                jumpBoosted = false
            end
            if pendingCustomBhopUndo then
                if rets[3] ~= true and customBhopBoostDelta.Magnitude > 0 then
                    rets[2] = Vector3.new(rets[2].X - customBhopBoostDelta.X, rets[2].Y,
                        rets[2].Z - customBhopBoostDelta.Z)
                end
                pendingCustomBhopUndo = false
                customBhopBoostDelta = Vector3.zero
            end
        end

		if stopNow then
			stopEngaged = true
			stopZeroCount += 1
			stopReleaseUntil = os.clock() + AUTO_STOP_TAIL
			if typeof(rets[2]) == "Vector3" then
				local v = rets[2]
				rets[2] = Vector3.new(0, v.Y, 0)
			end
            if #rets >= 3 and typeof(rets[3]) == "boolean" then
                prevOnGround = rets[3]
                if rets[3] then jumpArmed = true end
            end
            local rootNow = getRoot()
            local actualVelocity = rootNow and rootNow.AssemblyLinearVelocity or Vector3.zero
            CFG.AutoStopSpeed = Vector3.new(actualVelocity.X, 0, actualVelocity.Z).Magnitude
			liveSpd = 0
			return unpack(rets, 1, #rets)
		end

		plantPos = nil
		stopLockPos = nil
		stopEngaged = false
		if #rets >= 2 and typeof(rets[2]) == "Vector3" then
			local preVel = args[2]
			local jy = CFG.JumpPower or BASE_JUMP
			local onGroundNow = rets[3] == true
			local space = isJumpDown()
			local leftGround = prevOnGround and not onGroundNow
			local dy = 0
			if typeof(preVel) == "Vector3" then
				dy = rets[2].Y - preVel.Y
			end

			-- right after stop: keep vel dead so Custom Bhop doesn't snap you to 180
			if postStop then
				if typeof(rets[2]) == "Vector3" then
					local v = rets[2]
					rets[2] = Vector3.new(0, v.Y, 0)
				end
				liveSpd = 0
				prevOnGround = (rets[3] == true)
				return unpack(rets, 1, #rets)
			end

			-- infinite jump
			if CFG.On.infjump == true and not onGroundNow and space then
				if rets[2].Y < jy * 0.35 then
					rets[2] = Vector3.new(rets[2].X, jy * 0.85, rets[2].Z)
				end
			end

			if fall then
				local v = rets[2]
				rets[2] = Vector3.new(v.X * 0.4, math.min(v.Y, -95), v.Z * 0.4)
				if typeof(rets[3]) == "boolean" then rets[3] = false end
				if typeof(rets[1]) == "Vector3" then
					rets[1] = rets[1] - Vector3.new(0, 2.2, 0)
				end
			else
				-- horizontal bhop first (keeps Y). Remember the last injected delta
                -- so the OFF transition can remove it on the next physics tick.
                local beforeBhop = rets[2]
				rets[2] = boostVel(rets[2], onGroundNow)
                if CFG.On.custombhop == true and not onGroundNow then
                    customBhopBoostDelta = xz(rets[2] - beforeBhop)
                elseif onGroundNow then
                    customBhopBoostDelta = Vector3.zero
                end
				if CFG.On.noclip and not CFG.On.fallmap then
					if typeof(rets[3]) == "boolean" then rets[3] = true end
				end
			end

			-- Apply Jump Power on the frame you actually leave the ground while holding jump.
			-- Do not boost while still grounded: the ground eats it, then the real hop stays vanilla.
			-- Do not boost a ledge drop if jump is not held.
			if CFG.On.customjump == true and CFG.On.infjump ~= true and not fall then
				if onGroundNow then
					jumpBoosted = false
                    customJumpBoostDeltaY = 0
				end
				if isJumpDown() and not jumpBoosted and leftGround then
                    local nativeJumpY = rets[2].Y
					rets[2] = Vector3.new(rets[2].X, jy, rets[2].Z)
                    customJumpBoostDeltaY = jy - nativeJumpY
					jumpBoosted = true
				end
			end

			-- Anti Map Fall / floor clamp inside physics (CanCollide alone is ignored)
			if (CFG.Floor == true or CFG.On.fallmap == true) and floorLockY ~= nil and typeof(rets[1]) == "Vector3" then
				local top = floorLockY + 60
				if rets[1].Y < top + 3 then
					rets[1] = Vector3.new(rets[1].X, top + 4, rets[1].Z)
					if typeof(rets[2]) == "Vector3" and rets[2].Y < 0 then
						rets[2] = Vector3.new(rets[2].X, 0, rets[2].Z)
					end
					if typeof(rets[3]) == "boolean" and not fall then
						rets[3] = true
					end
				end
			end

			prevOnGround = (rets[3] == true)
			-- re-arm only after the hop lock, and only on the ground.
			-- re-arming the same frame (old code) + held jump = fly.
			if onGroundNow and os.clock() >= (jumpLockUntil or 0) then
				jumpArmed = true
			end
			liveSpd = xz(rets[2]).Magnitude
		end

		return unpack(rets, 1, #rets)
	end)
	hooked = true
	return true
end

local function installNamecall()
	if namecallHooked then return end
	local hnc = hookmetamethod or ENV.hookmetamethod
	if typeof(hnc) ~= "function" then return end
	local ok = pcall(function()
		local old
		old = hnc(game, "__namecall", function(self, ...)
			if SESSION ~= ENV.PB_SESSION then return old(self, ...) end
			local method = getnamecallmethod and getnamecallmethod() or ""
			if method == "FireServer" or method == "InvokeServer" then
				if isStopping() then scrubPacketArgs(...) end
			end
			return old(self, ...)
		end)
	end)
	if ok then namecallHooked = true end
end

local function forceWriteNoclip()
	pcall(function() LP:SetAttribute("AdminNoclip", wantNoclip()) end)
end
local function queueAttr(obj, name, val)
	if not obj then return end
	if name == "AdminNoclip" then
		pcall(function() obj:SetAttribute(name, val) end)
		return
	end
	local ok, cur = pcall(obj.GetAttribute, obj, name)
	if ok and cur == val then return end
	for i = 1, #attrQueue do
		local it = attrQueue[i]
		if it.obj == obj and it.name == name then it.val = val; return end
	end
	attrQueue[#attrQueue + 1] = { obj = obj, name = name, val = val }
end
local function flushAttrQueue()
	if #attrQueue == 0 then return end
	local now = os.clock()
	if now - attrQueueLast < 0.15 then return end
	attrQueueLast = now
	local item = table.remove(attrQueue, 1)
	pcall(function() item.obj:SetAttribute(item.name, item.val) end)
end
local function writeFlags(force)
	if not force and not flagsDirty and os.clock() - lastWriteFlags < 0.5 then
		if wantNoclip() and os.clock() - lastNoclipWrite > 0.5 then
			forceWriteNoclip(); lastNoclipWrite = os.clock()
		end
		return
	end
	flagsDirty = false
	lastWriteFlags = os.clock()
	forceWriteNoclip()
	lastNoclipWrite = os.clock()
	queueAttr(LP, "FriendlyFire", CFG.On.friendly == true)
	queueAttr(LP, "ServerVisualizers", CFG.On.servervis == true)
	queueAttr(LP, "AdminMinify", CFG.On.minify == true)
end

local function floorTopY()
	if floorLockY == nil then return nil end
	return floorLockY + 60
end

local function clampRootToFloor()
	if not (CFG.Floor == true or CFG.On.fallmap == true) then return end
	if floorLockY == nil then return end
	local root = getRoot()
	if not root then return end
	local pos = root.Position
	local top = floorLockY + 60
	if pos.Y < top + 3 then
		local fixedY = top + 4
		pcall(function()
			root.CFrame = CFrame.new(pos.X, fixedY, pos.Z) * (root.CFrame - root.CFrame.Position)
			local v = root.AssemblyLinearVelocity
			if v.Y < 0 then
				root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
			end
		end)
	end
end

local function updateFloor()
	local need = CFG.Floor == true or CFG.On.fallmap == true
	floorPart.CanCollide = need
	floorPart.CanQuery = need
	if not need then
		if floorLockY ~= nil then
			floorPart.CFrame = CFrame.new(0, -8000, 0)
			floorLockY = nil
			lastFloorX, lastFloorZ = nil, nil
		end
		return
	end
	local root = getRoot()
	if not root then return end
	local pos = root.Position

	-- lock Y once; do not let floor sink with the player
	if floorLockY == nil then
		floorLockY = pos.Y - math.max(CFG.Drop, 40) - 60
		lastFloorX, lastFloorZ = nil, nil
	end

	-- always follow XZ
	floorPart.Size = Vector3.new(8000, 120, 8000)
	floorPart.CFrame = CFrame.new(pos.X, floorLockY, pos.Z)
	lastFloorX, lastFloorZ = pos.X, pos.Z

	-- hard rescue (custom physics ignores CanCollide)
	clampRootToFloor()
end


local moveClearHumanoids = 0
local moveClearCalls = 0
local stopBrakeCalls = 0
local stopBrakeWrites = 0

restoreStopCharacter = function()
    -- V33 never writes Humanoid.WalkSpeed or assembly velocities, so there is
    -- nothing to restore. This remains as a compatibility cleanup entry point.
    moveClearHumanoids = 0
end

local function hardLockRoot()
    if not wantMoveBlock() then
        moveClearHumanoids = 0
        return
    end

    stopBrakeCalls += 1
    moveClearHumanoids = 0
    local seen = {}
    local function neutralizeAll(model)
        if not model then return end
        for _, inst in ipairs(model:GetDescendants()) do
            if inst:IsA("Humanoid") and not seen[inst] then
                seen[inst] = true
                local ok = pcall(function()
                    inst:Move(Vector3.zero, false)
                end)
                if ok then
                    moveClearHumanoids += 1
                    stopBrakeWrites += 1
                end
            end
        end
    end

    -- Submit zero input after ordinary controls have run. Do not mutate assembly
    -- velocity, angular velocity, WalkSpeed, or CFrame here: the game solver owns them.
    neutralizeAll(LP.Character)
    local chars = workspace:FindFirstChild("Characters")
    local liveCharacter = chars and chars:FindFirstChild(LP.Name)
    if liveCharacter ~= LP.Character then neutralizeAll(liveCharacter) end
    moveClearCalls += 1
end

-- Auto Stop also enables the exact client weapon fire-path NoSpread branch
-- while the stop window is active. This is stronger and safer than sweeping
-- arbitrary getgc tables for similarly named numeric properties.
local function syncStopSpread()
	updateGameNoSpreadForState()
end

local moveSpoofDone = false
local moveSpoofAttemptAt = 0
local moveSpoofMethods = {}
local function installMoveSpoof()
	if moveSpoofDone then return true end
	local now = os.clock()
	if now - moveSpoofAttemptAt < 1 then return false end
	moveSpoofAttemptAt = now
	local ok, wrapped = pcall(function()
		local mod = RS:FindFirstChild("MovementHandler", true)
		if not (mod and mod:IsA("ModuleScript")) then return false end
		local requireOk, api = pcall(require, mod)
		if not requireOk or typeof(api) ~= "table" then return false end
		local function wrap(name, repl)
			if moveSpoofMethods[name] then return true end
			local old = rawget(api, name)
			if typeof(old) ~= "function" then return false end
			local success = pcall(function()
				api[name] = function(...)
					if isStopping() or os.clock() < stopReleaseUntil then return repl() end
					return old(...)
				end
			end)
			if success and typeof(api[name]) == "function" then
				moveSpoofMethods[name] = true
				return true
			end
			return false
		end
		-- Only spoof planar speed for spread calculations. Do not falsify vertical
        -- velocity: that can interfere with jump/fall state and create animation jitter.
		wrap("GetPlanarSpeed", function() return 0 end)
		return moveSpoofMethods.GetPlanarSpeed == true
	end)
	if ok and wrapped then moveSpoofDone = true end
	installMoveKeyBlock(true)
	return moveSpoofDone
end

local function tickLive()
	if not hooked then installStepHook() end
	pcall(installDDMoveInputHook)
	local stopTag = "as-off"
	if CFG.On.forcestop then stopTag = "FORCE"
	elseif autoStopActive or os.clock() < stopHoldUntil then stopTag = "STOP"
	elseif CFG.On.autostop then stopTag = "as-ready" end
	local extra = ""
	if stopEngaged then extra ..= " LOCK" end
	if CFG.On.fallmap then extra ..= " FALL" end
	if not needsStepRewrite() then extra ..= " passthru" end
	local nsState = nsControllerIsCurrent() and (wantClientNoSpread() and "ON" or "CACHED")
		or (wantClientNoSpread() and "SCAN" or "OFF")
	status = string.format("AS=%s spd=%.2f dd=%s m0=%d held=%d dp=%s/%d a23=%s cas=%s key=%s/%s hum=%s pm=%s mv=%d clr=%d brake=%d/%d hits=%d z=%d hit=%s %s%s r=%.2f vi=%s up=%d ev=%d heldK=%d NS=%s",
		CFG.AutoStopPhase, CFG.AutoStopSpeed,
		moveHookState.ddStep and "YES" or "no",
		moveHookState.ddStepCalls, moveHookState.ddStepHeldCalls,
        "off", -- V33 deliberately disables the old conflicting DP freeze hook

		moveHookState.dpFreezeHits,
		moveHookState.stepFreezeSeen and "Y" or "-",
		moveSinkBound and "SINK" or "-",
		moveHookState.isKeyDown and "Y" or "-",
		moveHookState.getKeysPressed and "Y" or "-",
		moveHookState.humanoidMove and "Y" or "-",
		moveHookState.playerModule and "Y" or "-",
		moveClearHumanoids, moveClearCalls, stopBrakeCalls, stopBrakeWrites, hookHits, stopZeroCount, lastHitName, stopTag, extra,
		CFG.AS_Reaction or 0, moveVirtualMode, moveKeyReleaseCount, moveKeyUpEventCount,
		countDeferredMoveKeys(), nsState)
    status ..= string.format(" JUMP=%s BHOP=%s SPEED=%s undoJ=%s undoB=%s undoS=%s",
        CFG.On.customjump and "ON" or "off",
        CFG.On.custombhop and "ON" or "off",
        CFG.On.customspeed and "ON" or "off",
        pendingCustomJumpUndo and "yes" or "no",
        pendingCustomBhopUndo and "yes" or "no",
        pendingCustomSpeedReset and "yes" or "no")
end

local gui

-- Keep the large UI builder in its own function scope.
-- This prevents Luau from exhausting the main chunk's 200-local register limit.
local function buildGUI()
	gui = Instance.new("ScreenGui")
gui.Name = "PB_BHOP"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.DisplayOrder = 10000
gui.Enabled = true
-- PlayerGui is the reliable path on touch clients; CoreGui is only a fallback.
local playerGui = LP:FindFirstChildOfClass("PlayerGui")
if not playerGui then
    pcall(function() playerGui = LP:WaitForChild("PlayerGui", 5) end)
end
if playerGui then
    local oldGui = playerGui:FindFirstChild("PB_BHOP")
    if oldGui then pcall(function() oldGui:Destroy() end) end
    gui.Parent = playerGui
else
    pcall(function() gui.Parent = CoreGui end)
end
if not gui.Parent then
    warn("[PB V33] ScreenGui could not be parented to PlayerGui/CoreGui")
    return
end

local UI_W = IS_MOBILE and 720 or 820
local UI_H = IS_MOBILE and 500 or 540
local ROW_H = IS_MOBILE and 34 or 31
local TXT = IS_MOBILE and 14 or 14
local TITLE_H = 52

-- Neutral liquid-glass palettes: no pink/white default and readable contrast.
local THEMES = {
	obsidian = {
		-- True obsidian base with champagne-bronze glass reflections.
		bg = Color3.fromRGB(8, 10, 14), bg2 = Color3.fromRGB(36, 32, 28),
		row = Color3.fromRGB(34, 35, 39), rowOff = Color3.fromRGB(43, 45, 49),
		on = Color3.fromRGB(214, 183, 137), onSoft = Color3.fromRGB(110, 82, 52),
		accent = Color3.fromRGB(255, 228, 190), text = Color3.fromRGB(255, 253, 248),
		muted = Color3.fromRGB(224, 216, 203), gold = Color3.fromRGB(250, 209, 155),
		g0 = Color3.fromRGB(51, 40, 29), g1 = Color3.fromRGB(2, 3, 6),
		title0 = Color3.fromRGB(75, 55, 37), title1 = Color3.fromRGB(10, 12, 16),
	},
	lime = {
		-- Deep olive glass with crisp chartreuse highlights.
		bg = Color3.fromRGB(10, 15, 7), bg2 = Color3.fromRGB(34, 47, 22),
		row = Color3.fromRGB(35, 46, 28), rowOff = Color3.fromRGB(43, 56, 34),
		on = Color3.fromRGB(164, 213, 82), onSoft = Color3.fromRGB(83, 112, 43),
		accent = Color3.fromRGB(216, 255, 143), text = Color3.fromRGB(247, 255, 232),
		muted = Color3.fromRGB(213, 232, 185), gold = Color3.fromRGB(205, 239, 133),
		g0 = Color3.fromRGB(58, 83, 30), g1 = Color3.fromRGB(3, 6, 2),
		title0 = Color3.fromRGB(77, 107, 38), title1 = Color3.fromRGB(11, 17, 7),
	},
	pearl = {
		bg = Color3.fromRGB(29, 32, 36), bg2 = Color3.fromRGB(110, 108, 101),
		row = Color3.fromRGB(65, 68, 69), rowOff = Color3.fromRGB(76, 78, 78),
		on = Color3.fromRGB(218, 211, 195), onSoft = Color3.fromRGB(132, 129, 120),
		accent = Color3.fromRGB(247, 239, 222), text = Color3.fromRGB(255, 253, 247),
		muted = Color3.fromRGB(231, 226, 214), gold = Color3.fromRGB(239, 221, 184),
		g0 = Color3.fromRGB(126, 123, 113), g1 = Color3.fromRGB(17, 21, 25),
		title0 = Color3.fromRGB(144, 141, 130), title1 = Color3.fromRGB(39, 43, 46),
	},
	graphite = {
		bg = Color3.fromRGB(18, 23, 28), bg2 = Color3.fromRGB(77, 94, 99),
		row = Color3.fromRGB(53, 63, 67), rowOff = Color3.fromRGB(64, 74, 78),
		on = Color3.fromRGB(180, 203, 205), onSoft = Color3.fromRGB(87, 116, 122),
		accent = Color3.fromRGB(218, 238, 239), text = Color3.fromRGB(250, 253, 251),
		muted = Color3.fromRGB(207, 225, 226), gold = Color3.fromRGB(226, 220, 195),
		g0 = Color3.fromRGB(88, 114, 120), g1 = Color3.fromRGB(10, 15, 19),
		title0 = Color3.fromRGB(88, 123, 129), title1 = Color3.fromRGB(27, 36, 41),
	},
	stone = {
		bg = Color3.fromRGB(30, 26, 24), bg2 = Color3.fromRGB(112, 82, 57),
		row = Color3.fromRGB(65, 56, 49), rowOff = Color3.fromRGB(77, 65, 55),
		on = Color3.fromRGB(211, 174, 129), onSoft = Color3.fromRGB(133, 96, 63),
		accent = Color3.fromRGB(248, 219, 180), text = Color3.fromRGB(255, 250, 241),
		muted = Color3.fromRGB(230, 211, 188), gold = Color3.fromRGB(246, 205, 151),
		g0 = Color3.fromRGB(137, 99, 67), g1 = Color3.fromRGB(16, 14, 13),
		title0 = Color3.fromRGB(154, 111, 73), title1 = Color3.fromRGB(39, 30, 25),
	},
}
local themeName = "obsidian"
local GLASS_MAIN_OPACITY = 0.45
local GLASS_PANEL_OPACITY = 0.48
local COL = {}
for k, v in pairs(THEMES[themeName]) do COL[k] = v end

local function addCorner(p, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 8)
	c.Parent = p
	return c
end
local function addGrad(p, c0, c1, rot)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, c0),
		ColorSequenceKeypoint.new(1, c1),
	})
	g.Rotation = rot or 90
	g.Parent = p
	return g
end
local function addStroke(p, color, th)
	local st = Instance.new("UIStroke")
	st.Color = color or COL.accent
	st.Thickness = th or 1
	st.Transparency = 0.5
	st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	st.Parent = p
	return st
end
local function addLayeredShadow(host, w, h)
	for i, transparency in ipairs({ 0.925, 0.955, 0.978 }) do
		local sh = Instance.new("Frame")
		sh.Name = "Shadow" .. i
		local pad = 6 + i * 5
		sh.Size = UDim2.fromOffset(w + pad, h + pad)
		sh.Position = UDim2.fromOffset(-pad * 0.38, 4 + i * 2.5)
		sh.BackgroundColor3 = Color3.fromRGB(8, 10, 13)
		sh.BackgroundTransparency = transparency
		sh.BorderSizePixel = 0
		sh.ZIndex = 1
		sh.Parent = host
		addCorner(sh, 24)
	end
end
local function addGloss(parent, heightScale)
	local gloss = Instance.new("Frame")
	gloss.Name = "Gloss"
	gloss.Size = UDim2.new(1, 0, heightScale or 0.34, 0)
	gloss.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	gloss.BackgroundTransparency = 0.86
	gloss.BorderSizePixel = 0
	gloss.ZIndex = (parent.ZIndex or 1) + 1
	gloss.Active = false
	gloss.Parent = parent
	addCorner(gloss, 20)
	local gg = addGrad(gloss, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 90)
	gg.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.42),
		NumberSequenceKeypoint.new(0.55, 0.84),
		NumberSequenceKeypoint.new(1, 1),
	})
	return gloss
end

local function bindGlassButtonMotion(button, baseTransparency)
    if not button or button:GetAttribute("PB_GlassMotionBound") then return end
    button:SetAttribute("PB_GlassMotionBound", true)
    button.AutoButtonColor = false
    local scale = Instance.new("UIScale")
    scale.Name = "GlassPressScale"
    scale.Scale = 1
    scale.Parent = button
    local stroke = button:FindFirstChildOfClass("UIStroke")
    local activeTween
    local pressed = false
    local function animate(down, hovered)
        if activeTween then activeTween:Cancel() end
        local targetScale = down and 0.965 or (hovered and 1.012 or 1)
        activeTween = TweenService:Create(scale,
            TweenInfo.new(down and 0.075 or 0.15, Enum.EasingStyle.Quart,
                down and Enum.EasingDirection.Out or Enum.EasingDirection.Out),
            { Scale = targetScale }
        )
        activeTween:Play()
        if stroke then
            local st = TweenService:Create(stroke,
                TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                { Transparency = down and 0.08 or (hovered and 0.16 or 0.40) }
            )
            st:Play()
        end
        if button:IsA("TextButton") then
            local targetTransparency = down and 0.08 or (hovered and 0.20 or baseTransparency or 0.34)
            TweenService:Create(button,
                TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                { BackgroundTransparency = targetTransparency }
            ):Play()
        end
    end
    button.MouseButton1Down:Connect(function()
        pressed = true
        animate(true, true)
    end)
    button.MouseButton1Up:Connect(function()
        pressed = false
        animate(false, true)
    end)
    button.MouseEnter:Connect(function()
        if not pressed then animate(false, true) end
    end)
    button.MouseLeave:Connect(function()
        pressed = false
        animate(false, false)
    end)
end


local shell = Instance.new("Frame")
shell.Name = "Shell"
shell.Size = UDim2.fromOffset(UI_W + 20, UI_H + 20)
shell.AnchorPoint = Vector2.new(0.5, 0.5)
shell.Position = UDim2.fromScale(0.5, 0.5)
shell.BackgroundTransparency = 1
shell.BorderSizePixel = 0
shell.Parent = gui
local responsiveScale = Instance.new("UIScale")
responsiveScale.Name = "ResponsiveScale"
responsiveScale.Parent = shell
local viewportConn
local function updateResponsiveScale()
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
    local availableW = math.max(240, viewport.X - (IS_MOBILE and 18 or 36))
    local availableH = math.max(220, viewport.Y - (IS_MOBILE and 48 or 36))
    local fit = math.min(availableW / (UI_W + 20), availableH / (UI_H + 20), 1)
    responsiveScale.Scale = math.max(0.36, fit)
    shell.Position = UDim2.fromScale(0.5, 0.5)
end
updateResponsiveScale()
local function bindViewportCamera()
    if viewportConn then viewportConn:Disconnect() viewportConn = nil end
    local camera = workspace.CurrentCamera
    if camera then
        viewportConn = camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
    end
    updateResponsiveScale()
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindViewportCamera)
bindViewportCamera()
addLayeredShadow(shell, UI_W, UI_H)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(UI_W, UI_H)
main.Position = UDim2.fromOffset(10, 6)
main.BackgroundColor3 = COL.bg
main.BackgroundTransparency = GLASS_MAIN_OPACITY
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
main.ZIndex = 2
main.Parent = shell
local uiMotionScale = Instance.new("UIScale")
uiMotionScale.Name = "GlassMotionScale"
uiMotionScale.Scale = 1
uiMotionScale.Parent = main
addCorner(main, 24)
local mainGrad = addGrad(main, COL.g0, COL.g1, 135)
mainGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.38),
	NumberSequenceKeypoint.new(0.48, 0.52),
	NumberSequenceKeypoint.new(1, 0.66),
})
addStroke(main, Color3.fromRGB(255, 236, 204), 1.25)
local mainStroke = main:FindFirstChildOfClass("UIStroke")
if mainStroke then
	mainStroke.Color = COL.accent
	mainStroke.Transparency = 0.12
	mainStroke.Thickness = 1.1
end

-- Liquid-glass engraving layer: topographic contours, faceted diagrams, instrument ticks,
-- circuit traces and floating dust. Decorations stay behind the functional panels.
local innerGlassRim = Instance.new("Frame")
innerGlassRim.Name = "InnerGlassRim"
innerGlassRim.Size = UDim2.new(1, -6, 1, -6)
innerGlassRim.Position = UDim2.fromOffset(3, 3)
innerGlassRim.BackgroundTransparency = 1
innerGlassRim.BorderSizePixel = 0
innerGlassRim.ZIndex = 3
innerGlassRim.Active = false
innerGlassRim.Parent = main
addCorner(innerGlassRim, 21)
local innerRimStroke = Instance.new("UIStroke")
innerRimStroke.Color = COL.accent
innerRimStroke.Thickness = 0.7
innerRimStroke.Transparency = 0.54
innerRimStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
innerRimStroke.Parent = innerGlassRim

local patternA = COL.accent
local patternB = COL.gold
local patternRoot = Instance.new("Frame")
patternRoot.Name = "GlassPattern"
patternRoot.Size = UDim2.fromScale(1, 1)
patternRoot.BackgroundTransparency = 1
patternRoot.BorderSizePixel = 0
patternRoot.ZIndex = 3
patternRoot.Active = false
patternRoot.Parent = main

local function addPatternLine(name, x1, y1, x2, y2, color, transparency, thickness)
    local dx, dy = x2 - x1, y2 - y1
    local length = math.sqrt(dx * dx + dy * dy)
    local line = Instance.new("Frame")
    line.Name = name
    line.AnchorPoint = Vector2.new(0.5, 0.5)
    line.Size = UDim2.fromOffset(length, thickness or 1)
    line.Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5)
    line.Rotation = math.deg(math.atan2(dy, dx))
    line.BackgroundColor3 = color
    line.BackgroundTransparency = transparency or 0
    line.BorderSizePixel = 0
    line.ZIndex = 3
    line.Active = false
    line.Parent = patternRoot
    return line
end

local function addPatternRing(name, x, y, diameter, color, transparency, thickness)
    local ring = Instance.new("Frame")
    ring.Name = name
    ring.Size = UDim2.fromOffset(diameter, diameter)
    ring.Position = UDim2.fromOffset(x, y)
    ring.BackgroundTransparency = 1
    ring.BorderSizePixel = 0
    ring.ZIndex = 3
    ring.Active = false
    ring.Parent = patternRoot
    addCorner(ring, math.floor(diameter / 2))
    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = thickness or 1
    stroke.Transparency = transparency
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = ring
    return stroke
end

local function addPatternDiamond(name, x, y, size, color, transparency)
    local diamond = Instance.new("Frame")
    diamond.Name = name
    diamond.AnchorPoint = Vector2.new(0.5, 0.5)
    diamond.Size = UDim2.fromOffset(size, size)
    diamond.Position = UDim2.fromOffset(x, y)
    diamond.Rotation = 45
    diamond.BackgroundColor3 = color
    diamond.BackgroundTransparency = transparency or 0
    diamond.BorderSizePixel = 0
    diamond.ZIndex = 3
    diamond.Active = false
    diamond.Parent = patternRoot
    addCorner(diamond, 2)
    return diamond
end

local function addDotCluster(name, x, y, rows, columns, spacing, color, transparency)
    local dots = {}
    local dotSize = 2.5
    for row = 0, rows - 1 do
        for column = 0, columns - 1 do
            local dot = Instance.new("Frame")
            dot.Name = name .. "_" .. row .. "_" .. column
            dot.Size = UDim2.fromOffset(dotSize, dotSize)
            dot.Position = UDim2.fromOffset(
                x + column * spacing,
                y + row * spacing
            )
            dot.BackgroundColor3 = color
            dot.BackgroundTransparency = transparency or 0
            dot.BorderSizePixel = 0
            dot.ZIndex = 3
            dot.Active = false
            dot.Parent = patternRoot
            addCorner(dot, 2)
            dots[#dots + 1] = dot
        end
    end
    return dots
end

local orbitStrokes = {}
local contourAccents = {}
local animatedDiamonds = {}

-- Dense, fine topographic contours. The loops are separated into corner islands
-- so the pattern reads as intentional glass engraving rather than tangled scribbles.
local function addContourLoop(name, cx, cy, rx, ry, color, transparency, phase, segments)
    local result = {}
    local count = segments or 26
    local previous
    for step = 0, count do
        local angle = (step / count) * math.pi * 2
        local ripple = 1 + 0.035 * math.sin(angle * 3 + (phase or 0))
                    + 0.018 * math.cos(angle * 5 + (phase or 0) * 0.7)
        local point = Vector2.new(
            cx + math.cos(angle) * rx * ripple,
            cy + math.sin(angle) * ry * ripple
        )
        if previous then
            local line = addPatternLine(name .. "_" .. step,
                previous.X, previous.Y, point.X, point.Y,
                color, transparency, 0.9)
            result[#result + 1] = line
        end
        previous = point
    end
    if #result > 0 then
        contourAccents[#contourAccents + 1] = result[math.floor(#result * 0.32) + 1]
        contourAccents[#contourAccents + 1] = result[math.floor(#result * 0.76) + 1]
    end
    return result
end

local function addHexFrame(name, cx, cy, radius, color, transparency)
    local pts = {}
    for i = 0, 5 do
        local a = math.rad(30 + i * 60)
        pts[#pts + 1] = Vector2.new(cx + math.cos(a) * radius, cy + math.sin(a) * radius)
    end
    local lines = {}
    for i = 1, 6 do
        local a, b = pts[i], pts[(i % 6) + 1]
        lines[#lines + 1] = addPatternLine(name .. "_Edge" .. i,
            a.X, a.Y, b.X, b.Y, color, transparency, 1.05)
    end
    for i = 1, 3 do
        local a, b = pts[i], pts[i + 3]
        lines[#lines + 1] = addPatternLine(name .. "_Spoke" .. i,
            a.X, a.Y, b.X, b.Y, color, math.min(0.96, transparency + 0.12), 0.8)
    end
    return lines
end

local function addRadialTicks(name, cx, cy, innerRadius, outerRadius, count, color, transparency)
    for i = 0, count - 1 do
        local a = (i / count) * math.pi * 2
        local r2 = outerRadius - ((i % 3 == 0) and 0 or 5)
        local x1, y1 = cx + math.cos(a) * innerRadius, cy + math.sin(a) * innerRadius
        local x2, y2 = cx + math.cos(a) * r2, cy + math.sin(a) * r2
        addPatternLine(name .. "_" .. i, x1, y1, x2, y2,
            color, transparency + ((i % 2 == 0) and 0 or 0.08), 0.9)
    end
end

-- Upper-left: layered topographic map + a fine radial instrument ring.
for i = 1, 5 do
    addContourLoop("TopoNorthWest_" .. i, 98, 134,
        30 + i * 13, 18 + i * 8, patternA, 0.78 + i * 0.025, i * 0.7, 28)
end
orbitStrokes[#orbitStrokes + 1] = addPatternRing("NorthWestInstrumentRing",
    34, 72, 76, patternB, 0.68, 1.0)
addRadialTicks("NorthWestTicks", 72, 110, 53, 65, 16, patternB, 0.70)

-- Upper-right: a faceted hex / molecule diagram with detached satellite nodes.
addHexFrame("HexPrismNorth", UI_W - 100, 118, 45, patternB, 0.68)
addHexFrame("HexPrismNorthInner", UI_W - 100, 118, 23, patternA, 0.76)
for i, pnt in ipairs({
    { UI_W - 154, 80 }, { UI_W - 47, 80 },
    { UI_W - 154, 156 }, { UI_W - 47, 156 }
}) do
    local node = Instance.new("Frame")
    node.Name = "PrismSatellite" .. i
    node.Size = UDim2.fromOffset(5, 5)
    node.Position = UDim2.fromOffset(pnt[1] - 2.5, pnt[2] - 2.5)
    node.BackgroundColor3 = patternB
    node.BackgroundTransparency = 0.34
    node.BorderSizePixel = 0
    node.ZIndex = 3
    node.Active = false
    node.Parent = patternRoot
    addCorner(node, 5)
end

-- Lower-right: broad flowing contour lines, like etched topographic glass.
for i = 1, 5 do
    addContourLoop("TopoSouthEast_" .. i, UI_W - 72, UI_H - 83,
        34 + i * 15, 20 + i * 10, patternA, 0.80 + i * 0.022, i * 0.9, 30)
end
orbitStrokes[#orbitStrokes + 1] = addPatternRing("SouthEastHalo",
    UI_W - 148, UI_H - 146, 104, patternB, 0.70, 1.0)
addRadialTicks("SouthEastTicks", UI_W - 96, UI_H - 94, 58, 72, 20, patternB, 0.74)

-- Lower-left: connected circuit paths and a second faceted element.
local circuit = {
    { 24, UI_H - 106 }, { 24, UI_H - 66 }, { 66, UI_H - 66 },
    { 66, UI_H - 30 }, { 112, UI_H - 30 }, { 112, UI_H - 73 },
    { 154, UI_H - 73 }, { 154, UI_H - 48 }, { 194, UI_H - 48 }
}
for i = 1, #circuit - 1 do
    local a, b = circuit[i], circuit[i + 1]
    local line = addPatternLine("CircuitTrace" .. i,
        a[1], a[2], b[1], b[2], patternA, 0.66, 1.15)
    if i == 2 or i == 5 or i == 7 then contourAccents[#contourAccents + 1] = line end
end
for i, point in ipairs({ circuit[1], circuit[3], circuit[5], circuit[7], circuit[9] }) do
    local node = Instance.new("Frame")
    node.Name = "CircuitNode" .. i
    node.Size = UDim2.fromOffset(i % 2 == 0 and 6 or 4, i % 2 == 0 and 6 or 4)
    node.Position = UDim2.fromOffset(point[1] - 2, point[2] - 2)
    node.BackgroundColor3 = patternB
    node.BackgroundTransparency = 0.30
    node.BorderSizePixel = 0
    node.ZIndex = 3
    node.Active = false
    node.Parent = patternRoot
    addCorner(node, 5)
end
addHexFrame("HexPrismSouth", 202, UI_H - 119, 26, patternB, 0.76)

-- Center spine: a few precise guide marks make the space between the two panels intentional.
for i = 0, 6 do
    local y = 112 + i * 46
    local x = UI_W * 0.5
    addPatternLine("CenterSpineLeft" .. i, x - 7, y, x - 2, y, patternB, 0.63, 1.1)
    addPatternLine("CenterSpineRight" .. i, x + 2, y, x + 7, y, patternA, 0.72, 1.1)
end

-- Three separated dot matrices, used as texture rather than a single tiny patch.
addDotCluster("GlassDotsNorthWest", 28, 206, 4, 7, 10, patternB, 0.70)
addDotCluster("GlassDotsNorthEast", UI_W - 105, 206, 4, 7, 10, patternA, 0.74)
addDotCluster("GlassDotsSouthCenter", UI_W * 0.5 - 24, UI_H - 34, 3, 5, 9, patternB, 0.76)

-- A handful of glass facets with animated tilt, spaced away from one another.
local diamondA = addPatternDiamond("GlassDiamondNorth", UI_W - 185, 72, 16, patternB, 0.42)
local diamondB = addPatternDiamond("GlassDiamondMid", 250, UI_H - 58, 12, patternA, 0.50)
local diamondC = addPatternDiamond("GlassDiamondLower", UI_W - 240, UI_H - 45, 19, patternB, 0.48)
animatedDiamonds = { diamondA, diamondB, diamondC }

local lightBloom = Instance.new("Frame")
lightBloom.Name = "LiquidBloom"
lightBloom.Size = UDim2.new(0.92, 0, 0.68, 0)
lightBloom.Position = UDim2.fromOffset(-30, -35)
lightBloom.BackgroundColor3 = patternA
lightBloom.BackgroundTransparency = 0.88
lightBloom.BorderSizePixel = 0
lightBloom.ZIndex = 3
lightBloom.Active = false
lightBloom.Parent = patternRoot
addCorner(lightBloom, 80)
local bloomGradient = addGrad(lightBloom, patternA, patternB, 22)
bloomGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.72),
    NumberSequenceKeypoint.new(0.42, 0.90),
    NumberSequenceKeypoint.new(1, 1),
})

local glassSweep = Instance.new("Frame")
glassSweep.Name = "GlassReflection"
glassSweep.Size = UDim2.fromOffset(190, UI_H + 120)
glassSweep.Position = UDim2.fromOffset(145, -45)
glassSweep.Rotation = 18
glassSweep.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
glassSweep.BackgroundTransparency = 0.89
glassSweep.BorderSizePixel = 0
glassSweep.ZIndex = 3
glassSweep.Active = false
glassSweep.Parent = patternRoot
local sweepGradient = addGrad(glassSweep, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0)
sweepGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.35, 0.68),
    NumberSequenceKeypoint.new(0.50, 0.34),
    NumberSequenceKeypoint.new(0.65, 0.68),
    NumberSequenceKeypoint.new(1, 1),
})
local sweepTween = TweenService:Create(sweepGradient,
    TweenInfo.new(10, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    { Offset = Vector2.new(0.72, 0) }
)
sweepTween:Play()

local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, TITLE_H)
titleBar.BackgroundColor3 = COL.bg2
titleBar.BackgroundTransparency = 0.32
titleBar.BorderSizePixel = 0
titleBar.ZIndex = 3
titleBar.Parent = main
addCorner(titleBar, 24)
local titleGrad = addGrad(titleBar, COL.title0, COL.title1, 0)
titleGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.20),
	NumberSequenceKeypoint.new(0.55, 0.40),
	NumberSequenceKeypoint.new(1, 0.62),
})
addGloss(titleBar, 0.88)
local titleStroke = addStroke(titleBar, Color3.fromRGB(255, 250, 239), 1.2)
titleStroke.Transparency = 0.10

local brandDot = Instance.new("Frame")
brandDot.Name = "BrandDot"
brandDot.Size = UDim2.fromOffset(9, 9)
brandDot.Position = UDim2.fromOffset(21, 17)
brandDot.BackgroundColor3 = COL.accent
brandDot.BorderSizePixel = 0
brandDot.ZIndex = 5
brandDot.Parent = titleBar
addCorner(brandDot, 5)

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -92, 0, 24)
title.Position = UDim2.fromOffset(39, 5)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = IS_MOBILE and 16 or 18
title.Font = Enum.Font.GothamBlack
title.TextColor3 = Color3.fromRGB(255, 231, 194)
title.TextStrokeColor3 = Color3.fromRGB(62, 43, 25)
title.TextStrokeTransparency = 0.38
Instance.new("UIGradient", title).Color = ColorSequence.new(Color3.fromRGB(255, 246, 224), Color3.fromRGB(224, 181, 124))
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "PB  /  CONTROL CENTER"
title.Active = true
title.ZIndex = 5
title.Parent = titleBar

local subTitle = Instance.new("TextLabel")
subTitle.Name = "SubTitle"
subTitle.Size = UDim2.new(1, -92, 0, 15)
subTitle.Position = UDim2.fromOffset(40, 29)
subTitle.BackgroundTransparency = 1
subTitle.Font = Enum.Font.GothamSemibold
subTitle.TextSize = 10
subTitle.TextColor3 = Color3.fromRGB(218, 191, 157)
subTitle.TextStrokeColor3 = Color3.fromRGB(37, 27, 18)
subTitle.TextStrokeTransparency = 0.48
subTitle.TextTransparency = 0.02
subTitle.TextXAlignment = Enum.TextXAlignment.Left
subTitle.Text = "MOVEMENT  •  VISUALS  •  MODIFIERS"
subTitle.ZIndex = 5
subTitle.Parent = titleBar

local minBtn = Instance.new("TextButton")
minBtn.Name = "Minimize"
minBtn.Size = UDim2.fromOffset(34, 30)
minBtn.Position = UDim2.new(1, -47, 0.5, -15)
minBtn.BackgroundColor3 = COL.onSoft
minBtn.BackgroundTransparency = 0.32
minBtn.Text = "—"
minBtn.TextColor3 = Color3.fromRGB(250, 231, 202)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 18
minBtn.BorderSizePixel = 0
minBtn.ZIndex = 6
minBtn.Parent = titleBar
addCorner(minBtn, 12)
addStroke(minBtn, Color3.fromRGB(255, 255, 255), 0.9)
bindGlassButtonMotion(minBtn, 0.32)
local menuOpen = true

local panelTop = TITLE_H + 13
local panelH = UI_H - panelTop - 14
local panelW = math.floor((UI_W - 40) / 2)
local panelLeft = Instance.new("Frame")
panelLeft.Name = "FeaturesGlass"
panelLeft.Size = UDim2.fromOffset(panelW, panelH)
panelLeft.Position = UDim2.fromOffset(12, panelTop)
panelLeft.BackgroundColor3 = COL.bg
panelLeft.BackgroundTransparency = GLASS_PANEL_OPACITY
panelLeft.BorderSizePixel = 0
panelLeft.ZIndex = 3
panelLeft.Parent = main
addCorner(panelLeft, 19)
local leftStroke = addStroke(panelLeft, Color3.fromRGB(255, 255, 255), 1)
leftStroke.Transparency = 0.16

local panelRight = Instance.new("Frame")
panelRight.Name = "SettingsGlass"
panelRight.Size = UDim2.fromOffset(panelW, panelH)
panelRight.Position = UDim2.fromOffset(28 + panelW, panelTop)
panelRight.BackgroundColor3 = COL.bg
panelRight.BackgroundTransparency = GLASS_PANEL_OPACITY
panelRight.BorderSizePixel = 0
panelRight.ZIndex = 3
panelRight.Parent = main
addCorner(panelRight, 19)
local rightStroke = addStroke(panelRight, Color3.fromRGB(255, 255, 255), 1)
rightStroke.Transparency = 0.16

local panelGradients = {}
for _, glassPanel in ipairs({ panelLeft, panelRight }) do
	local panelGradient = addGrad(glassPanel, COL.g0, COL.bg, 90)
	panelGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.40),
		NumberSequenceKeypoint.new(0.48, 0.56),
		NumberSequenceKeypoint.new(1, 0.72),
	})
	panelGradients[#panelGradients + 1] = panelGradient
	local panelGloss = addGloss(glassPanel, 0.54)
	panelGloss.ZIndex = 4
    panelGloss.BackgroundTransparency = 0.88
	local innerEdge = Instance.new("UIStroke")
	innerEdge.Color = Color3.fromRGB(255, 239, 211)
	innerEdge.Thickness = 0.8
	innerEdge.Transparency = 0.32
	innerEdge.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	innerEdge.Parent = glassPanel
end

local function sectionLabel(parent, text)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -24, 0, 20)
	l.Position = UDim2.fromOffset(13, 9)
	l.BackgroundTransparency = 1
	l.Font = Enum.Font.GothamSemibold
	l.TextSize = 12
	l.TextColor3 = Color3.fromRGB(247, 216, 174)
	l.TextStrokeColor3 = Color3.fromRGB(35, 25, 16)
	l.TextStrokeTransparency = 0.40
	Instance.new("UIGradient", l).Color = ColorSequence.new(Color3.fromRGB(255, 239, 211), Color3.fromRGB(218, 174, 119))
	l.TextTransparency = 0.00
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Text = text
	l.ZIndex = 5
	l.Parent = parent
	return l
end
sectionLabel(panelLeft, "FEATURES  /  TOGGLES")
sectionLabel(panelRight, "TUNING  /  SETTINGS")

local function makeScroll(parent, name)
	local sf = Instance.new("ScrollingFrame")
	sf.Name = name
	sf.Size = UDim2.new(1, -18, 1, -43)
	sf.Position = UDim2.fromOffset(9, 34)
	sf.BackgroundTransparency = 1
	sf.BorderSizePixel = 0
	sf.ScrollBarThickness = IS_MOBILE and 5 or 3
	sf.ScrollBarImageColor3 = COL.accent
	sf.ScrollingDirection = Enum.ScrollingDirection.Y
	sf.CanvasSize = UDim2.fromOffset(0, 0)
	sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sf.ZIndex = 4
	sf.Parent = parent
	local lay = Instance.new("UIListLayout")
	lay.Padding = UDim.new(0, 6)
	lay.SortOrder = Enum.SortOrder.LayoutOrder
	lay.Parent = sf
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 2)
	pad.PaddingRight = UDim.new(0, 4)
	pad.PaddingBottom = UDim.new(0, 8)
	pad.Parent = sf
	return sf
end
local scroll = makeScroll(panelLeft, "FeatureList")
local settingsScroll = makeScroll(panelRight, "SettingsList")


-- Multiple traveling specular highlights across the full glass surface.
-- They are visual-only and remain below interactive controls/text.
local glintRoot = Instance.new("Frame")
glintRoot.Name = "TravelingGlassHighlights"
glintRoot.Size = UDim2.fromScale(1, 1)
glintRoot.BackgroundTransparency = 1
glintRoot.BorderSizePixel = 0
glintRoot.ClipsDescendants = true
glintRoot.Active = false
glintRoot.ZIndex = 4
glintRoot.Parent = main

local glassFxTweens = { sweepTween }

-- Slow, out-of-phase edge and ornament breathing keeps the glass from looking flat.
local function pulseGlassProperty(object, propertyGoal, duration, delay)
	if not object then return end
	local tw = TweenService:Create(object,
		TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, delay or 0),
		propertyGoal
	)
	glassFxTweens[#glassFxTweens + 1] = tw
	tw:Play()
end
pulseGlassProperty(mainStroke, { Transparency = 0.25 }, 5.8, 0.2)
pulseGlassProperty(titleStroke, { Transparency = 0.26 }, 6.7, 0.8)
pulseGlassProperty(leftStroke, { Transparency = 0.30 }, 7.4, 1.4)
pulseGlassProperty(rightStroke, { Transparency = 0.30 }, 8.1, 2.0)
pulseGlassProperty(innerRimStroke, { Transparency = 0.73 }, 9.0, 0.6)
for i, ringStroke in ipairs(orbitStrokes) do
	pulseGlassProperty(ringStroke, { Transparency = math.min(0.95, ringStroke.Transparency + 0.10) }, 12 + i * 0.55, i * 0.38)
end
for i, line in ipairs(contourAccents) do
	pulseGlassProperty(line, { BackgroundTransparency = math.max(0.58, line.BackgroundTransparency - 0.12) }, 7.5 + (i % 5) * 0.7, (i % 7) * 0.31)
end
for i, diamond in ipairs(animatedDiamonds) do
	local baseRotation = diamond.Rotation
	local tw = TweenService:Create(diamond,
		TweenInfo.new(8 + i * 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, i * 0.8),
		{ Rotation = baseRotation + 28 }
	)
	glassFxTweens[#glassFxTweens + 1] = tw
	tw:Play()
end

local streakSpecs = {
	{ width = 148, rotation = 17, y = -50, brightness = 0.035, duration = 16.0, delay = 0.4 },
	{ width = 88, rotation = -13, y = -20, brightness = 0.075, duration = 21.0, delay = 9.0 },
}
for i, spec in ipairs(streakSpecs) do
	local streak = Instance.new("Frame")
	streak.Name = "TravelingGlint" .. i
	streak.Size = UDim2.fromOffset(spec.width, UI_H + 180)
	streak.Position = UDim2.fromOffset(-spec.width - 80, spec.y)
	streak.Rotation = spec.rotation
	streak.BackgroundColor3 = Color3.fromRGB(255, 245, 224)
	streak.BackgroundTransparency = 0.68
	streak.BorderSizePixel = 0
	streak.ZIndex = 3
	streak.Active = false
	streak.Parent = glintRoot
	local round = Instance.new("UICorner")
	round.CornerRadius = UDim.new(0, math.floor(spec.width / 2))
	round.Parent = streak
	local shine = Instance.new("UIGradient")
	shine.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 225, 183))
	shine.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.24, 0.79),
		NumberSequenceKeypoint.new(0.50, spec.brightness),
		NumberSequenceKeypoint.new(0.76, 0.79),
		NumberSequenceKeypoint.new(1, 1),
	})
	shine.Rotation = 0
	shine.Parent = streak
	local travel = TweenService:Create(streak,
		TweenInfo.new(spec.duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, spec.delay),
		{ Position = UDim2.fromOffset(UI_W + spec.width + 100, spec.y + 24) }
	)
	glassFxTweens[#glassFxTweens + 1] = travel
	travel:Play()
end

-- Small luminous motes drift diagonally at different speeds.
local moteSpecs = {
	{ x = 130, y = 90, dx = 460, dy = 240, d = 14.0, delay = 1.0, size = 3 },
	{ x = 690, y = 340, dx = -420, dy = -210, d = 17.0, delay = 7.0, size = 3 },
    { x = 390, y = 45, dx = 210, dy = 90, d = 19.0, delay = 3.2, size = 2 },
    { x = 735, y = 80, dx = -120, dy = 230, d = 15.0, delay = 5.4, size = 4 },
    { x = 80, y = 305, dx = 250, dy = -140, d = 18.0, delay = 8.6, size = 2 },
    { x = 560, y = 450, dx = -330, dy = -160, d = 20.0, delay = 2.4, size = 3 },
    { x = 300, y = 250, dx = 180, dy = 160, d = 22.0, delay = 11.0, size = 2 },
    { x = 770, y = 385, dx = -230, dy = -100, d = 16.0, delay = 13.0, size = 3 },
}
for i, spec in ipairs(moteSpecs) do
	local mote = Instance.new("Frame")
	mote.Name = "GlassMote" .. i
	mote.Size = UDim2.fromOffset(spec.size, spec.size)
	mote.Position = UDim2.fromOffset(spec.x, spec.y)
	mote.BackgroundColor3 = Color3.fromRGB(255, 232, 194)
	mote.BackgroundTransparency = 0.16
	mote.BorderSizePixel = 0
	mote.ZIndex = 3
	mote.Parent = glintRoot
	addCorner(mote, spec.size)
	local moteStroke = Instance.new("UIStroke")
	moteStroke.Color = Color3.fromRGB(255, 255, 255)
	moteStroke.Thickness = 1
	moteStroke.Transparency = 0.45
	moteStroke.Parent = mote
	local drift = TweenService:Create(mote,
		TweenInfo.new(spec.d, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, spec.delay),
		{ Position = UDim2.fromOffset(spec.x + spec.dx, spec.y + spec.dy), BackgroundTransparency = 0.62 }
	)
	glassFxTweens[#glassFxTweens + 1] = drift
	drift:Play()
end

local function ensureGloss(b)
	-- Do not place an overlay above a TextButton's glyphs; the panel glass already carries the reflections.
	-- Keeping this helper as a no-op preserves existing rowBtn call sites without hiding their text.
	return
end

local function rowBtn(order, text)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, ROW_H)
	b.BackgroundColor3 = COL.rowOff
	b.BackgroundTransparency = 0.58
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = TXT
	b.TextColor3 = Color3.fromRGB(247, 226, 196)
	b.TextStrokeColor3 = Color3.fromRGB(42, 30, 18)
	b.TextStrokeTransparency = 0.48
	b.Text = text
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.LayoutOrder = order
	b.ZIndex = 5
	b.ClipsDescendants = true
	b.Parent = settingsScroll
	addCorner(b, 12)
	local g = addGrad(b, COL.rowOff, COL.bg, 90)
	g.Transparency = NumberSequence.new(0.57)
	local rowStroke = addStroke(b, Color3.fromRGB(255, 255, 255), 1.0)
	rowStroke.Transparency = 0.42
	ensureGloss(b)
    bindGlassButtonMotion(b, 0.58)
	return b
end
local function paint(b, on)
	if not b then return end
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = math.max(TXT, 13)
	-- Keep toggle labels bright in BOTH states. Active toggles use a deeper bronze
	-- plate so warm-white text remains readable instead of turning charcoal.
	b.BackgroundTransparency = on and 0.18 or 0.34
	b.TextColor3 = Color3.fromRGB(250, 232, 204)
	b.TextTransparency = 0
	b.TextStrokeColor3 = Color3.fromRGB(48, 33, 19)
	b.TextStrokeTransparency = on and 0.30 or 0.38
	b.BackgroundColor3 = on and COL.onSoft or COL.rowOff
	local g = b:FindFirstChildOfClass("UIGradient")
	if g then
		-- UIGradient also affects TextButton glyphs. Keep it neutral and fully opaque;
		-- the button's BackgroundColor3/BackgroundTransparency provide the glass plate.
		g.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255))
		g.Transparency = NumberSequence.new(0)
	end
	local st = b:FindFirstChildOfClass("UIStroke")
	if st then
		st.Color = on and COL.accent or Color3.fromRGB(255, 255, 255)
		st.Thickness = on and 1.2 or 0.85
		st.Transparency = on and 0.18 or 0.42
	end
	local gloss = b:FindFirstChild("Gloss")
	if gloss then gloss.BackgroundTransparency = on and 0.86 or 0.92 end
    local switchTrack = b:FindFirstChild("ToggleTrack")
    local switchKnob = switchTrack and switchTrack:FindFirstChild("ToggleKnob")
    if switchTrack and switchKnob then
        local previous = b:GetAttribute("PB_ToggleVisualOn")
        b:SetAttribute("PB_ToggleVisualOn", on == true)
        local trackGoal = on and COL.onSoft or Color3.fromRGB(58, 62, 70)
        local knobGoal = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        local trackAlpha = on and 0.12 or 0.24
        if previous == nil or previous == (on == true) then
            switchTrack.BackgroundColor3 = trackGoal
            switchTrack.BackgroundTransparency = trackAlpha
            switchKnob.BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 226, 232)
            if previous == nil then switchKnob.Position = knobGoal end
        elseif previous ~= (on == true) then
            TweenService:Create(switchTrack,
                TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                { BackgroundColor3 = trackGoal, BackgroundTransparency = trackAlpha }
            ):Play()
            TweenService:Create(switchKnob,
                TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                { Position = knobGoal, BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 226, 232) }
            ):Play()
        end
    end
end

showSliderVal = function(val, n, fmt)
	if not val then return end
	if fmt == "sec" then val.Text = string.format("%.2f", n)
	else val.Text = tostring(math.floor(n + 1e-6)) end
end

local function mkSliderRowEx(order, spec)
	local row = Instance.new("Frame")
	row.Name = "SliderRow"
	row.Size = UDim2.new(1, 0, 0, 42)
	row.BackgroundColor3 = COL.row
	row.BackgroundTransparency = 0.64
	row.BorderSizePixel = 0
	row.LayoutOrder = order
	row.ZIndex = 5
	row.Parent = settingsScroll
	addCorner(row, 13)
	local rowGrad = addGrad(row, COL.row, COL.bg, 90)
	rowGrad.Transparency = NumberSequence.new(0.56)
	local rowStroke = addStroke(row, Color3.fromRGB(255, 255, 255), 0.9)
	rowStroke.Transparency = 0.42
	local lay = Instance.new("UIListLayout")
	lay.FillDirection = Enum.FillDirection.Horizontal
	lay.VerticalAlignment = Enum.VerticalAlignment.Center
	lay.HorizontalAlignment = Enum.HorizontalAlignment.Left
	lay.Padding = UDim.new(0, 4)
	lay.SortOrder = Enum.SortOrder.LayoutOrder
	lay.Parent = row
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 8)
	pad.PaddingRight = UDim.new(0, 7)
	pad.Parent = row

	local lab = Instance.new("TextLabel")
	lab.Name = "SliderName"
	lab.Size = UDim2.new(0, 88, 1, 0)
	lab.BackgroundTransparency = 1
	lab.Font = Enum.Font.GothamMedium
	lab.TextSize = 13
	lab.TextColor3 = Color3.fromRGB(238, 216, 184)
	lab.TextXAlignment = Enum.TextXAlignment.Left
	lab.TextTruncate = Enum.TextTruncate.AtEnd
	lab.Text = spec.label
	lab.LayoutOrder = 1
	lab.ZIndex = 6
	lab.Parent = row

	local val = Instance.new("TextBox")
	val.Size = UDim2.new(0, 43, 0, 25)
	val.BackgroundColor3 = Color3.fromRGB(22, 23, 24)
	val.BackgroundTransparency = 0.40
	val.BorderSizePixel = 0
	val.Font = Enum.Font.GothamBold
	val.TextSize = 14
	val.TextColor3 = Color3.fromRGB(255, 226, 184)
	val.ClearTextOnFocus = false
	val.LayoutOrder = 2
	val.ZIndex = 6
	val.Parent = row
	addCorner(val, 8)
	local valStroke = addStroke(val, COL.accent, 0.8)
	valStroke.Transparency = 0.34
	showSliderVal(val, CFG[spec.field], spec.fmt)
	sliderValLabels[spec.id] = { lab = val, fmt = spec.fmt, get = function() return CFG[spec.field] end }
	val.FocusLost:Connect(function()
		local n = tonumber(val.Text)
		if n == nil then
			showSliderVal(val, CFG[spec.field], spec.fmt)
			return
		end
		n = math.clamp(n, spec.minv, spec.maxv)
		if spec.fmt == "sec" then n = math.floor(n * 100 + 0.5) / 100 end
		pcall(function()
			spec.set(n)
			writeLive(spec.id, n)
			sliderUndo[spec.id] = nil
			showSliderVal(val, n, spec.fmt)
			if syncUI then syncUI() end
		end)
	end)

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0, 43, 0, 25)
	box.BackgroundColor3 = Color3.fromRGB(22, 23, 24)
	box.BackgroundTransparency = 0.46
	box.BorderSizePixel = 0
	box.Font = Enum.Font.GothamBold
	box.TextSize = 13
	box.TextColor3 = COL.gold
	box.ClearTextOnFocus = false
	box.Text = tostring(CFG.BindVal[spec.id])
	box.PlaceholderText = "value"
	box.LayoutOrder = 3
	box.ZIndex = 6
	box.Parent = row
	addCorner(box, 8)
	sliderNumBoxes[spec.id] = box
	box.FocusLost:Connect(function()
		local n = tonumber(box.Text)
		if n == nil then
			box.Text = tostring(CFG.BindVal[spec.id])
			return
		end
		n = math.clamp(n, spec.minv, spec.maxv)
		if spec.fmt == "sec" then n = math.floor(n * 100 + 0.5) / 100 end
		CFG.BindVal[spec.id] = n
		if spec.fmt == "sec" then box.Text = string.format("%.2f", n)
		else box.Text = tostring(math.floor(n + 1e-6)) end
		if sliderHot[spec.id] == true then writeLive(spec.id, n) end
		syncUI()
	end)

	local kb = Instance.new("TextButton")
	kb.Size = UDim2.new(0, 39, 0, 25)
	kb.BackgroundColor3 = COL.rowOff
	kb.BackgroundTransparency = 0.50
	kb.Font = Enum.Font.GothamBold
	kb.TextSize = 12
	kb.TextColor3 = Color3.fromRGB(244, 221, 188)
	kb.Text = CFG.SliderBinds[spec.id] or "bind"
	kb.BorderSizePixel = 0
	kb.LayoutOrder = 4
	kb.ZIndex = 6
	kb.Parent = row
	addCorner(kb, 8)
	local kbStroke = addStroke(kb, Color3.fromRGB(255, 255, 255), 0.8)
	kbStroke.Transparency = 0.38
	sliderBindBtns[spec.id] = kb
    bindGlassButtonMotion(kb, 0.50)
	kb.MouseButton1Click:Connect(function()
		if waitingSliderBind == spec.id then
			waitingSliderBind = nil
			kb.Text = CFG.SliderBinds[spec.id] or "bind"
			kb.BackgroundColor3 = COL.rowOff
			return
		end
		waitingSliderBind = spec.id
		waitingBind = nil
		kb.Text = "key?"
		kb.BackgroundColor3 = COL.onSoft
		kb.TextColor3 = Color3.fromRGB(244, 221, 188)
		kb.TextTransparency = 0
		kb.TextStrokeColor3 = Color3.fromRGB(5, 7, 10)
		kb.TextStrokeTransparency = 0.34
	end)

	local function mk(txt, d, ord)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(0, 25, 0, 25)
		b.BackgroundColor3 = COL.onSoft
		b.BackgroundTransparency = 0.24
		b.Text = txt
		b.Font = Enum.Font.GothamBold
		b.TextSize = 15
		b.ZIndex = 6
		b.TextColor3 = Color3.fromRGB(255, 255, 255)
		b.BorderSizePixel = 0
		b.LayoutOrder = ord
		b.Parent = row
		addCorner(b, 8)
		b.MouseButton1Click:Connect(function()
			local nv = math.clamp(spec.get() + d, spec.minv, spec.maxv)
			if spec.fmt == "sec" then nv = math.floor(nv * 100 + 0.5) / 100 end
			pcall(function()
				spec.set(nv)
				sliderUndo[spec.id] = nil
				if showSliderVal then showSliderVal(val, nv, spec.fmt) end
				if syncUI then syncUI() end
			end)
		end)
	end
	mk("−", -spec.step, 5)
	mk("+", spec.step, 6)
	return val
end

-- build slider rows from SLIDERS (order 2+)
do
	local orderMap = { drop = 2, bhop = 3, walk = 4, jump = 5, xray = 6, asr = 7 }
	for _, spec in ipairs(SLIDERS) do
		local ord = orderMap[spec.id] or 3
		local vlab = mkSliderRowEx(ord, spec)
		if spec.id == "bhop" then speedLabel = vlab end
		if spec.id == "walk" then walkLabel = vlab end
		if spec.id == "jump" then jumpLabel = vlab end
		if spec.id == "xray" then xrayLabel = vlab end
		if spec.id == "asr" then asReactLabel = vlab end
	end
end

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -4, 0, 54)
info.BackgroundTransparency = 1
info.Font = Enum.Font.Gotham
info.TextSize = 13
info.TextColor3 = Color3.fromRGB(225, 207, 180)
info.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
info.TextStrokeTransparency = 0.48
info.TextXAlignment = Enum.TextXAlignment.Left
info.TextYAlignment = Enum.TextYAlignment.Top
info.TextWrapped = true
info.LayoutOrder = 8
info.Parent = settingsScroll
local rescanBtn = rowBtn(9, "Rescan")
local sep1 = rowBtn(10, "— Modifiers —")
sep1.AutoButtonColor = false
-- Anti Map Fall sits with the other feature toggles (bottom block)
local floorBtn = rowBtn(50, "Anti Map Fall OFF")

local flagBtns, bindBtns = {}, {}

syncUI = function()
	floorBtn.Text = CFG.Floor and "Anti Map Fall ON" or "Anti Map Fall OFF"
	paint(floorBtn, CFG.Floor == true)
	for id, meta in pairs(sliderValLabels) do
		if meta.lab then
			showSliderVal(meta.lab, meta.get(), meta.fmt)
			meta.lab.TextColor3 = COL.accent
		end
	end
	for id, kb in pairs(sliderBindBtns) do
		if kb and waitingSliderBind ~= id then
			kb.Text = CFG.SliderBinds[id] or "bind"
			kb.BackgroundColor3 = sliderHot[id] == true and COL.onSoft or COL.rowOff
			kb.TextColor3 = Color3.fromRGB(244, 221, 188)
			kb.TextTransparency = 0
			kb.TextStrokeColor3 = Color3.fromRGB(5, 7, 10)
			kb.TextStrokeTransparency = 0.34
		end
	end
	for _, spec in ipairs(TOGGLES) do
		local b = flagBtns[spec.id]
		if b then
			b.Text = spec.label .. (CFG.On[spec.id] and " ON" or " OFF")
			paint(b, CFG.On[spec.id] == true)
			b.TextTransparency = 0
		end
		local kb = bindBtns[spec.id]
		if kb and waitingBind ~= spec.id then
			kb.Text = CFG.Binds[spec.id] or "bind"
			kb.BackgroundColor3 = COL.rowOff
			kb.TextColor3 = Color3.fromRGB(244, 221, 188)
			kb.TextTransparency = 0
			kb.TextStrokeColor3 = Color3.fromRGB(5, 7, 10)
			kb.TextStrokeTransparency = 0.34
		end
	end
	info.Text = string.format("%s\nspd=%.0f  walk=%s  jump=%s  asR=%.2f", status, liveSpd,
		tostring(math.floor(CFG.WalkSpeed)), tostring(math.floor(CFG.JumpPower)),
		CFG.AS_Reaction or 0)
	info.TextColor3 = Color3.fromRGB(225, 207, 180)
	info.TextStrokeTransparency = 0.48
	-- force-repaint every known button so none stay on dark theme bg
	paint(rescanBtn, false)
	paint(sep1, false)
	sep1.TextColor3 = Color3.fromRGB(242, 211, 170)
end

local function applyToggleNumbers(id, turningOn)
	if id == "custombhop" then
		if turningOn then CFG.BhopSpeed = CFG.Pref.BhopSpeed or CFG.BhopSpeed end
	elseif id == "customspeed" then
		if turningOn then CFG.WalkSpeed = CFG.Pref.WalkSpeed or CFG.WalkSpeed end
	elseif id == "customjump" then
		if turningOn then CFG.JumpPower = CFG.Pref.JumpPower or CFG.JumpPower end
	end
end

toggleFlag = function(id)
    local turningOn = not CFG.On[id]
    CFG.On[id] = turningOn
    flagsDirty = true

    if id == "customjump" then
        if turningOn then
            jumpBoosted = false
        else
            pendingCustomJumpUndo = (customJumpBoostDeltaY ~= 0) and not prevOnGround
            jumpBoosted = false
        end
    elseif id == "custombhop" then
        if turningOn then
            pendingCustomBhopUndo = false
        else
            pendingCustomBhopUndo = customBhopBoostDelta.Magnitude > 0
        end
    elseif id == "customspeed" and not turningOn then
        pendingCustomSpeedReset = true
    elseif id == "infjump" and not turningOn then
        jumpArmed = true
        jumpHeldUntil = 0
    elseif id == "fallmap" then
        floorLockY = nil
    end

    refreshAnyFeature()
    applyToggleNumbers(id, turningOn)
    if id == "nospread" then
        if turningOn then
            nsNextScan = 0
            nsScanStartedAt = 0
            nsLastNotice = ""
        end
        pcall(updateGameNoSpreadForState)
    end
    if id == "autostop" and not CFG.On.autostop then hardUnlock(false) end
    if id == "forcestop" and not CFG.On.forcestop then hardUnlock(false) end
    if not isStopping() then
        stopEngaged = false
        plantPos = nil
        stopLockPos = nil
        stopReleaseUntil = 0
        pcall(syncMoveKeySuppression)
        pcall(syncStopSpread)
        if restoreStopCharacter then pcall(restoreStopCharacter) end
    end
    if id == "noclip" or id == "fallmap" then forceWriteNoclip() end
    -- Recompute immediately; turning OFF the last feature must not leave the
    -- heartbeat/render callbacks in an active feature state.
    refreshAnyFeature()
    pcall(updateGameNoSpreadForState)
    writeFlags(true)
    syncUI()
end

for i, spec in ipairs(TOGGLES) do
	local row = Instance.new("Frame")
	row.Name = "FeatureRow"
	row.Size = UDim2.new(1, 0, 0, ROW_H)
	row.BackgroundColor3 = COL.row
	row.BackgroundTransparency = 0.42
	row.BorderSizePixel = 0
	row.LayoutOrder = 11 + i
	row.ZIndex = 5
	row.Parent = scroll
	addCorner(row, 12)
	local rowStroke = addStroke(row, Color3.fromRGB(255, 255, 255), 0.8)
	rowStroke.Transparency = 0.48
    row.MouseEnter:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            { Transparency = 0.20, Thickness = 1.15 }):Play()
    end)
    row.MouseLeave:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.20, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            { Transparency = 0.48, Thickness = 0.8 }):Play()
    end)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.73, -5, 1, 0)
	b.BackgroundColor3 = COL.rowOff
	b.BackgroundTransparency = 0.34
	b.Font = Enum.Font.GothamBold
	b.TextSize = math.max(TXT, 14)
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.TextXAlignment = Enum.TextXAlignment.Left
	b.TextStrokeColor3 = Color3.fromRGB(8, 10, 14)
	b.TextStrokeTransparency = 0.20
	b.Text = spec.label .. " OFF"
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.ZIndex = 6
	b.Parent = row
	addCorner(b, 11)
	local bp = Instance.new("UIPadding")
	bp.PaddingLeft = UDim.new(0, 12)
    bp.PaddingRight = UDim.new(0, 47)
	bp.Parent = b
    local switchTrack = Instance.new("Frame")
    switchTrack.Name = "ToggleTrack"
    switchTrack.AnchorPoint = Vector2.new(1, 0.5)
    switchTrack.Size = UDim2.fromOffset(36, 18)
    switchTrack.Position = UDim2.new(1, -8, 0.5, 0)
    switchTrack.BackgroundColor3 = Color3.fromRGB(58, 62, 70)
    switchTrack.BackgroundTransparency = 0.24
    switchTrack.BorderSizePixel = 0
    switchTrack.ZIndex = 8
    switchTrack.Active = false
    switchTrack.Parent = b
    addCorner(switchTrack, 10)
    addStroke(switchTrack, Color3.fromRGB(255, 255, 255), 0.8).Transparency = 0.48
    local switchKnob = Instance.new("Frame")
    switchKnob.Name = "ToggleKnob"
    switchKnob.Size = UDim2.fromOffset(12, 12)
    switchKnob.Position = UDim2.new(0, 2, 0.5, -6)
    switchKnob.BackgroundColor3 = Color3.fromRGB(220, 226, 232)
    switchKnob.BorderSizePixel = 0
    switchKnob.ZIndex = 9
    switchKnob.Active = false
    switchKnob.Parent = switchTrack
    addCorner(switchKnob, 7)
    addStroke(switchKnob, Color3.fromRGB(255, 255, 255), 0.6).Transparency = 0.55
	local toggleStroke = addStroke(b, Color3.fromRGB(255, 255, 255), 1.0)
	toggleStroke.Transparency = 0.40
	flagBtns[spec.id] = b
    bindGlassButtonMotion(b, 0.34)
	b.MouseButton1Click:Connect(function() toggleFlag(spec.id) end)
	paint(b, CFG.On[spec.id] == true)
	local kb = Instance.new("TextButton")
	kb.Size = UDim2.new(0.27, -2, 1, 0)
	kb.Position = UDim2.new(0.73, 2, 0, 0)
	kb.BackgroundColor3 = COL.rowOff
	kb.BackgroundTransparency = 0.42
	kb.Font = Enum.Font.GothamBold
	kb.TextSize = 12
	kb.TextColor3 = Color3.fromRGB(255, 253, 248)
	kb.TextStrokeTransparency = 0.54
	kb.Text = "bind"
	kb.BorderSizePixel = 0
	kb.ZIndex = 6
	kb.Parent = row
	addCorner(kb, 11)
	local kbStroke = addStroke(kb, Color3.fromRGB(255, 255, 255), 0.8)
	kbStroke.Transparency = 0.40
	bindBtns[spec.id] = kb
    bindGlassButtonMotion(kb, 0.42)
	kb.MouseButton1Click:Connect(function()
		if waitingBind == spec.id then
			waitingBind = nil
			kb.Text = CFG.Binds[spec.id] or "bind"
			kb.BackgroundColor3 = COL.rowOff
			return
		end
		waitingBind = spec.id
		kb.Text = "..."
		kb.BackgroundColor3 = COL.onSoft
		kb.TextColor3 = Color3.fromRGB(244, 221, 188)
		kb.TextTransparency = 0
		kb.TextStrokeColor3 = Color3.fromRGB(5, 7, 10)
		kb.TextStrokeTransparency = 0.34
	end)
end

floorBtn.MouseButton1Click:Connect(function()
	CFG.Floor = not CFG.Floor
	floorLockY = nil
	refreshAnyFeature()
	syncUI()
end)
rescanBtn.MouseButton1Click:Connect(function()
	task.spawn(function()
		rebuildFilter()
		installStepHook()
			if CFG.XRay and CFG.XRay > 0 then applyXRay() end
		pcall(rebuildHiddenWalls)
		syncUI()
	end)
end)

ENV.PB_INPUT_CONN = UIS.InputBegan:Connect(function(input, gpe)
	if SESSION ~= ENV.PB_SESSION then return end
	-- keyboard + gamepad
	local isKey = input.UserInputType == Enum.UserInputType.Keyboard
		or input.UserInputType == Enum.UserInputType.Gamepad1
	if not isKey then return end
	local name = input.KeyCode.Name
	if name == "Unknown" or name == "" then return end

	if waitingSliderBind then
		local sid = waitingSliderBind
		waitingSliderBind = nil
		for other, key in pairs(CFG.SliderBinds) do
			if key == name then CFG.SliderBinds[other] = nil end
		end
		CFG.SliderBinds[sid] = name
		rebuildSliderKeys()
		bindDebounce[name] = os.clock()
		syncUI()
		return
	end

	if waitingBind then
		local id = waitingBind
		waitingBind = nil
		for other, key in pairs(CFG.Binds) do
			if key == name then CFG.Binds[other] = nil end
		end
		CFG.Binds[id] = name
		rebuildKeys()
		bindDebounce[name] = os.clock()
		syncUI()
		return
	end
	if gpe then return end

	local now = os.clock()
	if bindDebounce[name] and (now - bindDebounce[name]) < 0.18 then return end

	-- slider bind: +step, with Shift/ButtonL2 = -step
	local sid = sliderKeyToId[name]
	if sid then
		bindDebounce[name] = now
		local spec = nil
		for _, s in ipairs(SLIDERS) do if s.id == sid then spec = s break end end
		if spec then
			local custom = CFG.BindVal[sid]
			if typeof(custom) ~= "number" then custom = CFG.Pref[spec.field] end
			if sliderHot[sid] ~= true then
				sliderBefore[sid] = CFG[spec.field]
				sliderHot[sid] = true
				writeLive(sid, custom)
			else
				sliderHot[sid] = false
				writeLive(sid, sliderBefore[sid] ~= nil and sliderBefore[sid] or spec.base)
			end
			syncUI()
		end
		return
	end

	local id = keyToId[name]
	if not id then return end
	bindDebounce[name] = now
	toggleFlag(id)
end)

local function onChar(char)
	if not char then return end
	hardUnlock()
	if restoreStopCharacter then pcall(restoreStopCharacter) end
	spawnUnlockUntil = os.clock() + 0.5
	floorLockY = nil
	jumpArmed = true
	prevOnGround = true
	task.defer(rebuildFilter)
end
if LP.Character then onChar(LP.Character) end
LP.CharacterAdded:Connect(onChar)
Players.PlayerAdded:Connect(function() task.spawn(rebuildFilter) end)
Players.PlayerRemoving:Connect(function() task.spawn(rebuildFilter) end)

task.spawn(function()
	task.wait(0.2)
	if SESSION ~= ENV.PB_SESSION then return end
	for _, t in ipairs(TOGGLES) do CFG.On[t.id] = false end
	CFG.Floor = false
	CFG.XRay = 0
	hardUnlock()
	spawnUnlockUntil = os.clock() + 0.5
	floorPart.CanCollide = false
	refreshAnyFeature()
	forceWriteNoclip()
	rebuildFilter()
	installStepHook()
	pcall(rebuildHiddenWalls)
	syncUI()
end)

RunService.Heartbeat:Connect(function()
	if SESSION ~= ENV.PB_SESSION then return end
	installMoveKeyBlock()
    if not moveSpoofDone then pcall(installMoveSpoof) end
	if not moveHookState.ddStep then pcall(installDDMoveInputHook) end
	if wantMoveBlock() then hardLockRoot() end
	if CFG.On.autostop and not wantClientNoSpread() then
		pcall(warmGameNoSpreadController)
	end
	pcall(updateGameNoSpreadForState)
	if not anyFeatureOn then
        -- Attribute OFF writes are queued by writeFlags(true). Flush them even
        -- when the last feature has just been disabled; otherwise this early
        -- return leaves FriendlyFire/Visualizer/Minify stuck at their old value.
        flushAttrQueue()
		if not hooked then installStepHook() end
		if LP:GetAttribute("AdminNoclip") == true then forceWriteNoclip() end
		if CFG.Floor or CFG.On.fallmap then
			updateFloor()
		end
		if os.clock() % 4 < 0.05 then
			tickLive()
			syncUI()
		end
		return
	end
	writeFlags(false)
	flushAttrQueue()
	updateFloor()
	if not wantNoclip() and LP:GetAttribute("AdminNoclip") == true then forceWriteNoclip() end
	if isStopping() and not CFG.On.forcestop then
		if not autoStopActive and os.clock() >= stopHoldUntil then
			noTargetFrames += 1
			if noTargetFrames > 6 then hardUnlock() end
		else
			noTargetFrames = 0
		end
	else
		noTargetFrames = 0
	end
	if CFG.XRay and CFG.XRay > 0 then maybeRefreshXRay() end
	do
		local __now = os.clock()
		if __now - (lastHiddenRebuild or 0) > 10 then
			lastHiddenRebuild = __now
			pcall(rebuildHiddenWalls)
		end
	end
	if os.clock() % 3 < 0.05 then
		tickLive()
		syncUI()
	end
end)

pcall(function()
	RunService:BindToRenderStep("PB_AUTOSTOP", Enum.RenderPriority.Last.Value + 10, function()
		if SESSION ~= ENV.PB_SESSION then return end
        if not CFG.On.autostop and not CFG.On.forcestop then
            autoStopActive = false
            stopHoldUntil = 0
            CFG.AutoStopPhase = "idle"
            autoStopTargetLatched = false
            autoStopLastTargetAt = 0
            stopReleaseUntil = 0
            syncStopSpread()
            return
        end
		currentFrame += 1
		if os.clock() < spawnUnlockUntil then
            autoStopActive = false
            stopHoldUntil = 0
            CFG.AutoStopPhase = "idle"
            autoStopTargetLatched = false
            autoStopLastTargetAt = 0
            syncStopSpread()
			return
		end
		local wasStop = isStopping()
		if CFG.On.autostop then
			local saw = hasTargetableEnemyCached()
			updateAutoStopTargetState(saw)
        else
            autoStopActive = false
            stopHoldUntil = 0
            autoStopTargetLatched = false
            autoStopLastTargetAt = 0
            CFG.AutoStopPhase = CFG.On.forcestop and "force" or "idle"
            if not CFG.On.forcestop then stopReleaseUntil = 0 end
        end
        -- Keep the weapon fire-path flag synchronized with Auto Stop state.
		if wasStop ~= isStopping() then
			syncStopSpread()
		elseif isStopping() then
			-- keep client fire-path NoSpread applied throughout the stop window
			syncStopSpread()
		end
	end)
end)

pcall(function()
	-- Run after Roblox's normal character/control render callbacks.
	RunService:BindToRenderStep("PB_LOCK", Enum.RenderPriority.Last.Value + 50, function()
		if SESSION ~= ENV.PB_SESSION then return end
		syncMoveKeySuppression()
		if wantMoveBlock() then hardLockRoot() end
	end)
end)


ENV.PB_BHOP_CLEAN = function()
    -- Hard-disable every feature before invalidating this session. This is
    -- important because hookfunction wrappers cannot be physically unhooked.
    for id in pairs(CFG.On) do CFG.On[id] = false end
    CFG.Floor = false
    pendingCustomJumpUndo = false
    pendingCustomBhopUndo = false
    pendingCustomSpeedReset = false
    customJumpBoostDeltaY = 0
    customBhopBoostDelta = Vector3.zero
    jumpBoosted = false
	-- Restore the server-replicated NoSpread value before disconnecting.
	CFG.On.nospread = false
	pcall(releaseGameNoSpread, true)
	-- Restore values temporarily zeroed by Auto Stop before disconnecting its loop.
	CFG.On.autostop = false
	CFG.On.forcestop = false
    autoStopActive = false
    stopHoldUntil = 0
    CFG.AutoStopPhase = "idle"
    autoStopTargetLatched = false
	autoStopLastTargetAt = 0
	stopReleaseUntil = 0
	stopEngaged = false
	pcall(syncMoveKeySuppression)
	pcall(syncStopSpread)
	if restoreStopCharacter then pcall(restoreStopCharacter) end
	if ENV.PB_SESSION == SESSION then ENV.PB_SESSION += 1 end
	pcall(function()
		for _, tw in ipairs(glassFxTweens) do tw:Cancel() end
	end)
	pcall(function()
		CAS:UnbindAction(MOVE_SINK_ACTION)
		moveSinkBound = false
	end)
	pcall(function()
		if ENV.PB_INPUT_CONN then
			ENV.PB_INPUT_CONN:Disconnect()
			ENV.PB_INPUT_CONN = nil
		end
		if ENV.PB_MOVE_BEGIN_CONN then ENV.PB_MOVE_BEGIN_CONN:Disconnect(); ENV.PB_MOVE_BEGIN_CONN = nil end
		if ENV.PB_MOVE_END_CONN then ENV.PB_MOVE_END_CONN:Disconnect(); ENV.PB_MOVE_END_CONN = nil end
	end)
	pcall(function() RunService:UnbindFromRenderStep("PB_AUTOSTOP") end)
pcall(function() RunService:UnbindFromRenderStep("PB_LOCK") end)
	pcall(function() if sweepTween then sweepTween:Cancel() end end)
	pcall(function()
        LP:SetAttribute("AdminNoclip", false)
        LP:SetAttribute("FriendlyFire", false)
        LP:SetAttribute("ServerVisualizers", false)
        LP:SetAttribute("AdminMinify", false)
    end)
	CFG.XRay = 0
	pcall(applyXRay)
	hiddenWalls = {}
	if floorPart then
		pcall(function() floorPart:Destroy() end)
		floorPart = nil
	end
	if viewportConn then pcall(function() viewportConn:Disconnect() end); viewportConn = nil end
    if ENV.PB_UI_DRAG_CONN then
        pcall(function() ENV.PB_UI_DRAG_CONN:Disconnect() end)
        ENV.PB_UI_DRAG_CONN = nil
    end
	if gui then
		pcall(function() gui:Destroy() end)
		gui = nil
	end
end

local drag, d0, p0, dragTouch
local dragTargetPosition
local dragRenderConnection
local dragVisualScale = uiMotionScale
local dragStrokeTween
local function beginDrag(i)
    drag, d0, p0 = true, i.Position, shell.Position
    dragTargetPosition = shell.Position
    dragTouch = i
    if dragStrokeTween then dragStrokeTween:Cancel() end
    TweenService:Create(dragVisualScale,
        TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        { Scale = 0.992 }
    ):Play()
    if dragRenderConnection then dragRenderConnection:Disconnect() end
    dragRenderConnection = RunService.RenderStepped:Connect(function(dt)
        if not drag or not dragTargetPosition or not shell.Parent then return end
        local current = shell.Position
        local alpha = 1 - math.exp(-34 * math.max(dt, 0))
        shell.Position = UDim2.new(
            current.X.Scale + (dragTargetPosition.X.Scale - current.X.Scale) * alpha,
            current.X.Offset + (dragTargetPosition.X.Offset - current.X.Offset) * alpha,
            current.Y.Scale + (dragTargetPosition.Y.Scale - current.Y.Scale) * alpha,
            current.Y.Offset + (dragTargetPosition.Y.Offset - current.Y.Offset) * alpha
        )
    end)
    ENV.PB_UI_DRAG_CONN = dragRenderConnection
end
local function endDrag(i)
    if i == dragTouch or i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
        drag = false
        dragTouch = nil
        if dragRenderConnection then
            dragRenderConnection:Disconnect()
            dragRenderConnection = nil
            ENV.PB_UI_DRAG_CONN = nil
        end
        if dragTargetPosition then shell.Position = dragTargetPosition end
        dragTargetPosition = nil
        if dragStrokeTween then dragStrokeTween:Cancel() end
        dragStrokeTween = TweenService:Create(dragVisualScale,
            TweenInfo.new(0.24, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out),
            { Scale = 1 }
        )
        dragStrokeTween:Play()
    end
end
title.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1
		or i.UserInputType == Enum.UserInputType.Touch then
		beginDrag(i)
	end
end)
titleBar.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1
		or i.UserInputType == Enum.UserInputType.Touch then
		beginDrag(i)
	end
end)
UIS.InputEnded:Connect(function(i)
	if SESSION ~= ENV.PB_SESSION then return end
	endDrag(i)
end)
UIS.InputChanged:Connect(function(i)
	if SESSION ~= ENV.PB_SESSION then return end
	if not drag then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement
		or i.UserInputType == Enum.UserInputType.Touch then
		local d = i.Position - d0
        dragTargetPosition = UDim2.new(p0.X.Scale, p0.X.Offset + d.X, p0.Y.Scale, p0.Y.Offset + d.Y)
	end
end)

-- floating reopen bubble — glossy black disc, accent ring, ???
local bubble = Instance.new("TextButton")
bubble.Name = "OpenBubble"
bubble.Size = UDim2.fromOffset(58, 58)
bubble.Position = UDim2.new(0.02, 12, IS_MOBILE and 0.08 or 0.05, 12)
bubble.BackgroundColor3 = Color3.fromRGB(48, 47, 44)
bubble.Text = ""
bubble.BorderSizePixel = 0
bubble.Visible = false
bubble.ZIndex = 20
bubble.AutoButtonColor = false
bubble.Parent = gui
addCorner(bubble, 32)
local bubbleStroke = Instance.new("UIStroke")
bubbleStroke.Color = COL.accent
bubbleStroke.Thickness = 1.8
bubbleStroke.Transparency = 0.05
bubbleStroke.Parent = bubble
bindGlassButtonMotion(bubble, 0.20)
addGrad(bubble, Color3.fromRGB(40, 40, 44), Color3.fromRGB(6, 6, 8), 120)
addGloss(bubble, 0.45)
local bubbleLbl = Instance.new("TextLabel")
bubbleLbl.Size = UDim2.fromScale(1, 1)
bubbleLbl.BackgroundTransparency = 1
bubbleLbl.Text = "PB"
bubbleLbl.Font = Enum.Font.GothamBlack
bubbleLbl.TextSize = 17
bubbleLbl.TextColor3 = COL.accent
bubbleLbl.ZIndex = 22
bubbleLbl.Parent = bubble
-- soft outer glow ring
local bubbleGlow = Instance.new("Frame")
bubbleGlow.Size = UDim2.fromOffset(70, 70)
bubbleGlow.Position = UDim2.fromOffset(-6, -6)
bubbleGlow.BackgroundColor3 = COL.accent
bubbleGlow.BackgroundTransparency = 0.85
bubbleGlow.BorderSizePixel = 0
bubbleGlow.ZIndex = 19
bubbleGlow.Parent = bubble
addCorner(bubbleGlow, 38)

local menuTransitionToken = 0
local menuScaleTween
local menuFadeTween
local function setMenuOpen(open)
    menuOpen = open
    menuTransitionToken += 1
    local myToken = menuTransitionToken
    if menuScaleTween then menuScaleTween:Cancel() end
    if menuFadeTween then menuFadeTween:Cancel() end
    if open then
        shell.Visible = true
        bubble.Visible = false
        scroll.Visible = true
        main.Size = UDim2.fromOffset(UI_W, UI_H)
        shell.Size = UDim2.fromOffset(UI_W + 20, UI_H + 20)
        minBtn.Text = "—"
        uiMotionScale.Scale = 0.965
        main.BackgroundTransparency = math.min(0.82, GLASS_MAIN_OPACITY + 0.18)
        menuScaleTween = TweenService:Create(uiMotionScale,
            TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            { Scale = 1 }
        )
        menuFadeTween = TweenService:Create(main,
            TweenInfo.new(0.24, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            { BackgroundTransparency = GLASS_MAIN_OPACITY }
        )
        menuScaleTween:Play()
        menuFadeTween:Play()
    else
        bubble.Visible = true
        scroll.Visible = false
        menuScaleTween = TweenService:Create(uiMotionScale,
            TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            { Scale = 0.94 }
        )
        menuFadeTween = TweenService:Create(main,
            TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
            { BackgroundTransparency = math.min(0.9, GLASS_MAIN_OPACITY + 0.3) }
        )
        menuScaleTween:Play()
        menuFadeTween:Play()
        task.delay(0.18, function()
            if menuTransitionToken == myToken and not menuOpen and shell and shell.Parent then
                shell.Visible = false
                uiMotionScale.Scale = 1
                main.BackgroundTransparency = GLASS_MAIN_OPACITY
            end
        end)
    end
end

minBtn.MouseButton1Click:Connect(function()
	local ap = shell.AbsolutePosition
	bubble.Position = UDim2.fromOffset(ap.X + 12, ap.Y + 12)
	setMenuOpen(false)
end)

-- bubble drag + click-to-open (no open if dragged)
local bDrag, bD0, bP0, bMoved, bTouch
bubble.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1
		or i.UserInputType == Enum.UserInputType.Touch then
		bDrag, bD0, bP0, bMoved, bTouch = true, i.Position, bubble.Position, false, i
	end
end)
UIS.InputChanged:Connect(function(i)
	if not bDrag then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement
		or i.UserInputType == Enum.UserInputType.Touch then
		local d = i.Position - bD0
		if d.Magnitude > 6 then bMoved = true end
		bubble.Position = UDim2.new(bP0.X.Scale, bP0.X.Offset + d.X, bP0.Y.Scale, bP0.Y.Offset + d.Y)
	end
end)
UIS.InputEnded:Connect(function(i)
	if not bDrag then return end
	if i == bTouch or i.UserInputType == Enum.UserInputType.MouseButton1
		or i.UserInputType == Enum.UserInputType.Touch then
		local wasMoved = bMoved
		bDrag, bTouch = false, nil
		if not wasMoved then
			local ap = bubble.AbsolutePosition
			shell.Position = UDim2.fromOffset(math.max(0, ap.X - 12), math.max(0, ap.Y - 12))
			setMenuOpen(true)
		end
	end
end)

-- theme chips
local themeRow = Instance.new("Frame")
themeRow.Size = UDim2.new(1, 0, 0, 28)
themeRow.BackgroundTransparency = 1
themeRow.LayoutOrder = 0
themeRow.ZIndex = 4
themeRow.Parent = settingsScroll
local themeLay = Instance.new("UIListLayout")
themeLay.FillDirection = Enum.FillDirection.Horizontal
themeLay.Padding = UDim.new(0, 4)
themeLay.VerticalAlignment = Enum.VerticalAlignment.Center
themeLay.Parent = themeRow

local customPrimaryHex = nil
local customBaseHex = nil

local function applyTheme(name)
	local t = THEMES[name]
	if not t then return end
	themeName = name
	for k, v in pairs(t) do COL[k] = v end
	if customPrimaryHex then
		COL.accent = customPrimaryHex
		COL.on = customPrimaryHex
		COL.gold = customPrimaryHex:Lerp(Color3.new(1, 1, 1), 0.22)
	end
	if customBaseHex then
		COL.bg = customBaseHex
		COL.bg2 = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.14)
		COL.g1 = customBaseHex:Lerp(Color3.new(0, 0, 0), 0.72)
		COL.title1 = COL.g1
		COL.row = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.10)
		COL.rowOff = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.16)
	end
	patternA = COL.accent
	patternB = COL.gold
	for _, deco in ipairs(patternRoot:GetDescendants()) do
		if deco:IsA("UIStroke") then
			if deco.Parent and deco.Parent.Name:match("Inner") then deco.Color = patternB else deco.Color = patternA end
		elseif deco:IsA("Frame") then
            if deco.Name == "LiquidBloom" or deco.Name:match("^Topo")
                or deco.Name:match("^CircuitTrace") or deco.Name:match("^CenterSpineLeft")
                or deco.Name:match("^HexPrism") or deco.Name:match("^SouthEastTicks")
                or deco.Name:match("^NorthWestTicks") then
                deco.BackgroundColor3 = patternA
            elseif deco.Name:match("Node") or deco.Name:match("Satellite")
                or deco.Name:match("GlassDot") or deco.Name:match("GlassDiamond") then
                deco.BackgroundColor3 = patternB
            end
		end
	end
	main.BackgroundColor3 = COL.bg
	main.BackgroundTransparency = GLASS_MAIN_OPACITY
	if mainGrad then
		mainGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, COL.g0),
			ColorSequenceKeypoint.new(1, COL.g1),
		})
		mainGrad.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.38),
			NumberSequenceKeypoint.new(0.48, 0.52),
			NumberSequenceKeypoint.new(1, 0.66),
		})
	end
	if mainStroke then
		mainStroke.Color = COL.accent
		mainStroke.Transparency = 0.12
		mainStroke.Thickness = 1.1
	end
	if innerRimStroke then innerRimStroke.Color = COL.accent end
	titleBar.BackgroundColor3 = COL.bg2
	if titleGrad then
		titleGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, COL.title0),
			ColorSequenceKeypoint.new(1, COL.title1),
		})
	end
	local titleTextGradient = title:FindFirstChildOfClass("UIGradient")
	if titleTextGradient then titleTextGradient.Color = ColorSequence.new(COL.text, COL.accent) end
	title.TextColor3 = COL.text
	subTitle.TextColor3 = COL.muted
	brandDot.BackgroundColor3 = COL.accent
	minBtn.BackgroundColor3 = COL.onSoft
	minBtn.TextColor3 = Color3.fromRGB(250, 231, 202)
	for index, panel in ipairs({ panelLeft, panelRight }) do
		panel.BackgroundColor3 = COL.bg
		panel.BackgroundTransparency = GLASS_PANEL_OPACITY
		local st = panel:FindFirstChildOfClass("UIStroke")
		if st then st.Color = COL.accent; st.Transparency = 0.16; st.Thickness = 1 end
		local pg = panelGradients[index]
		if pg then
			pg.Color = ColorSequence.new(COL.g0, COL.bg)
			pg.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.48),
				NumberSequenceKeypoint.new(0.48, 0.64),
				NumberSequenceKeypoint.new(1, 0.78),
			})
		end
	end
	if titleStroke then titleStroke.Color = COL.accent end
	scroll.ScrollBarImageColor3 = COL.accent
	settingsScroll.ScrollBarImageColor3 = COL.accent
	bubbleStroke.Color = COL.accent
	bubbleLbl.TextColor3 = COL.accent
	bubbleGlow.BackgroundColor3 = COL.accent
	pcall(function()
		paint(floorBtn, CFG.Floor == true)
		paint(rescanBtn, false)
		if sep1 then
			sep1.TextColor3 = COL.muted
			paint(sep1, false)
		end
		for id, b in pairs(flagBtns) do
			paint(b, CFG.On[id] == true)
		end
		for id, kb in pairs(bindBtns) do
			kb.BackgroundColor3 = COL.rowOff
			kb.TextColor3 = Color3.fromRGB(244, 221, 188)
			kb.TextTransparency = 0
			kb.TextStrokeColor3 = Color3.fromRGB(5, 7, 10)
			kb.TextStrokeTransparency = 0.34
			local st = kb:FindFirstChildOfClass("UIStroke")
			if st then st.Color = Color3.fromRGB(255, 255, 255) end
		end
		for _, child in ipairs(settingsScroll:GetChildren()) do
			if child.Name == "SliderRow" then
				child.BackgroundColor3 = COL.row
				local g = child:FindFirstChildOfClass("UIGradient")
				if g then g.Color = ColorSequence.new(COL.row, COL.bg) end
				local st = child:FindFirstChildOfClass("UIStroke")
				if st then st.Color = Color3.fromRGB(255, 255, 255) end
			end
		end
		for _, child in ipairs(themeRow:GetChildren()) do
			if child:IsA("TextButton") then
				local st = child:FindFirstChildOfClass("UIStroke")
				if st then
					st.Color = COL.accent
					st.Transparency = (child.Name == name) and 0.05 or 0.58
					st.Thickness = (child.Name == name) and 1.5 or 0.9
				end
			end
		end
		if syncUI then syncUI() end
		if paintHud then paintHud() end
	end)
end

local themeOrder = { "obsidian", "lime", "pearl", "graphite", "stone" }
local themeColors = {
	obsidian = Color3.fromRGB(57, 47, 37),
	lime = Color3.fromRGB(164, 213, 82),
	pearl = Color3.fromRGB(84, 79, 69),
	graphite = Color3.fromRGB(37, 54, 59),
	stone = Color3.fromRGB(74, 49, 32),
}
for i, name in ipairs(themeOrder) do
	local chip = Instance.new("TextButton")
	chip.Name = name
	chip.Size = UDim2.fromOffset(IS_MOBILE and 55 or 70, 24)
	chip.BackgroundColor3 = themeColors[name]
	chip.BackgroundTransparency = 0.14
	chip.Text = string.upper(name)
	chip.TextColor3 = Color3.fromRGB(250, 231, 202)
	chip.Font = Enum.Font.GothamBold
	chip.TextSize = 9
	chip.AutoButtonColor = false
	chip.BorderSizePixel = 0
	chip.LayoutOrder = i
	chip.ZIndex = 5
	chip.Parent = themeRow
	addCorner(chip, 12)
	addStroke(chip, Color3.fromRGB(255, 255, 255), 0.9)
    bindGlassButtonMotion(chip, 0.14)
	chip.MouseButton1Click:Connect(function()
		applyTheme(name)
	end)
end
-- Custom color controls: enter any RGB hex value (e.g. #A6FF4D).
-- Primary controls accents/highlights; Base controls the glass/background.

local function parseHexColor(value)
    if typeof(value) ~= "string" then return nil end
    local hex = value:gsub("#", ""):gsub("%s", "")
    if #hex ~= 6 or not hex:match("^%x%x%x%x%x%x$") then return nil end
    local ok, color = pcall(function() return Color3.fromHex(hex) end)
    return ok and color or nil
end

local function applyCustomPalette()
    if customPrimaryHex then
        COL.accent = customPrimaryHex
        COL.on = customPrimaryHex
        COL.gold = customPrimaryHex:Lerp(Color3.new(1, 1, 1), 0.22)
    end
    if customBaseHex then
        COL.bg = customBaseHex
        COL.bg2 = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.14)
        COL.g1 = customBaseHex:Lerp(Color3.new(0, 0, 0), 0.72)
        COL.title1 = COL.g1
        COL.row = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.10)
        COL.rowOff = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.16)
    end
    -- Re-run the normal full theme painter so every widget receives the palette.
    applyTheme(themeName)
end

local function addHexSetting(labelText, placeholder, order, initial)
    local wrap = Instance.new("Frame")
    wrap.Name = "CustomColor_" .. labelText
    wrap.Size = UDim2.new(1, 0, 0, 38)
    wrap.BackgroundTransparency = 1
    wrap.LayoutOrder = order
    wrap.ZIndex = 5
    wrap.Parent = settingsScroll

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.42, -4, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = COL.text
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 6
    label.Parent = wrap

    local input = Instance.new("TextBox")
    input.Size = UDim2.new(0.58, -4, 0, 30)
    input.Position = UDim2.new(0.42, 4, 0.5, -15)
    input.BackgroundColor3 = COL.rowOff
    input.BackgroundTransparency = 0.18
    input.BorderSizePixel = 0
    input.Text = initial
    input.PlaceholderText = placeholder
    input.PlaceholderColor3 = COL.muted
    input.TextColor3 = COL.text
    input.Font = Enum.Font.GothamBold
    input.TextSize = 12
    input.ClearTextOnFocus = false
    input.ZIndex = 6
    input.Parent = wrap
    addCorner(input, 8)
    addStroke(input, COL.accent, 0.8)

    input.FocusLost:Connect(function()
        local color = parseHexColor(input.Text)
        if not color then
            input.Text = initial
            return
        end
        if labelText == "Primary color" then
            customPrimaryHex = color
        else
            customBaseHex = color
        end
        applyCustomPalette()
    end)
    return wrap
end

addHexSetting("Primary color", "#A6FF4D", 1, "#D8FF8F")
addHexSetting("Base color", "#101510", 2, "#0A0F07")

-- push floor button order so themes stay on top
floorBtn.LayoutOrder = 50

-- floating mobile quick toggles (always reachable with thumb)
local hud = Instance.new("Frame")
hud.Name = "MobileHUD"
hud.Size = UDim2.fromOffset(IS_MOBILE and 118 or 100, IS_MOBILE and 160 or 0)
hud.Position = UDim2.new(1, IS_MOBILE and -122 or -110, 0.42, 0)
hud.ZIndex = 100
hud.BackgroundTransparency = 1
hud.Visible = IS_MOBILE
hud.Parent = gui

local function hudBtn(text, y, color)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(IS_MOBILE and 110 or 96, IS_MOBILE and 44 or 36)
	b.Position = UDim2.fromOffset(0, y)
	b.BackgroundColor3 = color
	b.BackgroundTransparency = 0.20
	b.Text = text
	b.TextColor3 = Color3.fromRGB(250, 231, 202)
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = IS_MOBILE and 14 or 12
	b.BorderSizePixel = 0
	b.Parent = hud
	addCorner(b, 13)
	addStroke(b, Color3.fromRGB(255, 255, 255), 0.9)
	return b
end

local hudAS = hudBtn("AutoStop", 0, COL.rowOff)
local hudFS = hudBtn("ForceStop", 52, COL.rowOff)
local hudMenu = hudBtn("Menu", 104, COL.onSoft)

paintHud = function()
	hudAS.BackgroundColor3 = CFG.On.autostop and COL.on or COL.rowOff
	hudFS.BackgroundColor3 = CFG.On.forcestop and COL.on or COL.rowOff
	hudAS.Text = CFG.On.autostop and "AS ON" or "AutoStop"
	hudFS.Text = CFG.On.forcestop and "FORCE" or "ForceStop"
end

hudAS.MouseButton1Click:Connect(function()
	toggleFlag("autostop")
	paintHud()
end)
hudFS.MouseButton1Click:Connect(function()
	toggleFlag("forcestop")
	paintHud()
end)
hudMenu.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)

-- keep HUD colors in sync
local oldSync = syncUI
syncUI = function()
	oldSync()
	pcall(paintHud)
end

refreshAnyFeature()
syncUI()

-- Hard legibility guard for feature toggles: white text must not inherit a dark/faded gradient.
for _, toggleButton in pairs(flagBtns) do
	if toggleButton and toggleButton.Parent then
		toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		toggleButton.TextTransparency = 0
		toggleButton.TextStrokeColor3 = Color3.fromRGB(3, 5, 8)
		toggleButton.TextStrokeTransparency = 0.20
		local textGradient = toggleButton:FindFirstChildOfClass("UIGradient")
		if textGradient then textGradient:Destroy() end
	end
end

-- Final legibility pass, after the first syncUI repaint.
-- Keep the decorative watermark faint; all functional labels get opaque text and a soft dark keyline.
do
	for _, textObject in ipairs(gui:GetDescendants()) do
		if textObject:IsA("TextLabel") or textObject:IsA("TextButton") or textObject:IsA("TextBox") then
			if textObject.Name ~= "GlassWatermark" then
				textObject.TextTransparency = 0
				textObject.TextStrokeColor3 = Color3.fromRGB(8, 10, 14)
				if textObject.TextStrokeTransparency > 0.54 then
					textObject.TextStrokeTransparency = 0.54
				end
			end
		end
	end
end
print("[PB] V34 Liquid Glass UI / contour engraving / animated toggles / spring drag / glass transitions / mobile layout")
end -- buildGUI

buildGUI()
