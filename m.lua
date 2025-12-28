local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local Window = WindUI:CreateWindow({
    Title = "xiao xin",
    Icon = "crown",
    Author = "xiao xin",
    AuthorImage = 90840643379863,
    Folder = "CloudHub",
    Size = UDim2.fromOffset(560, 360),
    Transparent = true,
    User = {
        Enabled = true,
        Callback = function() 
            print("clicked") 
        end,
        Anonymous = false
    },
})

Window:EditOpenButton({
    Title = "xiao xin",
    Icon = "crown",
    CornerRadius = UDim.new(1, 0),
    StrokeThickness = 3,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(144, 238, 144)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 100, 0))
    }),
    Draggable = true
})

function Tab(a)
    return Window:Tab({Title = a, Icon = "eye"})
end

function Button(a, b, c)
    return a:Button({Title = b, Callback = c})
end

function Toggle(a, b, c, d)
    return a:Toggle({Title = b, Value = c, Callback = d})
end

function Slider(a, b, c, d, e, f)
    return a:Slider({Title = b, Step = 1, Value = {Min = c, Max = d, Default = e}, Callback = f})
end

function Dropdown(a, b, c, d, e)
    return a:Dropdown({Title = b, Values = c, Value = d, Callback = e})
end

function Input(a, b, c, d, e, f)
    return a:Input({
        Title = b,
        Desc = c or "",
        Value = d or "",
        Placeholder = e or "",
        Callback = f
    })
end


local SpeedController = {
    Enabled = false,
    SpeedValue = 16,
    Connection = nil,
    Player = game:GetService("Players").LocalPlayer
}

local FOVController = {
    Enabled = false,
    FOVValue = 70,
    Connection = nil
}

local InfiniteJumpEnabled = false
local InfiniteJumpConnection = nil

local function SetupInfiniteJump()
    if InfiniteJumpConnection then
        InfiniteJumpConnection:Disconnect()
        InfiniteJumpConnection = nil
    end
    
    if InfiniteJumpEnabled then
        
        InfiniteJumpConnection = game:GetService("UserInputService").JumpRequest:Connect(function()
            local character = game:GetService("Players").LocalPlayer.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid:ChangeState("Jumping")
                end
            end
        end)
        print("✅ 无限跳已开启")
    else
        print("❌ 无限跳已关闭")
    end
end


local function SetupSpeedController()
    if SpeedController.Connection then
        SpeedController.Connection:Disconnect()
        SpeedController.Connection = nil
    end
    
    if SpeedController.Enabled then
        SpeedController.Connection = game:GetService("RunService").Heartbeat:Connect(function()
            if SpeedController.Player.Character then
                local humanoid = SpeedController.Player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    humanoid.WalkSpeed = SpeedController.SpeedValue
                end
            end
        end)
    else
        
        if SpeedController.Player.Character then
            local humanoid = SpeedController.Player.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = 16
            end
        end
    end
end


local function SetupFOVController()
    if FOVController.Connection then
        FOVController.Connection:Disconnect()
        FOVController.Connection = nil
    end
    
    if FOVController.Enabled then
        FOVController.Connection = game:GetService("RunService").Heartbeat:Connect(function()
            local camera = workspace.CurrentCamera
            if camera then
                camera.FieldOfView = FOVController.FOVValue
            end
        end)
    else
        
        local camera = workspace.CurrentCamera
        if camera then
            camera.FieldOfView = 70
        end
    end
end

--  标签页(统一一个地方)
local GeneralTab = Tab("本地通用")
local SpeedTab = Tab("速度设置")
local FOVTab = Tab("FOV设置")
local UtilityTab = Tab("实用工具") 
-- 注意查看￼ local 后面的!
-- ￼如 local → 'GeneralTab' ←

local loops = {}

-- ↓
GeneralTab:Slider({  --对标这个￼
    Title = "步行速度!",
    Step = 1,
    Value = {Min = 16, Max = 400, Default = 16},
    Callback = function(Speed)
        if loops.WalkSpeed then
            loops.WalkSpeed = false
        end
        
        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Speed
        end
    end
})

GeneralTab:Slider({
    Title = "跳跃高度!",
    Step = 1,
    Value = {Min = 50, Max = 400, Default = 50},
    Callback = function(Jump)
        if loops.JumpPower then
            loops.JumpPower = false
        end
        
        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
            game.Players.LocalPlayer.Character.Humanoid.JumpPower = Jump
        end
    end
})

local gravityValue = 196.2
GeneralTab:Input({
    Title = "重力设置!",
    Desc = "输入重力值",
    Value = "",
    Placeholder = "输入",
    Callback = function(Gravity)
        local num = tonumber(Gravity)
        if num then
            gravityValue = num
            game.Workspace.Gravity = num
        end
    end
})

local nightVisionEnabled = false
GeneralTab:Toggle({
    Title = "夜视",
    Value = false,
    Callback = function(Enabled)
        nightVisionEnabled = Enabled
        
        if Enabled then
            game.Lighting.Ambient = Color3.new(1, 1, 1)
        else
            game.Lighting.Ambient = Color3.new(0, 0, 0)
        end
    end
})

GeneralTab:Toggle({
    Title = "自动应用属性",
    Value = false,
    Callback = function(Enabled)
        if Enabled then
            loops.AutoApply = true
            spawn(function()
                while loops.AutoApply do
                    task.wait(0.5)
                    if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
                        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
                        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
                    end
                end
            end)
        else
            loops.AutoApply = false
        end
    end
})


SpeedTab:Toggle({
    Title = "速度开关",
    Value = false,
    Callback = function(enabled)
        SpeedController.Enabled = enabled
        SetupSpeedController()
    end
})

SpeedTab:Slider({
    Title = "速度调节",
    Desc = "滑动调整移动速度",
    Step = 1,
    Value = {Min = 16, Max = 200, Default = 16},
    Callback = function(value)
        SpeedController.SpeedValue = value
        if SpeedController.Enabled then
            if SpeedController.Player.Character then
                local humanoid = SpeedController.Player.Character:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    humanoid.WalkSpeed = SpeedController.SpeedValue
                end
            end
        end
    end
})


FOVTab:Toggle({
    Title = "FOV开关",
    Value = false,
    Callback = function(enabled)
        FOVController.Enabled = enabled
        SetupFOVController()
    end
})

FOVTab:Slider({
    Title = "FOV大小",
    Desc = "滑动调整FOV值",
    Step = 1,
    Value = {Min = 70, Max = 120, Default = 70},
    Callback = function(value)
        FOVController.FOVValue = value
        if FOVController.Enabled then
            local camera = workspace.CurrentCamera
            if camera then
                camera.FieldOfView = FOVController.FOVValue
            end
        end
    end
})


UtilityTab:Toggle({
    Title = "无限跳",
    Value = false,
    Callback = function(enabled)
        InfiniteJumpEnabled = enabled
        SetupInfiniteJump()
        print("无限跳状态: " .. (enabled and "开启" or "关闭"))
    end
})


game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function()
    if SpeedController.Connection then
        SpeedController.Connection:Disconnect()
        SpeedController.Connection = nil
    end
    if FOVController.Connection then
        FOVController.Connection:Disconnect()
        FOVController.Connection = nil
    end
    if InfiniteJumpConnection then
        InfiniteJumpConnection:Disconnect()
        InfiniteJumpConnection = nil
    end
end)/



local Tab1FlyToggle = Tab1Section:Toggle({
    Title = "飞行",
    Desc = "已绕过反作弊 开启以后关闭=移速 开关次数越多速度越快 可以搭配无限跳",
    Default = false, 
    Callback = function(isEnabled)
        local speeds = 1
        local nowe = false
        local tpwalking = false
        
        if isEnabled then
            local speaker = game:GetService("Players").LocalPlayer
            local chr = game.Players.LocalPlayer.Character
            local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
            
            nowe = true
            
            for i = 1, speeds do
                spawn(function()
                    local hb = game:GetService("RunService").Heartbeat	
                    
                    tpwalking = true
                    local chr = game.Players.LocalPlayer.Character
                    local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
                    while tpwalking and hb:Wait() and chr and hum and hum.Parent do
                        if hum.MoveDirection.Magnitude > 0 then
                            chr:TranslateBy(hum.MoveDirection)
                        end
                    end
                end)
            end
            
            game.Players.LocalPlayer.Character.Animate.Disabled = true
            local Char = game.Players.LocalPlayer.Character
            local Hum = Char:FindFirstChildOfClass("Humanoid") or Char:FindFirstChildOfClass("AnimationController")
            
            for i,v in next, Hum:GetPlayingAnimationTracks() do
                v:AdjustSpeed(0)
            end
            
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,false)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,false)
            speaker.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
            
            if game:GetService("Players").LocalPlayer.Character:FindFirstChildOfClass("Humanoid").RigType == Enum.HumanoidRigType.R6 then
                local plr = game.Players.LocalPlayer
                local torso = plr.Character.Torso
                local flying = true
                local deb = true
                local ctrl = {f = 0, b = 0, l = 0, r = 0}
                local lastctrl = {f = 0, b = 0, l = 0, r = 0}
                local maxspeed = 50
                local speed = 0
                
                local bg = Instance.new("BodyGyro", torso)
                bg.P = 9e4
                bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
                bg.cframe = torso.CFrame
                local bv = Instance.new("BodyVelocity", torso)
                bv.velocity = Vector3.new(0,0.1,0)
                bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
                
                plr.Character.Humanoid.PlatformStand = true
                
                spawn(function()
                    while nowe and game:GetService("Players").LocalPlayer.Character.Humanoid.Health > 0 do
                        game:GetService("RunService").RenderStepped:Wait()
                        
                        if ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0 then
                            speed = speed + 0.5 + (speed / maxspeed)
                            if speed > maxspeed then
                                speed = maxspeed
                            end
                        elseif not (ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0) and speed ~= 0 then
                            speed = speed - 1
                            if speed < 0 then
                                speed = 0
                            end
                        end
                        
                        if (ctrl.l + ctrl.r) ~= 0 or (ctrl.f + ctrl.b) ~= 0 then
                            bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (ctrl.f + ctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(ctrl.l + ctrl.r, (ctrl.f + ctrl.b) * 0.2, 0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p)) * speed
                            lastctrl = {f = ctrl.f, b = ctrl.b, l = ctrl.l, r = ctrl.r}
                        elseif (ctrl.l + ctrl.r) == 0 and (ctrl.f + ctrl.b) == 0 and speed ~= 0 then
                            bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (lastctrl.f + lastctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(lastctrl.l + lastctrl.r, (lastctrl.f + lastctrl.b) * 0.2, 0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p)) * speed
                        else
                            bv.velocity = Vector3.new(0, 0, 0)
                        end
                        
                        bg.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((ctrl.f + ctrl.b) * 50 * speed / maxspeed), 0, 0)
                    end
                    
                    ctrl = {f = 0, b = 0, l = 0, r = 0}
                    lastctrl = {f = 0, b = 0, l = 0, r = 0}
                    speed = 0
                    bg:Destroy()
                    bv:Destroy()
                    if plr.Character and plr.Character:FindFirstChild("Humanoid") then
                        plr.Character.Humanoid.PlatformStand = false
                    end
                end)
            end
            
        else
            nowe = false
            tpwalking = false
            
            local speaker = game:GetService("Players").LocalPlayer
            
            if speaker.Character and speaker.Character:FindFirstChild("Humanoid") then
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics, true)
                speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
                speaker.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
                
                game.Players.LocalPlayer.Character.Animate.Disabled = false
            end
        end
        
        game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function(char)
            wait(0.7)
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
                game.Players.LocalPlayer.Character.Humanoid.PlatformStand = false
                game.Players.LocalPlayer.Character.Animate.Disabled = false
            end
        end)
    end
})
