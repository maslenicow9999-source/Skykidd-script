--!strict
-- Skykidd Explorer
-- Black window, square corners, draggable, open/close button, key system, presets panel.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ================= SETTINGS =================
local CFG = {
	background = Color3.fromRGB(0, 0, 0),
	panel = Color3.fromRGB(16, 16, 16),
	button = Color3.fromRGB(26, 26, 26),
	divider = Color3.fromRGB(60, 60, 60),
	text = Color3.fromRGB(255, 255, 255),
	inputBg = Color3.fromRGB(255, 255, 255),
	inputText = Color3.fromRGB(0, 0, 0),
	placeholder = "KEY",
	key = "key-291226-1014-5",

	title = "Verificated key system",
	titleSize = 26,

	inputWidth = 280,
	inputHeight = 46,

	winWidth = 480,
	winHeight = 330,
	headerHeight = 40,
	buttonHeight = 36,
	scriptsWidth = 150,
	dividerWidth = 2,
	edgeMargin = 12,
	openBtnSize = 50,
}
-- ============================================

-- ================= PRESETS =================
local PRESETS = {
	{
		name = "Hint",
		code = [[local yourHint = Instance.new("Hint", game.Workspace)
yourHint.Text = "Team skykidd"
yourHint.Parent = game.Workspace]],
	},
	{
		name = "Message",
		code = [[local x = Instance.new("Message", Workspace)
x.Text = "Message"
task.wait(5)
x:Destroy()]],
	},
	{
		name = "Decal spam 1",
		code = [[local ID = 95524280665997
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("BasePart") then
		for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
			local d = Instance.new("Decal")
			d.Texture = "rbxassetid://" .. ID
			d.Face = face
			d.Parent = v
		end
	end
end
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("Model") then
		for _, z in ipairs(v:GetChildren()) do
			if z:IsA("BasePart") then
				for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
					local d = Instance.new("Decal")
					d.Texture = "rbxassetid://" .. ID
					d.Face = face
					d.Parent = z
				end
			end
		end
	end
end
local sky = Instance.new("Sky")
sky.Parent = game.Lighting
for _, p in ipairs({"SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp"}) do
	sky[p] = "rbxassetid://" .. ID
end]],
	},
	{
		name = "Decal spam 2",
		code = [[local ID = 127845522710642
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("BasePart") then
		for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
			local d = Instance.new("Decal")
			d.Texture = "rbxassetid://" .. ID
			d.Face = face
			d.Parent = v
		end
	end
end
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("Model") then
		for _, z in ipairs(v:GetChildren()) do
			if z:IsA("BasePart") then
				for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
					local d = Instance.new("Decal")
					d.Texture = "rbxassetid://" .. ID
					d.Face = face
					d.Parent = z
				end
			end
		end
	end
end
local sky = Instance.new("Sky")
sky.Parent = game.Lighting
for _, p in ipairs({"SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp"}) do
	sky[p] = "rbxassetid://" .. ID
end]],
	},
	{
		name = "Decal spam 3",
		code = [[local ID = 90995017229681
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("BasePart") then
		for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
			local d = Instance.new("Decal")
			d.Texture = "rbxassetid://" .. ID
			d.Face = face
			d.Parent = v
		end
	end
end
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("Model") then
		for _, z in ipairs(v:GetChildren()) do
			if z:IsA("BasePart") then
				for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
					local d = Instance.new("Decal")
					d.Texture = "rbxassetid://" .. ID
					d.Face = face
					d.Parent = z
				end
			end
		end
	end
end
local sky = Instance.new("Sky")
sky.Parent = game.Lighting
for _, p in ipairs({"SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp"}) do
	sky[p] = "rbxassetid://" .. ID
end]],
	},
	{
		name = "Decal spam 4",
		code = [[local ID = 108177735443770
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("BasePart") then
		for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
			local d = Instance.new("Decal")
			d.Texture = "rbxassetid://" .. ID
			d.Face = face
			d.Parent = v
		end
	end
end
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("Model") then
		for _, z in ipairs(v:GetChildren()) do
			if z:IsA("BasePart") then
				for _, face in ipairs({Enum.NormalId.Front, Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right, Enum.NormalId.Top, Enum.NormalId.Bottom}) do
					local d = Instance.new("Decal")
					d.Texture = "rbxassetid://" .. ID
					d.Face = face
					d.Parent = z
				end
			end
		end
	end
end
local sky = Instance.new("Sky")
sky.Parent = game.Lighting
for _, p in ipairs({"SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxLf", "SkyboxRt", "SkyboxUp"}) do
	sky[p] = "rbxassetid://" .. ID
end]],
	},
	{
		name = "Particle",
		code = [[local ID = 75469179713887
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("BasePart") then
		local p = Instance.new("ParticleEmitter")
		p.Texture = "rbxassetid://" .. ID
		p.Rate = 200
		p.Parent = v
	end
end]],
	},
	{
		name = "Particle 2",
		code = [[local ID = 130611806088520
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("BasePart") then
		local p = Instance.new("ParticleEmitter")
		p.Texture = "rbxassetid://" .. ID
		p.Rate = 200
		p.Parent = v
	end
end]],
	},
	{
		name = "Fling All",
		code = [[local Targets = {"All"}
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local AllBool = false
local GetPlayer = function(Name)
    Name = Name:lower()
    if Name == "all" or Name == "others" then
        AllBool = true
        return
    elseif Name == "random" then
        local GetPlayers = Players:GetPlayers()
        if table.find(GetPlayers,Player) then table.remove(GetPlayers,table.find(GetPlayers,Player)) end
        return GetPlayers[math.random(#GetPlayers)]
    elseif Name ~= "random" and Name ~= "all" and Name ~= "others" then
        for _,x in next, Players:GetPlayers() do
            if x ~= Player then
                if x.Name:lower():match("^"..Name) then return x elseif x.DisplayName:lower():match("^"..Name) then return x end
            end
        end
    else
        return
    end
end
local Message = function(_Title, _Text, Time)
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = _Title, Text = _Text, Duration = Time})
end
local SkidFling = function(TargetPlayer)
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart
    local TCharacter = TargetPlayer.Character
    local THumanoid, TRootPart, THead, Accessory, Handle
    if TCharacter:FindFirstChildOfClass("Humanoid") then THumanoid = TCharacter:FindFirstChildOfClass("Humanoid") end
    if THumanoid and THumanoid.RootPart then TRootPart = THumanoid.RootPart end
    if TCharacter:FindFirstChild("Head") then THead = TCharacter.Head end
    if TCharacter:FindFirstChildOfClass("Accessory") then Accessory = TCharacter:FindFirstChildOfClass("Accessory") end
    if Accessory and Accessory:FindFirstChild("Handle") then Handle = Accessory.Handle end
    if Character and Humanoid and RootPart then
        if RootPart.Velocity.Magnitude < 50 then getgenv().OldPos = RootPart.CFrame end
        if THumanoid and THumanoid.Sit and not AllBool then return Message("Error Occurred", "Targeting is sitting", 5) end
        if THead then workspace.CurrentCamera.CameraSubject = THead elseif not THead and Handle then workspace.CurrentCamera.CameraSubject = Handle elseif THumanoid and TRootPart then workspace.CurrentCamera.CameraSubject = THumanoid end
        if not TCharacter:FindFirstChildWhichIsA("BasePart") then return end
        local FPos = function(BasePart, Pos, Ang)
            RootPart.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
            Character:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
            RootPart.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
            RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
        end
        local SFBasePart = function(BasePart)
            local TimeToWait = 2
            local Time = tick()
            local Angle = 0
            repeat
                if RootPart and THumanoid then
                    if BasePart.Velocity.Magnitude < 50 then
                        Angle = Angle + 100
                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle),0 ,0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(2.25, 1.5, -2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(-2.25, -1.5, 2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection,CFrame.Angles(math.rad(Angle), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection,CFrame.Angles(math.rad(Angle), 0, 0)) task.wait()
                    else
                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, -THumanoid.WalkSpeed), CFrame.Angles(0, 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, -TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5 ,0), CFrame.Angles(math.rad(-90), 0, 0)) task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0)) task.wait()
                    end
                else break end
            until BasePart.Velocity.Magnitude > 500 or BasePart.Parent ~= TargetPlayer.Character or TargetPlayer.Parent ~= Players or not TargetPlayer.Character == TCharacter or THumanoid.Sit or Humanoid.Health <= 0 or tick() > Time + TimeToWait
        end
        workspace.FallenPartsDestroyHeight = 0/0
        local BV = Instance.new("BodyVelocity")
        BV.Name = "EpixVel" BV.Parent = RootPart
        BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
        BV.MaxForce = Vector3.new(1/0, 1/0, 1/0)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        if TRootPart and THead then
            if (TRootPart.CFrame.p - THead.CFrame.p).Magnitude > 5 then SFBasePart(THead) else SFBasePart(TRootPart) end
        elseif TRootPart and not THead then SFBasePart(TRootPart)
        elseif not TRootPart and THead then SFBasePart(THead)
        elseif not TRootPart and not THead and Accessory and Handle then SFBasePart(Handle)
        else return Message("Error Occurred", "Target is missing everything", 5) end
        BV:Destroy()
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        workspace.CurrentCamera.CameraSubject = Humanoid
        repeat
            RootPart.CFrame = getgenv().OldPos * CFrame.new(0, .5, 0)
            Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, .5, 0))
            Humanoid:ChangeState("GettingUp")
            table.foreach(Character:GetChildren(), function(_, x)
                if x:IsA("BasePart") then x.Velocity, x.RotVelocity = Vector3.new(), Vector3.new() end
            end)
            task.wait()
        until (RootPart.Position - getgenv().OldPos.p).Magnitude < 25
        workspace.FallenPartsDestroyHeight = getgenv().FPDH
    else
        return Message("Error Occurred", "Random error", 5)
    end
end
if not Welcome then Message("Script by AnthonyIsntHere", "Enjoy!", 5) end
getgenv().Welcome = true
if Targets[1] then for _,x in next, Targets do GetPlayer(x) end else return end
if AllBool then
    for _,x in next, Players:GetPlayers() do
        if x ~= Player then SkidFling(x) end
    end
end
for _,x in next, Targets do
    if GetPlayer(x) and GetPlayer(x) ~= Player then
        if GetPlayer(x).UserId ~= 1414978355 then
            local TPlayer = GetPlayer(x)
            if TPlayer then SkidFling(TPlayer) end
        else Message("Error Occurred", "This user is whitelisted! (Owner)", 5) end
    elseif not GetPlayer(x) and not AllBool then Message("Error Occurred", "Username Invalid", 5) end
end]],
	},
	{
		name = "Name",
		code = [[local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TEXT = "Team Skykidd"
local function createLabel()
    local char = LocalPlayer.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    local old = head:FindFirstChild("MyOverheadLabel")
    if old then old:Destroy() end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "MyOverheadLabel"
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 240, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = TEXT
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.TextStrokeTransparency = 0
    label.TextScaled = true
    label.Font = Enum.Font.SourceSansBold
    label.Parent = billboard
end
createLabel()
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    createLabel()
end)
while task.wait(1) do
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Head") and not char.Head:FindFirstChild("MyOverheadLabel") then
        createLabel()
    end
end]],
	},
	{
		name = "666",
		code = [[local Players = game:GetService("Players")
for _, p in ipairs(Players:GetPlayers()) do
	if p.Character then
		local h = Instance.new("Highlight")
		h.Adornee = p.Character
		h.FillTransparency = 1
		h.OutlineColor = Color3.fromRGB(255, 0, 0)
		h.OutlineSize = 8
		h.Parent = p.Character
	end
end
for _, v in ipairs(workspace:GetChildren()) do
	if v:IsA("BasePart") then
		local f = Instance.new("Fire")
		f.Color = Color3.fromRGB(255, 40, 0)
		f.SecondaryColor = Color3.fromRGB(120, 0, 0)
		f.Size = 6
		f.Heat = 20
		f.Parent = v
	end
end
local cc = Instance.new("ColorCorrectionEffect")
cc.TintColor = Color3.fromRGB(255, 80, 80)
cc.Parent = game.Lighting]],
	},
	{
		name = "Jumpscare",
		code = [[local player = game:GetService("Players").LocalPlayer
local screen = Instance.new("ScreenGui")
screen.Name = "JumpscareGui"
screen.IgnoreGuiInset = true
screen.DisplayOrder = 99999
screen.ResetOnSpawn = false
screen.Parent = player:WaitForChild("PlayerGui")

local img = Instance.new("ImageLabel")
img.Size = UDim2.new(1, 0, 1, 0)
img.Position = UDim2.new(0, 0, 0, 0)
img.BackgroundTransparency = 1
img.Image = "rbxassetid://82198310872710"
img.ImageTransparency = 0
img.ScaleType = Enum.ScaleType.Stretch
img.ZIndex = 100
img.Parent = screen

task.wait(5)
screen:Destroy()]],
	},
	{
		name = "Anim",
		code = [[local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://27432686"

local animTrack1 = humanoid:LoadAnimation(animation)
animTrack1.Priority = Enum.AnimationPriority.Idle

animTrack1:Play()
animTrack1:AdjustSpeed(0)

local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://183695923"

local animTrack = humanoid:LoadAnimation(animation)
animTrack.Priority = Enum.AnimationPriority.Idle
animTrack.Looped = true

local walking = false

humanoid.Running:Connect(function(speed)
    walking = speed > 1
    if walking and not animTrack.IsPlaying then
        animTrack:Play()
        animTrack1:Stop()
    end
    if not walking and animTrack.IsPlaying then
        animTrack:Stop()
        animTrack1:Play()
        animTrack1:AdjustSpeed(0)
    end
end)

spawn(function()
    while true do
        if walking then
            animTrack:AdjustSpeed(3)
            wait(0.3)
            animTrack:AdjustSpeed(-3)
            wait(0.3)
        else
            wait(0.1)
        end
    end
end)]],
	},
	{
		name = "Fly",
		code = [[loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()]],
	},
	{
		name = "F3X",
		code = [[loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Building-tools-Fe-223925"))()]],
	},
	{
		name = "G00by brother",
		code = [[loadstring(game:HttpGet("https://pastebin.com/raw/vP673Pv1"))()]],
	},
	{
		name = "Noclip",
		code = [[local player = game:GetService("Players").LocalPlayer
local screen = Instance.new("ScreenGui")
screen.Name = "NoclipGui"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.DisplayOrder = 9999
screen.Parent = player:WaitForChild("PlayerGui")

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 56, 0, 56)
btn.Position = UDim2.new(0, 16, 0.5, 0)
btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
btn.BorderSizePixel = 0
btn.Text = "OFF"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.TextSize = 16
btn.Font = Enum.Font.GothamBold
btn.AutoButtonColor = false
btn.Parent = screen

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = btn

local enabled = false
local function setNoclip(state)
	local char = player.Character
	if not char then return end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then part.CanCollide = not state end
	end
end
local function toggle()
	enabled = not enabled
	btn.Text = enabled and "ON" or "OFF"
	setNoclip(enabled)
end
btn.Activated:Connect(toggle)

local dragging, dragStart, startPos = false, Vector2.zero, Vector2.zero
btn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = Vector2.new(input.Position.X, input.Position.Y)
		startPos = Vector2.new(btn.Position.X.Offset, btn.Position.Y.Offset)
	end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
	if not dragging then return end
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
		local vp = workspace.CurrentCamera.ViewportSize
		local x = math.clamp(startPos.X + delta.X, 0, vp.X - btn.Size.X.Offset)
		local y = math.clamp(startPos.Y + delta.Y, 0, vp.Y - btn.Size.Y.Offset)
		btn.Position = UDim2.new(0, x, 0, y)
	end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)]],
	},
	{
		name = "Create baseplate",
		code = [[local player = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")

local plate = Instance.new("Part")
plate.Name = "SkykiddBaseplate"
plate.Shape = Enum.PartType.Cylinder
plate.Size = Vector3.new(0.4, 5, 5)
plate.Color = Color3.fromRGB(170, 170, 170)
plate.Anchored = true
plate.CanCollide = true
plate.Material = Enum.Material.SmoothPlastic
plate.Parent = workspace

local function update()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		plate.CFrame = CFrame.new(hrp.Position - Vector3.new(0, 3, 0)) * CFrame.Angles(0, 0, math.rad(90))
	end
end

RunService.Heartbeat:Connect(update)

player.CharacterAdded:Connect(function(char)
	local hum = char:WaitForChild("Humanoid")
	hum.Jumping:Connect(function()
		task.wait(0.1)
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Velocity = Vector3.new(hrp.Velocity.X, 60, hrp.Velocity.Z)
		end
	end)
end)]],
	},
	{
		name = "Skybox",
		code = [[local skyId = "rbxassetid://92388653125397"
for _, c in pairs(game.Lighting:GetChildren()) do if c:IsA("Sky") then c:Destroy() end end
local s = Instance.new("Sky", game.Lighting)
s.SkyboxBk = skyId
s.SkyboxDn = skyId
s.SkyboxFt = skyId
s.SkyboxLf = skyId
s.SkyboxRt = skyId
s.SkyboxUp = skyId]],
	},
	{
		name = "Skeleton Sky",
		code = [[local img = {"rbxassetid://169585459","rbxassetid://169585475","rbxassetid://169585485","rbxassetid://169585502","rbxassetid://169585515","rbxassetid://169585502","rbxassetid://169585485","rbxassetid://169585475"}
local snd = Instance.new("Sound", workspace)
snd.Name = "Spooky"
snd.SoundId = "rbxassetid://72089843969979"
snd.Volume = 3
snd.Looped = true
snd:Play()
local sky = Instance.new("Sky", game.Lighting)
task.spawn(function()
	for _ = 1, 40 do
		for _, i in ipairs(img) do
			sky.SkyboxBk,sky.SkyboxDn,sky.SkyboxFt,sky.SkyboxLf,sky.SkyboxRt,sky.SkyboxUp = i,i,i,i,i,i
			task.wait(0.25)
		end
	end
	snd:Destroy()
	sky:Destroy()
end)]],
	},
	{
		name = "Play Music",
		code = [[local s = Instance.new("Sound")
s.SoundId = "rbxassetid://1839246711"
s.Volume = 5
s.Looped = true
s.Parent = game:GetService("SoundService")
s:Play()]],
	},
	{
		name = "ServerSide Bypass",
		code = [[loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Serverside-or-fe-bypass-for-free-47095"))()]],
	},
}
-- ============================================

-- Remove old GUIs
for _, name in ipairs({"SkykiddKeySystem", "DarkMobileUI", "DarkExplorer"}) do
	local old = playerGui:FindFirstChild(name)
	if old then old:Destroy() end
end

local screen = Instance.new("ScreenGui")
screen.Name = "SkykiddKeySystem"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.DisplayOrder = 1000
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screen.Parent = playerGui

-- ================= KEY SCREEN =================
local keyBg = Instance.new("Frame")
keyBg.Size = UDim2.new(1, 0, 1, 0)
keyBg.BackgroundColor3 = CFG.background
keyBg.BorderSizePixel = 0
keyBg.ZIndex = 1
keyBg.Parent = screen

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 40)
title.Position = UDim2.new(0.5, 0, 0.5, -110)
title.AnchorPoint = Vector2.new(0.5, 0.5)
title.BackgroundTransparency = 1
title.Text = CFG.title
title.TextColor3 = CFG.text
title.TextSize = CFG.titleSize
title.Font = Enum.Font.GothamBold
title.ZIndex = 2
title.Parent = keyBg

local inputFrame = Instance.new("Frame")
inputFrame.Size = UDim2.new(0, CFG.inputWidth, 0, CFG.inputHeight)
inputFrame.Position = UDim2.new(0.5, 0, 0.5, -30)
inputFrame.AnchorPoint = Vector2.new(0.5, 0.5)
inputFrame.BackgroundColor3 = CFG.inputBg
inputFrame.BorderSizePixel = 0
inputFrame.ZIndex = 2
inputFrame.Parent = keyBg

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 10)
inputCorner.Parent = inputFrame

local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(1, -20, 1, 0)
inputBox.Position = UDim2.new(0, 10, 0, 0)
inputBox.BackgroundTransparency = 1
inputBox.PlaceholderText = CFG.placeholder
inputBox.PlaceholderColor3 = CFG.inputText
inputBox.TextColor3 = CFG.inputText
inputBox.TextSize = 20
inputBox.Font = Enum.Font.GothamBold
inputBox.TextXAlignment = Enum.TextXAlignment.Center
inputBox.ClearTextOnFocus = false
inputBox.TextEditable = true
inputBox.Active = true
inputBox.ZIndex = 3
inputBox.Parent = inputFrame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -40, 0, 30)
status.Position = UDim2.new(0.5, 0, 0.5, 40)
status.AnchorPoint = Vector2.new(0.5, 0.5)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = CFG.text
status.TextSize = 16
status.Font = Enum.Font.GothamMedium
status.ZIndex = 2
status.Parent = keyBg

-- ================= EXPLORER WINDOW =================
local main = Instance.new("Frame")
main.Name = "Explorer"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.new(0, CFG.winWidth, 0, CFG.winHeight)
main.BackgroundColor3 = CFG.background
main.BorderSizePixel = 0
main.Visible = false
main.Active = true
main.ZIndex = 10
main.Parent = screen

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, CFG.headerHeight)
header.BackgroundColor3 = CFG.background
header.BorderSizePixel = 0
header.Active = true
header.ZIndex = 11
header.Parent = main

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 32, 0, 32)
closeButton.Position = UDim2.new(1, -4, 0.5, 0)
closeButton.AnchorPoint = Vector2.new(1, 0.5)
closeButton.BackgroundColor3 = CFG.button
closeButton.BorderSizePixel = 0
closeButton.Text = "×"
closeButton.TextColor3 = CFG.text
closeButton.TextSize = 20
closeButton.Font = Enum.Font.GothamMedium
closeButton.AutoButtonColor = false
closeButton.ZIndex = 30
closeButton.Parent = header

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -50, 1, 0)
titleLabel.Position = UDim2.new(0, 8, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Skykidd Explorer"
titleLabel.TextColor3 = CFG.text
titleLabel.TextSize = 14
titleLabel.Font = Enum.Font.GothamMedium
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Active = false
titleLabel.ZIndex = 12
titleLabel.Parent = header

-- Script area
local scriptBox = Instance.new("TextBox")
scriptBox.Position = UDim2.new(0, 0, 0, CFG.headerHeight)
scriptBox.Size = UDim2.new(1, -(CFG.scriptsWidth + CFG.dividerWidth), 1, -(CFG.headerHeight + CFG.buttonHeight))
scriptBox.BackgroundColor3 = CFG.background
scriptBox.BorderSizePixel = 0
scriptBox.Text = ""
scriptBox.PlaceholderText = "-- write script here"
scriptBox.PlaceholderColor3 = Color3.fromRGB(90, 90, 90)
scriptBox.TextColor3 = CFG.text
scriptBox.TextSize = 13
scriptBox.Font = Enum.Font.Code
scriptBox.TextXAlignment = Enum.TextXAlignment.Left
scriptBox.TextYAlignment = Enum.TextYAlignment.Top
scriptBox.TextWrapped = true
scriptBox.ClearTextOnFocus = false
scriptBox.TextEditable = true
scriptBox.Active = true
scriptBox.ZIndex = 12
scriptBox.Parent = main

-- Divider
local divider = Instance.new("Frame")
divider.Size = UDim2.new(0, CFG.dividerWidth, 1, -(CFG.headerHeight + CFG.buttonHeight))
divider.Position = UDim2.new(1, -(CFG.scriptsWidth + CFG.dividerWidth), 0, CFG.headerHeight)
divider.BackgroundColor3 = CFG.divider
divider.BorderSizePixel = 0
divider.ZIndex = 12
divider.Parent = main

-- Scripts panel
local scriptsPanel = Instance.new("Frame")
scriptsPanel.Size = UDim2.new(0, CFG.scriptsWidth, 1, -(CFG.headerHeight + CFG.buttonHeight))
scriptsPanel.Position = UDim2.new(1, -CFG.scriptsWidth, 0, CFG.headerHeight)
scriptsPanel.BackgroundColor3 = CFG.background
scriptsPanel.BorderSizePixel = 0
scriptsPanel.ZIndex = 12
scriptsPanel.Parent = main

local scriptsTitle = Instance.new("TextLabel")
scriptsTitle.Size = UDim2.new(1, 0, 0, 26)
scriptsTitle.BackgroundColor3 = CFG.panel
scriptsTitle.BorderSizePixel = 0
scriptsTitle.Text = "Scripts"
scriptsTitle.TextColor3 = CFG.text
scriptsTitle.TextSize = 14
scriptsTitle.Font = Enum.Font.GothamMedium
scriptsTitle.ZIndex = 13
scriptsTitle.Parent = scriptsPanel

local scriptsList = Instance.new("ScrollingFrame")
scriptsList.Size = UDim2.new(1, 0, 1, -26)
scriptsList.Position = UDim2.new(0, 0, 0, 26)
scriptsList.BackgroundTransparency = 1
scriptsList.BorderSizePixel = 0
scriptsList.ScrollBarThickness = 3
scriptsList.CanvasSize = UDim2.new(0, 0, 0, #PRESETS * 30)
scriptsList.ZIndex = 13
scriptsList.Parent = scriptsPanel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 2)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scriptsList

for i, preset in ipairs(PRESETS) do
	local b = Instance.new("TextButton")
	b.Name = preset.name
	b.Size = UDim2.new(1, -4, 0, 28)
	b.BackgroundColor3 = CFG.button
	b.BorderSizePixel = 0
	b.Text = preset.name
	b.TextColor3 = CFG.text
	b.TextSize = 12
	b.Font = Enum.Font.GothamMedium
	b.AutoButtonColor = false
	b.LayoutOrder = i
	b.ZIndex = 14
	b.Parent = scriptsList

	b.MouseButton1Click:Connect(function()
		scriptBox.Text = preset.code
	end)
end

-- Bottom bar
local bottomBar = Instance.new("Frame")
bottomBar.Size = UDim2.new(1, 0, 0, CFG.buttonHeight)
bottomBar.Position = UDim2.new(0, 0, 1, -CFG.buttonHeight)
bottomBar.BackgroundColor3 = CFG.background
bottomBar.BorderSizePixel = 0
bottomBar.ZIndex = 13
bottomBar.Parent = main

local btnWidth = 1 / 4

local function makeBottomButton(name: string, text: string, order: number)
	local b = Instance.new("TextButton")
	b.Name = name
	b.Size = UDim2.new(btnWidth, -4, 1, 0)
	b.Position = UDim2.new(btnWidth * (order - 1), 2, 0, 0)
	b.BackgroundColor3 = CFG.panel
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = CFG.text
	b.TextSize = 14
	b.Font = Enum.Font.GothamMedium
	b.AutoButtonColor = false
	b.ZIndex = 14
	b.Parent = bottomBar
	return b
end

local executeButton = makeBottomButton("Execute", "Execute", 1)
local clearButton = makeBottomButton("Clear", "Clear", 2)
local r6Button = makeBottomButton("R6", "R6", 3)
local r15Button = makeBottomButton("R15", "R15", 4)

-- ================= KEY LOGIC =================
local unlocked = false

local function unlock()
	if unlocked then return end
	unlocked = true
	status.Text = "Access granted"
	inputBox:ReleaseFocus()
	task.wait(0.4)
	keyBg.Visible = false
	main.Visible = true
	openButton.Visible = true
end

inputBox.FocusLost:Connect(function(enterPressed: boolean)
	if unlocked then return end
	local value = inputBox.Text:gsub("%s+", "")
	if value == CFG.key then
		unlock()
	elseif enterPressed then
		status.Text = "Invalid key"
		inputBox.Text = ""
	end
end)

inputBox.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch
		or input.UserInputType == Enum.UserInputType.MouseButton1 then
		inputBox:CaptureFocus()
	end
end)

-- ================= OPEN BUTTON =================
local openButton = Instance.new("TextButton")
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, CFG.openBtnSize, 0, CFG.openBtnSize)
openButton.Position = UDim2.new(1, -CFG.edgeMargin, 0.5, 0)
openButton.AnchorPoint = Vector2.new(1, 0.5)
openButton.BackgroundColor3 = CFG.background
openButton.BackgroundTransparency = 0.05
openButton.BorderSizePixel = 0
openButton.Text = "≡"
openButton.TextColor3 = CFG.text
openButton.TextSize = 24
openButton.Font = Enum.Font.GothamMedium
openButton.AutoButtonColor = false
openButton.Visible = false
openButton.ZIndex = 40
openButton.Parent = screen

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1, 0)
openCorner.Parent = openButton

openButton.MouseButton1Click:Connect(function()
	main.Visible = true
end)

-- ================= EXECUTE =================
local function executeCode(code: string)
	if code == "" then return end
	local fn, compileErr = loadstring(code)
	if not fn then
		warn("[Skykidd] Compile error:", compileErr)
		return
	end
	local ok, runtimeErr = pcall(fn)
	if not ok then
		warn("[Skykidd] Runtime error:", runtimeErr)
	end
end

executeButton.MouseButton1Click:Connect(function()
	executeCode(scriptBox.Text)
end)

clearButton.MouseButton1Click:Connect(function()
	scriptBox.Text = ""
end)

r6Button.MouseButton1Click:Connect(function()
	scriptBox.Text = [[local player = game:GetService("Players").LocalPlayer
if player.Character then
	player.Character:BreakJoints()
end]]
end)

r15Button.MouseButton1Click:Connect(function()
	scriptBox.Text = [[local player = game:GetService("Players").LocalPlayer
local char = player.Character
if char then
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum:ChangeState(Enum.HumanoidStateType.Dead)
	end
end]]
end)

-- ================= DRAG BY HEADER =================
local dragging = false
local dragStart = Vector2.zero
local startPos = Vector2.zero

local function getViewport(): Vector2
	local cam = workspace.CurrentCamera
	return cam and cam.ViewportSize or Vector2.new(360, 640)
end

local function clampPosition(pos: UDim2): UDim2
	local vp = getViewport()
	local halfW = CFG.winWidth / 2
	local halfH = CFG.winHeight / 2
	local absX = pos.X.Offset + pos.X.Scale * vp.X
	local absY = pos.Y.Offset + pos.Y.Scale * vp.Y
	local minX = halfW + CFG.edgeMargin
	local maxX = vp.X - halfW - CFG.edgeMargin
	local minY = halfH + CFG.edgeMargin
	local maxY = vp.Y - halfH - CFG.edgeMargin
	if maxX < minX then maxX = minX end
	if maxY < minY then maxY = minY end
	return UDim2.new(0, math.clamp(absX, minX, maxX), 0, math.clamp(absY, minY, maxY))
end

UserInputService.InputBegan:Connect(function(input)
	if not main.Visible then return end
	if input.UserInputType ~= Enum.UserInputType.Touch
		and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end

	local vp = getViewport()
	local cx = main.Position.X.Offset + main.Position.X.Scale * vp.X
	local cy = main.Position.Y.Offset + main.Position.Y.Scale * vp.Y
	local left = cx - CFG.winWidth / 2
	local top = cy - CFG.winHeight / 2
	local px, py = input.Position.X, input.Position.Y

	if px >= left and px <= left + CFG.winWidth
		and py >= top and py <= top + CFG.headerHeight then
		if px >= left + CFG.winWidth - 40 and py <= top + 36 then return end
		dragging = true
		dragStart = Vector2.new(px, py)
		startPos = Vector2.new(cx, cy)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dragging then return end
	if input.UserInputType ~= Enum.UserInputType.Touch
		and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
	local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
	main.Position = clampPosition(UDim2.new(0, startPos.X + delta.X, 0, startPos.Y + delta.Y))
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch
		or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

closeButton.MouseButton1Click:Connect(function()
	main.Visible = false
end)

-- ================= START =================
main.Visible = false
keyBg.Visible = true
openButton.Visible = false
