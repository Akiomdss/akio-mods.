-- ===== AKIOMODS | PUERTA DE CLAVE =====
local lp = game:GetService("Players").LocalPlayer
local SECRET = "AKIOMODS-SECRET-CAMBIAME-2026"
local SAVE = "akiomods/key.txt"
local ROOT do local o,r=pcall(function()return gethui and gethui()or game:GetService("CoreGui")end)ROOT=(o and r)or lp:WaitForChild("PlayerGui")end
local function H(s)local x=5381 for i=1,#s do x=(x*33+s:byte(i))%2147483647 end return x end
local function pad6(s)return string.rep("0",6-#s)..s end
local function b36(n)local d="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ" local o="" repeat local r=n%36 o=d:sub(r+1,r+1)..o n=(n-r)/36 until n<1 return o end
local function sign(e,h)local a=SECRET..":"..e..":"..h local b=h..":"..e..":"..SECRET.."#2" return (pad6(b36(H(a)))..pad6(b36(H(b)))):sub(1,8) end
local function getHW()local o,v=pcall(function()return gethwid()end)if o and type(v)=="string"and#v>0 then return v end local o2,v2=pcall(function()return game:GetService("RbxAnalyticsService"):GetClientId()end)if o2 and type(v2)=="string"and#v2>0 then return v2 end return"UNKNOWN"end
local HW=pad6(b36(H(getHW()))):sub(1,6)
local function check(k)
	k=(k or""):gsub("[^%w%-]",""):upper()
	local p={}for x in k:gmatch("[^-]+")do p[#p+1]=x end
	if p[1]~="AKIO"then return false,"formato invalido"end
	local e,h,s
	if #p==4 then e,h,s=p[2],p[3],p[4]elseif #p==3 then e,h,s=p[2],"ANY",p[3]else return false,"formato invalido"end
	if #s~=8 then return false,"clave corrupta"end
	if sign(e,h)~=s then return false,"clave invalida"end
	if h~="ANY"and h~=HW then return false,"clave de otro equipo: "..HW end
	local t=tonumber(e,36)if not t then return false,"clave corrupta"end
	if os.time()>t then return false,"clave expirada"end
	return true,math.floor((t-os.time())/86400).."d restantes"
end
local OK,done=false,false
local statusLbl
local function status(t,c)if statusLbl then statusLbl.Text=t statusLbl.TextColor3=c or Color3.fromRGB(200,200,205)end end
local function ui()
	local g=Instance.new("ScreenGui")g.Name="akioKey"g.ResetOnSpawn=false g.DisplayOrder=999 g.Parent=ROOT
	local f=Instance.new("Frame")f.Size=UDim2.new(0,300,0,178)f.Position=UDim2.new(.5,-150,.5,-89)f.BackgroundColor3=Color3.fromRGB(17,17,20)f.BorderSizePixel=0 f.Parent=g
	local u=Instance.new("UICorner")u.CornerRadius=UDim.new(0,8)u.Parent=f
	local st=Instance.new("UIStroke")st.Color=Color3.fromRGB(48,48,56)st.Parent=f
	local t=Instance.new("TextLabel")t.Size=UDim2.new(1,0,0,28)t.BackgroundColor3=Color3.fromRGB(24,24,28)t.BorderSizePixel=0 t.Font=Enum.Font.GothamBold t.TextSize=12 t.TextColor3=Color3.fromRGB(90,190,255)t.Text="AKIOMODS | CLAVE"t.Parent=f
	local cu=Instance.new("UICorner")cu.CornerRadius=UDim.new(0,8)cu.Parent=t
	local tb=Instance.new("TextBox")tb.Size=UDim2.new(1,-24,0,32)tb.Position=UDim2.new(0,12,0,38)tb.BackgroundColor3=Color3.fromRGB(26,26,31)tb.BorderSizePixel=0 tb.Font=Enum.Font.Code tb.TextSize=12 tb.TextColor3=Color3.fromRGB(235,235,240)tb.PlaceholderText="AKIO-XXXX-XXXX-XXXXXXXX"tb.PlaceholderColor3=Color3.fromRGB(110,110,120)tb.ClearTextOnFocus=false tb.Text=""tb.Parent=f
	local bu=Instance.new("UICorner")bu.CornerRadius=UDim.new(0,5)bu.Parent=tb
	local b=Instance.new("TextButton")b.Size=UDim2.new(1,-116,0,26)b.Position=UDim2.new(0,12,0,76)b.BackgroundColor3=Color3.fromRGB(38,70,120)b.BorderSizePixel=0 b.Font=Enum.Font.GothamBold b.TextSize=11 b.TextColor3=Color3.fromRGB(220,235,255)b.Text="CANJEAR"b.Parent=f
	local bb=Instance.new("UICorner")bb.CornerRadius=UDim.new(0,5)bb.Parent=b
	local cb=Instance.new("TextButton")cb.Size=UDim2.new(0,80,0,26)cb.Position=UDim2.new(1,-92,0,76)cb.BackgroundColor3=Color3.fromRGB(38,38,44)cb.BorderSizePixel=0 cb.Font=Enum.Font.GothamBold cb.TextSize=10 cb.TextColor3=Color3.fromRGB(200,200,205)cb.Text="CERRAR"cb.Parent=f
	local cbu=Instance.new("UICorner")cbu.CornerRadius=UDim.new(0,5)cbu.Parent=cb
	statusLbl=Instance.new("TextLabel")statusLbl.Size=UDim2.new(1,-24,0,50)statusLbl.Position=UDim2.new(0,12,0,108)statusLbl.BackgroundTransparency=1 statusLbl.Font=Enum.Font.Gotham statusLbl.TextSize=10 statusLbl.TextWrapped=true statusLbl.TextXAlignment=Enum.TextXAlignment.Left statusLbl.Text="Tu equipo: "..HW.."\nPega tu clave y pulsa CANJEAR."statusLbl.TextColor3=Color3.fromRGB(140,140,150)statusLbl.Parent=f
	local function submit()
		local ok,msg=check(tb.Text)
		if not ok then status(msg,Color3.fromRGB(255,110,110))return end
		pcall(function()if not isfolder("akiomods")then makefolder("akiomods")end writefile(SAVE,tb.Text)end)
		status("valida, "..msg,Color3.fromRGB(80,230,120))
		OK=true
		task.wait(.35)g:Destroy()done=true
	end
	b.MouseButton1Click:Connect(submit)
	tb.FocusLost:Connect(function(enter)if enter then submit()end end)
	cb.MouseButton1Click:Connect(function()g:Destroy()done=true end)
end
local sv
pcall(function()if isfile(SAVE)then sv=readfile(SAVE)end end)
if sv and check(sv)then OK=true done=true end
if not done then ui()end
repeat task.wait(.05)until done
if not OK then return end

-- ===== COLDWAR CHEAT AKIOMODS v11 (ESP + AIMBOT) =====
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local CAS = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")

local lp = Players.LocalPlayer
local cam = Workspace.CurrentCamera
local mouse = lp:GetMouse()

local hasMouseMove = type(mousemoverel) == "function"

local CFG = {
	figure = true,
	figureDist = 450,
	box = false,
	showTeammates = false,
	showNeutral = false,
	showRagdolls = false,
	showHealth = true,
	showInfo = true,
	hideVanillaNames = true,
	maxDist = 900,
	fill = 0.45,
	outline = 0.15,
	aimbot = false,
	aimMode = hasMouseMove and "Mouse" or "Camara",
	aimForceCam = false,
	aimFov = 120,
	aimSmooth = 5,
	aimDist = 500,
	aimPredict = 0.35,
	aimBone = "Head",
	aimVisible = true,
	aimRagdolls = false,
	aimNeutral = false,
	aimVehicles = true,
	aimHold = true,
	aimKey = Enum.UserInputType.MouseButton2,
	aimFovCircle = true,
}

local COL = {
	NATO = Color3.fromRGB(60, 160, 255),
	PACT = Color3.fromRGB(255, 70, 70),
	Zombies = Color3.fromRGB(140, 255, 110),
	Neutral = Color3.fromRGB(210, 210, 210),
	Downed = Color3.fromRGB(255, 200, 60),
}
local COL_BACK = Color3.fromRGB(8, 8, 8)
local COL_OUT = Color3.fromRGB(15, 15, 15)
local SIDES = { { 1, 2 }, { 2, 4 }, { 4, 3 }, { 3, 1 } }
local records = {}

local ROOT
do
	local ok, r = pcall(function()
		return gethui and gethui() or game:GetService("CoreGui")
	end)
	ROOT = (ok and r) or cam
end

local container = Instance.new("Folder")
container.Name = "akiomodsChams"
container.Parent = ROOT

local function newText(size)
	local t = Drawing.new("Text")
	t.Center = true
	t.Outline = true
	t.OutlineColor = COL_BACK
	t.Size = size
	t.Visible = false
	return t
end

local function newLine(thick, color)
	local l = Drawing.new("Line")
	l.Thickness = thick
	l.Color = color
	l.Visible = false
	return l
end

local function makeRecord()
	local o = { main = {}, out = {} }
	for i = 1, 4 do
		o.out[i] = newLine(3, COL_OUT)
		o.main[i] = newLine(1, Color3.new(1, 1, 1))
		table.insert(o, o.out[i])
		table.insert(o, o.main[i])
	end
	local hpBack = Drawing.new("Square")
	hpBack.Filled = true
	hpBack.Color = COL_BACK
	hpBack.Visible = false
	o.hpBack = hpBack
	table.insert(o, hpBack)
	local hpFill = Drawing.new("Square")
	hpFill.Filled = true
	hpFill.Visible = false
	o.hpFill = hpFill
	table.insert(o, hpFill)
	o.name = newText(14); table.insert(o, o.name)
	o.info = newText(12); table.insert(o, o.info)
	o.weapon = newText(12); table.insert(o, o.weapon)
	o.dist = newText(12); table.insert(o, o.dist)
	o.hl = nil
	o.maxHp = nil
	return o
end

local function hideRecord(r)
	for _, d in ipairs(r) do
		pcall(function() d.Visible = false end)
	end
end

local function dropHighlight(r)
	if r.hl then
		pcall(function() r.hl:Destroy() end)
		r.hl = nil
	end
end

local function destroyRecord(r)
	dropHighlight(r)
	for _, d in ipairs(r) do
		pcall(function() d:Remove() end)
	end
end

local function ensureHighlight(r, c, col)
	if r.hl and r.hl.Parent == container and r.hl.Adornee == c then
		r.hl.FillColor = col
		r.hl.FillTransparency = CFG.fill
		r.hl.OutlineTransparency = CFG.outline
		return
	end
	dropHighlight(r)
	local hl = Instance.new("Highlight")
	hl.Name = "akio"
	hl.FillColor = col
	hl.FillTransparency = CFG.fill
	hl.OutlineColor = Color3.new(1, 1, 1)
	hl.OutlineTransparency = CFG.outline
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Adornee = c
	hl.Parent = container
	r.hl = hl
end

local function myTeam()
	if lp.Team then return lp.Team.Name end
	local c = lp.Character
	if c then
		local hrp = c:FindFirstChild("HumanoidRootPart")
		if hrp then
			local g = hrp.CollisionGroup
			if g == "CharNATO" then return "NATO" end
			if g == "CharPACT" then return "PACT" end
		end
		local ct = c:GetAttribute("CorpseTeam")
		if ct then return ct end
	end
	return nil
end

local function shouldShow(p)
	if p == lp then return false end
	local mt = myTeam()
	local tt = p.Team and p.Team.Name
	if tt == "Neutral" or (p.Neutral and lp.Neutral) then
		return CFG.showNeutral
	end
	local sameTeam = (mt and tt == mt) or (p.TeamColor == lp.TeamColor)
	if sameTeam then return CFG.showTeammates end
	if not p.Team and not p.TeamColor then return CFG.showNeutral end
	return true
end

local function isEnemyTarget(p)
	if p == lp then return false end
	local mt = myTeam()
	local tt = p.Team and p.Team.Name
	if tt == "Neutral" then return CFG.aimNeutral end
	local sameTeam = (mt and tt == mt) or (p.TeamColor == lp.TeamColor)
	return not sameTeam
end

local function healthOf(c)
	local total, n = 0, 0
	for _, d in ipairs(c:GetDescendants()) do
		if d:IsA("NumberValue") and d.Name == "Health" then
			total += d.Value
			n += 1
		end
	end
	if n == 0 then return nil end
	return total
end

local function boxCorners(c)
	local head = c:FindFirstChild("Head")
	local hrp = c:FindFirstChild("HumanoidRootPart")
	if not head or not hrp then return nil end
	local cf = hrp:GetRenderCFrame()
	local size = Vector3.new(2.0, 2.7, 1) * head.Size.Y
	local pts = {
		cf * CFrame.new(size.X, size.Y, 0),
		cf * CFrame.new(-size.X, size.Y, 0),
		cf * CFrame.new(size.X, -size.Y, 0),
		cf * CFrame.new(-size.X, -size.Y, 0),
	}
	local screen, vis = {}, {}
	local minX, minY = math.huge, math.huge
	local maxX, maxY = -math.huge, -math.huge
	local any = 0
	for i = 1, 4 do
		local sp = cam:WorldToViewportPoint(pts[i].Position)
		screen[i] = sp
		if sp.Z > 0 then
			vis[i] = true
			any += 1
			if sp.X < minX then minX = sp.X end
			if sp.X > maxX then maxX = sp.X end
			if sp.Y < minY then minY = sp.Y end
			if sp.Y > maxY then maxY = sp.Y end
		end
	end
	if any < 2 then return nil end
	return screen, vis, minX, minY, maxX, maxY
end

local aimHeld = false
local aimActive = false
local aimTarget = nil
local inFovCount = 0
local savedType = nil
local silentOn = false
local silentPos = Vector3.zero
local silentPart = nil

local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 1
fovCircle.Filled = false
fovCircle.NumSides = 64
fovCircle.Color = Color3.fromRGB(255, 255, 255)
fovCircle.Transparency = 0.6
fovCircle.Visible = false

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true

local function aimPart(c)
	for _, n in ipairs({ CFG.aimBone, "Head", "Torso", "HumanoidRootPart" }) do
		local part = c:FindFirstChild(n)
		if part and part:IsA("BasePart") then return part end
	end
	return nil
end

local function canSee(part, c)
	local filt = {}
	if lp.Character then table.insert(filt, lp.Character) end
	table.insert(filt, c)
	rayParams.FilterDescendantsInstances = filt
	local hit = Workspace:Raycast(cam.CFrame.Position, part.Position - cam.CFrame.Position, rayParams)
	return hit == nil
end

local function targetAllowed(p, c)
	if not c or not c.Parent then return false end
	if not isEnemyTarget(p) then return false end
	if c:GetAttribute("Ragdolled") == true and not CFG.aimRagdolls then return false end
	if c:GetAttribute("CorpseTeam") and not CFG.aimRagdolls then return false end
	if c:GetAttribute("Unconscious") == true then return false end
	if c:GetAttribute("InVehicle") == true then
		if not CFG.aimVehicles then return false end
		local exp = c:GetAttribute("SeatExposure")
		if exp and exp ~= "Open" then return false end
	end
	local hp = healthOf(c)
	if hp and hp <= 0 then return false end
	return true
end

local function validTarget(entry)
	local c = entry.p.Character
	if not targetAllowed(entry.p, c) then return false end
	if not entry.part or not entry.part.Parent then return false end
	local hrp = c:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	if (hrp.Position - cam.CFrame.Position).Magnitude > CFG.aimDist then return false end
	return true
end

local function scanTargets()
	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X / 2, vp.Y / 2)
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		local c = p.Character
		if targetAllowed(p, c) then
			local part = aimPart(c)
			local hrp = part and c:FindFirstChild("HumanoidRootPart")
			if part and hrp then
				local dist = (hrp.Position - cam.CFrame.Position).Magnitude
				if dist <= CFG.aimDist then
					local sp, onScreen = cam:WorldToViewportPoint(part.Position)
					if onScreen and sp.Z > 0 then
						local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
						if d <= CFG.aimFov then
							if not CFG.aimVisible or canSee(part, c) then
								table.insert(list, { p = p, part = part, dist = dist, scr = d })
							end
						end
					end
				end
			end
		end
	end
	table.sort(list, function(a, b) return a.scr < b.scr end)
	return list
end

local function forceCamOn()
	if not CFG.aimForceCam then return end
	if cam.CameraType ~= Enum.CameraType.Scriptable then
		if not savedType then savedType = cam.CameraType end
		cam.CameraType = Enum.CameraType.Scriptable
	end
end

local function forceCamOff()
	if savedType then
		pcall(function() cam.CameraType = savedType end)
		savedType = nil
	end
end

local hookOK = false
do
	local wrap = newcclosure or function(f) return f end
	local ok, mt = pcall(function() return getrawmetatable(game) end)
	if ok and mt then
		local oldIndex = mt.__index
		pcall(function() setreadonly(mt, false) end)
		mt.__index = wrap(function(self, k)
			if silentOn and self == mouse then
				if k == "Hit" then return CFrame.new(silentPos) end
				if k == "UnitRay" then
					return Ray.new(cam.CFrame.Position, (silentPos - cam.CFrame.Position).Unit)
				end
				if k == "Target" then return silentPart end
			end
			return oldIndex(self, k)
		end)
		pcall(function() setreadonly(mt, true) end)
		hookOK = true
	end
end

local function mousePull(pos, vp)
	local sp = cam:WorldToViewportPoint(pos)
	if not sp or sp.Z <= 0 then return end
	local dx = sp.X - vp.X / 2
	local dy = sp.Y - vp.Y / 2
	if math.abs(dx) < 1 and math.abs(dy) < 1 then return end
	local k = math.clamp(1 / CFG.aimSmooth, 0.03, 1)
	local mx = math.clamp(dx * k, -90, 90)
	local my = math.clamp(dy * k, -90, 90)
	pcall(mousemoverel, mx, my)
end

local function aimStep()
	if not CFG.aimbot then
		aimTarget = nil
		silentOn = false
		fovCircle.Visible = false
		forceCamOff()
		return
	end
	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X / 2, vp.Y / 2)
	if CFG.aimFovCircle then
		fovCircle.Position = center
		fovCircle.Radius = CFG.aimFov
		fovCircle.Visible = true
	else
		fovCircle.Visible = false
	end
	if not aimActive then
		aimTarget = nil
		silentOn = false
		fovCircle.Color = Color3.fromRGB(255, 255, 255)
		forceCamOff()
		return
	end
	if aimTarget and not validTarget(aimTarget) then aimTarget = nil end
	local list = scanTargets()
	inFovCount = #list
	if aimTarget then
		local sp, onScreen = cam:WorldToViewportPoint(aimTarget.part.Position)
		if not onScreen or sp.Z <= 0
			or (Vector2.new(sp.X, sp.Y) - center).Magnitude > CFG.aimFov * 1.35 then
			aimTarget = nil
		end
	elseif list[1] then
		aimTarget = list[1]
	end
	if not aimTarget then
		silentOn = false
		fovCircle.Color = Color3.fromRGB(255, 255, 255)
		forceCamOff()
		return
	end
	fovCircle.Color = Color3.fromRGB(80, 230, 120)
	local part = aimTarget.part
	local pos = part.Position
	if CFG.aimPredict > 0 then
		local v = part.AssemblyLinearVelocity
		if v.Magnitude < 1 and aimTarget.p.Character then
			local hrp = aimTarget.p.Character:FindFirstChild("HumanoidRootPart")
			if hrp then v = hrp.AssemblyLinearVelocity end
		end
		pos = pos + v * (aimTarget.dist / 1000) * CFG.aimPredict
	end
	silentPart = part
	silentPos = pos
	silentOn = (CFG.aimMode == "Silent" or CFG.aimMode == "Ambos") and hookOK
	if CFG.aimMode == "Mouse" then
		forceCamOff()
		if hasMouseMove then mousePull(pos, vp) end
	elseif CFG.aimMode == "Camara" or CFG.aimMode == "Ambos" then
		forceCamOn()
		local lc = lp.Character
		local lh = lc and lc:FindFirstChild("Head")
		local origin = lh and (lh.Position + Vector3.new(0, 0.35, 0)) or cam.CFrame.Position
		local goal = CFrame.new(origin, pos)
		local alpha = math.clamp(1 / CFG.aimSmooth, 0.02, 1)
		local rot = cam.CFrame.Rotation:Lerp(goal.Rotation, alpha)
		cam.CFrame = CFrame.new(origin) * rot
	else
		forceCamOff()
	end
end

local gui = Instance.new("ScreenGui")
gui.Name = "coldwarCheatAkiomods"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.IgnoreGuiInset = true
gui.Parent = ROOT

local function corner(inst, r)
	local u = Instance.new("UICorner")
	u.CornerRadius = UDim.new(0, r)
	u.Parent = inst
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 470, 0, 0)
frame.AutomaticSize = Enum.AutomaticSize.Y
frame.Position = UDim2.new(0, 20, 0, 120)
frame.BackgroundColor3 = Color3.fromRGB(17, 17, 20)
frame.BackgroundTransparency = 0.05
frame.BorderSizePixel = 0
frame.Parent = gui
corner(frame, 8)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(48, 48, 56)
stroke.Thickness = 1
stroke.Parent = frame

local frameList = Instance.new("UIListLayout")
frameList.Padding = UDim.new(0, 0)
frameList.SortOrder = Enum.SortOrder.LayoutOrder
frameList.Parent = frame

local title = Instance.new("TextButton")
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
title.BorderSizePixel = 0
title.Text = ""
title.AutoButtonColor = false
title.LayoutOrder = 1
title.Parent = frame
corner(title, 8)

local titleLbl = Instance.new("TextLabel")
titleLbl.BackgroundTransparency = 1
titleLbl.Size = UDim2.new(1, -80, 1, 0)
titleLbl.Position = UDim2.new(0, 10, 0, 0)
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 12
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.TextColor3 = Color3.fromRGB(90, 190, 255)
titleLbl.Text = "COLDWAR CHEAT AKIOMODS"
titleLbl.Parent = title

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 22, 0, 18)
minBtn.Position = UDim2.new(1, -52, 0, 5)
minBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 44)
minBtn.BorderSizePixel = 0
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 13
minBtn.TextColor3 = Color3.fromRGB(210, 210, 215)
minBtn.Text = "-"
minBtn.Parent = title
corner(minBtn, 4)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 22, 0, 18)
closeBtn.Position = UDim2.new(1, -26, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 44)
closeBtn.BorderSizePixel = 0
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.TextColor3 = Color3.fromRGB(255, 110, 110)
closeBtn.Text = "x"
closeBtn.Parent = title
corner(closeBtn, 4)

local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 0, 0)
body.AutomaticSize = Enum.AutomaticSize.Y
body.BackgroundTransparency = 1
body.LayoutOrder = 2
body.Parent = frame

local bodyList = Instance.new("UIListLayout")
bodyList.FillDirection = Enum.FillDirection.Horizontal
bodyList.Padding = UDim.new(0, 8)
bodyList.SortOrder = Enum.SortOrder.LayoutOrder
bodyList.Parent = body

local bodyPad = Instance.new("UIPadding")
bodyPad.PaddingLeft = UDim.new(0, 6)
bodyPad.PaddingRight = UDim.new(0, 6)
bodyPad.PaddingTop = UDim.new(0, 6)
bodyPad.PaddingBottom = UDim.new(0, 6)
bodyPad.Parent = body

local function makeColumn(order)
	local col = Instance.new("Frame")
	col.Size = UDim2.new(0, 222, 0, 0)
	col.AutomaticSize = Enum.AutomaticSize.Y
	col.BackgroundTransparency = 1
	col.LayoutOrder = order
	col.Parent = body
	local l = Instance.new("UIListLayout")
	l.Padding = UDim.new(0, 4)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.Parent = col
	return col
end

local espCol = makeColumn(1)
local aimCol = makeColumn(2)

local function makeHeader(parent, text, color)
	local h = Instance.new("TextLabel")
	h.Size = UDim2.new(1, 0, 0, 18)
	h.BackgroundTransparency = 1
	h.Font = Enum.Font.GothamBold
	h.TextSize = 10
	h.TextXAlignment = Enum.TextXAlignment.Left
	h.TextColor3 = color or Color3.fromRGB(90, 190, 255)
	h.Text = text
	h.Parent = parent
	return h
end

local function makeToggle(parent, label, key, after)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, 0, 0, 24)
	row.BackgroundColor3 = Color3.fromRGB(26, 26, 31)
	row.BorderSizePixel = 0
	row.Text = ""
	row.AutoButtonColor = false
	row.Parent = parent
	corner(row, 5)
	local lbl = Instance.new("TextLabel")
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(1, -50, 1, 0)
	lbl.Position = UDim2.new(0, 8, 0, 0)
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextColor3 = Color3.fromRGB(215, 215, 220)
	lbl.Text = label
	lbl.Parent = row
	local pill = Instance.new("Frame")
	pill.Size = UDim2.new(0, 34, 0, 16)
	pill.Position = UDim2.new(1, -42, 0.5, -8)
	pill.BackgroundColor3 = Color3.fromRGB(50, 50, 58)
	pill.BorderSizePixel = 0
	pill.Parent = row
	corner(pill, 8)
	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, 12, 0, 12)
	knob.Position = UDim2.new(0, 2, 0.5, -6)
	knob.BackgroundColor3 = Color3.fromRGB(235, 235, 240)
	knob.BorderSizePixel = 0
	knob.Parent = pill
	corner(knob, 6)
	local function refresh()
		local on = CFG[key] and true or false
		pill.BackgroundColor3 = on and Color3.fromRGB(60, 160, 255) or Color3.fromRGB(50, 50, 58)
		knob.Position = on and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
	end
	row.MouseButton1Click:Connect(function()
		CFG[key] = not CFG[key]
		refresh()
		if after then after(CFG[key]) end
	end)
	refresh()
	return row
end

local function makeSlider(parent, label, key, min, max, float)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 34)
	row.BackgroundColor3 = Color3.fromRGB(26, 26, 31)
	row.BorderSizePixel = 0
	row.Parent = parent
	corner(row, 5)
	local lbl = Instance.new("TextLabel")
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(1, -60, 0, 14)
	lbl.Position = UDim2.new(0, 8, 0, 2)
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextColor3 = Color3.fromRGB(200, 200, 206)
	lbl.Text = label
	lbl.Parent = row
	local val = Instance.new("TextLabel")
	val.BackgroundTransparency = 1
	val.Size = UDim2.new(0, 52, 0, 14)
	val.Position = UDim2.new(1, -60, 0, 2)
	val.Font = Enum.Font.GothamBold
	val.TextSize = 11
	val.TextXAlignment = Enum.TextXAlignment.Right
	val.TextColor3 = Color3.fromRGB(90, 190, 255)
	val.Parent = row
	local bar = Instance.new("Frame")
	bar.Size = UDim2.new(1, -16, 0, 4)
	bar.Position = UDim2.new(0, 8, 0, 22)
	bar.BackgroundColor3 = Color3.fromRGB(46, 46, 54)
	bar.BorderSizePixel = 0
	bar.Parent = row
	corner(bar, 2)
	local fillBar = Instance.new("Frame")
	fillBar.Size = UDim2.new(0, 0, 1, 0)
	fillBar.BackgroundColor3 = Color3.fromRGB(60, 160, 255)
	fillBar.BorderSizePixel = 0
	fillBar.Parent = bar
	corner(fillBar, 2)
	local function refresh()
		local alpha = math.clamp((CFG[key] - min) / (max - min), 0, 1)
		fillBar.Size = UDim2.new(alpha, 0, 1, 0)
		val.Text = float and string.format("%.2f", CFG[key]) or tostring(math.floor(CFG[key] + 0.5))
	end
	local grabbing = false
	local function setFromX(x)
		local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		local raw = min + (max - min) * rel
		if not float then raw = math.floor(raw + 0.5) end
		CFG[key] = raw
		refresh()
	end
	bar.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			grabbing = true
			setFromX(i.Position.X)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if not grabbing then return end
		if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
			setFromX(i.Position.X)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			grabbing = false
		end
	end)
	refresh()
	return row
end

local function makeChoice(parent, label, get, set, options)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, 0, 0, 24)
	row.BackgroundColor3 = Color3.fromRGB(26, 26, 31)
	row.BorderSizePixel = 0
	row.Text = ""
	row.AutoButtonColor = false
	row.Parent = parent
	corner(row, 5)
	local lbl = Instance.new("TextLabel")
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(1, -70, 1, 0)
	lbl.Position = UDim2.new(0, 8, 0, 0)
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextColor3 = Color3.fromRGB(215, 215, 220)
	lbl.Text = label
	lbl.Parent = row
	local val = Instance.new("TextLabel")
	val.BackgroundTransparency = 1
	val.Size = UDim2.new(0, 62, 1, 0)
	val.Position = UDim2.new(1, -70, 0, 0)
	val.Font = Enum.Font.GothamBold
	val.TextSize = 11
	val.TextXAlignment = Enum.TextXAlignment.Right
	val.TextColor3 = Color3.fromRGB(255, 210, 120)
	val.Parent = row
	local function refresh()
		val.Text = tostring(get())
	end
	row.MouseButton1Click:Connect(function()
		local idx = 1
		for i, o in ipairs(options) do
			if o == get() then idx = i break end
		end
		set(options[(idx % #options) + 1])
		refresh()
	end)
	refresh()
	return row
end

makeHeader(espCol, "ESP")
makeToggle(espCol, "Chams figura", "figure")
makeToggle(espCol, "Caja 2D", "box")
makeToggle(espCol, "Companeros", "showTeammates")
makeToggle(espCol, "Neutrales", "showNeutral")
makeToggle(espCol, "Ragdolls", "showRagdolls")
makeToggle(espCol, "Barra de vida", "showHealth")
makeToggle(espCol, "Clase / arma", "showInfo")
makeToggle(espCol, "Ocultar nombres", "hideVanillaNames")
makeSlider(espCol, "Dist. figura", "figureDist", 50, 900, false)
makeSlider(espCol, "Dist. maxima", "maxDist", 100, 2000, false)
makeSlider(espCol, "Relleno", "fill", 0, 1, true)
makeSlider(espCol, "Contorno", "outline", 0, 1, true)

makeHeader(aimCol, "AIMBOT")

local aimStatus = Instance.new("TextLabel")
aimStatus.Size = UDim2.new(1, 0, 0, 16)
aimStatus.BackgroundTransparency = 1
aimStatus.Font = Enum.Font.GothamBold
aimStatus.TextSize = 10
aimStatus.TextXAlignment = Enum.TextXAlignment.Left
aimStatus.TextColor3 = Color3.fromRGB(120, 120, 128)
aimStatus.Text = "lock: -"
aimStatus.Parent = aimCol

local diag = Instance.new("TextLabel")
diag.Size = UDim2.new(1, 0, 0, 28)
diag.BackgroundTransparency = 1
diag.Font = Enum.Font.Code
diag.TextSize = 9
diag.TextXAlignment = Enum.TextXAlignment.Left
diag.TextColor3 = Color3.fromRGB(140, 140, 150)
diag.Text = "diag: -"
diag.Parent = aimCol

makeToggle(aimCol, "Activar aimbot", "aimbot", function(on)
	aimHeld = false
	aimActive = false
	aimTarget = nil
	if not on then
		fovCircle.Visible = false
		forceCamOff()
	end
end)
makeToggle(aimCol, "Solo visibles", "aimVisible")
makeToggle(aimCol, "Incluir neutrales", "aimNeutral")
makeToggle(aimCol, "Incluir cadaveres", "aimRagdolls")
makeToggle(aimCol, "Incluir en vehiculos", "aimVehicles")
makeToggle(aimCol, "Circulo FOV", "aimFovCircle")
makeChoice(aimCol, "Modo", function() return CFG.aimMode end, function(v) CFG.aimMode = v end,
	hasMouseMove and { "Mouse", "Silent", "Camara", "Ambos" } or { "Silent", "Camara", "Ambos" })
makeChoice(aimCol, "Hueso", function() return CFG.aimBone end, function(v) CFG.aimBone = v end,
	{ "Head", "Torso", "HumanoidRootPart" })
makeSlider(aimCol, "FOV", "aimFov", 20, 400, false)
makeSlider(aimCol, "Velocidad", "aimSmooth", 1, 20, false)
makeSlider(aimCol, "Dist. aim", "aimDist", 50, 1000, false)
makeSlider(aimCol, "Prediccion", "aimPredict", 0, 1, true)

local testBtn = Instance.new("TextButton")
testBtn.Size = UDim2.new(1, 0, 0, 22)
testBtn.BackgroundColor3 = Color3.fromRGB(38, 70, 120)
testBtn.BorderSizePixel = 0
testBtn.Font = Enum.Font.GothamBold
testBtn.TextSize = 11
testBtn.TextColor3 = Color3.fromRGB(220, 235, 255)
testBtn.Text = "PROBAR 1s"
testBtn.Parent = aimCol
corner(testBtn, 5)
testBtn.MouseButton1Click:Connect(function()
	aimActive = true
	task.delay(1, function() aimActive = false end)
end)

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -12, 0, 18)
footer.BackgroundTransparency = 1
footer.Font = Enum.Font.Gotham
footer.TextSize = 10
footer.TextXAlignment = Enum.TextXAlignment.Left
footer.TextColor3 = Color3.fromRGB(120, 120, 128)
footer.Text = "  Clic derecho = apuntar  |  RightShift = panel"
footer.LayoutOrder = 3
footer.Parent = frame

local dragging, dragStart, startPos = false, nil, nil
title.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = i.Position
		startPos = Vector2.new(frame.AbsolutePosition.X, frame.AbsolutePosition.Y)
	end
end)
UIS.InputChanged:Connect(function(i)
	if not dragging then return end
	if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
	local d = i.Position - dragStart
	local vp = cam.ViewportSize
	local size = frame.AbsoluteSize
	local nx = math.clamp(startPos.X + d.X, 0, math.max(vp.X - size.X, 0))
	local ny = math.clamp(startPos.Y + d.Y, 0, math.max(vp.Y - size.Y, 0))
	frame.Position = UDim2.fromOffset(nx, ny)
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

minBtn.MouseButton1Click:Connect(function()
	body.Visible = not body.Visible
	minBtn.Text = body.Visible and "-" or "+"
end)
closeBtn.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

pcall(function()
	CAS:BindAction("akioGui", function(_, state)
		if state == Enum.UserInputState.Begin then
			gui.Enabled = not gui.Enabled
		end
	end, false, Enum.KeyCode.RightShift)
end)

local function isBindInput(i)
	if CFG.aimKey.EnumType == Enum.UserInputType then
		return i.UserInputType == CFG.aimKey
	end
	return i.KeyCode == CFG.aimKey
end

local keyConn = UIS.InputBegan:Connect(function(i, gp)
	if i.KeyCode == Enum.KeyCode.RightShift and not gp then
		gui.Enabled = not gui.Enabled
		return
	end
	if not CFG.aimbot then return end
	if not isBindInput(i) then return end
	aimHeld = true
	if CFG.aimHold then
		aimActive = true
	else
		aimActive = not aimActive
	end
end)

local keyEnd = UIS.InputEnded:Connect(function(i)
	if not isBindInput(i) then return end
	aimHeld = false
	if CFG.aimHold then aimActive = false end
end)

local conn = RunService.RenderStepped:Connect(function()
	if not cam or cam.Parent ~= Workspace then cam = Workspace.CurrentCamera end
	if not cam then return end
	local camPos = cam.CFrame.Position
	local alive = {}
	for _, p in ipairs(Players:GetPlayers()) do
		local c = p.Character
		if c then
			for _, d in ipairs(c:GetDescendants()) do
				if d:IsA("BillboardGui") then
					d.Enabled = not CFG.hideVanillaNames
				end
			end
		end
		local ok = c and c.Parent and shouldShow(p)
		if ok and c:GetAttribute("Ragdolled") == true and not CFG.showRagdolls then
			ok = false
		end
		local hrp = ok and c:FindFirstChild("HumanoidRootPart")
		local dist = hrp and (hrp.Position - camPos).Magnitude or math.huge
		if ok and dist > CFG.maxDist then ok = false end
		if ok then
			local r = records[p]
			local col = COL[p.Team and p.Team.Name or "Neutral"] or COL.Neutral
			if c:GetAttribute("Unconscious") == true then col = COL.Downed end
			local useFigure = CFG.figure and dist <= CFG.figureDist
			local screen, vis, minX, minY, maxX, maxY
			if CFG.box or useFigure then
				screen, vis, minX, minY, maxX, maxY = boxCorners(c)
			end
			if useFigure then
				r = r or makeRecord()
				records[p] = r
				alive[p] = true
				ensureHighlight(r, c, col)
			elseif r then
				dropHighlight(r)
			end
			if CFG.box and screen and r then
				alive[p] = true
				for i = 1, 4 do
					local a, b = SIDES[i][1], SIDES[i][2]
					if vis[a] and vis[b] then
						local pa, pb = screen[a], screen[b]
						r.out[i].From = Vector2.new(pa.X, pa.Y)
						r.out[i].To = Vector2.new(pb.X, pb.Y)
						r.out[i].Visible = true
						r.main[i].From = r.out[i].From
						r.main[i].To = r.out[i].To
						r.main[i].Color = col
						r.main[i].Visible = true
					else
						r.out[i].Visible = false
						r.main[i].Visible = false
					end
				end
			elseif r then
				for i = 1, 4 do
					r.out[i].Visible = false
					r.main[i].Visible = false
				end
			end
			if screen and r and (useFigure or CFG.box) then
				alive[p] = true
				local hgt = maxY - minY
				local cx = (minX + maxX) / 2
				if CFG.showHealth then
					local cur = healthOf(c)
					if cur then
						if not r.maxHp or cur > r.maxHp then r.maxHp = math.max(cur, 1) end
						local frac = math.clamp(cur / r.maxHp, 0, 1)
						local bh = hgt * frac
						r.hpBack.Position = Vector2.new(minX - 5, minY)
						r.hpBack.Size = Vector2.new(3, hgt)
						r.hpBack.Visible = true
						r.hpFill.Color = Color3.fromRGB(80, 230, 120)
						r.hpFill.Position = Vector2.new(minX - 5, minY + hgt - bh)
						r.hpFill.Size = Vector2.new(3, bh)
						r.hpFill.Visible = true
					else
						r.hpBack.Visible = false
						r.hpFill.Visible = false
					end
				else
					r.hpBack.Visible = false
					r.hpFill.Visible = false
				end
				r.name.Text = p.DisplayName
				r.name.Color = col
				r.name.Position = Vector2.new(cx, minY - 17)
				r.name.Visible = true
				if CFG.showInfo then
					local cls = p:GetAttribute("ClassType") or ""
					r.info.Text = cls
					r.info.Color = Color3.fromRGB(225, 225, 225)
					r.info.Position = Vector2.new(cx, maxY + 2)
					r.info.Visible = cls ~= ""
					local guns = c:GetAttribute("BodyGuns") or ""
					local first = guns:match("^([^;:]+)")
					r.weapon.Text = first or ""
					r.weapon.Color = Color3.fromRGB(255, 210, 120)
					r.weapon.Position = Vector2.new(cx, maxY + 16)
					r.weapon.Visible = first ~= nil
				else
					r.info.Visible = false
					r.weapon.Visible = false
				end
				r.dist.Text = tostring(math.floor(dist)) .. "m"
				r.dist.Color = Color3.fromRGB(205, 205, 205)
				r.dist.Position = Vector2.new(cx, maxY + 30)
				r.dist.Visible = true
			elseif r then
				r.hpBack.Visible = false
				r.hpFill.Visible = false
				r.name.Visible = false
				r.info.Visible = false
				r.weapon.Visible = false
				r.dist.Visible = false
			end
		end
	end
	for p, r in pairs(records) do
		if not alive[p] then
			hideRecord(r)
			dropHighlight(r)
		end
		if p.Parent == nil then
			destroyRecord(r)
			records[p] = nil
		end
	end
end)

RunService:BindToRenderStep("akioAim", Enum.RenderPriority.Camera.Value + 1, function()
	if not cam or cam.Parent ~= Workspace then cam = Workspace.CurrentCamera end
	if not cam then return end
	local ok = pcall(aimStep)
	if not ok then
		forceCamOff()
		silentOn = false
	end
	if CFG.aimbot and aimTarget then
		aimStatus.Text = "lock: " .. aimTarget.p.Name .. " | " .. math.floor(aimTarget.dist) .. "m"
		aimStatus.TextColor3 = Color3.fromRGB(80, 230, 120)
	else
		aimStatus.Text = "lock: -"
		aimStatus.TextColor3 = Color3.fromRGB(120, 120, 128)
	end
	diag.Text = string.format("%s %s | fov %d | mm %s",
		CFG.aimMode,
		aimActive and "ON" or "off",
		inFovCount,
		hasMouseMove and "si" or "no")
end)

local api = {}
function api.unload()
	pcall(function() RunService:UnbindFromRenderStep("akioAim") end)
	pcall(function() CAS:UnbindAction("akioGui") end)
	conn:Disconnect()
	keyConn:Disconnect()
	keyEnd:Disconnect()
	silentOn = false
	forceCamOff()
	for _, r in pairs(records) do destroyRecord(r) end
	records = {}
	pcall(function() fovCircle:Remove() end)
	gui:Destroy()
	container:Destroy()
end
getgenv().akiomods = api
getgenv().cwChams = api
