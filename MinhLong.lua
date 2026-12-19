-- MINHLONG HUD V4 | Blox Fruits hub: Farm / ESP / Teleport / Misc / Config
-- regen: bảng SEAS khi game update đổi tên quest/mob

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
local QUESTS = SEAS[game.PlaceId] or SEAS[2753915549]

------------------------------------------------------------
-- STATE + CONFIG (JSON qua writefile, bỏ qua nếu executor không hỗ trợ)
------------------------------------------------------------
local CFG_FILE = "MinhLongHUD.json"
local State = {
    Farm=false, Fast=false, Attack=false, Quest=true, Fly=false,
    ESPPlayer=false, ESPFruit=false, ESPChest=false,
    Speed=false, InfJump=false, AFK=true,
}
local FARM_SPEED, HOVER_Y, FAST_RANGE, WALK_SPEED = 250, 15, 60, 80
local tpBusy = false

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

------------------------------------------------------------
-- GUI ROOT (tạo sớm để ESP dùng chung)
------------------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "MinhLongHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

------------------------------------------------------------
-- HELPERS
------------------------------------------------------------
local function getRoot()
    local c = player.Character
    return c and c:FindFirstChild("HumanoidRootPart"), c
end
local function getLevel()
    local d = player:FindFirstChild("Data")
    local l = d and d:FindFirstChild("Level")
    return l and l.Value or 1
end
local function getEntry(level)
    local pick = QUESTS[1]
    for _, q in ipairs(QUESTS) do if level >= q[1] then pick = q end end
    return pick
end
local function questActive()
    local ok, v = pcall(function() return player.PlayerGui.Main.Quest.Visible end)
    return ok and v
end
local function startQuest(e)
    pcall(function() RS.Remotes.CommF_:InvokeServer("StartQuest", e[3], e[4]) end)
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
local function findSpawn(name)
    local wo = workspace:FindFirstChild("_WorldOrigin")
    local sp = wo and wo:FindFirstChild("EnemySpawns")
    if not sp then return end
    for _, p in ipairs(sp:GetChildren()) do
        if p:IsA("BasePart") and p.Name:find(name, 1, true) then return p end
    end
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
    tw:Play()
    local el = 0
    while el < t + 0.2 and (force or State.Farm) and tw.PlaybackState == Enum.PlaybackState.Playing do
        el += task.wait()
    end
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

------------------------------------------------------------
-- NOCLIP / SPEED / INF JUMP / ANTI AFK
------------------------------------------------------------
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

------------------------------------------------------------
-- FAST ATTACK: RS.Modules.Net RE/RegisterAttack + RE/RegisterHit
-- args RegisterHit đổi theo update -> pcall + fallback Activate
------------------------------------------------------------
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

------------------------------------------------------------
-- AUTO FARM LEVEL
------------------------------------------------------------
task.spawn(function()
    while true do
        task.wait(0.1)
        if not State.Farm then continue end
        local root = getRoot()
        if not root then continue end
        local e = getEntry(getLevel())
        if State.Quest and not questActive() then
            startQuest(e)
            task.wait(0.4)
        end
        local mob = nearestMob(e[2], root)
        if mob then
            while State.Farm and alive(mob) do
                local mr = mob.HumanoidRootPart
                local cf = mr.CFrame * (State.Fly and CFrame.new(0, HOVER_Y, 0) or CFrame.new(0, 0, 5))
                if State.Fly then cf = CFrame.lookAt(cf.Position, mr.Position) end
                goTo(cf)
                task.wait()
            end
        else
            local sp = findSpawn(e[2])
            if sp then goTo(sp.CFrame * CFrame.new(0, HOVER_Y, 0)) end
        end
    end
end)

------------------------------------------------------------
-- ESP (BillboardGui, quét 0.5s/lần)
------------------------------------------------------------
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

------------------------------------------------------------
-- UI
------------------------------------------------------------
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 390)
main.Position = UDim2.new(.5, -165, .5, -195)
main.BackgroundColor3 = Color3.fromRGB(13, 20, 34)
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)
local outline = Instance.new("UIStroke", main)
outline.Color = Color3.fromRGB(45, 145, 255)
outline.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -55, 0, 55)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "MINHLONG HUD V4"
title.TextColor3 = Color3.fromRGB(75, 180, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -43, 0, 10)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(180, 55, 65)
close.Parent = main
Instance.new("UICorner", close)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(105, 42)
open.Position = UDim2.new(0, 12, .5, 0)
open.Text = "MINHLONG"
open.TextColor3 = Color3.new(1, 1, 1)
open.BackgroundColor3 = Color3.fromRGB(25, 110, 190)
open.Visible = false
open.Parent = gui
Instance.new("UICorner", open)

close.MouseButton1Click:Connect(function() main.Visible = false open.Visible = true end)
open.MouseButton1Click:Connect(function() main.Visible = true open.Visible = false end)

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(12, 108)
content.Size = UDim2.new(1, -24, 1, -120)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.CanvasSize = UDim2.new()
content.Parent = main
local layout = Instance.new("UIListLayout", content)
layout.Padding = UDim.new(0, 8)

local function styleBtn(b)
    b.Size = UDim2.new(1, -6, 0, 40)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Parent = content
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
end

local function makeToggle(name, key, cb)
    local b = Instance.new("TextButton")
    styleBtn(b)
    local function paint()
        local on = State[key]
        b.Text = name .. (on and " : ON" or " : OFF")
        b.BackgroundColor3 = on and Color3.fromRGB(20, 130, 195) or Color3.fromRGB(30, 55, 82)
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
    styleBtn(b)
    b.Text = name
    b.BackgroundColor3 = Color3.fromRGB(30, 65, 100)
    b.MouseButton1Click:Connect(fn)
end

local showTab
showTab = function(tab)
    for _, v in ipairs(content:GetChildren()) do
        if not v:IsA("UIListLayout") then v:Destroy() end
    end
    if tab == "Farm" then
        makeToggle("Auto Farm Level", "Farm")
        makeToggle("Fast Attack", "Fast")
        makeToggle("Auto Attack", "Attack")
        makeToggle("Auto Quest", "Quest")
        makeToggle("Fly Above Mob", "Fly")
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
        makeAction("Save Config", saveCfg)
        makeAction("Load Config", function() loadCfg() showTab("Config") end)
    end
end

local tabs = {"Farm", "ESP", "Teleport", "Misc", "Config"}
for i, tab in ipairs(tabs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(58, 32)
    b.Position = UDim2.fromOffset(10 + (i - 1) * 63, 65)
    b.Text = tab
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.TextColor3 = Color3.new(1, 1, 1)
    b.BackgroundColor3 = Color3.fromRGB(30, 65, 100)
    b.Parent = main
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function() showTab(tab) end)
end

-- drag
local dragging, dragStart, startPos
title.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging, dragStart, startPos = true, i.Position, main.Position
    end
end)
UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = i.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

showTab("Farm")
print("MINHLONG HUD V4 LOADED | sea table:", SEAS[game.PlaceId] and "ok" or "unknown PlaceId -> Sea1")
