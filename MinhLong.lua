-- MINHLONG HUD V4.5 | Blox Fruits hub: Farm / ESP / Teleport / Misc / Config / Debug
-- bảng quest lấy từ game (ReplicatedStorage.Quests), SEAS là dự phòng

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer

-- {minLevel, mob, quest, index}
local SEAS = {
[2753915549] = {
 {0,"Bandit","BanditQuest1",1},{10,"Monkey","JungleQuest",1},{15,"Gorilla","JungleQuest",2},
 {30,"Pirate","BuggyQuest1",1},{40,"Brute","BuggyQuest1",2},{60,"Desert Bandit","DesertQuest",1},
 {75,"Desert Officer","DesertQuest",2},{90,"Snow Bandit","SnowQuest",1},{100,"Snowman","SnowQuest",2},
 {120,"Chief Petty Officer","MarineQuest2",1},{150,"Sky Bandit","SkyQuest",1},{175,"Dark Master","SkyQuest",2},
 {190,"Prisoner","PrisonerQuest",1},{210,"Dangerous Prisoner","PrisonerQuest",2},
 {250,"Toga Warrior","ColosseumQuest",1},{275,"Gladiator","ColosseumQuest",2},
 {300,"Military Soldier","MagmaQuest",1},{325,"Military Spy","MagmaQuest",2},
 {375,"Fishman Warrior","FishmanQuest",1},{400,"Fishman Commando","FishmanQuest",2},
 {450,"God's Guard","SkyExp1Quest",1},{475,"Shanda","SkyExp1Quest",2},
 {525,"Royal Squad","SkyExp2Quest",1},{550,"Royal Soldier","SkyExp2Quest",2},
 {625,"Galley Pirate","FountainQuest",1},{650,"Galley Captain","FountainQuest",2},
},
[4442272183] = {
 {700,"Raider","Area1Quest",1},{725,"Mercenary","Area1Quest",2},{775,"Swan Pirate","Area2Quest",1},
 {800,"Factory Staff","Area2Quest",2},{875,"Marine Lieutenant","MarineQuest3",1},{900,"Marine Captain","MarineQuest3",2},
 {950,"Zombie","ZombieQuest",1},{975,"Vampire","ZombieQuest",2},{1000,"Snow Trooper","SnowMountainQuest",1},
 {1050,"Winter Warrior","SnowMountainQuest",2},{1100,"Lab Subordinate","IceSideQuest",1},
 {1125,"Horned Warrior","IceSideQuest",2},{1175,"Magma Ninja","FireSideQuest",1},{1200,"Lava Pirate","FireSideQuest",2},
 {1250,"Ship Deckhand","ShipQuest1",1},{1275,"Ship Engineer","ShipQuest1",2},{1300,"Ship Steward","ShipQuest2",1},
 {1325,"Ship Officer","ShipQuest2",2},{1350,"Arctic Warrior","FrostQuest",1},{1375,"Snow Lurker","FrostQuest",2},
 {1425,"Sea Soldier","ForgottenQuest",1},{1450,"Water Fighter","ForgottenQuest",2},
},
[7449423635] = {
 {1500,"Pirate Millionaire","PiratePortQuest",1},{1525,"Pistol Billionaire","PiratePortQuest",2},
 {1575,"Dragon Crew Warrior","AmazonQuest",1},{1600,"Dragon Crew Archer","AmazonQuest",2},
 {1625,"Female Islander","AmazonQuest2",1},{1650,"Giant Islander","AmazonQuest2",2},
 {1700,"Marine Commodore","MarineTreeIsland",1},{1725,"Marine Rear Admiral","MarineTreeIsland",2},
 {1775,"Fishman Raider","DeepForestIsland3",1},{1800,"Fishman Captain","DeepForestIsland3",2},
 {1825,"Forest Pirate","DeepForestIsland",1},{1850,"Mythological Pirate","DeepForestIsland",2},
 {1900,"Jungle Pirate","DeepForestIsland2",1},{1925,"Musketeer Pirate","DeepForestIsland2",2},
 {1975,"Reborn Skeleton","HauntedQuest1",1},{2000,"Living Zombie","HauntedQuest1",2},
 {2025,"Demonic Soul","HauntedQuest2",1},{2050,"Posessed Mummy","HauntedQuest2",2},
 {2075,"Peanut Scout","NutsIslandQuest",1},{2100,"Peanut President","NutsIslandQuest",2},
 {2125,"Ice Cream Chef","IceCreamIslandQuest",1},{2150,"Ice Cream Commander","IceCreamIslandQuest",2},
 {2200,"Cookie Crafter","CakeQuest1",1},{2225,"Cake Guard","CakeQuest1",2},
 {2250,"Baking Staff","CakeQuest2",1},{2275,"Head Baker","CakeQuest2",2},
 {2300,"Chocolate Bar Battler","ChocQuest1",1},{2325,"Sweet Thief","ChocQuest1",2},
 {2350,"Candy Rebel","ChocQuest2",1},{2375,"Candy Pirate","ChocQuest2",2},
 {2400,"Isle Outlaw","TikiQuest1",1},{2425,"Island Boy","TikiQuest1",2},
 {2450,"Sun-kissed Warrior","TikiQuest2",1},{2475,"Isle Champion","TikiQuest2",2},
 {2525,"Serpent Hunter","TikiQuest3",1},{2550,"Skull Slayer","TikiQuest3",2},
},
}
local BUILTIN = SEAS[game.PlaceId] or SEAS[2753915549]
local SEA_LO, SEA_HI = 0, 699
if game.PlaceId == 4442272183 then SEA_LO, SEA_HI = 700, 1499
elseif game.PlaceId == 7449423635 then SEA_LO, SEA_HI = 1500, 99999 end

-- vị trí mob lấy từ script khác (Sea 1, khớp 2 nguồn). Thêm tay: ["Tên mob"] = Vector3.new(x, y, z)
local ISLAND_POS = {
    ["Bandit"] = Vector3.new(1045.96, 27.0, 1560.82),
    ["Monkey"] = Vector3.new(-1448.52, 67.85, 11.47),
    ["Pirate"] = Vector3.new(-1103.51, 13.75, 3896.09),
}
-- FILL (tùy chọn): vị trí NPC nhận quest, key = tên quest
local QUEST_NPC = {
    -- ["HauntedQuest1"] = Vector3.new(0, 0, 0),
}

-- STATE + CONFIG
local CFG_FILE = "MinhLongHUD.json"
local SPOT_FILE = "MinhLongSpots.json"
local State = {
    Farm=false, Fast=false, Attack=false, Quest=true, Fly=false, AutoIsland=true, GameQuests=true,
    ESPPlayer=false, ESPFruit=false, ESPChest=false,
    Speed=false, InfJump=false, AFK=true,
}
local FARM_SPEED, HOVER_Y, FAST_RANGE, WALK_SPEED = 250, 15, 60, 80
local tpBusy = false
local farmNote = ""
local Spots = {} -- [seaTag .. tên mob] = Vector3 (tự học + nút Save Spot Here)
local SEA_TAG = tostring(game.PlaceId) .. "|"
local function spotKey(n) return SEA_TAG .. n end

local function saveCfg()
    pcall(function() writefile(CFG_FILE, HttpService:JSONEncode(State)) end)
end
local function loadCfg()
    pcall(function()
        if isfile(CFG_FILE) then
            for k, v in pairs(HttpService:JSONDecode(readfile(CFG_FILE))) do
                if State[k] ~= nil then State[k] = v end
            end
        end
    end)
    State.Farm = false -- không tự chạy farm khi vừa load
end
loadCfg()

local function saveSpots()
    pcall(function()
        local out = {}
        for k, v in pairs(Spots) do out[k] = {v.X, v.Y, v.Z} end
        writefile(SPOT_FILE, HttpService:JSONEncode(out))
    end)
end
pcall(function()
    if isfile(SPOT_FILE) then
        for k, t in pairs(HttpService:JSONDecode(readfile(SPOT_FILE))) do
            Spots[k] = Vector3.new(t[1], t[2], t[3])
        end
    end
end)

-- bảng quest đọc từ game; cấu trúc ReplicatedStorage.Quests theo trí nhớ, chưa verify
local function buildGameQuests()
    local list = {}
    pcall(function()
        local Q = require(RS:WaitForChild("Quests", 3))
        for qname, tiers in pairs(Q) do
            if type(qname) == "string" and type(tiers) == "table" then
                for idx, d in pairs(tiers) do
                    local lv = type(d) == "table" and tonumber(d.LevelReq)
                    if lv and lv >= SEA_LO and lv <= SEA_HI and type(d.Task) == "table" then
                        local mob, n, kills = nil, 0, 0
                        for k, v in pairs(d.Task) do mob, n, kills = k, n + 1, tonumber(v) or 0 end
                        if n == 1 and type(mob) == "string" and kills >= 3 then
                            list[#list + 1] = {lv, mob, qname, idx}
                        end
                    end
                end
            end
        end
    end)
    pcall(function()
        table.sort(list, function(a, b)
            if a[1] ~= b[1] then return a[1] < b[1] end
            if a[3] ~= b[3] then return a[3] < b[3] end
            return tostring(a[4]) < tostring(b[4])
        end)
    end)
    return list
end
local GAMEQ = {}
task.spawn(function() GAMEQ = buildGameQuests() end)

-- GUI ROOT (DisplayOrder cao để nằm trên popup exp của game)
local gui = Instance.new("ScreenGui")
gui.Name = "MinhLongHUD"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = player:WaitForChild("PlayerGui")

-- HELPERS
local function getRoot()
    local c = player.Character
    return c and c:FindFirstChild("HumanoidRootPart"), c
end
local function getLevel()
    local d = player:FindFirstChild("Data")
    local l = d and d:FindFirstChild("Level")
    return l and l.Value or 1
end
local function questList()
    return (State.GameQuests and #GAMEQ >= 8) and GAMEQ or BUILTIN
end
local function getEntry(level)
    local list = questList()
    local pick = list[1]
    for _, q in ipairs(list) do if level >= q[1] then pick = q end end
    return pick
end
local function questActive()
    local ok, v = pcall(function() return player.PlayerGui.Main.Quest.Visible end)
    return ok and v
end
-- tiêu đề quest đang hiện; đường dẫn theo trí nhớ, chưa verify
local function questMatches(mob)
    local ok, t = pcall(function()
        return player.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
    end)
    if not ok or type(t) ~= "string" then return true end -- không đọc được thì coi như khớp
    return t:lower():find(mob:lower(), 1, true) ~= nil
end
local function startQuest(e)
    pcall(function() RS.Remotes.CommF_:InvokeServer("StartQuest", e[3], e[4]) end)
end
local function abandonQuest() -- tên remote theo trí nhớ, chưa verify
    pcall(function() RS.Remotes.CommF_:InvokeServer("AbandonQuest") end)
end
local function alive(m)
    local h = m:FindFirstChildOfClass("Humanoid")
    return h and h.Health > 0 and m:FindFirstChild("HumanoidRootPart")
end
local function nearestMob(name, root)
    local best, bd = nil, math.huge
    local f = workspace:FindFirstChild("Enemies")
    if not f then return end
    for _, m in ipairs(f:GetChildren()) do
        if m.Name == name and alive(m) then
            local d = (m.HumanoidRootPart.Position - root.Position).Magnitude
            if d < bd then best, bd = m, d end
        end
    end
    return best
end

-- vị trí mob: Spots (tự học/tự lưu) > ISLAND_POS > EnemySpawns (khớp đúng tên trước, khớp lỏng sau)
local function findSpawn(name, root)
    local pos = Spots[spotKey(name)]
    if pos then return CFrame.new(pos), "saved" end
    pos = ISLAND_POS[name]
    if pos then return CFrame.new(pos), "ISLAND_POS" end
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local sp = wo and wo:FindFirstChild("EnemySpawns")
    if not sp then return nil, "no EnemySpawns folder" end
    local key = name:lower()
    local pat = "^" .. key:gsub("%p", "%%%0") .. "[^%a]"
    local best, bt, bd = nil, 4, math.huge
    for _, p in ipairs(sp:GetDescendants()) do
        if p:IsA("BasePart") then
            local n = p.Name:lower()
            local tier = (n == key and 1) or (n:find(pat) and 2) or (n:find(key, 1, true) and 3) or nil
            if tier then
                local d = (p.Position - root.Position).Magnitude
                if tier < bt or (tier == bt and d < bd) then best, bt, bd = p, tier, d end
            end
        end
    end
    if best then return best.CFrame, "EnemySpawns:" .. best.Name end
    return nil, "none"
end

local warned = {}
local function dumpSpawns(name) -- in tên spawn mẫu ra console
    if warned[name] then return end
    warned[name] = true
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local sp = wo and wo:FindFirstChild("EnemySpawns")
    if not sp then warn("MINHLONG: _WorldOrigin.EnemySpawns not found") return end
    local names, n = {}, 0
    for _, p in ipairs(sp:GetDescendants()) do
        n += 1
        if n <= 8 then names[#names + 1] = p.Name end
    end
    warn("MINHLONG: no spawn for '" .. name .. "'; EnemySpawns has " .. n .. " items, e.g. " .. table.concat(names, " | "))
end

local function equipMelee()
    local _, char = getRoot()
    if not char then return end
    local cur = char:FindFirstChildOfClass("Tool")
    if cur then return cur end
    local hum = char:FindFirstChildOfClass("Humanoid")
    for _, t in ipairs(player.Backpack:GetChildren()) do
        if t:IsA("Tool") and t.ToolTip == "Melee" then hum:EquipTool(t) return t end
    end
    local any = player.Backpack:FindFirstChildOfClass("Tool")
    if any then hum:EquipTool(any) end
    return any
end

-- force = true: bay không cần State.Farm (dùng cho Teleport)
local function goTo(cf, force)
    local root = getRoot()
    if not root then return end
    local dist = (root.Position - cf.Position).Magnitude
    if dist <= 60 then root.CFrame = cf return end
    local t = dist / FARM_SPEED
    local tw = TweenService:Create(root, TweenInfo.new(t, Enum.EasingStyle.Linear), {CFrame = cf})
    local done = false
    local con = tw.Completed:Connect(function() done = true end)
    tw:Play()
    local el = 0
    while not done and el < t + 1 and (force or State.Farm) do
        el += task.wait()
    end
    con:Disconnect()
    tw:Cancel()
end
local function tp(cf)
    if tpBusy then return end
    task.spawn(function()
        tpBusy = true
        goTo(cf + Vector3.new(0, 10, 0), true)
        tpBusy = false
    end)
end

-- DEBUG: thông tin để chụp màn hình / copy
local function fmt(v) return string.format("%.0f, %.0f, %.0f", v.X, v.Y, v.Z) end
local function debugLines()
    local L = {}
    local lv = getLevel()
    local e = getEntry(lv)
    local root = getRoot()
    local useGame = State.GameQuests and #GAMEQ >= 8
    L[#L + 1] = "place " .. game.PlaceId .. " | builtin " .. (SEAS[game.PlaceId] and "ok" or "unknown")
    L[#L + 1] = "Lv " .. lv .. " | quests " .. (useGame and ("game " .. #GAMEQ) or ("builtin " .. #BUILTIN))
    L[#L + 1] = "entry " .. e[2] .. " / " .. e[3] .. " #" .. tostring(e[4])
    local okT, title = pcall(function() return player.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text end)
    L[#L + 1] = "quest ui: active=" .. tostring(questActive()) .. " title=" .. (okT and tostring(title) or "n/a")
    if root then
        local cf, src = findSpawn(e[2], root)
        L[#L + 1] = "spot: " .. tostring(src) .. (cf and (" @ " .. fmt(cf.Position)) or "")
    end
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local spf = wo and wo:FindFirstChild("EnemySpawns")
    if spf then
        local n, names = 0, {}
        for _, p in ipairs(spf:GetDescendants()) do
            n += 1
            if n <= 6 then names[#names + 1] = p.Name end
        end
        L[#L + 1] = "EnemySpawns " .. n .. ": " .. table.concat(names, " | ")
    else
        L[#L + 1] = "EnemySpawns: not found"
    end
    local ef = workspace:FindFirstChild("Enemies")
    if ef then
        local kids = ef:GetChildren()
        local names = {}
        for i = 1, math.min(4, #kids) do names[i] = kids[i].Name end
        L[#L + 1] = "Enemies " .. #kids .. ": " .. table.concat(names, " | ")
    else
        L[#L + 1] = "Enemies: not found"
    end
    L[#L + 1] = "note: " .. (farmNote ~= "" and farmNote or "-")
    return L
end

-- NOCLIP / SPEED / INF JUMP / ANTI AFK
RunService.Stepped:Connect(function()
    if not (State.Farm or tpBusy) then return end
    local root, char = getRoot()
    if not root then return end
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") then p.CanCollide = false end
    end
    root.AssemblyLinearVelocity = Vector3.zero
end)

RunService.Heartbeat:Connect(function()
    if not State.Speed then return end
    local _, char = getRoot()
    local h = char and char:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = WALK_SPEED end
end)

UIS.JumpRequest:Connect(function()
    if not State.InfJump then return end
    local _, char = getRoot()
    local h = char and char:FindFirstChildOfClass("Humanoid")
    if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

player.Idled:Connect(function()
    if not State.AFK then return end
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- FAST ATTACK: RS.Modules.Net RE/RegisterAttack + RE/RegisterHit
-- args RegisterHit đổi theo update -> pcall + fallback Activate
local RegAttack, RegHit
task.spawn(function()
    pcall(function()
        local net = RS:WaitForChild("Modules", 5):WaitForChild("Net", 5)
        RegAttack = net:WaitForChild("RE/RegisterAttack", 5)
        RegHit = net:WaitForChild("RE/RegisterHit", 5)
    end)
end)

local function nearbyTargets(root, range)
    local list, f = {}, workspace:FindFirstChild("Enemies")
    if not f then return list end
    for _, m in ipairs(f:GetChildren()) do
        if alive(m) and (m.HumanoidRootPart.Position - root.Position).Magnitude <= range then
            list[#list + 1] = m
        end
    end
    return list
end

task.spawn(function()
    while true do
        task.wait(0.05)
        if not (State.Attack or State.Fast or State.Farm) then continue end
        local root = getRoot()
        if not root then continue end
        local tool = equipMelee()
        local fired = false
        if (State.Fast or State.Farm) and RegAttack and RegHit then
            local hits = {}
            for _, m in ipairs(nearbyTargets(root, FAST_RANGE)) do
                hits[#hits + 1] = {m, m:FindFirstChild("Head") or m.HumanoidRootPart}
            end
            if #hits > 0 then
                fired = pcall(function()
                    RegAttack:FireServer(0)
                    RegHit:FireServer(hits[1][2], hits)
                end)
            end
        end
        if not fired and tool then
            pcall(function()
                tool:Activate()
                VirtualUser:Button1Down(Vector2.new())
                VirtualUser:Button1Up(Vector2.new())
            end)
        end
    end
end)

-- AUTO FARM LEVEL + AUTO NEXT ISLAND
task.spawn(function()
    local curEntry
    local lastTry = 0
    while true do
        task.wait(0.1)
        if not State.Farm then
            curEntry = nil
            farmNote = ""
            continue
        end
        local root = getRoot()
        if not root then continue end

        local e = getEntry(getLevel())
        if curEntry and e ~= curEntry and not State.AutoIsland then e = curEntry end

        if e ~= curEntry then -- bắt đầu farm hoặc đủ level sang đảo mới
            farmNote = "-> " .. e[2]
            local npc = QUEST_NPC[e[3]]
            local dest = npc and CFrame.new(npc + Vector3.new(0, 5, 0))
            if not dest then
                local sp = findSpawn(e[2], root)
                dest = sp and sp * CFrame.new(0, HOVER_Y, 0)
            end
            if dest then goTo(dest) else dumpSpawns(e[2]) end
            if not State.Farm then continue end
            curEntry = e
            if State.Quest then
                if questActive() and not questMatches(e[2]) then
                    abandonQuest()
                    task.wait(0.3)
                end
                if not questActive() then
                    lastTry = os.clock()
                    startQuest(e)
                    task.wait(0.4)
                end
            end
        end

        -- quest xong thì nhận lại, tối đa 1 lần / 3 giây để khỏi spam remote
        if State.Quest and not questActive() and os.clock() - lastTry > 3 then
            lastTry = os.clock()
            local npc = QUEST_NPC[e[3]]
            if npc then goTo(CFrame.new(npc + Vector3.new(0, 5, 0))) end
            startQuest(e)
            task.wait(0.4)
        end

        local r = getRoot()
        if not r then continue end
        local mob = nearestMob(e[2], r)
        if mob then
            farmNote = "farming"
            while State.Farm and alive(mob) do
                local mr = mob.HumanoidRootPart
                local cf = mr.CFrame * (State.Fly and CFrame.new(0, HOVER_Y, 0) or CFrame.new(0, 0, 5))
                if State.Fly then cf = CFrame.lookAt(cf.Position, mr.Position) end
                goTo(cf)
                task.wait()
            end
        else
            local dest = findSpawn(e[2], r)
            if dest then
                farmNote = "wait spawn"
                goTo(dest * CFrame.new(0, HOVER_Y, 0))
            else
                farmNote = "no spawn: see Debug tab"
                dumpSpawns(e[2])
                task.wait(1)
            end
        end
    end
end)

-- TỰ HỌC vị trí mob: thấy mob nào trong workspace.Enemies thì lưu vị trí (theo từng Sea)
task.spawn(function()
    local dirty, last = false, 0
    while true do
        task.wait(1)
        local f = workspace:FindFirstChild("Enemies")
        if f then
            for _, m in ipairs(f:GetChildren()) do
                local hrp = m:FindFirstChild("HumanoidRootPart")
                local k = spotKey(m.Name)
                if hrp and not Spots[k] then
                    Spots[k] = hrp.Position
                    dirty = true
                end
            end
        end
        if dirty and os.clock() - last > 20 then
            saveSpots()
            dirty, last = false, os.clock()
        end
    end
end)

-- ESP (BillboardGui, quét 0.5s/lần)
local esp = {}
local function tag(inst, part, text, color)
    local b = esp[inst]
    if not b or not b.Parent then
        b = Instance.new("BillboardGui")
        b.Size = UDim2.fromOffset(140, 28)
        b.AlwaysOnTop = true
        b.StudsOffset = Vector3.new(0, 3, 0)
        local l = Instance.new("TextLabel", b)
        l.Size = UDim2.fromScale(1, 1)
        l.BackgroundTransparency = 1
        l.Font = Enum.Font.GothamBold
        l.TextSize = 13
        l.TextStrokeTransparency = 0.4
        b.Adornee = part
        b.Parent = gui
        esp[inst] = b
    end
    local l = b:FindFirstChildOfClass("TextLabel")
    l.Text, l.TextColor3 = text, color
end
local function partOf(o)
    return o:IsA("BasePart") and o or o:FindFirstChildWhichIsA("BasePart", true)
end

task.spawn(function()
    while true do
        task.wait(0.5)
        local root = getRoot()
        local seen = {}
        if root then
            if State.ESPPlayer then
                for _, p in ipairs(Players:GetPlayers()) do
                    local r = p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                    if r then
                        seen[p] = true
                        tag(p, r, p.Name .. " [" .. math.floor((r.Position - root.Position).Magnitude) .. "]", Color3.fromRGB(255, 80, 80))
                    end
                end
            end
            if State.ESPFruit or State.ESPChest then
                for _, o in ipairs(workspace:GetChildren()) do
                    local isFruit = State.ESPFruit and o:IsA("Tool") and o.Name:find("Fruit")
                    local isChest = State.ESPChest and o.Name:match("^Chest%d")
                    if isFruit or isChest then
                        local part = partOf(o)
                        if part then
                            seen[o] = true
                            tag(o, part, o.Name .. " [" .. math.floor((part.Position - root.Position).Magnitude) .. "]",
                                isFruit and Color3.fromRGB(255, 170, 40) or Color3.fromRGB(255, 235, 90))
                        end
                    end
                end
            end
        end
        for inst, b in pairs(esp) do
            if not seen[inst] then b:Destroy() esp[inst] = nil end
        end
    end
end)

-- UI
local C = {
    bg = Color3.fromRGB(13, 20, 34),
    side = Color3.fromRGB(18, 29, 48),
    row = Color3.fromRGB(24, 38, 60),
    tab = Color3.fromRGB(30, 55, 85),
    tabOn = Color3.fromRGB(20, 130, 195),
    accent = Color3.fromRGB(45, 145, 255),
    text = Color3.fromRGB(235, 242, 255),
    dim = Color3.fromRGB(140, 165, 200),
    off = Color3.fromRGB(70, 82, 100),
    on = Color3.fromRGB(40, 200, 130),
}

local function round(o, r)
    local c = Instance.new("UICorner", o)
    c.CornerRadius = UDim.new(0, r or 8)
    return c
end

local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(800, 400)
local W, H = math.min(430, vp.X - 20), math.min(236, vp.Y - 20)

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(W, H)
main.Position = UDim2.new(0.5, -W / 2, 0, 10)
main.BackgroundColor3 = C.bg
main.BackgroundTransparency = 0.05
main.Active = true
main.Parent = gui
round(main, 12)
local stroke = Instance.new("UIStroke", main)
stroke.Color = C.accent
stroke.Thickness = 1.5

local header = Instance.new("Frame") -- kéo ở đây
header.Size = UDim2.new(1, 0, 0, 34)
header.BackgroundTransparency = 1
header.Active = true
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.fromOffset(120, 34)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "MINHLONG V4.5"
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(75, 180, 255)
title.TextSize = 15
title.Font = Enum.Font.GothamBold
title.Parent = header

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -190, 0, 34)
status.Position = UDim2.fromOffset(136, 0)
status.BackgroundTransparency = 1
status.Text = ""
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextTruncate = Enum.TextTruncate.AtEnd
status.TextColor3 = C.dim
status.TextSize = 11
status.Font = Enum.Font.Gotham
status.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(26, 26)
close.Position = UDim2.new(1, -34, 0, 4)
close.Text = "X"
close.Font = Enum.Font.GothamBold
close.TextSize = 13
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(180, 55, 65)
close.Parent = header
round(close, 8)

-- nút tròn bật/tắt menu: chạm = bật/tắt, giữ + kéo = di chuyển
local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(44, 44)
open.Position = UDim2.new(0.5, W / 2 + 8, 0, 10)
open.Text = "ML"
open.Font = Enum.Font.GothamBold
open.TextSize = 14
open.TextColor3 = Color3.new(1, 1, 1)
open.BackgroundColor3 = Color3.fromRGB(25, 110, 190)
open.AutoButtonColor = false
open.Active = true
open.Parent = gui
round(open, 22)
local ostroke = Instance.new("UIStroke", open)
ostroke.Color = C.accent
ostroke.Thickness = 1.5

local function setMenu(v)
    main.Visible = v
    open.BackgroundColor3 = v and Color3.fromRGB(25, 110, 190) or Color3.fromRGB(70, 82, 100)
end
close.MouseButton1Click:Connect(function() setMenu(false) end)

UIS.InputBegan:Connect(function(i, gp) -- PC: RightShift bật/tắt menu
    if gp then return end
    if i.KeyCode == Enum.KeyCode.RightShift then setMenu(not main.Visible) end
end)

-- kéo thả: handle = vùng bấm, target = thứ di chuyển, onTap chạy khi nhả mà chưa kéo (ngưỡng 6px)
local function clampPos(target, x, y)
    local v = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(800, 400)
    local s = target.AbsoluteSize
    return math.clamp(x, 0, math.max(0, v.X - s.X)), math.clamp(y, 0, math.max(0, v.Y - s.Y))
end

local function makeDraggable(handle, target, onTap)
    local drag, moved, startInput, startPt, startAbs = false, false, nil, nil, nil
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            drag, moved = true, false
            startInput, startPt, startAbs = i, i.Position, target.AbsolutePosition
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    drag = false
                    if not moved and onTap then onTap() end
                end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if not drag then return end
        if i == startInput or i.UserInputType == Enum.UserInputType.MouseMovement then
            local d = i.Position - startPt
            if d.Magnitude > 6 then moved = true end
            if moved then
                local x, y = clampPos(target, startAbs.X + d.X, startAbs.Y + d.Y)
                target.Position = UDim2.fromOffset(x, y)
            end
        end
    end)
end

makeDraggable(header, main)
makeDraggable(open, open, function() setMenu(not main.Visible) end)
do
    local x, y = clampPos(open, open.AbsolutePosition.X, open.AbsolutePosition.Y)
    open.Position = UDim2.fromOffset(x, y)
end

local side = Instance.new("Frame")
side.Size = UDim2.new(0, 86, 1, -44)
side.Position = UDim2.fromOffset(8, 36)
side.BackgroundColor3 = C.side
side.Parent = main
round(side, 10)
local sl = Instance.new("UIListLayout", side)
sl.Padding = UDim.new(0, 3)
local sp = Instance.new("UIPadding", side)
sp.PaddingTop = UDim.new(0, 4)
sp.PaddingLeft = UDim.new(0, 4)
sp.PaddingRight = UDim.new(0, 4)

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(102, 36)
content.Size = UDim2.new(1, -110, 1, -44)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.CanvasSize = UDim2.new()
content.Parent = main
local layout = Instance.new("UIListLayout", content)
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local order = 0
local tabToken = 0

local function makeToggle(name, key, cb)
    local b = Instance.new("TextButton")
    order += 1
    b.LayoutOrder = order
    b.Size = UDim2.new(1, -6, 0, 34)
    b.BackgroundColor3 = C.row
    b.Text = ""
    b.Parent = content
    round(b, 8)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.fromOffset(10, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextColor3 = C.text
    lbl.TextSize = 13
    lbl.Font = Enum.Font.GothamBold
    lbl.Parent = b

    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(38, 20)
    pill.Position = UDim2.new(1, -46, 0.5, -10)
    pill.Parent = b
    round(pill, 10)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(16, 16)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.Parent = pill
    round(knob, 8)

    local function paint()
        local on = State[key]
        pill.BackgroundColor3 = on and C.on or C.off
        knob.Position = on and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
    end
    paint()
    b.MouseButton1Click:Connect(function()
        State[key] = not State[key]
        paint()
        if cb then cb(State[key]) end
    end)
end

local function makeAction(name, fn)
    local b = Instance.new("TextButton")
    order += 1
    b.LayoutOrder = order
    b.Size = UDim2.new(1, -6, 0, 34)
    b.BackgroundColor3 = C.tab
    b.Text = name
    b.TextColor3 = C.text
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = content
    round(b, 8)
    b.MouseButton1Click:Connect(fn)
end

local tabBtns = {}
local showTab
showTab = function(tab)
    tabToken += 1
    local token = tabToken
    order = 0
    for _, v in ipairs(content:GetChildren()) do
        if not v:IsA("UIListLayout") then v:Destroy() end
    end
    content.CanvasPosition = Vector2.new()
    for name, b in pairs(tabBtns) do
        b.BackgroundColor3 = (name == tab) and C.tabOn or C.tab
    end

    if tab == "Farm" then
        makeToggle("Auto Farm Level", "Farm")
        makeToggle("Auto Next Island", "AutoIsland")
        makeToggle("Auto Quest", "Quest")
        makeToggle("Fast Attack", "Fast")
        makeToggle("Auto Attack", "Attack")
        makeToggle("Fly Above Mob", "Fly")
        makeAction("Fly To Farm Island", function()
            local r = getRoot()
            if not r then return end
            local e = getEntry(getLevel())
            local cf = findSpawn(e[2], r)
            if cf then
                farmNote = "fly -> " .. e[2]
                tp(cf * CFrame.new(0, HOVER_Y, 0))
            else
                farmNote = "no spawn: see Debug tab"
                dumpSpawns(e[2])
            end
        end)
        makeAction("Save Spot Here", function()
            local r = getRoot()
            if not r then return end
            local e = getEntry(getLevel())
            Spots[spotKey(e[2])] = r.Position
            saveSpots()
            farmNote = "saved spot: " .. e[2]
        end)
    elseif tab == "ESP" then
        makeToggle("ESP Player", "ESPPlayer")
        makeToggle("ESP Fruit", "ESPFruit")
        makeToggle("ESP Chest", "ESPChest")
    elseif tab == "Teleport" then
        local wo = workspace:FindFirstChild("_WorldOrigin")
        local loc = wo and wo:FindFirstChild("Locations")
        if loc then
            for _, p in ipairs(loc:GetChildren()) do
                if p:IsA("BasePart") then
                    makeAction("TP: " .. p.Name, function() tp(p.CFrame) end)
                end
            end
        end
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= player then
                makeAction("Player: " .. pl.Name, function()
                    local r = pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
                    if r then tp(r.CFrame) end
                end)
            end
        end
    elseif tab == "Misc" then
        makeToggle("Walk Speed " .. WALK_SPEED, "Speed", function(on)
            if not on then
                local _, char = getRoot()
                local h = char and char:FindFirstChildOfClass("Humanoid")
                if h then h.WalkSpeed = 16 end
            end
        end)
        makeToggle("Infinite Jump", "InfJump")
        makeToggle("Anti AFK", "AFK")
    elseif tab == "Config" then
        makeToggle("Game Quest Table", "GameQuests")
        makeAction("Save Config", saveCfg)
        makeAction("Load Config", function() loadCfg() showTab("Config") end)
    elseif tab == "Debug" then
        local lbl = Instance.new("TextLabel")
        order += 1
        lbl.LayoutOrder = order
        lbl.Size = UDim2.new(1, -6, 0, 0)
        lbl.AutomaticSize = Enum.AutomaticSize.Y
        lbl.BackgroundTransparency = 1
        lbl.TextWrapped = true
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.TextYAlignment = Enum.TextYAlignment.Top
        lbl.Font = Enum.Font.Code
        lbl.TextSize = 11
        lbl.TextColor3 = C.text
        lbl.Text = "..."
        lbl.Parent = content
        makeAction("Copy Debug", function()
            local ok = pcall(function() setclipboard(table.concat(debugLines(), "\n")) end)
            farmNote = ok and "debug copied" or "no setclipboard"
        end)
        task.spawn(function()
            while tabToken == token do
                local ok, txt = pcall(function() return table.concat(debugLines(), "\n") end)
                lbl.Text = ok and txt or ("debug error: " .. tostring(txt))
                task.wait(1)
            end
        end)
    end
end

for _, tab in ipairs({"Farm", "ESP", "Teleport", "Misc", "Config", "Debug"}) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 26)
    b.Text = tab
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.TextColor3 = C.text
    b.BackgroundColor3 = C.tab
    b.Parent = side
    round(b, 8)
    tabBtns[tab] = b
    b.MouseButton1Click:Connect(function() showTab(tab) end)
end

-- header: level + mob + trạng thái farm
task.spawn(function()
    while true do
        task.wait(1)
        local lv = getLevel()
        status.Text = "Lv " .. lv .. " > " .. getEntry(lv)[2] .. (farmNote ~= "" and (" | " .. farmNote) or "")
    end
end)

showTab("Farm")
setMenu(true)
print("MINHLONG HUD V4.5 LOADED | place:", game.PlaceId, "| builtin table:", SEAS[game.PlaceId] and "ok" or "unknown")
