```
--// VOID CHAT  -  cloud chat + auras (cleaned, readable version)
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local LP = Players.LocalPlayer
repeat task.wait() until LP:FindFirstChild("PlayerGui")
local PG = LP.PlayerGui

local Players = game:GetService("Players")

local player = Players.LocalPlayer

local discord = "https://discord.gg/rQ4Sv2x7"

-- Copy Discord invite
if setclipboard then
    setclipboard(discord)
end

-- Notification
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "『VOID』",
    Text = "welcome to VOID !!,  Join discord to get more fetures",
    Duration = 30
})

game:GetService("StarterGui"):SetCore("SendNotification", { 
	Title = "VOID RECHAT";
	Text = "BY  N0T_Z0RO100";
	Icon = "rbxthumb://type=Asset&id=5107182114&w=150&h=150"})
Duration = 25

------------------------------------------------------------------ CONFIG
-- Apna khud ka Firebase Realtime Database yahan daalo
local DB_URL = "https://YOUR-PROJECT-default-rtdb.REGION.firebasedatabase.app/"
local AUTH = ""                 -- Firebase database secret / token (khali chhod sakte ho agar rules open hain)
local CHAT_PATH = "VOID Chat"
local AURA_PATH = "AuraSync"

local dbReady = not DB_URL:find("YOUR%-PROJECT")

-- jinke liye script chalti hi nahi
local BLOCKED = {
    forbidkabeta21 = true,
    forbidkabeta = true,
    forbidkabeta12 = true,
    forbidkabeta22 = true,
    forbidkabeta13 = true,
    forbidkabeta20 = true,
    forbidkabeta23 = true,
    forbidkabeta24 = true,
    forbidkabeta19 = true,
    forbidkabeta3 = true,
    forbidkabeta14 = true,
    forbidkabeta18 = true,
    forbidkabeta2 = true,
    forbidkabeta16 = true,
    forbidkabeta15 = true,
    TeRaBaaP_PrinCe = true,
}

-- tag / aura wale users
local VIP = {
    N0T_Z0RO100 = {Tag = "CREATOR", Style = "DIVINE_RING", Color = "RAINBOW"},
    Always_Fadu = {Tag = "DADDY", Style = "HYDRA_STRIKE", Color = "RAINBOW"},
    N0T_Z0RO100 = {Tag = "CREATOR", Style = "BIG_SNIPER", Color = "RAINBOW"},
    ZENINGOTBANNED1 = {Tag = "MOD", Style = "DEMON_HANDS", Color = "RAINBOW"},
    Always_Fadu = {Tag = "PAPA", Style = "LETTER_A", Color = "RAINBOW"},
    Mob_One0 = {Tag = "ADMIN", Style = "LETTER_A", Color = Color3.fromRGB(0, 255, 255)},
    rdjrnkdmf = {Tag = "GOD", Style = "LETTER_N", Color = "RAINBOW"},
    ReXxYyYGotBanned = {Tag = "STAR", Style = "ILLUMINATI", Color = "RAINBOW"},
    Always_Fadu = {Tag = "FATHER", Color = "RAINBOW"},
    conan_95808 = {Tag = "ARCHON", Style = "NORMAL_HALO", Color = "RAINBOW"},
    N0T_Z0RO100 = {Tag = "MAFIA", Color = Color3.fromRGB(0, 255, 254)},
    Kunorumasawako_nev0 = {Tag = "ADMIN", Color = Color3.fromRGB(255, 0, 0)},
    rdjrnkdmf = {Tag = "SEXY", Color = Color3.fromRGB(0, 0, 204)},
    conan_95808 = {Tag = "BATMAN", Style = "DEMON_HANDS", Color = Color3.fromRGB(0, 0, 0)},
    ReXxYyYGotBanned = {Tag = "COMGOD", Style = "DEMON_HANDS", Color = "RAINBOW"},
    yourloverarnab = {Tag = "STEPDADDY", Color = "RAINBOW"},
    N0T_Z0RO100 = {Tag = "KING", Style = "LETTER_A", Color = "RAINBOW"},
    LORD_KINGvanoo = {Tag = "KHATRI", Color = Color3.fromRGB(245, 0, 0)},
    N0T_Z0RO100 = {Tag = "LEGEND", Style = "ANGEL_WINGS", Color = Color3.fromRGB(255, 0, 0)},
    Mob_One0 = {Tag = "OG", Color = Color3.fromRGB(173, 31, 31)},
    N0T_Z0RO100 = {Tag = "OWNER", Style = "BIG_SNIPER", Color = "RAINBOW"},
    N0T_Z0RO100 = {Tag = "BADNAM", Style = "HYDRA_STRIKE", Color = "RAINBOW"},
    ghiigfdguc_2 = {Tag = "CUTIE", Style = "HEART_AURA", Color = Color3.fromRGB(255, 182, 193)},
    star_anu16 = {Tag = "POOKIE", Style = "HEART_AURA", Color = Color3.fromRGB(255, 182, 193)},
    baddiehuuyawrrr = {Tag = "MALKIN", Style = "HEART_AURA", Color = "RAINBOW"},
    N0T_Z0RO100 = {Tag = "OWNZ", Color = Color3.fromRGB(20, 52, 164)},
}

-- ye tags aura style badal sakte hain
local STYLE_ROLES = {CREATOR = true, KING = true, MOD = true, DADDY = true, ARCHON = true, STEPDADDY = true, STAR = true, MALKIN = true}

if BLOCKED[LP.Name] then return end

------------------------------------------------------------------ helpers
local req = (syn and syn.request) or (http and http.request) or http_request
    or (fluxus and fluxus.request) or (krnl and krnl.request) or request

local function dbUrl(path, ...)
    local params = {...}
    if AUTH ~= "" then table.insert(params, "auth=" .. AUTH) end
    local u = DB_URL .. path .. ".json"
    if #params > 0 then u = u .. "?" .. table.concat(params, "&") end
    return u
end

local function http(method, url, body)
    if not req or not dbReady then return nil end
    local opts = {Url = url, Method = method}
    if body ~= nil then
        opts.Headers = {["Content-Type"] = "application/json"}
        opts.Body = HttpService:JSONEncode(body)
    end
    local ok, res = pcall(req, opts)
    return ok and res or nil
end

local function getJson(url)
    local res = http("GET", url)
    if not res or not res.Body or res.Body == "null" or res.Body == "" then return nil end
    local ok, data = pcall(function() return HttpService:JSONDecode(res.Body) end)
    return ok and data or nil
end

local smallMap = {a="ᴀ",b="ʙ",c="ᴄ",d="ᴅ",e="ᴇ",f="ꜰ",g="ɢ",h="ʜ",i="ɪ",j="ᴊ",k="ᴋ",l="ʟ",m="ᴍ",n="ɴ",o="ᴏ",p="ᴘ",q="ǫ",r="ʀ",s="s",t="ᴛ",u="ᴜ",v="ᴠ",w="ᴡ",x="x",y="ʏ",z="ᴢ"}
local function smallCaps(s)
    local out = ""
    for i = 1, #s do
        local ch = s:sub(i, i)
        out = out .. (smallMap[ch:lower()] or ch)
    end
    return out
end

-- chat text safe karo (tags / zalgo hatao)
local function sanitize(s)
    if not s then return "" end
    s = s:gsub("<[^>]*>", ""):gsub("[<>]", ""):gsub("[\204-\205][\128-\191]", ""):gsub("%s+", " ")
    return (s:match("^%s*(.-)%s*$"))
end

-- return: blocked?, reason
local function validate(input)
    if input:find("<[^>]*>") then return true, "HTML tags not allowed" end
    if input:find("[<>]") then return true, "Angle brackets not allowed" end
    if input:find("[\204-\205][\128-\191]") then return true, "Zalgo text not allowed" end
    local letters = input:gsub("[^%a]", "")
    local run, prev = 0, nil
    for ch in letters:gmatch(".") do
        if ch == prev then run += 1 else run = 1; prev = ch end
        if run >= 16 then return true, "Too many repeated letters" end
    end
    if #letters > 10 then
        local caps = select(2, letters:gsub("%u", ""))
        if caps / #letters > 0.8 and caps > 15 then return true, "Too many capital letters" end
    end
    return false
end

------------------------------------------------------------------ RP name / bio
task.spawn(function()
    pcall(function()
        local RE = RS:FindFirstChild("RE")
        if not RE then return end
        local textR = RE:FindFirstChild("1RPNam1eTex1t")
        local colorR = RE:FindFirstChild("1RPNam1eColo1r")
        if textR then
            textR:FireServer("RolePlayName", "_VOID ᴄʜᴀᴛ_")
            textR:FireServer("RolePlayBio", "  _" .. smallCaps(LP.DisplayName) .. "_")
        end
        if colorR then
            colorR:FireServer("PickingRPNameColor", Color3.fromRGB(1, 221, 221))
            colorR:FireServer("PickingRPBioColor", Color3.fromRGB(255, 0, 193))
        end
    end)
end)

------------------------------------------------------------------ state
local startTime = os.time()
local auraOn = true
local dmTarget = ""          -- private chat target (display name)
local mutedUsers = {}
local seenMessages = {}
local auraStyles = {}        -- player name -> last applied style
local lastSend = 0

local chatUrl = dbUrl(CHAT_PATH)
local function chatQueryUrl() return dbUrl(CHAT_PATH, 'orderBy=%22$key%22', "limitToLast=10") end
local function myAuraUrl() return dbUrl(AURA_PATH .. "/" .. LP.Name) end
local allAurasUrl = dbUrl(AURA_PATH)

------------------------------------------------------------------ gui
local old = PG:FindFirstChild("VOIDChat")
if old then old:Destroy() end
local gui = Instance.new("ScreenGui")
gui.Name = "VOID ᴄʜᴀᴛ"
gui.ResetOnSpawn = false
gui.Parent = PG

local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end
local function corner(o, r) local c = Instance.new("UICorner", o) if r then c.CornerRadius = UDim.new(0, r) end return c end
local function sideButton(text, y, x, color)
    local b = new("TextButton", {
        Size = UDim2.new(0, 40, 0, 100), Position = UDim2.new(0, x, 0.5, y),
        BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4,
        TextColor3 = color, Text = text, Font = Enum.Font.BuilderSansBold, TextSize = 14,
    }, gui)
    corner(b)
    new("UIStroke", {Color = Color3.new(1, 1, 1)}, b)
    return b
end

local chatToggle = sideButton("C\nH\nA\nT", -50, 5, Color3.new(1, 1, 1))

local chatFrame = new("Frame", {
    Size = UDim2.new(0, 350, 0, 250), Position = UDim2.new(0.5, -175, 0.5, -125),
    BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4, Active = true,
}, gui)
corner(chatFrame)
chatToggle.MouseButton1Click:Connect(function() chatFrame.Visible = not chatFrame.Visible end)

-- drag (mouse + touch)
local dragging, dragStart, startPos = false, nil, nil
chatFrame.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging, dragStart, startPos = true, i.Position, chatFrame.Position
        i.Changed:Connect(function()
            if i.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - dragStart
        chatFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- messages
local msgList = new("ScrollingFrame", {
    Size = UDim2.new(1, -10, 1, -60), Position = UDim2.new(0, 5, 0, 5), BackgroundTransparency = 1,
    ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, chatFrame)
new("UIListLayout", {Padding = UDim.new(0, 2)}, msgList)

-- input row
local inputRow = new("Frame", {
    Size = UDim2.new(1, -10, 0, 36), Position = UDim2.new(0, 5, 1, -41),
    BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.2,
}, chatFrame)
corner(inputRow)
local textBox = new("TextBox", {
    Size = UDim2.new(1, -45, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1,
    TextColor3 = Color3.new(1, 1, 1), PlaceholderText = "Click Here To Chat...", Text = "",
    Font = Enum.Font.BuilderSansMedium, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left,
    ClearTextOnFocus = false,
}, inputRow)
local dmClear = new("TextButton", {
    Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, -30, 0.5, -12), BackgroundTransparency = 1,
    Text = "✖", TextColor3 = Color3.fromRGB(200, 200, 200), Font = Enum.Font.BuilderSansBold, TextSize = 22,
    Visible = false,
}, inputRow)

local function setDm(name)
    dmTarget = name or ""
    if dmTarget ~= "" then
        textBox.PlaceholderText = "PRVT TO " .. dmTarget .. "..."
        dmClear.Visible = true
    else
        textBox.PlaceholderText = "Click Here To Chat..."
        dmClear.Visible = false
    end
end
dmClear.MouseButton1Click:Connect(function() setDm("") end)

-- toast popups (left side)
local toastList = new("Frame", {
    Size = UDim2.new(0, 240, 0, 400), Position = UDim2.new(0, 5, 0.5, 55), BackgroundTransparency = 1,
}, gui)
new("UIListLayout", {Padding = UDim.new(0, 8)}, toastList)

local function showToast(display, text, realName)
    if BLOCKED[LP.Name] then return end
    local holder = new("Frame", {Size = UDim2.new(1, 0, 0, 65), BackgroundTransparency = 1}, toastList)
    local card = new("Frame", {
        Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(-1.2, 0, 0, 0),
        BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4,
    }, holder)
    corner(card, 32)
    local avatar = new("ImageLabel", {
        Size = UDim2.new(0, 46, 0, 46), Position = UDim2.new(0, 10, 0.5, -23),
        BackgroundColor3 = Color3.fromRGB(40, 40, 40), BackgroundTransparency = 0.3,
        Image = "rbxassetid://15263152670",
    }, card)
    corner(avatar, 23)
    task.spawn(function()
        pcall(function()
            local id = Players:GetUserIdFromNameAsync(realName)
            local img, ready = Players:GetUserThumbnailAsync(id, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
            if ready then avatar.Image = img end
        end)
    end)
    local nameL = new("TextLabel", {
        Size = UDim2.new(1, -65, 0, 20), Position = UDim2.new(0, 60, 0, 10), BackgroundTransparency = 1,
        Text = display, TextColor3 = Color3.fromRGB(255, 170, 0), Font = Enum.Font.BuilderSansBold,
        TextXAlignment = Enum.TextXAlignment.Left, TextSize = 18,
    }, card)
    local msgL = new("TextLabel", {
        Size = UDim2.new(1, -65, 0, 20), Position = UDim2.new(0, 60, 0, 32), BackgroundTransparency = 1,
        Text = sanitize(text), TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.BuilderSansMedium,
        TextXAlignment = Enum.TextXAlignment.Left, TextSize = 18, ClipsDescendants = true,
    }, card)
    TweenService:Create(card, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new()}):Play()
    task.delay(5, function()
        local ti = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TweenService:Create(card, ti, {BackgroundTransparency = 1}):Play()
        TweenService:Create(avatar, ti, {ImageTransparency = 1, BackgroundTransparency = 1}):Play()
        TweenService:Create(nameL, ti, {TextTransparency = 1}):Play()
        local t = TweenService:Create(msgL, ti, {TextTransparency = 1})
        t:Play()
        t.Completed:Connect(function() holder:Destroy() end)
    end)
end

-- message list
local nameColors = {
    Color3.fromRGB(253, 41, 67), Color3.fromRGB(1, 162, 255), Color3.fromRGB(2, 184, 87),
    Color3.fromRGB(170, 85, 255), Color3.fromRGB(255, 170, 0),
}
local function nameColor(name)
    local sum = 0
    for i = 1, #name do sum += name:byte(i) end
    return nameColors[sum % #nameColors + 1]
end

local rainbow = {} -- [TextButton] = data
RunService.Heartbeat:Connect(function()
    local hex = Color3.fromHSV(tick() % 3 / 3, 0.8, 1):ToHex()
    for btn, d in pairs(rainbow) do
        if btn.Parent then
            btn.Text = string.format(
                '%s<font color="#%s">[%s]</font> <font color="#%s">[%s]</font>: <font face="BuilderSansMedium">%s</font>',
                d.prefix, hex, d.tag, d.nameColor:ToHex(), d.name, d.content)
        else
            rainbow[btn] = nil
        end
    end
end)

local function addMessage(display, text, realName, isSystem, target)
    target = target or ""
    if not isSystem and realName and BLOCKED[realName] then return end
    if target ~= "" and target ~= LP.DisplayName and display ~= LP.DisplayName then return end

    local clean = sanitize(text)
    display = sanitize(display or "Unknown")

    local btn = new("TextButton", {
        Text = "", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, RichText = true, TextSize = 16, TextColor3 = Color3.new(1, 1, 1),
        TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
    }, msgList)

    if isSystem then
        btn.Font = Enum.Font.BuilderSansItalic
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        btn.Text = clean
    else
        local color = nameColor(display)
        local vip = VIP[realName or ""]
        btn.Font = Enum.Font.BuilderSansBold
        if target ~= "" then
            local prefix = (display == LP.DisplayName)
                and ('<font color="#ff00ff">[TO: ' .. target .. ']</font> ')
                or ('<font color="#ff00ff">[FROM: ' .. display .. ']</font> ')
            btn.Text = string.format('%s<font color="#%s">[%s]</font>: <font face="BuilderSansMedium">%s</font>',
                prefix, color:ToHex(), display, clean)
        elseif vip and vip.Color == "RAINBOW" then
            rainbow[btn] = {prefix = "", tag = vip.Tag, name = display, nameColor = color, content = clean}
        else
            local tagText = vip and string.format('<font color="#%s">[%s]</font> ', vip.Color:ToHex(), vip.Tag) or ""
            btn.Text = string.format('%s<font color="#%s">[%s]</font>: <font face="BuilderSansMedium">%s</font>',
                tagText, color:ToHex(), display, clean)
        end
        btn.MouseButton1Click:Connect(function()
            setDm(display)
            textBox:CaptureFocus()
        end)
    end
    msgList.CanvasPosition = Vector2.new(0, 99999)
end

local function bubble(player, text)
    pcall(function()
        local head = player and player.Character and player.Character:FindFirstChild("Head")
        if head then TextChatService:DisplayBubble(head, text) end
    end)
end

------------------------------------------------------------------ sending
local function sendMessage()
    if BLOCKED[LP.Name] then textBox.Text = "" return end
    local text = textBox.Text
    if text == "" then return end

    local blocked, reason = validate(text)
    if blocked then
        addMessage("SYSTEM", reason, "System", true)
        textBox.Text = ""
        return
    end
    local clean = sanitize(text)
    if clean == "" then
        addMessage("SYSTEM", "Empty message", "System", true)
        textBox.Text = ""
        return
    end
    if os.clock() - lastSend < 2 then textBox.Text = "" return end
    if #clean > 200 then
        addMessage("SYSTEM", "📏 Message too long (max 200 chars)", "System", true)
        textBox.Text = ""
        return
    end

    lastSend = os.clock()
    textBox.Text = ""
    addMessage(LP.DisplayName, clean, LP.Name, false, dmTarget)
    bubble(LP, clean)

    task.spawn(function()
        http("POST", chatUrl, {
            sender = LP.DisplayName, content = clean, realName = LP.Name,
            target = dmTarget, timestamp = os.time(),
        })
    end)
end

textBox.FocusLost:Connect(function(enter) if enter then sendMessage() end end)

------------------------------------------------------------------ receiving
local function pollChat()
    local data = getJson(chatQueryUrl())
    if type(data) ~= "table" then return end
    local keys = {}
    for k in pairs(data) do table.insert(keys, k) end
    table.sort(keys)
    for _, k in ipairs(keys) do
        local m = data[k]
        if type(m) == "table" and not seenMessages[k] and m.timestamp and m.timestamp >= startTime then
            seenMessages[k] = true
            local sender, realName = m.sender or "Unknown", m.realName or ""
            local plr = Players:FindFirstChild(realName)
            if plr and plr.DisplayName ~= sender then
                addMessage("SYSTEM", "⚠️ Fake name: " .. plr.DisplayName .. " → " .. sender, "System", true)
                sender = plr.DisplayName
            end
            if realName ~= LP.Name and not mutedUsers[realName] then
                addMessage(sender, m.content or "", realName, false, m.target)
                if not m.target or m.target == "" or m.target == LP.DisplayName then
                    showToast(sender, m.content or "", realName)
                    bubble(plr, m.content or "")
                end
            end
        end
    end
end

task.spawn(function()
    while gui.Parent do
        pcall(pollChat)
        task.wait(1.5)
    end
end)

-- har ghante chat clear
task.spawn(function()
    while gui.Parent do
        task.wait(3600)
        http("DELETE", chatUrl)
    end
end)

-- join message
task.spawn(function()
    http("POST", chatUrl, {
        sender = "BOT", content = LP.DisplayName .. " Joined The Chat", realName = "ChatBot",
        target = "", timestamp = os.time() - 1,
    })
end)

------------------------------------------------------------------ aura helpers
local function mkPart(parent, p)
    local part = Instance.new(p.Class or "Part")
    part.Size = p.Size or Vector3.new(1, 1, 1)
    part.Color = p.Color or Color3.new(1, 1, 1)
    part.Material = p.Material or Enum.Material.Neon
    if p.Shape then part.Shape = p.Shape end
    part.Transparency = p.Transparency or 0
    part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
    part.Massless, part.Anchored = true, false
    part.Parent = parent
    return part
end

local function joint(class, p0, p1, c0)
    local j = Instance.new(class)
    j.Part0, j.Part1 = p0, p1
    if c0 then j.C0 = c0 end
    j.Parent = p1
    return j
end

local function snapshot(model)
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") then d:SetAttribute("T", d.Transparency) end
    end
end

local function setVisible(model, visible)
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") then d.Transparency = visible and (d:GetAttribute("T") or 0) or 1 end
    end
end

-- har frame step(t) chalata hai; local player ke liye AURA toggle off ho to hide
local function animate(player, model, step)
    task.spawn(function()
        local hidden = false
        while model.Parent do
            if player == LP and not auraOn then
                if not hidden then setVisible(model, false); hidden = true end
            else
                if hidden then setVisible(model, true); hidden = false end
                step(tick())
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

local BALL = Enum.PartType.Ball
local V3, CF = Vector3.new, CFrame.new

------------------------------------------------------------------ auras
local function divineRing(player, root, model)
    local main = mkPart(model, {Shape = BALL, Size = V3(2.4, 2.4, 2.4)})
    local left = mkPart(model, {Shape = BALL, Size = V3(1.6, 1.6, 1.6)})
    local right = mkPart(model, {Shape = BALL, Size = V3(1.6, 1.6, 1.6)})
    local motor = joint("Motor6D", root, main)
    joint("Weld", main, left, CF(-1.1, 1.2, 0))
    joint("Weld", main, right, CF(1.1, 1.2, 0))
    snapshot(model)
    animate(player, model, function(t) motor.C0 = CF(-1.5, 4.5 + math.sin(t * 2) * 0.4, 0.5) end)
end

local function hydraStrike(player, root, model)
    local core = mkPart(model, {Shape = BALL, Size = V3(8, 8, 8), Color = Color3.new(0, 0, 0)})
    local coreMotor = joint("Motor6D", root, core)
    local wedges = {}
    for i = 1, 12 do
        local w = mkPart(model, {Class = "WedgePart", Size = V3(0.2, 2.5, 2.5)})
        table.insert(wedges, {motor = joint("Motor6D", root, w), offset = math.pi * 2 / 12 * i})
    end
    snapshot(model)
    animate(player, model, function(t)
        coreMotor.C0 = CF(0, 5 + math.sin(t * 3) * 2, 8 + math.cos(t * 3)) * CFrame.Angles(0, math.rad(t * 150), 0)
        for _, w in ipairs(wedges) do
            local x = math.cos(t * 2.5 + w.offset) * 6
            local y = math.sin(t * 2.5 + w.offset) * 6 + math.sin(t * 3) * 2
            local pos = V3(x, y + 5, 8)
            w.motor.C0 = CF(pos) * CFrame.lookAt(pos, V3(0, 5, 8)).Rotation * CFrame.Angles(0, math.rad(90), 0)
        end
    end)
end

local function letterA(player, root, model)
    local function bar(size, offset, rot)
        local p = mkPart(model, {Size = size, Transparency = 0.1})
        joint("Weld", root, p, CF(1.8, 3.5, 0.5) * offset * rot)
    end
    bar(V3(0.08, 0.8, 0.08), CF(-0.25, 0, 0), CFrame.Angles(0, 0, math.rad(20)))
    bar(V3(0.08, 0.8, 0.08), CF(0.25, 0, 0), CFrame.Angles(0, 0, math.rad(-20)))
    bar(V3(0.4, 0.08, 0.08), CF(0, 0.2, 0), CFrame.Angles(0, 0, 0))
    local dot = mkPart(model, {Shape = BALL, Size = V3(0.15, 0.15, 0.15), Transparency = 0.05})
    joint("Weld", root, dot, CF(1.8, 3.7, 0.5))
    snapshot(model)
    animate(player, model, function() end)
end

local function bubbles(player, root, model)
    local pastel = {
        Color3.fromRGB(173, 216, 230), Color3.fromRGB(255, 182, 193), Color3.fromRGB(144, 238, 144),
        Color3.fromRGB(255, 255, 224), Color3.fromRGB(216, 191, 216),
    }
    local items = {}
    for _ = 1, 10 do
        local s = 0.6 + math.random() * 0.6
        local p = mkPart(model, {Shape = BALL, Size = V3(s, s, s), Color = pastel[math.random(1, #pastel)], Transparency = 0.4})
        table.insert(items, {
            part = p, motor = joint("Motor6D", root, p), baseSize = s,
            phase = math.random() * 2 * math.pi, radius = 2 + math.random(), speed = 0.5 + math.random() * 0.2,
        })
    end
    snapshot(model)
    animate(player, model, function(t)
        for _, b in ipairs(items) do
            local a = t * b.speed + b.phase
            b.motor.C0 = CF(math.sin(a) * b.radius, math.cos(a) * (b.radius * 0.5) + 2, math.cos(a * 0.8) * b.radius)
            local k = b.baseSize * (0.95 + 0.05 * math.sin(t * 2 + b.phase))
            b.part.Size = V3(k, k, k)
        end
    end)
end

local function heart(player, root, model)
    local dots = {}
    for i = 1, 40 do
        local p = mkPart(model, {Size = V3(0.4, 0.4, 0.4), Color = Color3.fromRGB(255, 105, 180)})
        table.insert(dots, {motor = joint("Motor6D", root, p), a = i / 40 * math.pi * 2})
    end
    snapshot(model)
    animate(player, model, function()
        for _, d in ipairs(dots) do
            local x = 16 * math.sin(d.a) ^ 3
            local y = 13 * math.cos(d.a) - 5 * math.cos(2 * d.a) - 2 * math.cos(3 * d.a) - math.cos(4 * d.a)
            d.motor.C0 = CF(x * 0.12, y * 0.12 + 1, 1.5) * CFrame.Angles(0, 0, math.pi)
        end
    end)
end

-- wings (demon = black, angel = white)
local FEATHERS = {{1.2, 1.2, 65}, {0.8, 0.6, 50}, {0.4, 0.1, 35}, {0, -0.4, 20}, {1.5, 1.8, 85}}
local function buildWing(root, model, left, cfg)
    local sign = left and -1 or 1
    local base = mkPart(model, {Size = V3(2, 2, 2), Color = cfg.color, Material = cfg.baseMat})
    local motor = joint("Motor6D", root, base)
    local joints = {}
    for _, f in ipairs(FEATHERS) do
        local prev = base
        for k, len in ipairs({1, 1.5, 1.2}) do
            local ball = mkPart(model, {Shape = BALL, Size = V3(0.8, 0.8, 0.8), Color = cfg.color})
            local bw = joint("Weld", prev, ball, (k == 1) and CF(f[1] * sign, f[2], 0) or CF(0, -len + 0.2, 0))
            local bone = mkPart(model, {Size = V3(0.7, len, 0.7), Color = cfg.color, Material = cfg.boneMat})
            joint("Weld", ball, bone, CF(0, -len / 2, 0) * CFrame.Angles(0, 0, math.rad(f[3] * (k / 2.5) * sign)))
            if k == 3 then
                local tip = mkPart(model, {Class = "WedgePart", Size = V3(0.5, 4.5, 1.8), Color = cfg.tipColor})
                joint("Weld", bone, tip, CF(0, -1.8, 0.5) * CFrame.Angles(-math.rad(85), 0, 0))
            end
            prev = bone
            table.insert(joints, bw)
        end
    end
    return {motor = motor, joints = joints}
end

local function wings(cfg)
    return function(player, root, model)
        local left = buildWing(root, model, true, cfg)
        local right = buildWing(root, model, false, cfg)
        snapshot(model)
        animate(player, model, function(t)
            local flap = math.sin(t * 1.5) * 0.25
            local bob = math.sin(t * 2) * 0.3
            left.motor.C0 = CF(-2.5, 3.5 + bob, 2.5) * CFrame.Angles(math.rad(155 + flap * 20), -math.rad(15), math.rad(15))
            right.motor.C0 = CF(2.5, 3.5 + bob, 2.5) * CFrame.Angles(math.rad(155 + flap * 20), math.rad(15), math.rad(-15))
            for _, wing in ipairs({left, right}) do
                for k, j in ipairs(wing.joints) do j.C1 = CFrame.Angles(0, 0, math.sin(t + k) * 0.03) end
            end
        end)
    end
end

local demonWings = wings({color = Color3.new(0, 0, 0), baseMat = Enum.Material.Basalt, boneMat = Enum.Material.Slate, tipColor = Color3.new(0, 0, 0)})
local angelWings = wings({color = Color3.fromRGB(255, 255, 255), baseMat = Enum.Material.SmoothPlastic, boneMat = Enum.Material.SmoothPlastic, tipColor = Color3.fromRGB(255, 240, 200)})

local function halo(player, root, model)
    local items = {}
    for i = 1, 6 do
        local p = mkPart(model, {Shape = BALL, Size = V3(0.5, 0.5, 0.5), Transparency = 0.3})
        local a = i / 6 * 2 * math.pi
        table.insert(items, {part = p, motor = joint("Motor6D", root, p, CF(math.cos(a) * 1.3, 4.5, math.sin(a) * 1.3)), base = a})
    end
    snapshot(model)
    animate(player, model, function(t)
        for _, h in ipairs(items) do
            local a = h.base + t * 0.3
            h.motor.C0 = CF(math.cos(a) * 1.3, 4.5 + 0.1 * math.sin(t * 1.5), math.sin(a) * 1.3)
            h.part.Transparency = 0.2 + 0.1 * math.sin(t * 2 + h.base)
        end
    end)
end

local function sniper(player, root, model)
    local dark, mid, black = Color3.fromRGB(20, 20, 20), Color3.fromRGB(40, 40, 40), Color3.fromRGB(30, 30, 30)
    local METAL = Enum.Material.Metal
    local function part(size, color, mat, shape) return mkPart(model, {Size = size, Color = color, Material = mat or METAL, Shape = shape}) end
    local body = part(V3(1.2, 0.9, 3.2), dark)
    local barrel = part(V3(0.45, 0.45, 8), dark)
    local scope = part(V3(0.8, 0.8, 1.4), dark)
    local lens = part(V3(0.7, 0.7, 0.4), Color3.new(1, 1, 1), Enum.Material.Neon, Enum.PartType.Cylinder)
    local mag = part(V3(0.7, 1, 1.2), mid)
    local magTip = part(V3(0.3, 0.2, 0.3), Color3.new(1, 1, 1))
    local grip = part(V3(0.7, 1.2, 1.2), mid)
    local stock = part(V3(1, 0.8, 3), dark)
    local stockTop = part(V3(0.5, 0.3, 0.8), mid)
    local butt = part(V3(1.5, 1.2, 0.6), dark)
    local bolt1 = part(V3(0.4, 0.8, 0.5), mid)
    local bolt2 = part(V3(0.4, 0.8, 0.5), mid)
    local pad = part(V3(1.6, 1.3, 0.3), black, Enum.Material.Rubber)

    local motor = joint("Motor6D", root, body, CF(2.5, 1.5, 1) * CFrame.Angles(0, math.rad(180), 0))
    joint("Weld", body, barrel, CF(0, 0.1, body.Size.Z / 2 + barrel.Size.Z / 2))
    joint("Weld", body, scope, CF(0, 0.6, -0.9))
    joint("Weld", scope, lens, CF(0, 0, 0.7))
    joint("Weld", body, mag, CF(0.5, -0.4, -1.2))
    joint("Weld", mag, magTip, CF(0, -0.6, 0.2))
    joint("Weld", body, grip, CF(-0.5, -0.6, -0.4))
    joint("Weld", body, stock, CF(0, 0.1, -body.Size.Z / 2 - stock.Size.Z / 2))
    joint("Weld", stock, stockTop, CF(0, 0.6, -1.5))
    joint("Weld", stock, butt, CF(0, -0.5, -stock.Size.Z / 2 - butt.Size.Z / 2))
    joint("Weld", butt, bolt1, CF(-0.8, 0.3, 0))
    joint("Weld", butt, bolt2, CF(0.8, 0.3, 0))
    joint("Weld", butt, pad, CF(0, 0, -butt.Size.Z / 2 - pad.Size.Z / 2))
    snapshot(model)
    animate(player, model, function(t)
        motor.C0 = CF(2.5 + math.sin(t * 0.8) * 0.1, 1.5 + math.sin(t * 2) * 0.1, 1) * CFrame.Angles(0, math.rad(180), 0)
        lens.Transparency = 0.3 + 0.2 * math.sin(t * 3)
    end)
end

local function illuminati(player, root, model)
    local body = mkPart(model, {Shape = BALL, Size = V3(1.8, 1.8, 1.8), Material = Enum.Material.SmoothPlastic, Transparency = 0.1})
    local eye = mkPart(model, {Shape = BALL, Size = V3(1.2, 1.2, 0.4), Color = Color3.fromRGB(0, 191, 255), Transparency = 0.1})
    local pupil = mkPart(model, {Shape = BALL, Size = V3(0.6, 0.6, 0.3), Color = Color3.new(0, 0, 0), Transparency = 0.1})
    local glint = mkPart(model, {Shape = BALL, Size = V3(0.2, 0.2, 0.1), Transparency = 0.2})
    local motor = joint("Motor6D", root, body, CF(0, 5.5, 0) * CFrame.Angles(0, math.rad(180), 0))
    joint("Weld", body, eye, CF(0, 0, 0.6))
    joint("Weld", eye, pupil, CF(0, 0, 0.25))
    joint("Weld", pupil, glint, CF(0.15, 0.15, 0.1))
    snapshot(model)
    animate(player, model, function(t)
        motor.C0 = CF(0, 5.5 + math.sin(t * 2) * 0.2, 0) * CFrame.Angles(0, math.rad(180), 0)
        eye.Transparency = 0.1 + 0.1 * math.sin(t * 3)
        pupil.Transparency = 0.1 + 0.1 * math.sin(t * 4)
        glint.Transparency = 0.2 + 0.1 * math.sin(t * 5)
    end)
end

local AURAS = {
    DIVINE_RING = divineRing, HYDRA_STRIKE = hydraStrike, DEMON_HANDS = demonWings,
    HEART_AURA = heart, LETTER_A = letterA, LETTER_N = bubbles, NORMAL_HALO = halo,
    ANGEL_WINGS = angelWings, BIG_SNIPER = sniper, ILLUMINATI = illuminati,
}

local function applyAura(player, character, style)
    local build = AURAS[style]
    if not build or not character then return end
    local root = character:FindFirstChild("HumanoidRootPart") or character:WaitForChild("HumanoidRootPart", 10)
    if not root then return end
    local oldAura = character:FindFirstChild("VOIDAura")
    if oldAura then oldAura:Destroy() end
    local model = Instance.new("Model")
    model.Name = "VOIDAura"
    model.Parent = character
    build(player, root, model)
end

local function vipOf(player) return VIP[player.Name] or VIP[player.DisplayName] end

local function setupPlayer(player)
    local function onChar(character)
        local style = auraStyles[player.Name]
        if not style then
            local v = vipOf(player)
            style = v and v.Style
        end
        if style then applyAura(player, character, style) end
    end
    player.CharacterAdded:Connect(onChar)
    if player.Character then task.spawn(onChar, player.Character) end
end
for _, p in ipairs(Players:GetPlayers()) do setupPlayer(p) end
Players.PlayerAdded:Connect(setupPlayer)

-- sab players ke aura sync
local function pollAuras()
    local data = getJson(allAurasUrl)
    if type(data) ~= "table" then return end
    for name, info in pairs(data) do
        if type(info) == "table" and info.Style and auraStyles[name] ~= info.Style then
            auraStyles[name] = info.Style
            local plr = Players:FindFirstChild(name)
            if plr and plr.Character then applyAura(plr, plr.Character, info.Style) end
        end
    end
end
task.spawn(function()
    while gui.Parent do
        pcall(pollAuras)
        task.wait(1.5)
    end
end)

------------------------------------------------------------------ aura menu (sirf VIP ke liye)
local myVip = vipOf(LP)
if myVip then
    local auraBtn = sideButton("A\nU\nR\nA", -50, 50, Color3.fromRGB(0, 255, 150))
    auraBtn.MouseButton1Click:Connect(function()
        auraOn = not auraOn
        auraBtn.TextColor3 = auraOn and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(255, 50, 50)
    end)

    if STYLE_ROLES[myVip.Tag] then
        local styleBtn = sideButton("S\nT\nY\nL\nE", -50, 95, Color3.fromRGB(255, 215, 0))
        local list = new("ScrollingFrame", {
            Size = UDim2.new(0, 180, 0, 220), Position = UDim2.new(0, 140, 0.5, -110),
            BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.2, Visible = false,
            ScrollBarThickness = 1, ScrollBarImageColor3 = Color3.fromRGB(255, 215, 0),
            CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        }, gui)
        corner(list, 8)
        new("UIStroke", {Color = Color3.new(1, 1, 1)}, list)
        new("UIListLayout", {Padding = UDim.new(0, 5), HorizontalAlignment = Enum.HorizontalAlignment.Center}, list)
        new("UIPadding", {PaddingTop = UDim.new(0, 10)}, list)
        styleBtn.MouseButton1Click:Connect(function() list.Visible = not list.Visible end)

        local function addStyle(label, style)
            local b = new("TextButton", {
                Size = UDim2.new(0.9, 0, 0, 35), BackgroundColor3 = Color3.fromRGB(40, 40, 40),
                TextColor3 = Color3.new(1, 1, 1), Text = label, Font = Enum.Font.LuckiestGuy,
            }, list)
            corner(b, 4)
            b.MouseButton1Click:Connect(function()
                list.Visible = false
                if not (LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")) then return end
                task.spawn(function() http("PUT", myAuraUrl(), {Style = style}) end)
                auraStyles[LP.Name] = style
                auraOn = true
                auraBtn.TextColor3 = Color3.fromRGB(0, 255, 150)
                applyAura(LP, LP.Character, style)
            end)
        end
        addStyle("Divine Ring", "DIVINE_RING")
        addStyle("Hydra Strike", "HYDRA_STRIKE")
        addStyle("Void Wings", "DEMON_HANDS")
        addStyle("Angel Wings", "ANGEL_WINGS")
        addStyle("Pyaari Heart", "HEART_AURA")
        addStyle("Letter A", "LETTER_A")
        addStyle("Bubble", "LETTER_N")
        addStyle("Halo", "NORMAL_HALO")
        addStyle("Big Sniper", "BIG_SNIPER")
        addStyle("Illuminati", "ILLUMINATI")
    end
end

------------------------------------------------------------------ start
addMessage("SYSTEM", "— VOID Chat —", "System", true)
if not req then
    addMessage("SYSTEM", "⚠️ Executor mein HTTP request function nahi hai", "System", true)
elseif not dbReady then
    addMessage("SYSTEM", "⚠️ Script ke upar DB_URL (aur AUTH) apna daalo, tabhi chat sync hogi", "System", true)
end
```
