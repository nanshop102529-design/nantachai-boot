--[[ ══════════════════════════════════════════════════════════════════════
     2K HUB · Anime Pixel Legends  (AUTO PLAY + COMBAT + HERO/GEAR + SUMMON)
     สคริปต์เดียวจบ · ทุกฟีเจอร์ที่ขอ
     ══════════════════════════════════════════════════════════════════════ ]]
if getgenv().TwoK then pcall(getgenv().TwoK.Stop) end
local Hub = { Running = true, Flags = {}, Conns = {}, Pref = {}, st = {} }
getgenv().TwoK = Hub

local Players = game:GetService("Players")
local RS      = game:GetService("ReplicatedStorage")
local TPS     = game:GetService("TeleportService")
local LP      = Players.LocalPlayer
local PG      = LP:WaitForChild("PlayerGui")
local Remotes = RS:WaitForChild("Remotes", 30)

local function R(n) return Remotes and Remotes:FindFirstChild(n) end
local StoryRF   = R("Story")
local DungeonRF = R("Dungeon")
local ElemRF    = R("Elem")
local RushRF    = R("Rush")
local RaidRF    = R("Raid")
local WorldBossRF = R("WorldBoss")
local SocialRF  = R("Social")
local GearRF    = R("Gear")
local LevelRF   = R("Level")
local RollRF    = R("Roll")
local ClaimRF   = R("Claim")
local BoardRF   = R("Board")
local SetTeamEV = R("SetTeam")
local TeamSaveEV = R("TeamSave")
local SettingEV = R("Setting")
local WorldEV   = R("World")
local DataEV    = R("Data")

-- ─────────────── flags ───────────────
Hub.Flags.Diff       = 1
Hub.Flags.Chapter    = 1
Hub.Flags.SpeedLevel = 3
Hub.Flags.StageWait  = 8
Hub.Flags.ModeInt    = 4
Hub.Flags.Pull       = 1
Hub.Flags.Banner     = "Default"
Hub.Flags.KeepGems   = 0
Hub.Flags.ClaimInt   = 30
Hub.Flags.SideGuess  = true

-- ─────────────── utils ───────────────
local function log(s) print("[2K] " .. tostring(s)) end
local function notify(t, txt)
    log(t .. ": " .. tostring(txt))
    if Hub.UI then pcall(function() Hub.UI:Notify({ Title = t, Text = tostring(txt), Duration = 3 }) end) end
end

local function inv(rf, ...)
    if not rf then return false, "no remote" end
    local a = table.pack(...)
    local ok, res = pcall(function() return rf:InvokeServer(table.unpack(a, 1, a.n)) end)
    if not ok then return false, tostring(res) end
    if type(res) == "table" then
        if res.ok == false and tostring(res.msg) == "?" then return false, "bad action" end
        return res.ok ~= false, res
    end
    return (res ~= false and res ~= nil), res
end

local function evFire(name, ...)
    local e = R(name)
    if not e or not e:IsA("RemoteEvent") then return false end
    local a = table.pack(...)
    return (pcall(function() e:FireServer(table.unpack(a, 1, a.n)) end))
end

-- ยิงหลาย signature แล้วจำอันที่ผ่าน
local function attempt(rf, tag, variants)
    if not rf then return false, "no remote" end
    local pref = Hub.Pref[tag]
    if pref and variants[pref] then
        local v = variants[pref]
        local ok, res = inv(rf, table.unpack(v, 1, v.n))
        if ok then return true, nil, pref end
        local msg = (type(res) == "table") and tostring(res.msg or "") or tostring(res)
        if msg ~= "?" and msg ~= "bad action" then return false, msg, pref end
        Hub.Pref[tag] = nil
    end
    for i = 1, #variants do
        if not Hub.Running then break end
        local v = variants[i]
        local ok, res = inv(rf, table.unpack(v, 1, v.n))
        if ok then Hub.Pref[tag] = i; return true, nil, i end
        local msg = (type(res) == "table") and tostring(res.msg or "") or tostring(res)
        if msg ~= "?" and msg ~= "bad action" then Hub.Pref[tag] = i; return false, msg, i end
        task.wait(0.3)
    end
    return false, "no valid signature", nil
end

local function press(btn)
    if not btn then return false end
    local fired = false
    if getconnections then
        local ok, conns = pcall(getconnections, btn.MouseButton1Click)
        if ok and type(conns) == "table" then
            for _, c in ipairs(conns) do
                if type(c.Function) == "function" then pcall(c.Function); fired = true end
            end
        end
    end
    return fired
end

-- ─────────────── shared modules ───────────────
local function req(name)
    local s = RS:FindFirstChild("Shared")
    local m = s and s:FindFirstChild(name)
    if not m then return nil end
    local ok, t = pcall(require, m)
    if ok and type(t) == "table" then return t end
    return nil
end
local ShStory = req("Story")
local ShRaid  = req("Raid")
local ShRush  = req("BossRush")
local ShElem  = req("ElemRush")

local PER_CHAPTER = (ShStory and tonumber(ShStory.PerChapter)) or 5
local CHAPTERS    = (ShStory and tonumber(ShStory.Chapters1)) or 9

-- ─────────────── save-data table ───────────────
local D
local function data(force)
    if D and not force then return D end
    pcall(function()
        local n = 0
        for _, v in ipairs(getgc(true)) do
            n = n + 1
            if n > 400000 then break end
            if type(v) == "table" and rawget(v, "lv") ~= nil and rawget(v, "owned") ~= nil then
                D = v; return
            end
        end
    end)
    return D
end

if DataEV then
    Hub.Conns[#Hub.Conns + 1] = DataEV.OnClientEvent:Connect(function(...)
        local a = table.pack(...)
        for i = 1, a.n do
            local v = a[i]
            if type(v) == "table" and rawget(v, "lv") ~= nil and rawget(v, "owned") ~= nil then D = v end
        end
    end)
end

-- =========================================================
--  AUTO PLAY / STORY
-- =========================================================
local function storyStageNums()
    local list = {}
    if Hub.Flags.Chapter == "ALL" then
        for s = 1, CHAPTERS * PER_CHAPTER do list[#list + 1] = s end
    else
        local c = math.max(1, math.min(CHAPTERS, tonumber(Hub.Flags.Chapter) or 1))
        for i = 1, PER_CHAPTER do list[#list + 1] = (c - 1) * PER_CHAPTER + i end
    end
    return list
end

function Hub.StoryStart(stage)
    local diff = Hub.Flags.Diff or 1
    pcall(function() inv(StoryRF, "leave") end)
    task.wait(0.4)
    local ok, res = inv(StoryRF, "start", stage, diff)
    if not ok then
        task.wait(0.4)
        ok, res = inv(StoryRF, "start", stage, "normal")
    end
    return ok, res
end

function Hub.InfiniteStart()
    local diff = Hub.Flags.Diff or 1
    pcall(function() inv(StoryRF, "leave") end)
    task.wait(0.4)
    local ok = inv(StoryRF, "start", 0, diff)
    if not ok then ok = inv(StoryRF, "start", "infinite", diff) end
    return ok
end

function Hub.StoryAuto(on, repeatMode)
    Hub.Flags.StoryAuto = on
    local val = on and (repeatMode and "repeat" or true) or false
    evFire("Setting", "storyAuto", val)
    return val
end

-- =========================================================
--  MODES (Raids / Rush / Elem / WorldBoss / Dummy / Dungeon)
-- =========================================================
local function raidId()
    if ShRaid and ShRaid.List and ShRaid.List[1] then
        local e = ShRaid.List[1]
        if type(e) == "table" then return e.id or e.key end
        return e
    end
    return nil
end

local function rushId()
    if ShRush and ShRush.Rushes and ShRush.Rushes[1] then return ShRush.Rushes[1].id end
    return nil
end

local function elemKey()
    if ShElem and ShElem.List and ShElem.List[1] then
        local e = ShElem.List[1]
        if type(e) == "table" then return e.key or e.id or e.k end
        return e
    end
    return nil
end

function Hub.PlayRaid()
    local id = raidId()
    local ok, msg = attempt(RaidRF, "raid", {
        { "join", id }, { "start", id }, { "start" }, { "solo" },
    })
    return ok, msg
end

function Hub.PlayRush()
    local id = rushId()
    local ok, msg = attempt(RushRF, "rush", {
        { "start", id }, { "start" }, { "enter", id },
    })
    return ok, msg
end

function Hub.PlayElem()
    local k = elemKey()
    local ok, msg = attempt(ElemRF, "elem", {
        { "start", k }, { "start" }, { "fight", k },
    })
    return ok, msg
end

function Hub.PlayWorldBoss()
    local ok, msg = attempt(WorldBossRF, "worldboss", {
        { "fight" }, { "join" }, { "start" },
    })
    if not ok then pcall(function() WorldEV:FireServer("fight", true) end) end
    return ok, msg
end

function Hub.PlayDummy()
    local ok, msg = attempt(SocialRF, "dummy", { { "dummy" } })
    return ok, msg
end

function Hub.PlayDungeon()
    local ok, msg = attempt(DungeonRF, "dungeon", {
        { "solo" }, { "begin" }, { "start" }, { "solo", nil },
    })
    return ok, msg
end

-- =========================================================
--  COMBAT
-- =========================================================
local HP_WORDS   = { "hp", "health", "life" }
local DMG_WORDS  = { "dmg", "damage", "atk", "attack", "power", "dps" }
local COST_WORDS = { "cost", "energy", "charge", "cd", "cooldown", "mana" }

local function unitsFolder()
    local rb = PG:FindFirstChild("RollBrawl")
    if not rb then return nil end
    for _, d in ipairs(rb:GetDescendants()) do
        if d.Name == "Units" then return d end
    end
    return nil
end

local function unitIsAlly(u)
    for k, v in pairs(u:GetAttributes()) do
        local lk = string.lower(k)
        if lk == "owner" or lk == "userid" or lk == "uid" or lk == "player" then
            if v == LP.UserId or v == LP.Name then return true end
            if type(v) == "number" or type(v) == "string" then return false end
        end
        if (lk == "enemy" or lk == "isenemy" or lk == "foe") and v == true then return false end
        if (lk == "ally" or lk == "isally") and v == true then return true end
        if lk == "side" or lk == "team" then
            local s = string.lower(tostring(v))
            if string.find(s, "play", 1, true) or s == "p" or s == "ally" or string.find(s, "hero", 1, true) then return true end
            if string.find(s, "enem", 1, true) or s == "e" or string.find(s, "foe", 1, true) then return false end
        end
    end
    return nil
end

local function words(s, list)
    for _, w in ipairs(list) do
        if string.find(s, w, 1, true) then return true end
    end
    return false
end

local function patchUnit(u, ally)
    local n = 0
    for k, v in pairs(u:GetAttributes()) do
        if type(v) == "number" then
            local lk = string.lower(k)
            if ally then
                if Hub.Flags.Invincible and words(lk, HP_WORDS) and v < 1e11 then
                    pcall(function() u:SetAttribute(k, 1e12) end); n = n + 1
                elseif Hub.Flags.NoCost and words(lk, COST_WORDS) and v > 0 then
                    pcall(function() u:SetAttribute(k, 0) end); n = n + 1
                end
            else
                if Hub.Flags.NoReduction and words(lk, DMG_WORDS) and v > 0 then
                    pcall(function() u:SetAttribute(k, 0) end); n = n + 1
                end
            end
        end
    end
    return n
end

function Hub.CombatTick()
    local folder = unitsFolder()
    local patched = 0
    if folder then
        local centerX
        local okc, v = pcall(function() return folder.AbsolutePosition.X + folder.AbsoluteSize.X / 2 end)
        if okc then centerX = v end
        for _, u in ipairs(folder:GetChildren()) do
            local ally = unitIsAlly(u)
            if ally == nil and Hub.Flags.SideGuess and centerX then
                local ok, x = pcall(function() return u.AbsolutePosition.X + u.AbsoluteSize.X / 2 end)
                if ok and x then ally = (x < centerX) end
            end
            if ally ~= nil then patched = patched + patchUnit(u, ally) end
        end
    end
    local ch = LP.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if hum and Hub.Flags.Invincible then
        pcall(function() hum.MaxHealth = math.huge; hum.Health = math.huge end)
    end
    Hub.st.combatPatched = patched
    return patched
end

function Hub.DumpUnits()
    local folder = unitsFolder()
    if not folder then notify("COMBAT", "ไม่พบโฟลเดอร์ Units"); return end
    local i = 0
    for _, u in ipairs(folder:GetChildren()) do
        i = i + 1
        if i > 4 then break end
        local p = {}
        for k, v in pairs(u:GetAttributes()) do p[#p + 1] = k .. "=" .. tostring(v) end
        log(u.Name .. " [" .. u.ClassName .. "] " .. table.concat(p, ", "))
    end
    log("units = " .. tostring(#folder:GetChildren()))
end

-- =========================================================
--  HERO / TEAM / GEAR
-- =========================================================
local function charKeySet(d)
    local set = {}
    for k in pairs((d and d.lv) or {}) do set[k] = true end
    for k in pairs((d and d.owned) or {}) do set[k] = true end
    return set
end

local function rarityOf(key)
    local s = RS:FindFirstChild("Shared")
    local m = s and s:FindFirstChild("Defs")
    if not m then return 3 end
    local ok, Defs = pcall(require, m)
    if not ok or type(Defs) ~= "table" then return 3 end
    local c = (Defs.Chars or {})[key]
    if type(c) == "table" then return tonumber(c.rarity) or 3 end
    return 3
end

local function heroPower(key)
    local d = data()
    local lv    = tonumber(d and d.lv and d.lv[key]) or 1
    local evo   = (d and d.evo and d.evo[key]) and 6 or 0
    local stars = tonumber(d and d.ms and d.ms[key]) or 0
    return rarityOf(key) * 100000 + lv * 100 + evo * 5000 + stars * 300
end

local function ownedHeroes()
    local d = data(); if not d then return {} end
    local list = {}
    for key, lv in pairs(d.lv or {}) do
        if (tonumber(lv) or 0) > 0 then list[#list + 1] = { k = key, p = heroPower(key) } end
    end
    table.sort(list, function(a, b) return a.p > b.p end)
    return list
end

local function bestTeamKeys()
    local list = ownedHeroes()
    if #list == 0 then return nil end
    local out = {}
    for i = 1, math.min(4, #list) do out[i] = list[i].k end
    return out
end

local function teamList(d)
    d = d or data()
    local t = {}
    for i = 1, 4 do
        local k = d and d.team and d.team[i]
        if k then t[#t + 1] = k end
    end
    return t
end

local function gearItems(d)
    d = d or data()
    if not d or type(d.gear) ~= "table" then return {} end
    local known = charKeySet(d)
    local out = {}
    for id, g in pairs(d.gear) do
        if type(g) == "table" then
            local owner
            for _, f in ipairs({ "u", "h", "eq", "o", "c", "on", "owner", "by", "who" }) do
                local v = g[f]
                if type(v) == "string" and known[v] then owner = v; break end
            end
            out[#out + 1] = {
                id = id,
                t  = tostring(g.t or g.type or g.slot or "x"),
                l  = tonumber(g.l) or 0,
                s  = tonumber(g.s) or 0,
                r  = tonumber(g.r) or 1,
                owner = owner,
            }
        end
    end
    return out
end

local function gearScore(g) return g.r * 1000000 + g.l * 100 + g.s end

function Hub.ApplyTeam(keys, silent)
    if not keys or #keys == 0 then return false, 0 end
    local d = data()
    if d and type(d.team) == "table" then
        for i = 1, 4 do d.team[i] = keys[i] end
        pcall(function() if TeamSaveEV then TeamSaveEV:FireServer() end end)
    end
    pcall(function() if SetTeamEV then SetTeamEV:FireServer(table.unpack(keys, 1, 4)) end end)
    task.wait(0.2)
    pcall(function() if SetTeamEV then SetTeamEV:FireServer(keys) end end)
    task.wait(0.2)
    for i = 1, 4 do
        if keys[i] then
            pcall(function() if SetTeamEV then SetTeamEV:FireServer(i, keys[i]) end end)
            task.wait(0.12)
        end
    end
    task.wait(1)
    local d2 = data(true)
    local match = 0
    if d2 and type(d2.team) == "table" then
        for i = 1, 4 do
            if keys[i] and tostring(d2.team[i]) == tostring(keys[i]) then match = match + 1 end
        end
    end
    Hub.st.teamMatch = match
    if not silent then
        notify("TEAM", match >= 2 and ("จัดทีมแล้ว (" .. match .. "/4)") or "เซิร์ฟเวอร์ยังไม่รับทีม")
    end
    return match >= 2, match
end

function Hub.AutoBestTeam()
    local keys = bestTeamKeys()
    if not keys then notify("TEAM", "ไม่พบฮีโร่ที่ปลดล็อค"); return false end
    return Hub.ApplyTeam(keys)
end

function Hub.EquipBestGear(onlyTeam)
    local d = data(true)
    if not d then return 0 end
    local team = teamList(d)
    if #team == 0 then notify("GEAR", "ยังไม่มีทีม"); return 0 end
    local items = gearItems(d)
    if #items == 0 then notify("GEAR", "ไม่พบไอเทมใน D.gear"); return 0 end

    local byType = {}
    for _, g in ipairs(items) do
        byType[g.t] = byType[g.t] or {}
        table.insert(byType[g.t], g)
    end
    local queue = {}
    for _, list in pairs(byType) do
        table.sort(list, function(a, b) return gearScore(a) > gearScore(b) end)
        for i = 1, math.min(#team, #list) do
            if list[i].owner ~= team[i] then queue[#queue + 1] = { hero = team[i], id = list[i].id } end
        end
    end
    local done, lastMsg = 0, nil
    for i = 1, math.min(#queue, 16) do
        if not Hub.Running then break end
        local q = queue[i]
        local ok, msg = attempt(GearRF, "gearEquip", {
            { "equip", q.hero, q.id }, { "equip", q.id, q.hero },
        })
        if ok then done = done + 1 else lastMsg = msg end
        task.wait(0.3)
    end
    notify("GEAR", done > 0 and ("สวม gear ให้ทีม " .. done .. " ชิ้น")
        or ("สวมไม่ได้: " .. tostring(lastMsg or "?")))
    return done
end

function Hub.UpgradeGear()
    local d = data(true)
    if not d then return 0 end
    local team = teamList(d)
    local items = gearItems(d)
    local list = {}
    for _, g in ipairs(items) do
        for _, k in ipairs(team) do
            if g.owner == k then list[#list + 1] = g; break end
        end
    end
    if #list == 0 then list = items end
    table.sort(list, function(a, b) return gearScore(a) > gearScore(b) end)

    local done, lastMsg = 0, nil
    for i = 1, math.min(#list, 16) do
        if not Hub.Running then break end
        local g = list[i]
        local ok, msg = attempt(GearRF, "gearUp", {
            { "upgrade", g.id }, { "up", g.id }, { "enhance", g.id }, { "upgrade", tostring(g.id) },
        })
        if ok then done = done + 1 else lastMsg = msg end
        task.wait(0.35)
    end
    notify("GEAR", done > 0 and ("อัพเกรด gear " .. done .. " ชิ้น")
        or ("อัพเกรดไม่ได้: " .. tostring(lastMsg or "?")))
    return done
end

function Hub.UpgradeHeroes()
    local d = data(true)
    if not d then return 0 end
    local team = teamList(d)
    if #team == 0 then notify("HERO", "ยังไม่มีทีม"); return 0 end
    local done, lastMsg = 0, nil
    for _, key in ipairs(team) do
        if not Hub.Running then break end
        local gems = tonumber((data() or {}).gems) or 0
        if gems < (Hub.Flags.KeepGems or 0) then lastMsg = "gems ต่ำกว่าเพดานที่กันไว้"; break end
        local ok, msg = attempt(LevelRF, "heroUp", {
            { "scroll", key, "s" }, { "scrolls", key, "s" }, { "scroll", key, "s", "m" },
            { "use", "scroll", key }, { "scroll", key }, { "up", key }, { "levelup", key }, { "level", key },
        })
        if ok then done = done + 1 else lastMsg = msg end
        task.wait(0.45)
    end
    notify("HERO", done > 0 and ("อัพฮีโร่ " .. done .. " ตัว")
        or ("อัพไม่ได้: " .. tostring(lastMsg or "?")))
    return done
end

-- =========================================================
--  SUMMON / REWARDS
-- =========================================================
function Hub.SummonTick()
    local d = data()
    local n = Hub.Flags.Pull or 1
    local cost = (n >= 10) and 1000 or 100
    local keep = Hub.Flags.KeepGems or 0
    local gems = tonumber(d and d.gems) or 0
    if gems < keep + cost then
        if not Hub.st.gemWarn then
            Hub.st.gemWarn = true
            notify("SUMMON", "gems ไม่พอ (กันไว้ " .. keep .. ")")
        end
        return false, "gems"
    end
    Hub.st.gemWarn = false
    local banner = Hub.Flags.Banner
    local variants = {}
    if banner a
