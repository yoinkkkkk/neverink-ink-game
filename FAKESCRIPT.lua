AQUELIS MOVEMENT PACKET TRACE V5
PlaceId=122764594952227
Player=ink_lov2


========== MODULE ev.dd.u ==========
PATH=ReplicatedStorage.SharedEngine.ev.dd.u
BYTES=22329
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.ev.dd.u
-- Decompile time: 19.46 ms

local Parent = script.Parent.Parent
local v1 = require(Parent:WaitForChild("ef"))
local u16 = require(Parent:WaitForChild("el"))
local u27 = require((Parent:WaitForChild("dp")):WaitForChild("bm"))
local u38 = require((Parent:WaitForChild("dp")):WaitForChild("cl"))
local u49 = require((Parent:WaitForChild("s")):WaitForChild("fa"))
local v2 = {}
local TICK_RATE = v1.TICK_RATE
local FIXED_DT = v1.FIXED_DT
local HISTORY_SIZE = v1.HISTORY_SIZE
local HARD_SNAP_THRESHOLD = v1.HARD_SNAP_THRESHOLD
local MAX_CMD_PACKET = v1.MAX_CMD_PACKET
local FAKELAG_UI_MAX = v1.FAKELAG_UI_MAX
local FLAG_MOVING = v1.FLAG_MOVING
local FLAG_JUMP = v1.FLAG_JUMP
local FLAG_CROUCH = v1.FLAG_CROUCH
local FLAG_DT_CHARGE = v1.FLAG_DT_CHARGE
local FLAG_DT_RELEASE = v1.FLAG_DT_RELEASE
local FLAG_HAS_PITCH = v1.FLAG_HAS_PITCH
local FLAG_SHIFT = v1.FLAG_SHIFT
local FLAG_AUTOSTOP_AIR = v1.FLAG_AUTOSTOP_AIR
local TAG_RECOVERY_RATE = v1.TAG_RECOVERY_RATE
local MOLOTOV_TAG_CAP = v1.MOLOTOV_TAG_CAP
local u69 = v1.MOLOTOV_MAX_SPEED * v1.MOLOTOV_MAX_SPEED
local u70 = false
local u71 = 0
local u72 = 0
local u73 = 0
local u74 = 1
local u75 = 0
local u76 = 1
local u77 = 0.05
local u78 = 0.05
local u79 = false
local SPAWN_POS = v1.SPAWN_POS
local SPAWN_POS_2 = v1.SPAWN_POS
local u82 = Vector3.new(0, 0, 0)
local u83 = false
local u84 = false
local u85 = false
local u86 = Vector3.new(0, 0, 0)
local u87 = 0
local u88 = 0
local u89 = 0
local u90 = Vector3.new(0, 0, 0)
local u91 = 0
local u92 = 1
local AUTO_BHOP = v1.AUTO_BHOP
local WIDE_STRAFING = v1.WIDE_STRAFING
local FAST_STOP = v1.FAST_STOP
local FAST_STOP_IN_AIR = v1.FAST_STOP_IN_AIR
local FAST_LADDER = v1.FAST_LADDER
local u98 = 0
local u99 = 0
local u100 = false
local u103 = u38.CreateState()
local u107 = table.create(HISTORY_SIZE)
local u112 = table.create(MAX_CMD_PACKET, 0)
local u117 = table.create(MAX_CMD_PACKET, 0)
local u122 = table.create(MAX_CMD_PACKET, 0)
local u123 = {
    tick = 0,
    vel = Vector3.new(0, 0, 0),
    onGround = false,
    crouching = false,
    duckAmount = 0,
    climbing = false,
    ladderNormal = Vector3.new(0, 0, 0),
    didTeleport = false,
    didJump = false,
    didLand = false,
    dtCharged = 0,
    dtIsCharging = false,
    tagPenalty = 1,
    animCode = 0,
}
u123.pos = v1.SPAWN_POS
u123.dtTarget = u38.GetEffectiveTicks()

local function xU(a1, a2) -- Line: 4
    return (a1 - a2 + 32768) % 65536 - 32768
end

local function xK(a1) -- Line: 4; upvalues: HISTORY_SIZE (val)
    return a1 % HISTORY_SIZE + 1
end

local function xy(a1, a2, a3, a4) -- Line: 4
    if a3 then
        return 3
    end

    if not a1 then
        return 2
    end

    if a2 then
        return 1
    end

    if 0.25 < a4.X * a4.X + a4.Z * a4.Z then
        return 4
    end

    return 0
end

function v2.IsInitialized() -- Line: 4; upvalues: u70 (ref)
    return u70
end

function v2.GetSlotId() -- Line: 4; upvalues: u71 (ref)
    return u71
end

function v2.SetSlotId(a1) -- Line: 4; upvalues: u71 (ref)
    u71 = a1
end

function v2.GetLastDirAngle() -- Line: 4; upvalues: u91 (ref)
    return u91
end

function v2.GetPos() -- Line: 4; upvalues: SPAWN_POS_2 (ref)
    return SPAWN_POS_2
end

function v2.GetVel() -- Line: 4; upvalues: u82 (ref)
    return u82
end

function v2.IsOnGround() -- Line: 4; upvalues: u83 (ref)
    return u83
end

function v2.IsCrouching() -- Line: 4; upvalues: u84 (ref)
    return u84
end

function v2.GetDuckAmount() -- Line: 4; upvalues: u89 (ref)
    return u89
end

function v2.IsClimbing() -- Line: 4; upvalues: u85 (ref)
    return u85
end

function v2.GetLadderNormal() -- Line: 4; upvalues: u86 (ref)
    return u86
end

function v2.GetClientTick() -- Line: 4; upvalues: u72 (ref)
    return u72
end

function v2.GetLastAckTick() -- Line: 4; upvalues: u73 (ref)
    return u73
end

function v2.GetTargetLead() -- Line: 4; upvalues: u74 (ref)
    return u74
end

function v2.GetTagPenalty() -- Line: 4; upvalues: u92 (ref)
    return u92
end

function v2.ApplyDamageTag(a1) -- Line: 4; upvalues: u92 (ref)
    u92 = math.min(u92, (math.clamp(a1, 0.1, 1)))
end

function v2.GetStats() -- Line: 4; upvalues: u82 (ref), u72 (ref), u73 (ref), u74 (ref), SPAWN_POS_2 (ref)
    local v1 = math.sqrt(u82.X * u82.X + u82.Z * u82.Z)
    return u72, u73, u74, v1, SPAWN_POS_2
end

function v2.GetMeasuredPingMs() -- Line: 4; upvalues: u77 (ref)
    return u77 * 1000
end

function v2.SetMovementOptions(a1, a2, a3, a4, a5)
    -- Line: 4
    -- upvalues: AUTO_BHOP (ref), WIDE_STRAFING (ref), FAST_STOP (ref), FAST_STOP_IN_AIR (ref), FAST_LADDER (ref)
    AUTO_BHOP = a1
    WIDE_STRAFING = a2
    FAST_STOP = a3
    FAST_STOP_IN_AIR = a4
    FAST_LADDER = a5
end

function v2.SetFakeLagUi(a1) -- Line: 4; upvalues: u98 (ref), FAKELAG_UI_MAX (val), u99 (ref), u27 (val)
    u98 = math.clamp(math.round(a1), 0, FAKELAG_UI_MAX)
    u99 = u27.ToEffectiveTicks(u98)
end

function v2.GetFakeLag() -- Line: 4; upvalues: u98 (ref), u99 (ref)
    return u98, u99
end

function v2.GetDTStats() -- Line: 4; upvalues: u103 (val), u38 (val)
    return u103.chargedTicks, u38.GetEffectiveTicks(), u103.isCharging
end

function v2.ResetDTState() -- Line: 4; upvalues: u103 (val), SPAWN_POS_2 (ref), u100 (ref)
    u103.isCharging = false
    u103.chargedTicks = 0
    u103.cooldownTicks = 0
    u103.savedVel = Vector3.new(0, 0, 0)
    u103.savedOnGround = false
    u103.chargeOrigin = SPAWN_POS_2
    u100 = false
end

function v2.QueueDTRelease() -- Line: 4; upvalues: u103 (val), u38 (val), u100 (ref)
    local chargedTicks = u103.chargedTicks

    if u38.GetEffectiveTicks() <= chargedTicks and not u103.isCharging then
        u100 = true
    end
end

function v2.Init(a1, a2, a3)
    -- Line: 4
    -- upvalues: u71 (ref), u77 (ref), u78 (ref), u79 (ref), u74 (ref), u72 (ref), u75 (ref), u76 (ref), SPAWN_POS (ref)
    -- upvalues: SPAWN_POS_2 (ref), u82 (ref), u83 (ref), u84 (ref), u85 (ref), u86 (ref), u87 (ref), u88 (ref)
    -- upvalues: u89 (ref), u90 (ref), u92 (ref), u100 (ref), u103 (val), HISTORY_SIZE (val), u107 (val), u70 (ref)
    local v1, v2
    u71 = a3
    u77 = 0.05
    u78 = 0.05
    u79 = false
    u74 = 5
    u72 = (math.floor(a2) + 3) % 65536
    u75 = 0
    u76 = 1
    SPAWN_POS = a1
    SPAWN_POS_2 = a1
    u82 = Vector3.new(0, 0, 0)
    u83 = false
    u84 = false
    u85 = false
    u86 = Vector3.new(0, 0, 0)
    u87 = 0
    u88 = 0
    u89 = 0
    u90 = Vector3.new(0, 0, 0)
    u92 = 1
    u100 = false
    u103.isCharging = false
    u103.chargedTicks = 0
    u103.cooldownTicks = 0
    u103.savedVel = Vector3.new(0, 0, 0)
    u103.savedOnGround = false
    u103.chargeOrigin = a1
    local v3 = a1

    for i = 1, HISTORY_SIZE do
        v1 = u107[i]

        if not v1 then
            v2 = {
                tick = -1,
                sentTime = 0,
                moving = false,
                jump = false,
                wantsCrouch = false,
                isShift = false,
                wantCharge = false,
                wantRelease = false,
                hasPitch = false,
                autoStopAir = false,
                dirByte = 0,
                pitchByte = 0,
                speedMult = 1,
                bhopMult = 1,
                inMolotov = false,
                isNoclip = false,
                isFrozen = false,
                vel = Vector3.new(0, 0, 0),
                onGround = false,
                crouching = false,
                duckAmount = 0,
                climbing = false,
                ladderNormal = Vector3.new(0, 0, 0),
                ladderIgnoreJump = 0,
                tagPenalty = 1,
                dtIsCharging = false,
                dtChargedTicks = 0,
                dtCooldownTicks = 0,
                dtSavedVel = Vector3.new(0, 0, 0),
                dtSavedOnGround = false,
                pos = v3,
                dtChargeOrigin = v3,
            }
            u107[i] = v2
        else
            v1.tick = -1
            v1.sentTime = 0
            v1.moving = false
            v1.jump = false
            v1.wantsCrouch = false
            v1.isShift = false
            v1.wantCharge = false
            v1.wantRelease = false
            v1.hasPitch = false
            v1.autoStopAir = false
            v1.dirByte = 0
            v1.pitchByte = 0
            v1.speedMult = 1
            v1.bhopMult = 1
            v1.inMolotov = false
            v1.isNoclip = false
            v1.isFrozen = false
            v1.pos = v3
            v1.vel = Vector3.new(0, 0, 0)
            v1.onGround = false
            v1.crouching = false
            v1.duckAmount = 0
            v1.climbing = false
            v1.ladderNormal = Vector3.new(0, 0, 0)
            v1.ladderIgnoreJump = 0
            v1.tagPenalty = 1
            v1.dtIsCharging = false
            v1.dtChargedTicks = 0
            v1.dtCooldownTicks = 0
            v1.dtSavedVel = Vector3.new(0, 0, 0)
            v1.dtSavedOnGround = false
            v1.dtChargeOrigin = v3
        end
    end

    local v4 = u107[u72 % HISTORY_SIZE + 1]
    v4.tick = u72
    u70 = true
end

function v2.Step(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21)
    -- Line: 4
    -- upvalues: u70 (ref), u75 (ref), u76 (ref), FIXED_DT (val), u72 (ref), u16 (val), u91 (ref), u85 (ref), u49 (val)
    -- upvalues: SPAWN_POS_2 (ref), SPAWN_POS (ref), u88 (ref), u89 (ref), u83 (ref), u82 (ref), u92 (ref)
    -- upvalues: TAG_RECOVERY_RATE (val), MOLOTOV_TAG_CAP (val), u100 (ref), u38 (val), u103 (val), u84 (ref), u86 (ref)
    -- upvalues: u87 (ref), AUTO_BHOP (ref), WIDE_STRAFING (ref), FAST_STOP (ref), FAST_STOP_IN_AIR (ref)
    -- upvalues: FAST_LADDER (ref), u69 (val), u90 (ref), u107 (val), HISTORY_SIZE (val), u123 (val), u73 (ref)
    -- upvalues: MAX_CMD_PACKET (val), FLAG_MOVING (val), FLAG_JUMP (val), FLAG_CROUCH (val), FLAG_SHIFT (val)
    -- upvalues: FLAG_DT_CHARGE (val), FLAG_DT_RELEASE (val), FLAG_HAS_PITCH (val), FLAG_AUTOSTOP_AIR (val), u112 (val)
    -- upvalues: u117 (val), u122 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23,
        v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34

    if not u70 then
        return false
    end

    u75 = u75 + (math.min(a1, 0.1)) * u76
    local v35 = false
    local v36, v37, v38, v39, v40, fakeTwistRad, v41, v42 = a2, a3, a14, a15, a16, a17, a20, a19

    while FIXED_DT <= u75 do
        u75 = u75 - FIXED_DT
        u72 = (u72 + 1) % 65536
        v35 = true
        v6 = if not v36 then 0 else u16.QuantizeDir(v37)
        v7 = if not v36 then 0 else u16.DequantizeDir(v6)

        if v36 then
            u91 = v7
        end

        v8 = u85 or u49.IsNearAnyLadder(SPAWN_POS_2)
        v9 = if not v8 then 0 else u16.QuantizePitch(v14)
        v10 = if not v8 then 0 else u16.DequantizePitch(v9)
        SPAWN_POS = SPAWN_POS_2
        u88 = u89
        v11 = u83
        v12 = u82
        v13 = u92

        if v13 < 1 then
            v13 = math.min(1, v13 + FIXED_DT * TAG_RECOVERY_RATE)
        end

        if v3 then
            v13 = math.min(v13, MOLOTOV_TAG_CAP)
        end

        v15 = v33 * v13
        v16 = u100
        u100 = false
        v17, v18, v19, v20, v21, v22, v23, v24, v26 = u38.StepTick(u103, SPAWN_POS_2, u82, u83, u84, u89, u85, u86, u87, v36, v7, v10, v25, v30, v32, v16, v4, v31, v15, v34, AUTO_BHOP, WIDE_STRAFING, FAST_STOP, FAST_STOP_IN_AIR, FAST_LADDER, v1, v2)

        if v3 then
            v15 = v18.X * v18.X + v18.Z * v18.Z

            if u69 < v15 then
                v10 = math.sqrt(u69 / v15)
                v18 = Vector3.new(v18.X * v10, v18.Y, v18.Z * v10)
            end
        end

        SPAWN_POS_2 = v17
        u82 = v18
        u83 = v19
        u84 = v20
        u89 = v21
        u85 = v22
        u86 = v23
        u87 = v24
        u92 = v13

        if v26 then
            SPAWN_POS = SPAWN_POS_2
            u90 = Vector3.new(0, 0, 0)
        end

        v24 = u107[u72 % HISTORY_SIZE + 1]
        v24.tick = u72
        v24.sentTime = os.clock()
        v24.moving = v36
        v24.jump = v25
        v24.wantsCrouch = v30
        v24.isShift = v31
        v24.wantCharge = v32
        v24.wantRelease = v16
        v24.hasPitch = v8
        v24.autoStopAir = FAST_STOP_IN_AIR
        v24.dirByte = v6
        v24.pitchByte = v9
        v24.speedMult = v33
        v24.bhopMult = v34
        v24.inMolotov = v3
        v24.isNoclip = v2
        v24.isFrozen = v1
        v24.pos = SPAWN_POS_2
        v24.vel = u82
        v24.onGround = u83
        v24.crouching = u84
        v24.duckAmount = u89
        v24.climbing = u85
        v24.ladderNormal = u86
        v24.ladderIgnoreJump = u87
        v24.tagPenalty = u92
        v24.dtIsCharging = u103.isCharging
        v24.dtChargedTicks = u103.chargedTicks
        v24.dtCooldownTicks = u103.cooldownTicks
        v24.dtSavedVel = u103.savedVel
        v24.dtSavedOnGround = u103.savedOnGround
        v24.dtChargeOrigin = u103.chargeOrigin

        if v5 then
            u123.tick = u72
            u123.pos = SPAWN_POS_2
            u123.vel = u82
            u123.onGround = u83
            u123.crouching = u84
            u123.duckAmount = u89
            u123.climbing = u85
            u123.ladderNormal = u86
            u123.didTeleport = v26
            v27 = v11 and not u83 and 0.5 < u82.Y
            v28 = not v11
                and not u83
                    and not u85
                        and not v2 and not v26 and v25 and 12 < u82.Y - v12.Y
            u123.didJump = v27 or v28
            u123.didLand = not v11 and u83 or v28
            u123.dtCharged = u103.chargedTicks
            u123.dtTarget = u38.GetEffectiveTicks()
            u123.dtIsCharging = u103.isCharging
            u123.tagPenalty = u92
            v29 = u82
            u123.animCode = if u85 then
                3
            else
                if not u83 then
                    2
                else
                    if not u84 then
                        if not (0.25 < v29.X * v29.X + v29.Z * v29.Z) then 0 else 4
                    else
                        1
            u123.lookYawRad = v38
            u123.lookPitchRad = v39
            u123.twistRad = v40
            u123.fakeTwistRad = fakeTwistRad

            v5(u123)

            v38 = u123.lookYawRad or v38
            v39 = u123.lookPitchRad or v39
            v40 = u123.twistRad or v40
            fakeTwistRad = u123.fakeTwistRad
        end
    end

    if v35 then
        v9 = (u72 - u73 + 32768) % 65536 - 32768
        v7 = 0

        for i = -(math.clamp(v9, 1, MAX_CMD_PACKET) - 1), 0 do
            v11 = (u72 + i) % 65536
            v12 = u107[v11 % HISTORY_SIZE + 1]

            if v12 and v12.tick == v11 then
                v7 = v7 + 1
                v13 = 0

                if v12.moving then
                    v13 = bit32.bor(v13, FLAG_MOVING)
                end

                if v12.jump then
                    v13 = bit32.bor(v13, FLAG_JUMP)
                end

                if v12.wantsCrouch then
                    v13 = bit32.bor(v13, FLAG_CROUCH)
                end

                if v12.isShift then
                    v13 = bit32.bor(v13, FLAG_SHIFT)
                end

                if v12.wantCharge then
                    v13 = bit32.bor(v13, FLAG_DT_CHARGE)
                end

                if v12.wantRelease then
                    v13 = bit32.bor(v13, FLAG_DT_RELEASE)
                end

                if v12.hasPitch then
                    v13 = bit32.bor(v13, FLAG_HAS_PITCH)
                end

                if v12.autoStopAir then
                    v13 = bit32.bor(v13, FLAG_AUTOSTOP_AIR)
                end

                u112[v7] = v13
                u117[v7] = v12.dirByte
                u122[v7] = v12.pitchByte
            end
        end

        if v7 > 0 then
            v42.FireServer(v42, (u16.PackInputCmd(v41, v7, u72, u112, u117, u122, SPAWN_POS_2, v38, v39, v40, fakeTwistRad)))
        end
    end

    return v35
end

local function xI(a1, a2)
    -- Line: 4
    -- upvalues: u73 (ref), u107 (val), HISTORY_SIZE (val), u79 (ref), u77 (ref), u78 (ref), u74 (ref), TICK_RATE (val)
    -- upvalues: u72 (ref), u76 (ref)
    local v1
    u73 = a1
    local v2 = u107[a1 % HISTORY_SIZE + 1]

    if v2 and v2.tick == a1 and 0 < v2.sentTime then
        v1 = math.clamp(os.clock() - v2.sentTime, 0.001, 1)

        if not u79 then
            u77 = v1
            u78 = v1
            u79 = true
        else
            u77 = u77 * 0.9 + v1 * 0.1
            u78 = u78 * 0.97 + v1 * 0.03
        end
    end

    u74 = math.clamp(math.round((u78 + math.min(a2, 0.03)) * TICK_RATE) + 2, 2, 16)
    v2 = (u72 - a1 + 32768) % 65536 - 32768
    v1 = u74 - v2

    if (math.abs(v1)) <= 2 then
        u76 = 1
        return
    end

    u76 = math.clamp(1 + v1 * 0.008, 0.985, 1.015)
end

function v2.OnAckOnly(a1, a2) -- Line: 4; upvalues: u70 (ref), u73 (ref), xI (val)
    if u70 and a1 ~= u73 then
        xI(a1, a2)
    end
end

function v2.OnSnapshot(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 4
    -- upvalues: u70 (ref), u73 (ref), xI (val), u107 (val), HISTORY_SIZE (val), SPAWN_POS (ref), SPAWN_POS_2 (ref)
    -- upvalues: u82 (ref), u83 (ref), u84 (ref), u85 (ref), u86 (ref), u87 (ref), u88 (ref), u89 (ref), u92 (ref)
    -- upvalues: u90 (ref), u72 (ref), u74 (ref), u103 (val), FIXED_DT (val), TAG_RECOVERY_RATE (val)
    -- upvalues: MOLOTOV_TAG_CAP (val), u16 (val), u38 (val), AUTO_BHOP (ref), WIDE_STRAFING (ref), FAST_STOP (ref)
    -- upvalues: FAST_LADDER (ref), u69 (val), HARD_SNAP_THRESHOLD (val)
    local v1

    if not u70 then
        return
    end

    if not a10 and not a11 and a2 == u73 then
        return
    end

    xI(a2, a12)

    local v2 = u107[a2 % HISTORY_SIZE + 1]

    if v2 and v2.tick == a2 then
        local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14

        if not a11 and not a10 then
            return
        end

        v1 = SPAWN_POS_2
        v2.pos = a3
        v2.vel = a4
        v2.onGround = a5
        v2.crouching = a6
        v2.duckAmount = a7
        v2.climbing = a8
        v2.tagPenalty = a9
        local v15 = a3
        local v16 = a4
        local v17 = a5
        local v18 = a6
        local v19 = a7
        local v20 = a8
        local ladderNormal = v2.ladderNormal
        local ladderIgnoreJump = v2.ladderIgnoreJump
        local v21 = a9
        u103.isCharging = v2.dtIsCharging
        u103.chargedTicks = v2.dtChargedTicks
        u103.cooldownTicks = v2.dtCooldownTicks
        u103.savedVel = v2.dtSavedVel
        u103.savedOnGround = v2.dtSavedOnGround
        u103.chargeOrigin = v2.dtChargeOrigin
        local v22 = (u72 - a2 + 32768) % 65536 - 32768

        if v22 < 0 then
            u72 = (a2 + u74) % 65536
            v22 = 0
        end

        local v23 = v15
        local v24 = v19
        local v25, v26, v27 = a2, a13, a10

        for i = 1, (math.clamp(v22, 0, HISTORY_SIZE - 1)) do
            v3 = (v25 + i) % 65536
            v4 = u107[v3 % HISTORY_SIZE + 1]

            if v4 and v4.tick == v3 then
                v23 = v15
                v24 = v19

                if v21 < 1 then
                    v21 = math.min(1, v21 + FIXED_DT * TAG_RECOVERY_RATE)
                end

                if v4.inMolotov then
                    v21 = math.min(v21, MOLOTOV_TAG_CAP)
                end

                v7, v8, v9, v10, v11, v12, v13, v14 = u38.StepTick(u103, v15, v16, v17, v18, v19, v20, ladderNormal, ladderIgnoreJump, v4.moving, if not v4.moving then 0 else u16.DequantizeDir(v4.dirByte), if not v4.hasPitch then 0 else u16.DequantizePitch(v4.pitchByte), v4.jump, v4.wantsCrouch, v4.wantCharge, v4.wantRelease, v26, v4.isShift, v4.speedMult * v21, v4.bhopMult, AUTO_BHOP, WIDE_STRAFING, FAST_STOP, v4.autoStopAir, FAST_LADDER, v4.isFrozen, v4.isNoclip)
                v16 = v8

                if v4.inMolotov then
                    v6 = v16.X * v16.X + v16.Z * v16.Z

                    if u69 < v6 then
                        v5 = math.sqrt(u69 / v6)
                        v16 = Vector3.new(v16.X * v5, v16.Y, v16.Z * v5)
                    end
                end

                v4.pos = v7
                v4.vel = v16
                v4.onGround = v9
                v4.crouching = v10
                v4.duckAmount = v11
                v4.climbing = v12
                v4.ladderNormal = v13
                v4.ladderIgnoreJump = v14
                v4.tagPenalty = v21
                v4.dtIsCharging = u103.isCharging
                v4.dtChargedTicks = u103.chargedTicks
                v4.dtCooldownTicks = u103.cooldownTicks
                v4.dtSavedVel = u103.savedVel
                v4.dtSavedOnGround = u103.savedOnGround
                v4.dtChargeOrigin = u103.chargeOrigin
            end
        end

        SPAWN_POS = if not v27 then v23 else v15
        u82 = v16
        u83 = v17
        u84 = v18
        u85 = v20
        u86 = ladderNormal
        u87 = ladderIgnoreJump
        u88 = if not v27 then v24 else v19
        u89 = v19
        u92 = v21
        v24 = v1 - v15

        if not v27 and not (HARD_SNAP_THRESHOLD <= v24.Magnitude) then
            u90 = u90 + v24
            return
        end

        u90 = Vector3.new(0, 0, 0)

        return
    end

    SPAWN_POS = a3
    SPAWN_POS_2 = a3
    u82 = a4
    u83 = a5
    u84 = a6
    u85 = a8
    u86 = Vector3.new(0, 0, 0)
    u87 = 0
    u88 = a7
    u89 = a7
    u92 = a9
    u90 = Vector3.new(0, 0, 0)
    u72 = (a2 + u74) % 65536
    v1 = u107[u72 % HISTORY_SIZE + 1]
    v1.tick = u72
end

function v2.GetRenderState(a1)
    -- Line: 4
    -- upvalues: u90 (ref), u75 (ref), FIXED_DT (val), u88 (ref), u89 (ref), SPAWN_POS (ref), SPAWN_POS_2 (ref)
    local v1

    if not (0.0001 < u90.Magnitude) then
        u90 = Vector3.new(0, 0, 0)
    else
        v1 = 1 - math.exp(-a1 * 45)
        u90 = u90 * (1 - v1)
    end

    v1 = math.clamp(u75 / FIXED_DT, 0, 1)
    local v2 = u88 + (u89 - u88) * v1

    return (SPAWN_POS:Lerp(SPAWN_POS_2, v1)) + u90, v2
end

return v2

========== MODULE ev.el ==========
PATH=ReplicatedStorage.SharedEngine.ev.el
BYTES=11257
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.ev.el
-- Decompile time: 9.61 ms

local readu8 = buffer.readu8
local writef32 = buffer.writef32
local readi8 = buffer.readi8
local writei8 = buffer.writei8
local writeu8 = buffer.writeu8
local clamp = math.clamp
local band = bit32.band
local readf32 = buffer.readf32
local v1 = require(script.Parent:WaitForChild("ef"))
local u18 = {}
local DIR_STEP = v1.DIR_STEP
local FLAG_MOVING = v1.FLAG_MOVING
local FLAG_HAS_PITCH = v1.FLAG_HAS_PITCH
local MAX_CMD_PACKET = v1.MAX_CMD_PACKET
local CMD_META_HAS_POS = v1.CMD_META_HAS_POS
local CMD_META_HAS_FAKETWIST = v1.CMD_META_HAS_FAKETWIST
u18.ENTITY_STRIDE = 36
u18.SNAPSHOT_HEADER_BYTES = 6
local u31 = table.create(MAX_CMD_PACKET, 0)
local u36 = table.create(MAX_CMD_PACKET, 0)
local u41 = table.create(MAX_CMD_PACKET, 0)
local u42 = {}

function u18.QuantizeDir(a1) -- Line: 4; upvalues: DIR_STEP (val), band (val)
    return (band(math.round(a1 % 6.283185307179586 / DIR_STEP), 255))
end

function u18.DequantizeDir(a1) -- Line: 4; upvalues: band (val), DIR_STEP (val)
    return (band(a1, 255)) * DIR_STEP
end

function u18.QuantizePitch(a1) -- Line: 4; upvalues: clamp (val)
    return (clamp(math.round(a1 * 80.85071109068284), -127, 127))
end

function u18.DequantizePitch(a1) -- Line: 4; upvalues: clamp (val)
    return clamp(a1, -127, 127) / 127 * 1.5707963267948966
end

function u18.QuantizeYaw16(a1) -- Line: 4; upvalues: band (val)
    return (band(math.round(a1 % 6.283185307179586 * 10430.219195527361), 65535))
end

function u18.DequantizeYaw16(a1) -- Line: 4; upvalues: band (val)
    return band(a1, 65535) / 65535 * 6.283185307179586
end

function u18.QuantizeSignedPi8(a1) -- Line: 4; upvalues: clamp (val)
    return (clamp(math.round(((a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) / 3.141592653589793 * 127), -127, 127))
end

function u18.DequantizeSignedPi8(a1) -- Line: 4; upvalues: clamp (val)
    return clamp(a1, -127, 127) / 127 * 3.141592653589793
end

function u18.PackInputCmd(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 4
    -- upvalues: MAX_CMD_PACKET (val), clamp (val), CMD_META_HAS_POS (val), CMD_META_HAS_FAKETWIST (val)
    -- upvalues: FLAG_MOVING (val), band (val), FLAG_HAS_PITCH (val), writeu8 (val), u18 (val), writei8 (val)
    -- upvalues: writef32 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local v11 = clamp(a2, 1, MAX_CMD_PACKET)
    local v12 = a11 ~= nil
    local v13 = (if not (a7 ~= nil) then 0 else CMD_META_HAS_POS)
        + (if not v12 then 0 else CMD_META_HAS_FAKETWIST)
    local v14 = (if not v12 then 0 else 1) + 9
    local v15 = v14 + (if not v3 then 0 else 12)
    local v16 = a4

    for i = 1, v11 do
        v3 = v16[i]
        v15 = v15 + 1

        if band(v3, FLAG_MOVING) ~= 0 then
            v15 = v15 + 1
        end

        if band(v3, FLAG_HAS_PITCH) ~= 0 then
            v15 = v15 + 1
        end
    end

    v14 = buffer.create(v15)
    writeu8(v14, 0, v1)
    writeu8(v14, 1, v11)

    local v17 = band(v4, 65535)
    buffer.writeu16(v14, 2, v17)

    v17 = u18.QuantizeYaw16(v8 or 0)
    buffer.writeu16(v14, 4, v17)
    writei8(v14, 6, (u18.QuantizePitch(v9 or 0)))
    writei8(v14, 7, (u18.QuantizeSignedPi8(v10 or 0)))
    writeu8(v14, 8, v13)

    v15 = 9

    if v12 and v2 then
        writei8(v14, v15, (u18.QuantizeSignedPi8(v2)))

        v15 = v15 + 1
    end

    for j = 1, v11 do
        v13 = v16[j]
        writeu8(v14, v15, v13)

        v15 = v15 + 1

        if band(v13, FLAG_MOVING) ~= 0 then
            writeu8(v14, v15, (band(v5[j], 255)))

            v15 = v15 + 1
        end

        if band(v13, FLAG_HAS_PITCH) ~= 0 then
            writei8(v14, v15, (clamp(if not v6 then 0 else v6[j], -127, 127)))

            v15 = v15 + 1
        end
    end

    if v7 then
        writef32(v14, v15, v7.X)
        writef32(v14, v15 + 4, v7.Y)
        writef32(v14, v15 + 8, v7.Z)
    end

    return v14
end

local function M(a1) -- Line: 4
    local v1 = false

    if a1 == a1 then
        v1 = (math.abs(a1)) <= 100000
    end

    return v1
end

function u18.UnpackInputCmd(a1)
    -- Line: 4
    -- upvalues: u31 (val), u36 (val), u41 (val), readu8 (val), MAX_CMD_PACKET (val), u18 (val), readi8 (val)
    -- upvalues: CMD_META_HAS_POS (val), band (val), CMD_META_HAS_FAKETWIST (val), FLAG_MOVING (val)
    -- upvalues: FLAG_HAS_PITCH (val), readf32 (val)
    local v1 = buffer.len(a1)

    if v1 < 10 then
        return 0, 0, u31, u36, u41, Vector3.new(0, 0, 0), false, 0, 0, 0, nil
    end

    local v2 = readu8(a1, 1)

    if not (v2 < 1) and not (MAX_CMD_PACKET < v2) then
        local v3 = buffer.readu16(a1, 2)
        local v4 = u18.DequantizeYaw16((buffer.readu16(a1, 4)))
        local v5 = u18.DequantizePitch((readi8(a1, 6)))
        local v6 = u18.DequantizeSignedPi8((readi8(a1, 7)))
        local v7 = readu8(a1, 8)
        local v8 = band(v7, CMD_META_HAS_POS) ~= 0
        local v9 = band(v7, CMD_META_HAS_FAKETWIST) ~= 0
        local v10 = 9
        local v11 = nil

        if v9 then
            if v1 <= v10 then
                return 0, 0, u31, u36, u41, Vector3.new(0, 0, 0), false, 0, 0, 0, nil
            end

            v11 = u18.DequantizeSignedPi8((readi8(a1, v10)))
            v10 = v10 + 1
        end

        local v12 = a1

        for i = 1, v2 do
            if v1 <= v10 then
                return 0, 0, u31, u36, u41, Vector3.new(0, 0, 0), false, 0, 0, 0, nil
            end

            v9 = readu8(v12, v10)
            v10 = v10 + 1
            u31[i] = v9

            if band(v9, FLAG_MOVING) == 0 then
                u36[i] = 0
            else
                if v1 <= v10 then
                    return 0, 0, u31, u36, u41, Vector3.new(0, 0, 0), false, 0, 0, 0, nil
                end

                u36[i] = (readu8(v12, v10))
                v10 = v10 + 1
            end

            if band(v9, FLAG_HAS_PITCH) == 0 then
                u41[i] = 0
            else
                if v1 <= v10 then
                    return 0, 0, u31, u36, u41, Vector3.new(0, 0, 0), false, 0, 0, 0, nil
                end

                u41[i] = (readi8(v12, v10))
                v10 = v10 + 1
            end
        end

        local v13 = Vector3.new(0, 0, 0)
        local v14 = false

        if v8 and v10 + 12 <= v1 then
            local v15 = readf32(v12, v10)
            local v16 = readf32(v12, v10 + 4)
            local v17 = readf32(v12, v10 + 8)
            local v18 = false

            if v15 == v15 then
                v18 = (math.abs(v15)) <= 100000
            end

            if v18 then
                v18 = false

                if v16 == v16 then
                    v18 = (math.abs(v16)) <= 100000
                end

                if v18 then
                    v18 = false

                    if v17 == v17 then
                        v18 = (math.abs(v17)) <= 100000
                    end

                    if v18 then
                        v13 = Vector3.new(v15, v16, v17)
                        v14 = true
                    end
                end
            end
        end

        return v2, v3, u31, u36, u41, v13, v14, v4, v5, v6, v11
    end

    return 0, 0, u31, u36, u41, Vector3.new(0, 0, 0), false, 0, 0, 0, nil
end

function u18.PackSnapshot(a1, a2, a3, a4, a5)
    -- Line: 4
    -- upvalues: clamp (val), writeu8 (val), band (val), writef32 (val), writei8 (val)
    local v1, v2, v3, v4
    local v5 = clamp(a4, 0, 255)
    local v6 = buffer.create(v5 * 36 + 6)

    writeu8(v6, 0, a1)

    local v7 = band(a2, 65535)
    buffer.writeu16(v6, 1, v7)

    v7 = band(a3, 65535)
    buffer.writeu16(v6, 3, v7)
    writeu8(v6, 5, v5)

    local v8 = 6

    for i = 1, v5 do
        v1 = a5[i]
        writeu8(v6, v8, v1.slotId)
        writeu8(v6, v8 + 1, v1.stateFlags)
        writeu8(v6, v8 + 2, v1.duckByte)
        writeu8(v6, v8 + 3, v1.tagPenaltyByte)
        writef32(v6, v8 + 4, v1.pos.X)
        writef32(v6, v8 + 8, v1.pos.Y)
        writef32(v6, v8 + 12, v1.pos.Z)
        writef32(v6, v8 + 16, v1.vel.X)
        writef32(v6, v8 + 20, v1.vel.Y)
        writef32(v6, v8 + 24, v1.vel.Z)

        v3 = v8 + 28
        v4 = band(v1.lookYawU16, 65535)

        buffer.writeu16(v6, v3, v4)
        writei8(v6, v8 + 30, (clamp(v1.pitchI8, -127, 127)))
        writei8(v6, v8 + 31, (clamp(v1.twistI8, -127, 127)))

        v2 = bit32.bor(band(v1.animCode, 15), bit32.lshift(band(v1.scopeLevel, 3), 4), if not v1.hasFired then 0 else 64)
        writeu8(v6, v8 + 32, v2)
        writei8(v6, v8 + 33, (clamp(v1.extLeanI8, -127, 127)))
        writei8(v6, v8 + 34, (clamp(v1.rollI8, -127, 127)))
        writeu8(v6, v8 + 35, (band(v1.firedWeaponEnum, 255)))

        v8 = v8 + 36
    end

    return v6
end

function u18.PackSnapshotTemplate(a1, a2, a3, a4) -- Line: 4; upvalues: u18 (val)
    return u18.PackSnapshot(a1, a2, 0, a3, a4)
end

function u18.UnpackSnapshot(a1) -- Line: 4; upvalues: u42 (val), readu8 (val), readf32 (val), readi8 (val), band (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
    local v17 = buffer.len(a1)

    if v17 < 6 then
        return 0, 0, 0, u42
    end

    local v18 = buffer.readu16(a1, 1)
    local v19 = buffer.readu16(a1, 3)
    local v20 = readu8(a1, 5)

    if v17 < v20 * 36 + 6 then
        return 0, 0, 0, u42
    end

    v17 = 6
    local v21 = a1

    for i = 1, v20 do
        v15 = readu8(v21, v17)
        v16 = readu8(v21, v17 + 1)
        v1 = readu8(v21, v17 + 2)
        v2 = readu8(v21, v17 + 3)
        v3 = Vector3.new(readf32(v21, v17 + 4), readf32(v21, v17 + 8), (readf32(v21, v17 + 12)))
        v4 = Vector3.new(readf32(v21, v17 + 16), readf32(v21, v17 + 20), (readf32(v21, v17 + 24)))
        v11 = v17 + 28
        v5 = buffer.readu16(v21, v11)
        v6 = readi8(v21, v17 + 30)
        v7 = readi8(v21, v17 + 31)
        v8 = readu8(v21, v17 + 32)
        v9 = band(v8, 15)
        v10 = band(bit32.rshift(v8, 4), 3)
        v11 = band(v8, 64) ~= 0
        v12 = readi8(v21, v17 + 33)
        v13 = readi8(v21, v17 + 34)
        v14 = readu8(v21, v17 + 35)
        v17 = v17 + 36
        v8 = u42[i]

        if not v8 then
            u42[i] = {
                slotId = v15,
                stateFlags = v16,
                duckByte = v1,
                tagPenaltyByte = v2,
                pos = v3,
                vel = v4,
                lookYawU16 = v5,
                pitchI8 = v6,
                twistI8 = v7,
                animCode = v9,
                scopeLevel = v10,
                hasFired = v11,
                firedWeaponEnum = v14,
                extLeanI8 = v12,
                rollI8 = v13,
            }
        else
            v8.slotId = v15
            v8.stateFlags = v16
            v8.duckByte = v1
            v8.tagPenaltyByte = v2
            v8.pos = v3
            v8.vel = v4
            v8.lookYawU16 = v5
            v8.pitchI8 = v6
            v8.twistI8 = v7
            v8.animCode = v9
            v8.scopeLevel = v10
            v8.hasFired = v11
            v8.firedWeaponEnum = v14
            v8.extLeanI8 = v12
            v8.rollI8 = v13
        end
    end

    return v18, v19, v20, u42
end

return u18

========== MODULE ev.dd.dh ==========
PATH=ReplicatedStorage.SharedEngine.ev.dd.dh
BYTES=13693
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.ev.dd.dh
-- Decompile time: 9.71 ms

local Parent_2 = script.Parent.Parent
local v1 = require(Parent_2:WaitForChild("ef"))
local v2 = {}
local TICK_RATE = v1.TICK_RATE
local FIXED_DT = v1.FIXED_DT
local GRAVITY = v1.GRAVITY
local INTERP_MIN = v1.INTERP_MIN
local INTERP_MAX = v1.INTERP_MAX
local MAX_EXTRAP = v1.MAX_EXTRAP
local TELEPORT_SNAP_DIST = v1.TELEPORT_SNAP_DIST
local SNAPSHOT_BUFFER_SIZE = v1.SNAPSHOT_BUFFER_SIZE

local function v(a1, a2) -- Line: 4
    return (a1 - a2 + 32768) % 65536 - 32768
end

local function r(a1, a2, a3) -- Line: 4
    return a1 + ((a2 - a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * a3
end

local function Q(a1, a2) -- Line: 4; upvalues: SNAPSHOT_BUFFER_SIZE (val)
    return a1.snapshots[(a1.head + a2 - 2) % SNAPSHOT_BUFFER_SIZE + 1]
end

function v2.CreateState() -- Line: 4; upvalues: SNAPSHOT_BUFFER_SIZE (val)
    local v1
    local v2 = table.create(SNAPSHOT_BUFFER_SIZE)

    for i = 1, SNAPSHOT_BUFFER_SIZE do
        v1 = {
            serverTick = 0,
            pos = Vector3.new(0, 0, 0),
            vel = Vector3.new(0, 0, 0),
            onGround = false,
            crouching = false,
            duckAmount = 0,
            yaw = 0,
            pitch = 0,
            twist = 0,
            animCode = 0,
            scopeLevel = 0,
            extLean = 0,
            roll = 0,
        }
        v2[i] = v1
    end

    return {
        head = 1,
        count = 0,
        jitterEMA = 0,
        lastArrivalTime = 0,
        lastServerTick = 0,
        hasData = false,
        isFakeLag = false,
        forceSnapPending = false,
        wasExtrapolating = false,
        extrapOffset = Vector3.new(0, 0, 0),
        lastRenderedPos = Vector3.new(0, 0, 0),
        snapshots = v2,
    }
end

function v2.ResetState(a1) -- Line: 4
    a1.head = 1
    a1.count = 0
    a1.jitterEMA = 0
    a1.lastArrivalTime = 0
    a1.lastServerTick = 0
    a1.hasData = false
    a1.isFakeLag = false
    a1.forceSnapPending = false
    a1.wasExtrapolating = false
    a1.extrapOffset = Vector3.new(0, 0, 0)
    a1.lastRenderedPos = Vector3.new(0, 0, 0)
end

function v2.PushSnapshot(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17)
    -- Line: 4
    -- upvalues: FIXED_DT (val), SNAPSHOT_BUFFER_SIZE (val)
    local head, v1
    a1.isFakeLag = a15

    if a16 then
        a1.forceSnapPending = true
        a1.wasExtrapolating = false
        a1.extrapOffset = Vector3.new(0, 0, 0)
        a1.lastRenderedPos = a3
    end

    if not a1.hasData then
        a1.hasData = true
        a1.lastRenderedPos = a3
        a1.lastArrivalTime = a17
        a1.lastServerTick = a2

        if not (a1.count < SNAPSHOT_BUFFER_SIZE) then
            head = a1.head
            a1.head = a1.head % SNAPSHOT_BUFFER_SIZE + 1
        else
            a1.count = a1.count + 1
            head = (a1.head + a1.count - 2) % SNAPSHOT_BUFFER_SIZE + 1
        end

        v1 = a1.snapshots[head]
        v1.serverTick = a2
        v1.pos = a3
        v1.vel = a4
        v1.onGround = a5
        v1.crouching = a6
        v1.duckAmount = a7
        v1.yaw = a8
        v1.pitch = a9
        v1.twist = a10
        v1.animCode = a11
        v1.scopeLevel = a12
        v1.extLean = a13
        v1.roll = a14

        return
    end

    local v2 = (a2 - a1.lastServerTick + 32768) % 65536 - 32768

    if v2 <= 0 then
        return
    end

    v1 = v2 * FIXED_DT
    local v3 = math.max(0, (math.abs(a17 - a1.lastArrivalTime - v1)) - 0.016666666666666666)
    a1.jitterEMA = a1.jitterEMA * 0.85 + v3 * 0.15
    a1.lastArrivalTime = a17
    a1.lastServerTick = a2

    if not (a1.count < SNAPSHOT_BUFFER_SIZE) then
        head = a1.head
        a1.head = a1.head % SNAPSHOT_BUFFER_SIZE + 1
    else
        a1.count = a1.count + 1
        head = (a1.head + a1.count - 2) % SNAPSHOT_BUFFER_SIZE + 1
    end

    v1 = a1.snapshots[head]
    v1.serverTick = a2
    v1.pos = a3
    v1.vel = a4
    v1.onGround = a5
    v1.crouching = a6
    v1.duckAmount = a7
    v1.yaw = a8
    v1.pitch = a9
    v1.twist = a10
    v1.animCode = a11
    v1.scopeLevel = a12
    v1.extLean = a13
    v1.roll = a14
end

function v2.GetLerpMs(a1) -- Line: 4; upvalues: FIXED_DT (val), INTERP_MIN (val), INTERP_MAX (val)
    return math.clamp(2 * FIXED_DT + a1.jitterEMA * 2, INTERP_MIN, INTERP_MAX) * 1000
end

function v2.GetLatest(a1) -- Line: 4; upvalues: SNAPSHOT_BUFFER_SIZE (val)
    if a1.count == 0 then
        return nil
    end

    return a1.snapshots[(a1.head + a1.count - 2) % SNAPSHOT_BUFFER_SIZE + 1]
end

function v2.GetEntryFromLatest(a1, a2) -- Line: 4; upvalues: SNAPSHOT_BUFFER_SIZE (val)
    if not (a2 < 0) and not (a1.count <= a2) then
        return a1.snapshots[(a1.head + (a1.count - a2) - 2) % SNAPSHOT_BUFFER_SIZE + 1]
    end

    return nil
end

function v2.SampleAtTimeAgo(a1, a2, a3)
    -- Line: 4
    -- upvalues: SNAPSHOT_BUFFER_SIZE (val), FIXED_DT (val), INTERP_MIN (val), INTERP_MAX (val), TICK_RATE (val)
    -- upvalues: TELEPORT_SNAP_DIST (val)
    local v1, v2
    local count = a1.count

    if count == 0 then
        return nil, 0, 0, 0, false, 0
    end

    local v3 = a1.snapshots[(a1.head + count - 2) % SNAPSHOT_BUFFER_SIZE + 1]
    local v4 = a2
        - math.clamp(2 * FIXED_DT + a1.jitterEMA * 2, INTERP_MIN, INTERP_MAX)
            * TICK_RATE
        - a3
    local v5 = ((math.floor(v4)) - v3.serverTick + 32768) % 65536 - 32768
        + (v4 - math.floor(v4))

    if v5 >= 0 then
        return v3.pos, v3.yaw, v3.pitch, v3.twist, v3.crouching, v3.animCode
    end

    v4 = a1.snapshots[(a1.head + 1 - 2) % SNAPSHOT_BUFFER_SIZE + 1]
    local v6 = v4
    local v7 = (v4.serverTick - v3.serverTick + 32768) % 65536 - 32768
    local v8 = v7

    if v5 <= v7 then
        return v4.pos, v4.yaw, v4.pitch, v4.twist, v4.crouching, v4.animCode
    end

    for i = count - 1, 1, -1 do
        v1 = a1.snapshots[(a1.head + i - 2) % SNAPSHOT_BUFFER_SIZE + 1]
        v2 = (v1.serverTick - v3.serverTick + 32768) % 65536 - 32768

        if v2 <= v5 then
            v4 = v1
            v6 = a1.snapshots[(a1.head + (i + 1) - 2) % SNAPSHOT_BUFFER_SIZE + 1]
            v7 = v2
            v8 = (v6.serverTick - v3.serverTick + 32768) % 65536 - 32768
            break
        end
    end

    v3 = v8 - v7

    if not (v3 <= 0) and not (TELEPORT_SNAP_DIST < (v6.pos - v4.pos).Magnitude) then
        v8 = math.clamp((v5 - v7) / v3, 0, 1)
        local v9 = v4.pos:Lerp(v6.pos, v8)
        local yaw = v4.yaw
        local v10 = yaw
            + ((v6.yaw - yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v8
        local v11 = v4.pitch + (v6.pitch - v4.pitch) * v8
        local twist = v4.twist
        v1 = twist
            + ((v6.twist - twist + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v8
        v2 = v9
        local v12 = v10
        local v13 = v11
        local v14 = v1
        local crouching = if not (v8 >= 0.5) then v4.crouching else v6.crouching

        if v8 >= 0.5 then
            return v2, v12, v13, v14, crouching, v6.animCode
        end

        return v2, v12, v13, v14, crouching, v4.animCode
    end

    return v6.pos, v6.yaw, v6.pitch, v6.twist, v6.crouching, v6.animCode
end

function v2.Sample(a1, a2, a3, a4)
    -- Line: 4
    -- upvalues: SNAPSHOT_BUFFER_SIZE (val), FIXED_DT (val), INTERP_MIN (val), INTERP_MAX (val), TICK_RATE (val)
    -- upvalues: MAX_EXTRAP (val), GRAVITY (val), TELEPORT_SNAP_DIST (val)
    local count = a1.count

    if count == 0 then
        return nil, 0, 0, 0, 0, 0, 0, 0, 0, false, false, 0, 0
    end

    local v1 = a1.snapshots[(a1.head + count - 2) % SNAPSHOT_BUFFER_SIZE + 1]

    if not a1.isFakeLag and not a1.forceSnapPending then
        local animCode, crouching, duckAmount, extLean, onGround, pitch, pos_3, roll, scopeLevel, serverTick, twist_2,
            v2, v3, v4, v5, v6, v7, v8, v9, yaw_2

        if count == 1 then
            a1.lastRenderedPos = v1.pos
            return v1.pos, v1.duckAmount, v1.yaw, v1.pitch, v1.twist, v1.animCode, v1.scopeLevel, v1.extLean,
                v1.roll, v1.crouching, v1.onGround, v1.serverTick, 0
        end

        if a4 == 0 then
            v7 = a1.lastRenderedPos:Lerp(v1.pos, 1 - math.exp(-a3 * 35))
            a1.lastRenderedPos = v7

            return v7, v1.duckAmount, v1.yaw, v1.pitch, v1.twist, v1.animCode, v1.scopeLevel, v1.extLean,
                v1.roll, v1.crouching, v1.onGround, v1.serverTick, 0
        end

        v7 = a2
            - (if not a4 then
                math.clamp(2 * FIXED_DT + a1.jitterEMA * 2, INTERP_MIN, INTERP_MAX)
            else
                a4)
                * TICK_RATE
        local v10 = ((math.floor(v7)) - v1.serverTick + 32768) % 65536 - 32768
            + (v7 - math.floor(v7))

        if v10 > 0 then
            v7 = math.min(v10 * FIXED_DT, MAX_EXTRAP)
            v8 = math.exp(-v7 * 6)
            v9 = Vector3.new(v1.vel.X, 0, v1.vel.Z) * v8
            v3 = v1.vel.Y * v7
            v2 = v3 - (if not v1.onGround then 0.5 * GRAVITY * v7 * v7 else 0)
            v8 = v1.pos + Vector3.new(v9.X * v7, v2, v9.Z * v7)
            a1.wasExtrapolating = true
            a1.lastRenderedPos = v8

            return v8, v1.duckAmount, v1.yaw, v1.pitch, v1.twist, v1.animCode, v1.scopeLevel, v1.extLean,
                v1.roll, v1.crouching, v1.onGround, v1.serverTick, 0
        end

        v8 = a1.snapshots[(a1.head + 1 - 2) % SNAPSHOT_BUFFER_SIZE + 1]
        v9 = v1
        v2 = (v8.serverTick - v1.serverTick + 32768) % 65536 - 32768
        v3 = 0

        if v10 <= v2 then
            a1.lastRenderedPos = v8.pos
            return v8.pos, v8.duckAmount, v8.yaw, v8.pitch, v8.twist, v8.animCode, v8.scopeLevel, v8.extLean,
                v8.roll, v8.crouching, v8.onGround, v8.serverTick, 0
        end

        for i = count - 1, 1, -1 do
            v4 = a1.snapshots[(a1.head + i - 2) % SNAPSHOT_BUFFER_SIZE + 1]
            v5 = (v4.serverTick - v1.serverTick + 32768) % 65536 - 32768

            if v5 <= v10 then
                v8 = v4
                v9 = a1.snapshots[(a1.head + (i + 1) - 2) % SNAPSHOT_BUFFER_SIZE + 1]
                v2 = v5
                v3 = (v9.serverTick - v1.serverTick + 32768) % 65536 - 32768
                break
            end
        end

        v1 = v3 - v2

        if v1 <= 0 then
            pos_3 = v9.pos
            duckAmount = v9.duckAmount
            yaw_2 = v9.yaw
            pitch = v9.pitch
            twist_2 = v9.twist
            animCode = v9.animCode
            scopeLevel = v9.scopeLevel
            extLean = v9.extLean
            roll = v9.roll
            crouching = v9.crouching
            onGround = v9.onGround
            serverTick = v9.serverTick
            v6 = 0
        elseif not (TELEPORT_SNAP_DIST < (v9.pos - v8.pos).Magnitude) then
            local v11 = v1 * FIXED_DT
            local v12 = math.clamp((v10 - v2) / v1, 0, 1)
            v3 = v12 * v12
            local v13 = v3 * v12
            local v14 = v13 * 2 - v3 * 3 + 1
            local v15 = v13 - v3 * 2 + v12
            local v16 = v13 * -2 + v3 * 3
            local v17 = v13 - v3
            pos_3 = v8.pos * v14 + v8.vel * v11 * v15 + v9.pos * v16
                + v9.vel * v11 * v17
            duckAmount = v8.duckAmount + (v9.duckAmount - v8.duckAmount) * v12
            local yaw = v8.yaw
            yaw_2 = yaw
                + ((v9.yaw - yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v12
            pitch = v8.pitch + (v9.pitch - v8.pitch) * v12
            local twist = v8.twist
            twist_2 = twist
                + ((v9.twist - twist + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
                    * v12
            animCode = if not (v12 >= 0.5) then v8.animCode else v9.animCode
            scopeLevel = if not (v12 >= 0.5) then v8.scopeLevel else v9.scopeLevel
            extLean = v8.extLean + (v9.extLean - v8.extLean) * v12
            roll = v8.roll + (v9.roll - v8.roll) * v12
            crouching = if not (v12 >= 0.5) then v8.crouching else v9.crouching
            onGround = if not (v12 >= 0.5) then v8.onGround else v9.onGround
            serverTick = v8.serverTick
            v6 = v12
        else
            pos_3 = v9.pos
            duckAmount = v9.duckAmount
            yaw_2 = v9.yaw
            pitch = v9.pitch
            twist_2 = v9.twist
            animCode = v9.animCode
            scopeLevel = v9.scopeLevel
            extLean = v9.extLean
            roll = v9.roll
            crouching = v9.crouching
            onGround = v9.onGround
            serverTick = v9.serverTick
            v6 = 0
        end

        if a1.wasExtrapolating then
            a1.extrapOffset = a1.lastRenderedPos - pos_3
            a1.wasExtrapolating = false
        end

        if not (0.0001 < a1.extrapOffset.Magnitude) then
            a1.extrapOffset = Vector3.new(0, 0, 0)
        else
            a1.extrapOffset = a1.extrapOffset * (1 - (1 - math.exp(-a3 * 20)))
            pos_3 = pos_3 + a1.extrapOffset
        end

        a1.lastRenderedPos = pos_3

        return pos_3, duckAmount, yaw_2, pitch, twist_2, animCode, scopeLevel, extLean, roll, crouching, onGround,
            serverTick, v6
    end

    a1.forceSnapPending = false
    a1.wasExtrapolating = false
    a1.extrapOffset = Vector3.new(0, 0, 0)
    a1.lastRenderedPos = v1.pos

    return v1.pos, v1.duckAmount, v1.yaw, v1.pitch, v1.twist, v1.animCode, v1.scopeLevel, v1.extLean, v1.roll,
        v1.crouching, v1.onGround, v1.serverTick, 0
end

return v2

========== MODULE ev.ef ==========
PATH=ReplicatedStorage.SharedEngine.ev.ef
BYTES=2997
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.ev.ef
-- Decompile time: 0.66 ms

local new = Vector3.new
local v1 = {
    TICK_RATE = 64,
    FIXED_DT = 0.015625,
    STAND_HEIGHT = 5,
    DUCK_HEIGHT = 3.6,
    DUCK_DELTA_H = 1.4,
    STAND_BOX = Vector3.new(2.5, 5, 2.5),
    DUCK_BOX = Vector3.new(2.5, 3.5999999046325684, 2.5),
    SKIN_THICKNESS = 0.02,
    SKIN_VEC = Vector3.new(0.03999999910593033, 0, 0.03999999910593033),
    CAPSULE_RADIUS = 1.23,
    SPHERE_OFFSET_1 = Vector3.new(0, 1.2300000190734863, 0),
    SPHERE_OFFSET_2_DUCK = Vector3.new(0, 2.369999885559082, 0),
    SPHERE_OFFSET_2_STAND = Vector3.new(0, 2.5, 0),
    SPHERE_OFFSET_3_STAND = Vector3.new(0, 3.7699999809265137, 0),
    MAX_GROUND_SLOPE = 0.65,
    STEP_SIZE_Y = 1.25,
    WALK_SPEED = 20.044,
    CROUCH_SPEED_MULT = 0.34,
    SHIFT_SPEED_MULT = 0.52,
    GRAVITY = 58.7,
    JUMP_VEL = 20.95834,
    GROUND_ACCEL = 5.72,
    ACCEL_BASE_MIN = 17.35,
    GROUND_FRICTION = 5.5,
    STOP_SPEED = 5.552,
    FAST_STOP_FRICTION = 26,
    FAST_STOP_SPEED = 8,
    AIR_ACCEL = 12,
    AIR_SPEED_CAP = 3.2,
    MAX_BHOP_SPEED = 29,
    BHOP_HOP_BOOST = 2,
    MAX_VEL_COMPONENT = 224.616,
    DUCK_LERP_SPEED = 14,
    NOCLIP_SPEED = 65,
    TAG_RECOVERY_RATE = 1.35,
    MOLOTOV_MAX_SPEED = 13.774999999999999,
    MOLOTOV_TAG_CAP = 0.95,
    AUTO_BHOP = true,
    WIDE_STRAFING = false,
    FAST_LADDER = false,
    FAST_STOP = true,
    FAST_STOP_IN_AIR = false,
    NULLSTRAFE_TURN_STAND = 0.35,
    NULLSTRAFE_TURN_CROUCH = 0.595,
    INTERP_MIN = 0.015625,
    INTERP_MAX = 0.046875,
    MAX_EXTRAP = 0.05,
    SKIN_WIDTH = 0.02,
    DIR_STEP = 0.02454369260617026,
    HISTORY_SIZE = 128,
    SNAPSHOT_BUFFER_SIZE = 32,
    MAX_CMD_QUEUE = 32,
    JITTER_GRACE_TICKS = 4,
    MAX_CREDITS = 2,
    FAKELAG_UI_MAX = 14,
    FAKELAG_SCALE = 0.4,
    MAX_FAKELAG_EFFECTIVE = 6,
    MAX_CMD_PACKET = 16,
    DT_UI_TICKS = 14,
    DT_SCALE = 1,
    DT_COOLDOWN_TICKS = 12,
    LADDER_SPEED = 13.88,
    LADDER_CROUCH_MULT = 0.34,
    LADDER_SPEED_SCALE = 0.78,
    LADDER_JUMP_OFF_SPEED = 18.738,
    LADDER_REGRAB_COOLDOWN = 14,
    LADDER_ANGLE = -0.707,
    LADDER_DAMPEN = 0.2,
    LADDER_RANGE_GRAB = 0.25,
    LADDER_RANGE_CLIMBING = 0.7,
    LADDER_EDGE_GRAB_DIST = 1.6656,
    LADDER_EDGE_GRAB_HEIGHT = 0.4164,
    RECONCILE_THRESHOLD = 0.05,
    HARD_SNAP_THRESHOLD = 3.5,
    TELEPORT_SNAP_DIST = 20,
    SERVER_CORR_TOLERANCE = 1,
    SERVER_CORR_SEVERE = 4,
    SERVER_CORR_STRIKES = 4,
    SERVER_CORR_COOLDOWN = 0.25,
    FLAG_MOVING = 1,
    FLAG_JUMP = 2,
    FLAG_CROUCH = 4,
    FLAG_DT_CHARGE = 8,
    FLAG_DT_RELEASE = 16,
    FLAG_HAS_PITCH = 32,
    FLAG_SHIFT = 64,
    FLAG_AUTOSTOP_AIR = 128,
    STATE_ON_GROUND = 1,
    STATE_FORCE_SNAP = 2,
    STATE_CROUCHING = 4,
    STATE_FAKELAG = 8,
    STATE_CLIMBING = 16,
    STATE_OWNER_CORR = 32,
    CMD_META_HAS_POS = 1,
    CMD_META_HAS_FAKETWIST = 2,
    SPAWN_POS = Vector3.new(0, 4, 0),
}

table.freeze(v1)

return v1

========== MODULE df ==========
PATH=ReplicatedStorage.SharedEngine.df
BYTES=12255
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.df
-- Decompile time: 7.91 ms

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

========== MODULE db ==========
PATH=ReplicatedStorage.SharedEngine.db
BYTES=34373
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.db
-- Decompile time: 23.68 ms

local Yk, v1
local ga = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local v2 = ga[20]
local u21 = game:GetService("ReplicatedStorage")
local u22 = ga[22]
local Parent = script.Parent or u21:WaitForChild("SharedEngine")
local v3 = require(Parent:WaitForChild("t"))
local dy = require(Parent:WaitForChild("dy"))

local function y(a1) -- Line: 4
    local v1 = false

    if a1 == a1 then
        v1 = false

        if a1 ~= (1 / 0) then
            v1 = a1 ~= (-1 / 0)
        end
    end

    return v1
end

local v4 = debug.info(1, "s")
local u50 = {}
local u51 = 0

local function d(a1) -- Line: 4; upvalues: u51 (ref), u50 (val)
    u51 = u51 % 32 + 1
    local v1 = u50[a1]

    if not v1 then
        if not (a1 <= 512) then
            return buffer.create(a1)
        else
            v1 = table.create(32)

            for i = 1, 32 do
                v1[i] = (buffer.create(a1))
            end

            u50[a1] = v1
        end
    end

    return v1[u51]
end

local function r(a1, a2, a3) -- Line: 4; upvalues: dy (val), d (val)
    return dy.WriteStr8(d, a1, a2, a3)
end

local function O(a1, a2) -- Line: 4; upvalues: dy (val)
    return dy.ReadStr8(a1, a2)
end

local OP = dy.OP
local Enums = dy.Enums
local WEAPON_NONE = Enums.WEAPON_NONE
local WEAPON_KNIFE = Enums.WEAPON_KNIFE
local WEAPON_DEAGLE = Enums.WEAPON_DEAGLE
local WEAPON_SCOUT = Enums.WEAPON_SCOUT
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
    local v1 = buffer.readu8(a1, 1)
    local v2 = bit32.band(v1, 1) ~= 0
    local v3 = bit32.band(v1, 2) ~= 0
    local v4 = bit32.band(v1, 4) ~= 0
    local v5 = bit32.band(v1, 8) ~= 0
    local v6 = 4 <= (buffer.len(a1)) and buffer.readi16(a1, 2) or 0
    local v7 = bit32.band(v1, 16) ~= 0
    local v8 = bit32.band(v1, 32) ~= 0
    local v9 = bit32.band(v1, 64) ~= 0
    local v10 = bit32.band(v1, 128) ~= 0

    return v2, v3, v4, v5, v6, v7, v8, 5 <= (buffer.len(a1)) and buffer.readu8(a1, 4) or 0,
        7 <= (buffer.len(a1)) and buffer.readi16(a1, 5) or 0,
        8 <= (buffer.len(a1)) and buffer.readu8(a1, 7) or 0, v9, v10,
        9 <= (buffer.len(a1)) and buffer.readi8(a1, 8) or 0,
        10 <= (buffer.len(a1)) and buffer.readi8(a1, 9) or 0,
        11 <= (buffer.len(a1)) and buffer.readi8(a1, 10) or 0,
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
    local v17 = v7 * 4.7938362584151635e-05
    local v18 = nil

    if v4 >= 28 then
        v2 = buffer.readf32(a1, 16)
        v3 = buffer.readf32(a1, 20)
        local v19 = buffer.readf32(a1, 24)

        if v2 == v2
            and v3 == v3
            and v19 == v19
            and (math.abs(v2)) < 100000
            and (math.abs(v3)) < 100000
            and (math.abs(v19)) < 100000 then
            v18 = Vector3.new(v2, v3, v19)
        end
    end

    v2 = nil
    v3 = 0

    if v4 >= 31 then
        v2 = buffer.readu16(a1, 28)
        v3 = buffer.readu8(a1, 30) / 255
    end

    return v5, v16, v17, v9, v11, v12, v13, v1, v15, v18, v10, v2, v3
end

local function cg(a1, a2, a3, a4, a5) -- Line: 4; upvalues: d (val), OP_SV_SPAWN (val)
    local v1 = d(19)
    buffer.writeu8(v1, 0, OP_SV_SPAWN)
    buffer.writef32(v1, 1, a1)
    buffer.writef32(v1, 5, a2)
    buffer.writef32(v1, 9, a3)

    local v2 = a4 % 65536
    buffer.writeu16(v1, 13, v2)
    buffer.writeu32(v1, 15, a5 or 0)

    return v1
end

local function ca(a1) -- Line: 4
    local v1 = buffer.readf32(a1, 1)
    local v2 = buffer.readf32(a1, 5)
    local v3 = buffer.readf32(a1, 9)
    local v4 = buffer.readu16(a1, 13)

    if 19 <= (buffer.len(a1)) then
        return v1, v2, v3, v4, (buffer.readu32(a1, 15))
    end

    return v1, v2, v3, v4, 0
end

local function cm(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 4
    -- upvalues: ID_TO_WEAPON (val), d (val), OP_SV_WEAPON_ACTION (val)
    local v1 = 0

    if typeof(a3) == "number" then
        v1 = a3
    elseif typeof(a3) == "string" then
        v1 = ID_TO_WEAPON[a3] or tonumber(a3) or 0
    end

    local v2 = false

    if a2 == 1 then
        v2 = a5 ~= nil
    end

    local v3 = d(if not v2 then 5 else 25)
    buffer.writeu8(v3, 0, OP_SV_WEAPON_ACTION)
    buffer.writeu8(v3, 1, a1)
    buffer.writeu8(v3, 2, a2)
    buffer.writeu8(v3, 3, v1)

    local v4 = math.clamp(a4 or not (a2 ~= 4) and tonumber(a3) or 0, 0, 3)
    buffer.writeu8(v3, 4, v4)

    if v2 then
        local X, Y, Z

        if typeof(a7) ~= "Vector3" then
            X = not (typeof(a7) ~= "number") and a7 or 0
            Y = not (typeof(a8) ~= "number") and a8 or 0
            Z = not (typeof(a9) ~= "number") and a9 or 0
        else
            X = a7.X
            Y = a7.Y
            Z = a7.Z
        end

        buffer.writef32(v3, 5, a5 or 0)
        buffer.writef32(v3, 9, a6 or 0)
        buffer.writef32(v3, 13, X)
        buffer.writef32(v3, 17, Y)
        buffer.writef32(v3, 21, Z)
    end

    return v3
end

local function ck(a1) -- Line: 4
    local v1 = buffer.readu8(a1, 1)
    local v2 = buffer.readu8(a1, 2)
    local v3 = buffer.readu8(a1, 3)
    local v4 = 5 <= (buffer.len(a1)) and buffer.readu8(a1, 4) or 0
    local v5 = nil
    local v6 = nil
    local v7 = nil

    if 25 <= (buffer.len(a1)) then
        v5 = buffer.readf32(a1, 5)
        v6 = buffer.readf32(a1, 9)
        v7 = Vector3.new(buffer.readf32(a1, 13), buffer.readf32(a1, 17), (buffer.readf32(a1, 21)))
    end

    return v1, v2, v3, v4, v5, v6, v7
end

local function cp(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19)
    -- Line: 4
    -- upvalues: d (val), OP_SV_HIT_NOTIFY (val)
    local v1
    local v2 = d(if not (a11 == true) then 21 else 28)

    buffer.writeu8(v2, 0, OP_SV_HIT_NOTIFY)
    buffer.writeu8(v2, 1, a1)
    buffer.writeu8(v2, 2, a2)

    local v3 = math.clamp(a3, 0, 255)
    buffer.writeu8(v2, 3, v3)
    buffer.writeu8(v2, 4, a4)

    local v4 = (if not a5 then 0 else 1) + (if not a19 then 0 else 2)
    buffer.writeu8(v2, 5, v4)

    v3 = math.clamp(a6 or 0, 0, 255)
    buffer.writeu8(v2, 6, v3)

    v3 = math.clamp(a7 or 0, 0, 255)
    buffer.writeu8(v2, 7, v3)

    local v5 = (if not v1 then 0 else 1) + (if a12 == false then 0 else 2)
    v4 = v5 + (if a13 == false then 0 else 4)

    buffer.writeu8(v2, 8, v4)
    buffer.writef32(v2, 9, a8 or 0)
    buffer.writef32(v2, 13, a9 or 0)
    buffer.writef32(v2, 17, a10 or 0)

    if v1 then
        buffer.writeu8(v2, 21, a14 or 0)
        buffer.writeu16(v2, 22, a15 or 0)
        buffer.writeu8(v2, 24, a16 or 0)
        buffer.writeu16(v2, 25, a17 or 0)
        buffer.writeu8(v2, 27, a18 or 0)
    end

    return v2
end

local function cQ(a1) -- Line: 4
    local v1 = buffer.readu8(a1, 1)
    local v2 = buffer.readu8(a1, 2)
    local v3 = buffer.readu8(a1, 3)
    local v4 = buffer.readu8(a1, 4)
    local v5 = buffer.readu8(a1, 5)
    local v6 = bit32.band(v5, 1) ~= 0
    local v7 = bit32.band(v5, 2) ~= 0
    local v8 = buffer.len(a1)
    local v9 = v8 >= 7 and buffer.readu8(a1, 6) or 0
    local v10 = v8 >= 8 and buffer.readu8(a1, 7) or 0
    local v11 = v8 >= 9 and buffer.readu8(a1, 8) or 0
    local v12 = bit32.band(v11, 1) ~= 0
    local v13 = bit32.band(v11, 2) ~= 0
    local v14 = bit32.band(v11, 4) ~= 0
    local v15 = Vector3.new(0, 0, 0)

    if v8 >= 21 then
        v15 = Vector3.new(buffer.readf32(a1, 9), buffer.readf32(a1, 13), (buffer.readf32(a1, 17)))
    end

    local v16 = 0
    local v17 = 0
    local v18 = 0
    local v19 = 0
    local v20 = 0

    if v12 and v8 >= 28 then
        v16 = buffer.readu8(a1, 21)
        v17 = buffer.readu16(a1, 22)
        v18 = buffer.readu8(a1, 24)
        v19 = buffer.readu16(a1, 25)
        v20 = buffer.readu8(a1, 27)
    end

    return v1, v2, v3, v4, v6, v9, v10, v15, v12, v13, v14, v16, v17, v18, v19, v20, v7
end

local function ci(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: d (val), OP_SV_MISS_NOTIFY (val)
    local v1 = false

    if a6 ~= nil then
        v1 = a6 > 0
    end

    local v2 = d(if not v1 then 7 else 9)
    buffer.writeu8(v2, 0, OP_SV_MISS_NOTIFY)

    local v3 = math.clamp(a1 or 255, 0, 255)
    buffer.writeu8(v2, 1, v3)

    v3 = math.clamp(a2 or 0, 0, 255)
    buffer.writeu8(v2, 2, v3)

    v3 = math.clamp(a3 or 2, 0, 255)
    buffer.writeu8(v2, 3, v3)

    v3 = (a4 or 0) % 65536
    buffer.writeu16(v2, 4, v3)

    v3 = math.clamp(math.round(a5 or 0), 0, 100)
    buffer.writeu8(v2, 6, v3)

    if v1 then
        v3 = (a6 or 0) % 65536
        buffer.writeu16(v2, 7, v3)
    end

    return v2
end

local function cG(a1) -- Line: 4
    return (buffer.readu8(a1, 1)), (buffer.readu8(a1, 2)), (buffer.readu8(a1, 3)),
        6 <= (buffer.len(a1)) and buffer.readu16(a1, 4) or 0,
        7 <= (buffer.len(a1)) and buffer.readu8(a1, 6) or 0,
        9 <= (buffer.len(a1)) and buffer.readu16(a1, 7) or 0
end

local function cI(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: d (val), OP_SV_BULLET_IMPACT (val)
    local v1 = d(18)
    buffer.writeu8(v1, 0, OP_SV_BULLET_IMPACT)

    local v2 = (a1 or 0) % 65536
    buffer.writeu16(v1, 1, v2)
    buffer.writef32(v1, 3, a2)
    buffer.writef32(v1, 7, a3)
    buffer.writef32(v1, 11, a4)
    buffer.writeu8(v1, 15, a5 or 0)
    buffer.writeu8(v1, 16, a6 or 255)
    buffer.writeu8(v1, 17, a7 or 0)

    return v1
end

local function cu(a1) -- Line: 4
    local v1 = buffer.readu16(a1, 1)
    local v2 = buffer.readf32(a1, 3)
    local v3 = buffer.readf32(a1, 7)
    local v4 = buffer.readf32(a1, 11)
    local v5 = 16 <= (buffer.len(a1)) and buffer.readu8(a1, 15) or 0
    local v6 = 17 <= (buffer.len(a1)) and buffer.readu8(a1, 16) or 255
    local v7 = 18 <= (buffer.len(a1)) and buffer.readu8(a1, 17) or 0

    return v1, (Vector3.new(v2, v3, v4)), v5, v6, v7
end

local function cL(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: d (val), OP_SV_PLAYER_RESPAWN (val)
    local v1 = d(11)
    buffer.writeu8(v1, 0, OP_SV_PLAYER_RESPAWN)
    buffer.writeu8(v1, 1, a1)
    buffer.writeu8(v1, 2, a2 or 1)

    local v2 = math.clamp(math.round((a3 or 0) * 8), -32768, 32767)
    buffer.writei16(v1, 3, v2)

    v2 = math.clamp(math.round((a4 or 0) * 8), -32768, 32767)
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

    u128[i] = v1
end

local function cB(a1) -- Line: 4; upvalues: r (val), OP_CL_BUY (val)
    return r(OP_CL_BUY, a1, 64)
end

local function cP(a1) -- Line: 4; upvalues: O (val)
    return O(a1, 64)
end

local function Yn(a1, a2, a3, a4, a5) -- Line: 4; upvalues: OP_SV_ANNOUNCE (val)
    local v1 = math.clamp(#a4, 0, 32)
    local v2 = math.clamp(#a5, 1, 255)
    local v3 = buffer.create(v1 + 6 + v2)

    buffer.writeu8(v3, 0, OP_SV_ANNOUNCE)

    local v4 = math.clamp(a1, 0, 1)
    buffer.writeu8(v3, 1, v4)

    v4 = math.clamp(a2, 3, 60)
    buffer.writeu8(v3, 2, v4)

    v4 = math.clamp(a3, 0, 2)
    buffer.writeu8(v3, 3, v4)
    buffer.writeu8(v3, 4, v1)

    if v1 > 0 then
        buffer.writestring(v3, 5, a4, v1)
    end

    local v5 = v1 + 5
    buffer.writeu8(v3, v5, v2)
    buffer.writestring(v3, v1 + 6, a5, v2)

    return v3
end

local function YJ(a1) -- Line: 4
    local v1 = buffer.len(a1)

    if v1 < 6 then
        return 0, 10, 0, "", ""
    end

    local v2 = buffer.readu8(a1, 1)
    local v3 = buffer.readu8(a1, 2)
    local v4 = buffer.readu8(a1, 3)
    local v5 = buffer.readu8(a1, 4)
    local v6 = ""

    if v5 > 0 and v5 + 5 <= v1 then
        v6 = buffer.readstring(a1, 5, v5)
    end

    local v7 = v5 + 5

    if v1 < v7 + 1 then
        return v2, v3, v4, v6, ""
    end

    v5 = buffer.readu8(a1, v7)

    if not (v5 < 1) and not (v1 < v7 + 1 + v5) then
        return v2, v3, v4, v6, (buffer.readstring(a1, v7 + 1, v5))
    end

    return v2, v3, v4, v6, ""
end

v2:IsServer()

local u227 = nil
local u228 = nil
local u229 = nil
local u230 = nil
local u231 = nil
local u232 = nil
local u233 = nil

local function Ya()
    -- Line: 4
    -- upvalues: u232 (ref), u233 (ref), u21 (val), u227 (ref), u229 (ref), u230 (ref), u228 (ref), u231 (ref)
    if u232 and u233 then
        return
    end

    local v1 = nil

    for i, j in u21:GetChildren() do
        if j.Name ~= "Network" and j.Name ~= "Net" and not j.Name:match("^Net_") then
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
                if (buffer.len(a1)) < 2 then
                    return 0
                end

                return (buffer.readu8(a1, 1))
            end,
        },
        Config = {
            WriteSaveConfig = function(a1, a2) -- Line: 4; upvalues: dy (val)
                return dy.WriteClientSaveConfig(a1, a2)
            end,
            ReadSaveConfig = function(a1) -- Line: 4
                local v1 = buffer.len(a1)

                if v1 < 4 then
                    return "", ""
                end

                local v2 = buffer.readu8(a1, 1)

                if not (v2 < 1) and not (v2 > 24) then
                    if v1 < v2 + 2 + 2 then
                        return "", ""
                    end

                    local v3 = buffer.readstring(a1, 2, v2)
                    local v4 = v2 + 2
                    local v5 = buffer.readu16(a1, v4)

                    if not (v5 < 1) and not (v5 > 2048) then
                        if v1 < v2 + 4 + v5 then
                            return "", ""
                        end

                        return v3, (buffer.readstring(a1, v2 + 4, v5))
                    end

                    return "", ""
                end

                return "", ""
            end,
            WriteLoadConfig = function(a1) -- Line: 4; upvalues: r (val), OP_CL_LOAD_CONFIG (val)
                return r(OP_CL_LOAD_CONFIG, a1, 32)
            end,
            ReadLoadConfig = function(a1) -- Line: 4; upvalues: O (val)
                return O(a1, 32)
            end,
            WriteConfigResponse = function(a1, a2, a3) -- Line: 4; upvalues: OP_SV_CONFIG_RESPONSE (val)
                local v1 = math.clamp(#a2, 0, 24)
                local v2 = math.clamp(#a3, 0, 2048)
                local v3 = buffer.create(v1 + 3 + 2 + v2)

                buffer.writeu8(v3, 0, OP_SV_CONFIG_RESPONSE)

                local v4 = if not a1 then 0 else 1
                buffer.writeu8(v3, 1, v4)
                buffer.writeu8(v3, 2, v1)

                if v1 > 0 then
                    buffer.writestring(v3, 3, a2, v1)
                end

                local v5 = v1 + 3
                buffer.writeu16(v3, v5, v2)

                if v2 > 0 then
                    buffer.writestring(v3, v1 + 5, a3, v2)
                end

                return v3
            end,
            ReadConfigResponse = function(a1) -- Line: 4
                local v1 = buffer.readu8(a1, 1) == 1
                local v2 = buffer.readu8(a1, 2)
                local v3 = v2 > 0 and buffer.readstring(a1, 3, v2) or ""
                local v4 = v2 + 3
                local v5 = buffer.readu16(a1, v4)

                return v1, v3, v5 > 0 and buffer.readstring(a1, v2 + 5, v5) or ""
            end,
            WriteDeleteConfig = function(a1) -- Line: 4; upvalues: r (val), OP_CL_DELETE_CONFIG (val)
                return r(OP_CL_DELETE_CONFIG, a1, 24)
            end,
            ReadDeleteConfig = function(a1) -- Line: 4; upvalues: O (val)
                return O(a1, 24)
            end,
            WriteUserConfigs = function(a1) -- Line: 4; upvalues: d (val), OP_SV_USER_CONFIGS (val)
                local v1, v2, v3, v4
                local v5 = math.clamp(#a1, 0, 32)
                local v6 = 2

                for i = 1, v5 do
                    v1 = math.clamp(#a1[i].name, 1, 24)
                    v2 = math.clamp(#a1[i].data, 1, 2048)
                    v6 = v6 + (v1 + 5 + 2 + v2)
                end

                local v7 = d(v6)
                buffer.writeu8(v7, 0, OP_SV_USER_CONFIGS)
                buffer.writeu8(v7, 1, v5)

                v6 = 2

                for j = 1, v5 do
                    v2 = a1[j].id or 0
                    v3 = math.clamp(#a1[j].name, 1, 24)
                    v4 = math.clamp(#a1[j].data, 1, 2048)

                    buffer.writeu32(v7, v6, v2)

                    v6 = v6 + 4
                    buffer.writeu8(v7, v6, v3)
                    buffer.writestring(v7, v6 + 1, a1[j].name, v3)

                    v6 = v6 + (v3 + 1)
                    buffer.writeu16(v7, v6, v4)
                    buffer.writestring(v7, v6 + 2, a1[j].data, v4)

                    v6 = v6 + (v4 + 2)
                end

                return v7
            end,
            ReadUserConfigs = function(a1) -- Line: 4
                local v1, v2, v3, v4
                local v5 = {}
                local v6 = {}
                local v7 = 2

                for i = 1, (buffer.readu8(a1, 1)) do
                    v3 = buffer.readu32(a1, v7)
                    v7 = v7 + 4
                    v4 = buffer.readu8(a1, v7)
                    v1 = buffer.readstring(a1, v7 + 1, v4)
                    v7 = v7 + (v4 + 1)
                    v4 = buffer.readu16(a1, v7)
                    v2 = buffer.readstring(a1, v7 + 2, v4)
                    v7 = v7 + (v4 + 2)
                    v5[v1] = v2
                    v6[v1] = v3
                end

                return v5, v6
            end,
            WriteSaveCrosshair = function(a1) -- Line: 4; upvalues: dy (val)
                return dy.WriteClientSaveCrosshair(a1)
            end,
            ReadSaveCrosshair = function(a1) -- Line: 4
                local v1 = buffer.len(a1)

                if v1 < 3 then
                    return ""
                end

                local v2 = buffer.readu16(a1, 1)

                if not (v2 < 1) and not (v2 > 4096) then
                    if v1 < v2 + 3 then
                        return ""
                    end

                    return buffer.readstring(a1, 3, v2)
                end

                return ""
            end,
            WriteFetchCrosshair = function() -- Line: 4; upvalues: OP_CL_FETCH_CROSSHAIR (val)
                local v1 = buffer.create(1)
                buffer.writeu8(v1, 0, OP_CL_FETCH_CROSSHAIR)

                return v1
            end,
            WriteSyncCrosshair = function(a1) -- Line: 4; upvalues: OP_SV_SYNC_CROSSHAIR (val)
                local v1 = math.clamp(#a1, 0, 4096)
                local v2 = buffer.create(v1 + 3)

                buffer.writeu8(v2, 0, OP_SV_SYNC_CROSSHAIR)
                buffer.writeu16(v2, 1, v1)

                if v1 > 0 then
                    buffer.writestring(v2, 3, a1, v1)
                end

                return v2
            end,
            ReadSyncCrosshair = function(a1) -- Line: 4
                local v1 = buffer.readu16(a1, 1)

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
            ReadServerAnnounce = YJ,
        },
        Misc = {
            WriteMapVote = function(a1) -- Line: 4; upvalues: dy (val)
                return dy.WriteMapVote(a1)
            end,
            ReadMapVote = function(a1) -- Line: 4
                if (buffer.len(a1)) < 2 then
                    return 0
                end

                return (buffer.readu8(a1, 1))
            end,
            WriteClientSetClantag = function(a1) -- Line: 4; upvalues: d (val), OP_CL_SET_CLANTAG (val)
                local v1 = math.clamp(#(if not a1 then "" else tostring(a1)), 0, 32)
                local v2 = d(v1 + 2)

                buffer.writeu8(v2, 0, OP_CL_SET_CLANTAG)
                buffer.writeu8(v2, 1, v1)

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
        Send = function(a1, a2, a3) -- Line: 4; upvalues: Ya (val), u231 (ref), u233 (ref), u229 (ref), u232 (ref)
            Ya()

            if a3 ~= false then
                if u229 and u232 then
                    u229(u232, a1, a2)
                end

                return
            end

            if u231 and u233 then
                u231(u233, a1, a2)
            end
        end,
        Broadcast = function(a1, a2) -- Line: 4; upvalues: Ya (val), u231 (ref), u233 (ref), u22 (val), u230 (ref), u232 (ref)
            Ya()

            if a2 ~= false then
                if u230 and u232 then
                    u230(u232, a1)
                end

                return
            end

            if u231 and u233 then
                for i, j in u22:GetPlayers() do
                    u231(u233, j, a1)
                end
            end
        end,
        BroadcastExcept = function(a1, a2, a3) -- Line: 4; upvalues: Ya (val), u22 (val), u231 (ref), u233 (ref), u229 (ref), u232 (ref)
            Ya()

            for i, j in u22:GetPlayers() do
                if j ~= a1 then
                    if a3 ~= false then
                        if u229 and u232 then
                            u229(u232, j, a2)
                        end
                    elseif u231 and u233 then
                        u231(u233, j, a2)
                    end
                end
            end
        end,
    },
}

if not v3.IsTrusted(v4, true) then
    error("[SEC_VIOLATION] Net access denied: unauthorized caller context")
end

function Yk(a1) -- Line: 4; upvalues: Yk (val)
    if type(a1) == "table" and not table.isfrozen(a1) then
        for i, j in a1 do
            if type(j) == "table" then
                Yk(j)
            end
        end

        table.freeze(a1)
    end
end

Yk(v2)

return v2

========== PLAYER CLIENT CF ==========
SOURCE BYTES=871616

CF MATCHES: GetReliableEvent, GetUnreliableEvent, SendMoveConfig
           if localCollide.Parent then
                pcall(function() -- Line: 4; upvalues: u48 (val)
                    localCollide.Parent:PivotTo(u48)
                end)
            end
        end

        CurrentCamera = workspace.CurrentCamera or CurrentCamera

        if CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            local v1 = u2538(a1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
            CurrentCamera.CFrame = v1
            CurrentCamera.Focus = v1
        end
    end

    if v14 then
        v14(function() -- Line: 4; upvalues: LocalPlayer (val), Rk (val)
            local Characters = workspace:FindFirstChild("Characters")
            local Character = Characters and Characters:FindFirstChild(LocalPlayer.Name)
                or LocalPlayer.Character
            local _localCollide = Character and Character:FindFirstChild("Collide") or localCollide
            local v1 = if LocalPlayer:GetAttribute("Team") ~= "T" then
                Vector3.new(-224.47000122070312, 838, -542.9000244140625)
            else
                Vector3.new(-334.1199951171875, 845, -759.4299926757812)

            Rk(if not _localCollide then v1 else if not ((math.abs(_localCollide.Position.Y)) < 5000) then v1 else _localCollide.Position)
        end)
    end
end

local u2180 = require(u1748:WaitForChild("ds"))
u2180.Init()

local u2729 = u1934.GetUnreliableEvent()
local u2752 = u1934.GetReliableEvent()
local u2775 = 0
local u2818 = nil
local u2841 = nil
local u2864 = nil
local u2887 = nil
local da = require(u1748:WaitForChild("da"))

function da.OnLocalJumped(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerJump then
        u2180.OnLocalPlayerJump(a1)
    end
end

function da.OnLocalLanded(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerLand then
        u2180.OnLocalPlayerLand(a1)
    end
end

local EnumToId = eh.EnumToId
local IdToEnum = eh.IdToEnum
local u2958 = require(u1748:WaitForChild("en"))
local u2980 = true
local u3002 = false
local u3024 = true
local u3046 = false
local u3068 = false
local u409 = false
local u410 = 0

u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)

local u419 = false
local u420 = nil

local function RB(a1)
    -- Line: 4
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u2316 (val)
    -- upvalues: u2980 (ref), u3002 (ref), u3068 (ref), u420 (ref), u1934 (val)
    local v1, v2, v3
    u419 = false
    local v4 = if not u2058 or u2058.Overrides.Yaw == nil then
        u410
    else
        math.round((math.deg(u2058.Overrides.Yaw)))
    local YawModifier_2 = if not u2058 or u2058.Overrides.YawModifier == nil then
        u17 and u17.AntiAimYawModifier
    else
        if type(u2058.Overrides.YawModifier) ~= "string" then
            u17 and u17.AntiAimYawModifier
        else
            u2058.Overrides.YawModifier
    local v5 = 0

    if YawModifier_2 == "Center" or YawModifier_2 == "Jitter" then
        v5 = 1
    elseif YawModifier_2 == "Offset" then
        v5 = 2
    elseif YawModifier_2 == "Random" then
        v5 = 3
    elseif YawModifier_2 == "Spin" then
        v5 = 4
    elseif YawModifier_2 == "3-Way" then
        v5 = 5
    elseif YawModifier_2 == "5-Way" then
        v5 = 6
    end

    local FakeLagLimit = if not u2058 then
        if not u2058 then
            if not u17 then 0 else if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
        else
            if not u2058.IsFakeLagActive() then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                u2058.GetFakeLagLimit()
    else
        if not u2058.GetConfiguredFakeLagLimit then
            if not u2058 then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                if not u2058.IsFakeLagActive() then
                    if not u17 then
                        0
                    else
                        if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
                else
                    u2058.GetFakeLagLimit()
        else
            u2058.GetConfiguredFakeLagLimit()
    local v6 = u17 and u17.DoubleTapIsCharging == true
    local v7 = u17 and u17.GetFakeDuckActive and u17.GetFakeDuckActive() or false

    if not u17 then
        v3 = false
    else
        v3 = true

        if u17.AntiAimAtTargets ~= true then
            v3 = false
        end
    end

    local AntiAimYawModifierOffset = u17 and u17.AntiAimYawModifierOffset or 0
    local v8 = u17 and u17.AutoStop == true
    local AutoStopOptions = v8

    if AutoStopOptions then
        AutoStopOptions = false

        if u17.RagebotWantsAutoStop == true then
            AutoStopOptions = u17.AutoStopOptions and u17.AutoStopOptions.IfAir == true
        end
    end

    local v9 = u3024 or v8
    v8 = u3046 or AutoStopOptions == true

    u2316.SetMovementOptions(u2980, u3002, v9, v8, u3068)
    u2316.SetFakeLagUi(FakeLagLimit)

    local v10 = if not u2058 then 0 else u2058.GetFakePitchAngle()
    local v11 = if not u2058 then 0 else u2058.GetRollAngle()
    local format = string.format
    local v12 = tostring(u2980)
    local v13 = tostring(u3002)
    local v14 = tostring(v9)
    local v15 = tostring(if not u2058 then u409 else u2058.IsYawActive())
    local v16 = tostring(v8)
    local v17 = tostring(v3)
    local v18 = tostring(v6)
    local v19 = tostring(v7)
    local v20 = u3068
    local v21 = format("%s_%s_%s_%s_%d_%s_%s_%d_%d_%d_%s_%s_%d_%d_%d_%s", v12, v13, v14, v15, v4, v16, v17, v5, AntiAimYawModifierOffset, FakeLagLimit, v18, v19, if not u2058 then 0 else u2058.GetExtendedAngles(), v10, v11, (tostring(v20)))

    if a1 == true then
        u420 = nil
    end

    if not a1 and v21 == u420 then
        return
    end

    u420 = v21
    u1934.SendMoveConfig(u2980, u3002, v9, v1, v4, v8, v3, v5, AntiAimYawModifierOffset, FakeLagLimit, v6, v7, v2, v10, v11, u3068)
end

local function u2795(a1, a2) -- Line: 4; upvalues: RB (val), u420 (ref), u419 (ref)
    if a1 == true then
        RB(a2)
        return
    end

    if a2 == true then
        u420 = nil
    end

    if not u419 then
        u419 = true
        task.defer(RB)
    end
end

if u2058 then
    u2058.SyncMoveConfig = u2795
end

function u2514.SetBhopEnabled(a1)
    -- Line: 4
    -- upvalues: u2980 (ref), u2316 (val), u3002 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u2980 = true
    u2316.SetMovementOptions(true, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.GetBhopEnabled() -- Line: 4
    return true
end

function u2514.SetWasdStrafeEnabled(a1)
    -- Line: 4
    -- upvalues: u3002 (ref), u2316 (val), u2980 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3002 = a1
    u2316.SetMovementOptions(u2980, a1, u3024, u3046, u3068)
    u2795()
end

function u2514.GetWasdStrafeEnabled() -- Line: 4; upvalues: u3002 (ref)
    return u3002
end

function u2514.SetFastStopEnabled(a1)
    -- Line: 4
    -- upvalues: u3024 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3024 = a1
    u2316.SetMovementOptions(u2980, u3002, a1, u3046, u3068)
    u2795()
end

function u2514.GetFastStopEnabled() -- Line: 4; upvalues: u3024 (ref)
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
      

CF MATCHES: FakeLagChoking, UnchokeFakeLag
    AntiAimYawOffset = 0,
        AntiAimAtTargets = false,
        AntiAimYawModifier = "Disabled",
        AntiAimYawModifierOffset = 0,
        CurrentLocalAntiAimYaw = 0,
        LastRagebotSlotId = nil,
        Hitparts = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        Multipoints = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        MultipointScale = 0,
        FakeLag = false,
        FakeLagLimit = 14,
        FakeLagVariability = 0,
        ShowFake = false,
        FakeLagVisualizer = false,
        Backtrack = false,
        BacktrackTicks = 4,
        Manuals = false,
        ActiveManual = nil,
        ManualIndicators = false,
        ManualIndicatorsOffset = 80,
        ManualIndicatorsScale = 1,
        LastSentPos = Vector3.new(0, 0, 0),
        LastSentYaw = 0,
        LastSentFeetYaw = 0,
        LastSentFakeFeetYaw = nil,
        LastSentFakeTwist = nil,
        LastSentPitch = nil,
        LaggedFeetYaw = 0,
        LaggedFakeFeetYaw = nil,
        LaggedFakeTwist = nil,
        LaggedPitch = nil,
        FakeLagChoking = false,
        FakeLagUnchokeTriggered = false,
        ChokedAnimDuration = 0,
        FlushChokedPackets = nil,
        UnchokeFakeLag = nil,
        PendingShot = false,
        PendingShotYaw = nil,
        PendingShotPitch = nil,
        NoViewmodelBob = false,
        VMScale = 0.2,
        NoRecoil = false,
        BodyYaw = false,
        BodyYawInverter = false,
        BodyYawLeftLimit = 84,
        BodyYawRightLimit = 84,
        BodyYawFreestandingMode = "Off",
        BodyYawFreestanding = false,
        FreestandingDisableModifiers = false,
        FreestandingInverter = nil,
        FreestandingYaw = nil,
        FreestandingDebugData = nil,
        BodyYawOptions = {Jitter = false, RandomizeJitter = false, AntiBruteforce = false, AvoidOverlap = false},
        BodyYawAntiBruteforceInvert = false,
        BodyYawAntiBruteforceLastHitTime = 0,
        BodyYawJitterState = false,
        BodyYawJitterNextTime = 0,
        TriggerAntiBruteforce = nil,
        DoubleTap = false,
        DoubleTapActive = false,
        DoubleTapChargedTicks = 0,
        DoubleTapIsCharging = false,
        DoubleTapShifting = false,
        DoubleTapRechargeCooldownTicks = 0,
        DoubleTapKey = "NONE",
        DoubleTapMode = "Toggle",
        DoubleTapKeybind = nil,
        ExecuteDoubleTapShift = nil,
        ResetDoubleTap = nil,
        SetDoubleTapActive = nil,
        FakeDuck = false,
        FakeDuckActive = false,
        FakeDuckKey = "NONE",
        FakeDuckMode = "Hold",
        FakeDuckKeybind = nil,
        SetFakeDuckActive = nil,
        GetFakeDuckActive = nil,
        SyncMoveConfig = nil,
        Knifebot = false,
        Karambit = false,
        Butterfly = false,
        SmoothCamFollow = false,
        SmoothCamFollowAmount = 50,
        CurrentRagebotTargetSlot = nil,
    }
    v1.LastRagebotSlotId = nil

    return v1
end)()
u17.SyncMoveConfig = u2795
u2514.HvHCombat = u17

if da then
    da.HvHCombat = u17
end

do
    local function Ru()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref)
        local v1 = LocalPlayer:GetAttribute("Karambit") == true
        u17.Karambit = v1

        if u1934 and u1934.SendSetKarambit then
            u1934.SendSetKarambit(v1)
        end

        if v1 and LocalPlayer:GetAttribute("Butterfly") == true then
            return
        end

        if u67 and u68 then
            local EquippedItem = u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Knife" then
                if u69 and u1887 then
                    u1887(u69, "Knife")
                end

                u68:StopLayer(4)
                u68:StopLayer(3)
                u68:PlayAnim(if not v1 then "KnifeHold" else "KarambitHold", true)
                u68:PlayAnim(if not v1 then "KnifeEquip" else "KarambitEquip", true)
            end
        end
    end

    function u17.SetKarambit(a1) -- Line: 4; upvalues: Ru (val)
        Ru()
    end

    local function Rq()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref), Ru (val)
        local v1 = LocalPlayer:GetAttribute("Butterfly") == true
        u17.Butterfly = v1

        if u1934 and u1934.SendSetKarambit then
            u1

CF MATCHES: UnchokeFakeLag
u2058.GetYawOffset()
end

function u17.SetAntiAimAtTargets(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.AntiAimAtTargets = a1 == true
    u2058.SetAtTargets(a1)
    u2795()
end

function u17.GetAntiAimAtTargets() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetAtTargets()
end

function u17.SetAntiAimYawModifier(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.AntiAimYawModifier = a1 or "Disabled"
    u2058.SetYawModifier(a1)
    u2795()
end

function u17.GetAntiAimYawModifier() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetYawModifier()
end

function u17.SetAntiAimYawModifierOffset(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.AntiAimYawModifierOffset = a1 or 0
    u2058.SetYawModifierOffset(a1)
    u2795()
end

function u17.GetAntiAimYawModifierOffset() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetYawModifierOffset()
end

function u17.SetFakeLagEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.FakeLag = a1 == true
    u2058.SetFakeLagEnabled(a1)
    u2795()
end

function u17.GetFakeLagEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFakeLagEnabled()
end

function u17.SetFakeLagLimit(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    local v1 = math.clamp(math.floor(a1 or 14), 0, 14)

    if v1 < (u17.FakeLagLimit or 14) and u17.UnchokeFakeLag then
        u17.UnchokeFakeLag()
    end

    u17.FakeLagLimit = v1
    u2058.SetFakeLagLimit(v1)
    u2795()
end

function u17.GetFakeLagLimit() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFakeLagLimit()
end

function u17.SetFakeLagVariability(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val)
    local v1 = math.clamp(math.floor(a1 or 0), 0, 100)
    u17.FakeLagVariability = v1

    u2058.SetFakeLagVariability(v1)
end

function u17.GetFakeLagVariability() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetFakeLagVariability()
end

function u17.SetShowFakeEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2036 (val)
    u17.ShowFake = a1 == true

    if u2036 then
        u2036.SetVisible(a1 == true)
    end
end

function u17.GetShowFakeEnabled() -- Line: 4; upvalues: u17 (ref)
    return u17.ShowFake == true
end

function u17.SetFakeLagVisualizerEnabled(a1) -- Line: 4; upvalues: u17 (ref)
    u17.FakeLagVisualizer = a1 == true
end

function u17.GetFakeLagVisualizerEnabled() -- Line: 4; upvalues: u17 (ref)
    return u17.FakeLagVisualizer == true
end

function u17.SetBacktrackEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2056 (val)
    u17.Backtrack = a1 == true

    if a1 ~= true and u2056 and u2056.SetAllVisible then
        u2056.SetAllVisible(false)
    end
end

function u17.GetBacktrackEnabled() -- Line: 4; upvalues: u17 (ref)
    return u17.Backtrack == true
end

u17.BacktrackVisualize = true

function u17.SetBacktrackVisualize(a1) -- Line: 4; upvalues: u17 (ref), u2056 (val)
    u17.BacktrackVisualize = a1 == true

    if a1 ~= true and u2056 and u2056.SetAllVisible then
        u2056.SetAllVisible(false)
    end
end

function u17.GetBacktrackVisualize() -- Line: 4; upvalues: u17 (ref)
    return u17.BacktrackVisualize == true
end

local u3090 = nil
local u3110 = nil

function u17.GetBacktrackSnapshot(a1) -- Line: 4; upvalues: u3090 (ref)
    if u3090 then
        return u3090(a1)
    end

    return nil
end

function u17.GetBacktrackInterpolated(a1, a2) -- Line: 4; upvalues: u3110 (ref)
    if u3110 then
        return u3110(a1, a2)
    end

    return false, 0, 0, 0, 0, 0, 0, 0, false, nil
end

function u17.SetManualsEnabled(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.Manuals = a1 == true
    u2058.SetManualsEnabled(a1)

    if not u17.Manuals then
        u17.ActiveManual = nil
        u2058.SetActiveManual(nil)
    end

    u2795()
end

function u17.GetManualsEnabled() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetManualsEnabled()
end

function u17.SetActiveManual(a1) -- Line: 4; upvalues: u17 (ref), u2058 (val), u2795 (ref)
    u17.ActiveManual = a1
    u2058.SetActiveManual(a1)
    u2795()
end

function u17.GetActiveManual() -- Line: 4; upvalues: u2058 (val)
    return u2058.GetActiveManual()
end

function u17.SetManualIndicators(a1) -- Line: 4; upvalues: u17 (ref)
    u17.ManualIndicators = a1 == true
end

function u17.GetManualIndicators() -- Line: 4; upvalues: u17 (ref)
    return u17.ManualIndicators == true
end

function u17.SetManualIndicatorsOffset(a1) -- Line: 4; upvalues: u17 (ref)
    u17.ManualIndicatorsOffset = math.clamp(a1 or 80, 0, 300)
end

function u17.GetManualIndicatorsOffset() -- Line: 4; upvalues: 

CF MATCHES: ServerSimTimeOffset
re((u1748:WaitForChild("db")))).Opcodes.SV_SNAPSHOT
        local PlaySpatial = ft.PlaySpatial
        local u11 = {}
        local u12 = {}
        local u13 = 0
        local u14 = 0
        local u15 = 0
        local u16 = -1
        local u17_2 = 0
        local u18 = -1
        local u19 = 0
        local u20 = false
        local STATE_ON_GROUND = u2224.STATE_ON_GROUND
        local STATE_FORCE_SNAP = u2224.STATE_FORCE_SNAP
        local STATE_CROUCHING = u2224.STATE_CROUCHING
        local STATE_FAKELAG = u2224.STATE_FAKELAG
        local STATE_CLIMBING = u2224.STATE_CLIMBING
        local STATE_OWNER_CORR = u2224.STATE_OWNER_CORR
        u1452.ReliableHandlers = {}
        u1452.LastRemoteKnifeHitTimes = u12

        function u1452.RegisterHandler(a1, a2) -- Line: 4; upvalues: u1452 (upval)
            u1452.ReliableHandlers[a1] = a2
        end

        local function Yh(a1) -- Line: 4; upvalues: u18 (ref), u17_2 (ref)
            if u18 == -1 then
                u18 = a1
                return a1
            end

            local v1 = (a1 - u18) % 65536

            if v1 > 32768 then
                v1 = v1 - 65536
            end

            u18 = a1
            u17_2 = u17_2 + v1

            return u17_2
        end

        function u1452.GetCurrentServerSimTime() -- Line: 4; upvalues: da (upval), u19 (ref)
            local v1 = os.clock()
            local ServerSimTimeOffset = da.ServerSimTimeOffset or u19 or 0

            return v1 + ServerSimTimeOffset
        end

        function u1452.GetEstimatedServerTick() -- Line: 4; upvalues: u20 (ref), u18 (ref), u19 (ref), u2224 (upval)
            if not u20 then
                return u18 >= 0 and u18 or 0
            end

            return (os.clock() + u19) * u2224.TICK_RATE
        end

        function u1452.FindSlotCollide(a1) -- Line: 4; upvalues: u3189 (upval), Characters (upval), u3192 (upval)
            local v1 = u3189[a1]

            if v1 then
                return v1
            end

            if Characters then
                for i, j in Characters:GetChildren() do
                    v1 = j:FindFirstChild("Collide")

                    if v1 then
                        if v1:GetAttribute("SlotId") ~= a1 and j:GetAttribute("SlotId") ~= a1 then
                            continue
                        end

                        u3189[a1] = v1
                        u3192[v1] = a1

                        return v1
                    end
                end
            end

            return nil
        end

        function u1452.ResolveWeaponPrefix(a1, a2) -- Line: 4; upvalues: u3195 (upval)
            if a1 ~= "Knife" then
                return a1
            end

            local v1 = u3195[a2]

            if a2:GetAttribute("Butterfly") == true then
                return "Butterfly"
            end

            if v1 and v1:GetAttribute("Butterfly") == true then
                return "Butterfly"
            end

            if a2:GetAttribute("Karambit") == true then
                return "Karambit"
            end

            if v1 and v1:GetAttribute("Karambit") == true then
                return "Karambit"
            end

            return a1
        end

        local function YY(a1) -- Line: 4; upvalues: u2204 (upval), dh (upval), da (upval)
            local v1 = u2204[a1]
            local v2 = v1 and dh.GetLatest(v1)

            if v2 then
                return v2.yaw
            end

            return da.Yaw[a1] or 0
        end

        function u1452.ExecuteRemoteAttack(a1, a2, a3, a4, a5, a6)
            -- Line: 4
            -- upvalues: u3134 (upval), u3132 (upval), u11 (val), u3179 (upval), u2512 (upval), u3187 (upval)
            -- upvalues: u1452 (upval), u3211 (upval), u12 (val), u2204 (upval), dh (upval), da (upval), u2486 (upval)
            -- upvalues: u2510 (upval), PlaySpatial (val), u1982 (upval), eh (upval), u17 (upval), u64 (upval)
            -- upvalues: u63 (upval), u1287 (upval), u1302 (upval), u1286 (upval), u1288 (upval)
            if a3 and a3 ~= u3134 and a1 ~= u3132 then
                local v1
                local u9 = os.clock()
                local v2 = u11[a1] or 0
                local v3 = if a2 == "Scout" then
                    0.5
                else
                    if a2 ~= "AWP" then
                        if a2 ~= "G3SG1" then
                            if a2 == "Knife" then 0.2 else if a2 ~= "Zeus" then 0.07 else 0.2
                        else
                            0.2
                    else
                        0.5

                if u9 - v2 < v3 then
                    return
                end

                u11[a1

CF MATCHES: OnAckOnly, ServerSimTimeOffset
   local v21, v22, v23, v24 = u2248.UnpackSnapshot(a1)
            local v25 = os.clock()

            if u18 ~= -1 then
                v19 = (v21 - u18) % 65536

                if v19 > 32768 then
                    v19 = v19 - 65536
                end

                u18 = v21
                u17_2 = u17_2 + v19
                v18 = u17_2
            else
                u18 = v21
                v18 = v21
            end

            local v26 = v18 * FIXED_DT - v25

            if u16 ~= -1 then
                v19 = v18 - u16

                if v19 > 0 then
                    v20 = v19 * FIXED_DT
                    local v27 = math.max(0, (math.abs(v25 - u15 - v20)) - 0.016666666666666666)
                    u14 = u14 * 0.85 + math.min(v27, 0.1) * 0.15
                end
            end

            u15 = v25
            u16 = v18

            if u20 then
                v18 = v26 - u19
                v20 = math.abs(v18)

                if not (v20 > 1.5) then
                    v20 = u19
                    u19 = v20 + v18 * (if not (v18 > 0) then 0.025 else 0.12)
                else
                    u19 = v26
                end
            else
                u19 = v26
                u20 = true
            end

            da.AdaptiveInterpDelay = math.clamp(2 * FIXED_DT + u14 * 2, 0.015625, 0.046875)
            da.PredictiveLead = 0
            da.ServerSimTimeOffset = u19

            if v23 == 0 then
                u2316.OnAckOnly(v22, u14)
                return
            end

            v26 = u2157.GetSharedParams()
            v20 = false

            for i = 1, v23 do
                v1 = v24[i]
                slotId = v1.slotId
                stateFlags = v1.stateFlags
                v3 = bit32.band(stateFlags, STATE_ON_GROUND) ~= 0
                v4 = bit32.band(stateFlags, STATE_FORCE_SNAP) ~= 0
                v5 = bit32.band(stateFlags, STATE_CROUCHING) ~= 0
                v6 = bit32.band(stateFlags, STATE_FAKELAG) ~= 0
                v7 = bit32.band(stateFlags, STATE_CLIMBING) ~= 0
                v8 = bit32.band(stateFlags, STATE_OWNER_CORR) ~= 0
                v2 = v1.duckByte / 255
                v9 = v1.tagPenaltyByte / 255

                if u3132 == nil or slotId ~= u3132 then
                    v10 = u3189[slotId]

                    if not v10 and Characters and 0.05 < v25 - u13 then
                        u13 = v25
                        v10 = u1452.FindSlotCollide(slotId)
                    end

                    if v10 and v10 ~= u3134 then
                        if not u3132 then
                            if v10.Parent and v10.Parent.Name ~= LocalPlayer.Name then
                                if not u3176[v10] or not u3176[v10].Parent then
                                    VisualSkin = v10.Parent:FindFirstChild("VisualSkin")
                                    HumanoidRootPart = VisualSkin
                                        and VisualSkin:FindFirstChild("HumanoidRootPart")
                                        or VisualSkin:IsA("Model") and VisualSkin.PrimaryPart

                                    if HumanoidRootPart and HumanoidRootPart.Parent then
                                        u3176[v10] = HumanoidRootPart

                                        if not u3179[v10] and VisualSkin and VisualSkin:IsA("Model") then
                                            u3179[v10] = (u1986.CreateController(VisualSkin))
                                        end
                                    end
                                end
                            end
                        elseif slotId ~= u3132
                            and v10.Parent
                            and v10.Parent.Name ~= LocalPlayer.Name then
                            if not u3176[v10] or not u3176[v10].Parent then
                                VisualSkin = v10.Parent:FindFirstChild("VisualSkin")
                                HumanoidRootPart = VisualSkin and VisualSkin:FindFirstChild("HumanoidRootPart")
                                    or VisualSkin:IsA("Model") and VisualSkin.PrimaryPart

                                if HumanoidRootPart and HumanoidRootPart.Parent then
                                    u3176[v10] = HumanoidRootPart

                                    if not u3179[v10] and VisualSkin and VisualSkin:IsA("Model") then
                                        u3179[v10] = (u1986.CreateController(VisualSkin))
                                    end
                                end
                            end
                        end
                    end

                    v11 = u2248.Dequ

CF MATCHES: OnAckOnly, OnSnapshot
    da.Pitch[slotId] = v12
                    da.Twist[slotId] = v13
                    da.AnimCode[slotId] = v1.animCode
                    da.Crouching[slotId] = v5
                    da.ScopeLevel[slotId] = v1.scopeLevel
                    v17 = if not v6 then 0 else 1
                    da.FakeLag[slotId] = v17
                    v16 = da
                    ExtendedAngles = da.ExtendedAngles or {}
                    v16.ExtendedAngles = ExtendedAngles
                    da.ExtendedAngles[slotId] = v14
                    v16 = da
                    RollAngles = da.RollAngles or {}
                    v16.RollAngles = RollAngles
                    da.RollAngles[slotId] = v15

                    if v4 then
                        da.DTTeleported[slotId] = true
                    end

                    if v10 and u3179[v10] then
                        u3179[v10].ExtendedAngle = v14
                        u3179[v10].RollAngle = v15
                    end

                    v10 = u2204[slotId]

                    if not v10 then
                        v10 = dh.CreateState()
                        u2204[slotId] = v10
                    end

                    dh.PushSnapshot(v10, v21, v1.pos, v1.vel, v3, v5, v2, v11, v12, v13, v1.animCode, v1.scopeLevel, v14, v15, v6, v4, v25)
                else
                    v20 = true
                    u2316.OnSnapshot(v21, v22, v1.pos, v1.vel, v3, v5, v2, v7, v9, v4, v8, u14, v26)

                    if v8 or v4 then
                        v10 = u2316.GetPos()
                        v11 = u2316.GetVel()
                        X = v10.X
                        Y = v10.Y
                        Z = v10.Z
                        u1286 = X
                        u1287 = Y
                        u1288 = Z
                        X_2 = v11.X
                        Y_2 = v11.Y
                        Z_2 = v11.Z
                        u1296 = X_2
                        u1297 = Y_2
                        u1298 = Z_2
                        u1301 = u2316.IsOnGround()
                        u1302 = u2316.IsCrouching()
                        u1303 = u2316.GetDuckAmount()
                        u1304 = u1303
                        u1305 = u2316.IsClimbing()
                        u1322 = u2316.GetClientTick()
                    end
                end
            end

            if not v20 then
                u2316.OnAckOnly(v22, u14)
            end
        end)
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), ft (val), u1452 (val), u63 (ref), u64 (ref), u2775 (ref), u1286 (ref), u1287 (ref)
        -- upvalues: u1288 (ref), u1289 (ref), u1290 (ref), u1291 (ref), u1293 (ref), u1294 (ref), u1295 (ref)
        -- upvalues: u1296 (ref), u1297 (ref), u1298 (ref), u1301 (ref), u1302 (ref), u1303 (ref), u1304 (ref)
        -- upvalues: u1305 (ref), u2316 (val), u3132 (ref), u1322 (ref), u1817 (ref), u1841 (ref), da (val), u1266 (val)
        -- upvalues: u1272 (ref), u1274 (ref), u1273 (ref), u1267 (ref), u1430 (ref), u1271 (ref), u1275 (ref)
        -- upvalues: u1326 (ref), u1327 (ref), u1675 (val), u2061 (val), LocalPlayer (val), DUCK_BOX (val)
        -- upvalues: STAND_BOX (val), u3134 (ref), u1310 (ref), u3205 (ref), u69 (ref), u2414 (val), u17 (ref)
        -- upvalues: u2752 (val), u2980 (ref), u3002 (ref), u3024 (ref), u2795 (ref), u67 (ref), EnumToId (val)
        -- upvalues: u3189 (val), u1645 (ref), u3179 (val), u2512 (val), u3212 (val), u1586 (val), u3176 (val)
        -- upvalues: u1887 (ref), u2056 (val), u2109 (val), u2204 (val), dh (val), u3184 (val), u1647 (val)
        local db = require(u1748:WaitForChild("db"))
        local ReadSpawnPacket = db.Packets.ReadSpawnPacket
        local WriteWorldSync = db.Packets.Movement.WriteWorldSync
        local ReadPlayerRespawn = db.Packets.ReadPlayerRespawn
        local ReadServerWeaponAction = db.Packets.ReadServerWeaponAction
        local SV_SPAWN = db.Opcodes.SV_SPAWN
        local SV_BACKPACK_SYNC = db.Opcodes.SV_BACKPACK_SYNC
        local SV_WEAPON_ACTION = db.Opcodes.SV_WEAPON_ACTION
        local SV_FULL_PLAYER_STATE = db.Opcodes.SV_FULL_PLAYER_STATE
        local SV_PLAYER_RESPAWN = db.Opcodes.SV_PLAYER_RESPAWN
        local PlaySpatial = ft.PlaySpatial
        local PlaySequence = ft.PlaySequence
        local u30 = {}
        local u31 = nil
        local u32 = nil

        u1452.RegisterHandler(
            SV_SPAWN,
            function(a1, a2)
                -- Line: 4
                -- upvalues: ReadSpawnPacket (val), u63 (upval), u64 (upval), u31 (ref), u32 (ref), u2775 (upval)
                -- upvalues: u1286 (upval), u1287 (upval), u1288 (upval), u1289 (upval), u1290 (upval), u1291 (upval)
                -- upvalues: u1293 (upval), u1294 (upval), u1295 (upval), u1296 (upval), u1297 (upval), u1298 (upval)
                -- upvalues: u1301 (upval), u1302 (upval), u1303 (upval), u1304 (upval), u1305 (upval), u2316 (upval)
                -- upvalues: u3132 (upval), u1322 (upval), u1817 (upval), u1841 (upval), da (upval), u1266 (upval)
                -- upvalues: u1272 (upval), u1274 (upval), u1273 (upval), u1267 (upval), u1430 (upval), u1271 (upval)
                -- upvalues: u1275 (upval), u1326 (upval), u1327 (upval), u1675 (upval), u2061 (upval)
                -- upvalues: LocalPlayer (upval), DUCK_BOX (upval), STAND_BOX (upval), u3134 (upval), u1310 (upval)
                -- upvalues: u3205 (upval), u69 (upval), u2414 (upval), u17 (upval), u2752 (upval), WriteWorldSync (val)
                -- upvalues: u2980 (upval), u3002 (upval), u3024 (upv

CF MATCHES: FireServer, ResetFakeLagQueue
     {player = LocalPlayer, slot = u3132}
                    )
                end

                local Y = u1302 and DUCK_BOX.Y or STAND_BOX.Y

                if u3134 then
                    v4 = (CFrame.new(u1286, u1287 + Y * 0.5, u1288))
                        * CFrame.Angles(0, u1310, 0)
                    u3134.CFrame = v4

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
                    e

CF MATCHES: UnchokeFakeLag
spatch < 54 then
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
                                

CF MATCHES: RemoteRenderTick, ServerSimTimeOffset, UnchokeFakeLag
atch = if Magnitude_5 then 527 else 526
                            elseif dispatch < 527 then
                                Magnitude_5 = v55.Recoil.Magnitude
                                dispatch = 527
                            else
                                v27, v28, v29, v30 = u1958.KickBack(Angle, Magnitude_5, u1319, u1320, u1313, u1314)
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
  

CF MATCHES: FireServer
ad") == true then 122 else 113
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

          

CF MATCHES: FakeLagChoking, ResetFakeLagQueue, UnchokeFakeLag
tion(a1)
            -- Line: 4
            -- upvalues: u40 (val), u39 (val), u41 (val), u43 (val), u42 (val)
            local v1 = table.find(u40, a1)

            if v1 then
                local v2 = table.remove(u40, v1)

                if v2 then
                    u39(u41[v2], u43[v2])

                    u41[v2] = nil
                    u43[v2] = nil
                    local v3 = u42[v2]

                    if v3 then
                        for i, j in v3 do
                            j:Disconnect()
                        end

                        u42[v2] = nil
                    end
                end
            end
        end)

        for j, k in workspace:GetChildren() do
            hg(k)
        end
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1451 (val), u17 (ref), u2058 (val), da (val), u2296 (val), u3165 (ref), u1286 (ref), u1287 (ref)
        -- upvalues: u1288 (ref)
        u1451.a = 0
        u1451.b = 6
        u1451.e = -999999
        u1451.c = -999999
        u1451.d = -999
        u1451.f = nil
        u1451.j = false

        local function hA() -- Line: 4; upvalues: u1451 (upval)
            u1451.e = -999999
            u1451.c = -999999
            u1451.d = -999
            u1451.f = nil
            u1451.j = false
        end

        u17.ResetDeltaSentCache = hA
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

        function u1451.s(a1)
            -- Line: 4
            -- upvalues: u17 (upval), u1305 (upval), u1286 (upval), u1288 (upval), u2958 (upval)
            if a1 then
                return false
            end

            if u17.DoubleTap and u17.DoubleTapActive then
                if u17.PeekAssist
                    and u17.PeekAssistActive
                    and u17.PeekAssistOrigin
                    and not u1305 then
                    local PeekAssistOrigin = u17.PeekAssistOrigin
                    local v1 = PeekAssistOrigin.X - u1286
                    local v2 = PeekAssistOrigin.Z - u1288

                    if 0.5625 < v1 * v1 + v2 * v2 then
                        if u17.PeekAssistRetreatMode == "On shot"
                            and u17.PeekAssistIsRetreating == true then
                            return false
                        end

                        if u17.PeekAssistRetreatMode == "On key release"
                            and not u2958.IsActionDown("MoveForward")
                            and not u2958.IsActionDown("MoveBackward")
                            and not u2958.IsActionDown("MoveLeft")
                            and not u2958.IsActionDown("MoveRight") then
                            return false
                        end
                    end
                end

                return true
            end

            return false
        end

        function u17.ShiftWeaponTimersForDT(a1, a2)
            -- Line: 4
            -- upvalues: u2272 (upval), FIXED_DT (upval), u67 (upval), u1958 (upval), u1430 (upval), u1271 (upval)
            -- upvalues: u1269 (upval), u1268 (upval), u0 (ref), u1275 (upval)
            local v1 = (math.clamp(a1 or u2272.GetEffectiveTicks(), 1, 16)) * FIXED_DT
            local v2 = u67 and u67:GetEquippedItem()
            local v3 = v2 and u1958.Weapons[v2.Id]

            if v2 and v2.Id == "Deagle" then
                u1430 = u1430 - v1
                u1271 = u1271 - v1
                u1269 = u1269 - v1
                u1268 = u1268 - v1

                if a2 then
                    local FireRat

CF MATCHES: FakeLagChoking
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

       

CF MATCHES: ServerSimTimeOffset
 upvalues: u2058 (upval), u3165 (upval), u3171 (upval), u3174 (upval), u3138 (upval), u69 (upval)
                -- upvalues: u2414 (upval), u64_2 (ref), u68 (upval), u2634 (upval), u2706 (upval), u1397 (upval)
                -- upvalues: u3142 (upval), u3162 (upval), u3146 (upval), u3154 (upval), u74 (val), u1302 (upval)
                -- upvalues: u1297 (upval), u2036 (upval), u2056 (upval), u3134 (upval), u3179 (upval), u1986 (upval)
                -- upvalues: FIXED_DT (upval), u3192 (upval), u47 (val), u3205 (upval), u2204 (upval), u1452 (upval)
                -- upvalues: dh (upval), u2061 (upval), u32 (val), u33 (val), u3184 (upval), u34 (val), u35 (val)
                -- upvalues: u36 (val), u37 (val), u38 (val), u39 (val), u3195 (upval), u1647 (upval), DUCK_BOX (upval)
                -- upvalues: STAND_BOX (upval), u3187 (upval), u42 (val), u45 (val), at (upval), u3198 (upval)
                -- upvalues: u75 (val), u3207 (upval), u3182 (upval), u46 (ref)
                local AdaptiveInterpDelay, AltFunction, ArmsTransparency, BaseC0, Collide, Collide_2, CurrentCamera_2,
                    CurrentYawDelta_3, DeathStats, DeathStats_2, DeathStats_3, EquippedItem, FakePitch,
                    HumanoidRootPart, KillerName, KillerName_2, KillerSlotId, KillerSlotId_2, LaggedFakeFeetYaw,
                    LaggedFakeTwist, Parent, Parent_2, Position, PrimaryPart, ServerSimTimeOffset, UpdateSlot,
                    VisualSkin, Walk, WeaponTransparency, X, X_3, X_4, Y, Y_2, Z, Z_4, Z_5, _crouch, _isSpectating,
                    _isSpectating_2, a, a_2, a_3, b, b_2, c, c_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
                    v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31,
                    v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51
                local dispatch = 0

                while true do
                    if dispatch < 192 then
                        if dispatch < 96 then
                            if dispatch < 48 then
                                if dispatch < 24 then
                                    if dispatch < 12 then
                                        if dispatch < 6 then
                                            if dispatch < 3 then
                                                if dispatch < 1 then
                                                    CurrentCamera_2 = workspace.CurrentCamera
                                                    dispatch = if CurrentCamera_2 then 2 else 1
                                                elseif dispatch < 2 then
                                                    CurrentCamera_2 = CurrentCamera
                                                    dispatch = 2
                                                else
                                                    dispatch = if not CurrentCamera_2 then 5 else 3
                                                end
                                            elseif dispatch < 4 then
                                                dispatch = if CurrentCamera.CameraType
                                                    == Enum.CameraType.Scriptable then
                                                    5
                                                else
                                                    4
                                            elseif dispatch < 5 then
                                                CurrentCamera.CameraType = Enum.CameraType.Scriptable
                                                dispatch = 5
                                            else
                                                u1345()

                                                u7 = u7 + a1
                                                dispatch = if not (u7 >= 0.05) then 10 else 6
                                            end
                                        elseif dispatch < 9 then
                                            if dispatch < 7 then
                                                u7 = 0
                                                v2, v13 = fs.DetectHoveredDrop(CurrentCamera)
                                                dispatch = if LocalPlayer:GetAttribute("HoveredDropId")
                                                    == v2 then
                                                    8
                                                else
                                                    7
                                      

CF MATCHES: ServerSimTimeOffset
 not (dispatch7 < 408) then
                                            if not (dispatch7 < 409) then
                                                u3179[i8] = (u1986.CreateController(v7))
                                                break
                                            end

                                            if not v7:IsA("Model") then
                                                break
                                            else
                                                dispatch7 = 409
                                            end
                                        elseif not v7 then
                                            break
                                        else
                                            dispatch7 = 408
                                        end
                                    end

                                    if dispatchExit8 then
                                        break
                                    end
                                end

                                dispatch = 411
                            end
                        elseif dispatch < 414 then
                            if dispatch < 412 then
                                dispatch = if not da then 413 else 412
                            elseif dispatch < 413 then
                                ServerSimTimeOffset = da.ServerSimTimeOffset
                                dispatch = if ServerSimTimeOffset then 414 else 413
                            else
                                ServerSimTimeOffset = 0
                                dispatch = 414
                            end
                        elseif dispatch < 415 then
                            v46 = os.clock() + ServerSimTimeOffset
                            dispatch = if not da then 416 else 415
                        elseif dispatch < 416 then
                            AdaptiveInterpDelay = da.AdaptiveInterpDelay
                            dispatch = if AdaptiveInterpDelay then 417 else 416
                        else
                            AdaptiveInterpDelay = FIXED_DT * 0.65
                            dispatch = 417
                        end
                    elseif dispatch < 681 then
                        if dispatch < 420 then
                            dispatch = if dispatch < 418 then
                                if not da then 419 else 418
                            else
                                if dispatch < 419 then if da.PredictiveLead then 420 else 419 else 420
                        elseif dispatch < 679 then
                            v24 = v46 - AdaptiveInterpDelay
                            v50 = math.exp(-18 * v1)
                            v46 = 0
                            v9 = u3176
                            v10 = nil
                            v11 = nil
                            local dispatchExit9 = nil

                            for i9, i10 in v9, v10, v11 do
                                local dispatch8 = 421

                                while true do
                                    if dispatch8 < 549 then
                                        if dispatch8 < 485 then
                                            if dispatch8 < 453 then
                                                if dispatch8 < 437 then
                                                    if dispatch8 < 429 then
                                                        if dispatch8 < 425 then
                                                            if not (dispatch8 < 423) then
                                                                dispatch8 = if dispatch8 < 424 then
                                                                    if Parent.Name
                                                                        == LocalPlayer.Name then
                                                                        426
                                                                    else
                                                                        424
                                                                else
                                                                    if not u3132 then 427 else 425
                                                            elseif dispatch8 < 422 then
                                                                Parent = i9.Parent
                                                                Parent_2 = i10.Parent
                                                                dispat

CF MATCHES: RemoteRenderTick
               break
                                                else
                                                    dispatch8 = 468
                                                end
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

========== REMOTE IDENTITIES ==========
aq | UnreliableRemoteEvent | ReplicatedStorage.ex.aq
dx | RemoteEvent | ReplicatedStorage.ex.dx

========== SUMMARY ==========
OUTPUT BYTES=180686
END
