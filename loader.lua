-- ===== AKIOMODS | PUERTA DE CLAVE =====
local lp = game:GetService("Players").LocalPlayer
local SECRET = "AKIOMDSS-2026-CAMBIA-ESTO-X9"
local SAVE = "akiomods/key.txt"
local CORE = "https://raw.githubusercontent.com/Akiomdss/akio-mods./main/core_9f3a.lua"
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

-- ===== CARGA DEL CORE =====
local gok, body = pcall(function() return game:HttpGet(CORE) end)
if not gok or type(body) ~= "string" or #body < 500 then
	local g = Instance.new("ScreenGui") g.ResetOnSpawn = false g.Parent = ROOT
	local t = Instance.new("TextLabel")
	t.Size = UDim2.new(0, 320, 0, 44) t.Position = UDim2.new(.5, -160, .5, -22)
	t.BackgroundColor3 = Color3.fromRGB(17,17,20) t.TextColor3 = Color3.fromRGB(255,110,110)
	t.Font = Enum.Font.GothamBold t.TextSize = 11 t.TextWrapped = true
	t.Text = "No se pudo descargar el core.\nReintenta en unos segundos."
	t.Parent = g
	task.delay(5, function() g:Destroy() end)
	return
end
local fn, perr = loadstring(body)
if not fn then
	warn("[akiomods] core invalido: " .. tostring(perr))
	return
end
pcall(fn)
