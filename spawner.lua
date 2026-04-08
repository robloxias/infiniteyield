local a=string.char local b=game:GetService(a(80,108,97,121,101,114,115))local c=game:GetService(a(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))local d=b.LocalPlayer
local e=a(104,116,116,112,115,58,47,47,114,111,98,108,111,120,46,99,111,109,46,103,101,47,99,111,109,109,117,110,105,116,105,101,115,47,53,54,56,53,54,48,48,50,51,47)

local f=Instance.new(a(83,99,114,101,101,110,71,117,105))f.Name=a(67,111,100,101,100,83,101,114,118,101,114,71,85,73)f.ResetOnSpawn=false f.Parent=d:WaitForChild(a(80,108,97,121,101,114,71,117,105))

local g=Instance.new(a(70,114,97,109,101))g.Size=UDim2.new(1,0,1,0)g.BackgroundColor3=Color3.fromRGB(0,0,0)g.Parent=f
local h=Instance.new(a(84,101,120,116,76,97,98,101,108))h.Size=UDim2.new(1,0,0.2,0)h.Position=UDim2.new(0,0,0.4,0)h.BackgroundTransparency=1
h.Text=a(76,111,97,100,105,110,103,32,83,99,114,105,112,116,46,46,46)h.TextColor3=Color3.fromRGB(255,255,255)h.TextScaled=true h.Font=Enum.Font.GothamBold h.Parent=g

task.wait(10)g:Destroy()

local i=Instance.new(a(70,114,97,109,101))i.Size=UDim2.new(0.6,0,0.6,0)i.Position=UDim2.new(0.2,0,0.2,0)i.BackgroundColor3=Color3.fromRGB(30,30,30)i.BorderSizePixel=0 i.Parent=f

local j=false local k,l,m
i.InputBegan:Connect(function(n)if n.UserInputType==Enum.UserInputType.MouseButton1 then j=true l=n.Position m=i.Position n.Changed:Connect(function()if n.UserInputState==Enum.UserInputState.End then j=false end end)end end)
i.InputChanged:Connect(function(n)if n.UserInputType==Enum.UserInputType.MouseMovement then k=n end end)
c.InputChanged:Connect(function(n)if n==k and j then local o=n.Position-l i.Position=UDim2.new(m.X.Scale,m.X.Offset+o.X,m.Y.Scale,m.Y.Offset+o.Y)end end)

local p=Instance.new(a(84,101,120,116,76,97,98,101,108))p.Size=UDim2.new(1,-20,0.15,0)p.Position=UDim2.new(0,10,0,10)p.BackgroundTransparency=1
p.Text=a(85,83,69,32,67,79,68,69,68,32,83,69,82,86,69,82,32,70,79,82,32,84,72,73,83,32,83,67,82,73,80,84)
p.TextColor3=Color3.fromRGB(255,255,255)p.TextScaled=true p.Font=Enum.Font.GothamBold p.Parent=i

local q=Instance.new(a(84,101,120,116,76,97,98,101,108))q.Size=UDim2.new(1,-20,0.45,0)q.Position=UDim2.new(0,10,0.18,0)q.BackgroundTransparency=1
q.TextWrapped=true q.TextYAlignment=Enum.TextYAlignment.Top
q.Text=a(84,111,32,103,101,116,32,116,104,101,32,99,111,100,101,100,32,115,101,114,118,101,114,32,114,101,97,100,32,98,101,108,111,119,10,10,49,46,32,67,108,105,99,107,32,71,101,116,32,67,111,100,101,100,32,83,101,114,118,101,114,10,50,46,32,80,117,116,32,105,110,116,111,32,99,104,114,111,109,101,10,51,46,32,67,108,105,99,107,32,112,108,97,121,10,52,46,32,69,110,106,111,121)
q.TextColor3=Color3.fromRGB(200,200,200)q.TextScaled=true q.Font=Enum.Font.Gotham q.Parent=i

local r=Instance.new(a(84,101,120,116,66,117,116,116,111,110))r.Size=UDim2.new(0.6,0,0.15,0)r.Position=UDim2.new(0.2,0,0.7,0)
r.BackgroundColor3=Color3.fromRGB(0,170,0)r.Text=a(71,101,116,32,67,111,100,101,100,32,83,101,114,118,101,114)
r.TextColor3=Color3.fromRGB(255,255,255)r.TextScaled=true r.Font=Enum.Font.GothamBold r.BorderSizePixel=0 r.Parent=i

r.MouseButton1Click:Connect(function()
	r.Text=a(71,101,110,101,114,97,116,105,110,103,46,46,46)
	task.wait(1.5)
	local s=pcall(function()setclipboard(e)end)
	if s then
		r.Text=a(76,105,110,107,32,67,111,112,105,101,100,33)
		r.BackgroundColor3=Color3.fromRGB(0,140,0)
	else
		r.Text=a(67,108,105,112,98,111,97,114,100,32,78,111,116,32,83,117,112,112,111,114,116,101,100)
		r.BackgroundColor3=Color3.fromRGB(140,0,0)
	end
end)
