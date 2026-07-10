-- BDH UM TOQUE v6.0 (Sem FOV)
local p=game.Players.LocalPlayer;local m=p:GetMouse();local c=workspace.CurrentCamera;local rs=game:GetService("RunService");local uis=game:GetService("UserInputService");local rs2=game:GetService("ReplicatedStorage");local plrs=game:GetService("Players")
local aE=false;local aM="Select";local tP=nil;local sN=nil;local aK=false;local aK2=false;local d=false;local min=false;local vis=true;local espE=false;local sE=nil

-- Função de tiro
local function shoot()
    pcall(function()m.Button1Click:Fire()m.Button1Down:Fire()m.Button1Up:Fire()end)
    pcall(function()local v=game:GetService("VirtualInputManager");v:SendMouseButtonEvent(0,0,0,true,game,0);wait(0.02);v:SendMouseButtonEvent(0,0,0,false,game,0)end)
    if sE then pcall(function()sE:FireServer()end)end
    for _,v in pairs(p.PlayerGui:GetDescendants())do if v:IsA("TextButton")or v:IsA("ImageButton")then if v.Name:lower():find("shoot")or v.Name:lower():find("fire")or v.Name:lower():find("click")then pcall(function()v:Fire()end)end end end
    if p.Character then local t=p.Character:FindFirstChildOfClass("Tool")if t then pcall(function()t:Activate()end)end end
end

-- ESP
local espObj={}
local function createESP(pl)
    if espObj[pl]then espObj[pl].box:Destroy();espObj[pl].nameTag:Destroy();espObj[pl]=nil end
    local char=pl.Character;if not char then return end
    local head=char:FindFirstChild("Head");if not head then return end
    local box=Instance.new("BoxHandleAdornment");box.Size=Vector3.new(2,2.5,2);box.Adornee=head;box.Parent=head;box.ZIndex=10;box.AlwaysOnTop=true
    local tag=Instance.new("BillboardGui");tag.Size=UDim2.new(0,200,0,50);tag.Adornee=head;tag.Parent=head;tag.AlwaysOnTop=true;tag.StudsOffset=Vector3.new(0,2,0)
    local lbl=Instance.new("TextLabel");lbl.Size=UDim2.new(1,0,1,0);lbl.BackgroundTransparency=1;lbl.TextColor3=Color3.fromRGB(255,255,255);lbl.Text=pl.Name;lbl.TextSize=14;lbl.Font=Enum.Font.GothamBold;lbl.TextStrokeTransparency=0.3;lbl.TextStrokeColor3=Color3.fromRGB(0,0,0);lbl.Parent=tag
    espObj[pl]={box=box,nameTag=tag}
    spawn(function()while espObj[pl]and espObj[pl].box do local hue=tick()%2/2;espObj[pl].box.Color3=Color3.fromHSV(hue,1,1);espObj[pl].box.Transparency=0.3;wait(0.05)end end)
end
local function updateESP()
    if not espE then for pl,_ in pairs(espObj)do if espObj[pl]then espObj[pl].box:Destroy();espObj[pl].nameTag:Destroy();espObj[pl]=nil end end return end
    for _,v in pairs(plrs:GetPlayers())do if v~=p then if v.Character and v.Character:FindFirstChild("Head")then if not espObj[v]then createESP(v)end else if espObj[v]then espObj[v].box:Destroy();espObj[v].nameTag:Destroy();espObj[v]=nil end end end end
end

-- GUI
local sg=Instance.new("ScreenGui");sg.Name="BDH";sg.Parent=p.PlayerGui;sg.ResetOnSpawn=false
local mf=Instance.new("Frame");mf.Size=UDim2.new(0,320,0,380);mf.Position=UDim2.new(0.5,-160,0.5,-190);mf.BackgroundColor3=Color3.fromRGB(30,30,35);mf.BackgroundTransparency=0.15;mf.BorderSizePixel=0;mf.ClipsDescendants=true;mf.Parent=sg;local c2=Instance.new("UICorner");c2.CornerRadius=UDim.new(0,15);c2.Parent=mf
local tb=Instance.new("Frame");tb.Size=UDim2.new(1,0,0,35);tb.Position=UDim2.new(0,0,0,0);tb.BackgroundColor3=Color3.fromRGB(40,40,45);tb.BackgroundTransparency=0.8;tb.BorderSizePixel=0;tb.Parent=mf;Instance.new("UICorner").Parent=tb
local t=Instance.new("TextLabel");t.Size=UDim2.new(0.7,0,1,0);t.Position=UDim2.new(0,10,0,0);t.BackgroundTransparency=1;t.TextColor3=Color3.fromRGB(255,255,255);t.Text="⚡ BDH UM TOQUE";t.TextSize=14;t.Font=Enum.Font.GothamBold;t.TextXAlignment=Enum.TextXAlignment.Left;t.Parent=tb
local minB=Instance.new("TextButton");minB.Size=UDim2.new(0,25,0,25);minB.Position=UDim2.new(1,-60,0,5);minB.BackgroundColor3=Color3.fromRGB(60,60,65);minB.BackgroundTransparency=0.5;minB.BorderSizePixel=0;minB.TextColor3=Color3.fromRGB(255,255,255);minB.Text="─";minB.TextSize=18;minB.Font=Enum.Font.GothamBold;minB.Parent=tb;Instance.new("UICorner").Parent=minB
local closeB=Instance.new("TextButton");closeB.Size=UDim2.new(0,25,0,25);closeB.Position=UDim2.new(1,-30,0,5);closeB.BackgroundColor3=Color3.fromRGB(200,50,50);closeB.BackgroundTransparency=0.5;closeB.BorderSizePixel=0;closeB.TextColor3=Color3.fromRGB(255,255,255);closeB.Text="✕";closeB.TextSize=16;closeB.Font=Enum.Font.GothamBold;closeB.Parent=tb;Instance.new("UICorner").Parent=closeB
local cc=Instance.new("Frame");cc.Size=UDim2.new(1,0,1,-35);cc.Position=UDim2.new(0,0,0,35);cc.BackgroundTransparency=1;cc.Parent=mf
local tc=Instance.new("Frame");tc.Size=UDim2.new(1,0,0,35);tc.Position=UDim2.new(0,0,0,0);tc.BackgroundTransparency=1;tc.Parent=cc
local function createTab(text,pos)local tab=Instance.new("TextButton");tab.Size=UDim2.new(0,90,1,0);tab.Position=UDim2.new(pos,0,0,0);tab.BackgroundColor3=Color3.fromRGB(50,50,55);tab.BackgroundTransparency=0.5;tab.BorderSizePixel=0;tab.TextColor3=Color3.fromRGB(255,255,255);tab.Text=text;tab.TextSize=11;tab.Font=Enum.Font.GothamMedium;tab.Parent=tc;Instance.new("UICorner").Parent=tab;return tab end
local tabA=createTab("🎯 Aimbot",0.02);local tabK=createTab("💀 Kill",0.30);local tabE=createTab("👁️ ESP",0.58)
local pc=Instance.new("Frame");pc.Size=UDim2.new(1,0,1,-35);pc.Position=UDim2.new(0,0,0,35);pc.BackgroundTransparency=1;pc.Parent=cc

-- Aimbot Container
local ac=Instance.new("Frame");ac.Size=UDim2.new(1,0,1,0);ac.BackgroundTransparency=1;ac.Visible=true;ac.Parent=pc
local aTog=Instance.new("TextButton");aTog.Size=UDim2.new(0,130,0,30);aTog.Position=UDim2.new(0.5,-65,0,10);aTog.BackgroundColor3=Color3.fromRGB(60,60,65);aTog.BorderSizePixel=0;aTog.TextColor3=Color3.fromRGB(255,255,255);aTog.Text="🔒 Aimbot: OFF";aTog.TextSize=11;aTog.Font=Enum.Font.GothamMedium;aTog.Parent=ac;Instance.new("UICorner").Parent=aTog
local pf=Instance.new("ScrollingFrame");pf.Size=UDim2.new(0,150,0,120);pf.Position=UDim2.new(0.5,-75,0,50);pf.BackgroundColor3=Color3.fromRGB(40,40,45);pf.BackgroundTransparency=0.5;pf.BorderSizePixel=0;pf.CanvasSize=UDim2.new(0,0,0,0);pf.ScrollBarThickness=4;pf.Parent=ac;Instance.new("UICorner").Parent=pf
local function updateList()
    for _,v in pairs(pf:GetChildren())do if v:IsA("TextButton")then v:Destroy()end end
    local list={};for _,v in pairs(plrs:GetPlayers())do if v~=p then table.insert(list,v.Name)end end;table.sort(list)
    local allB=Instance.new("TextButton");allB.Size=UDim2.new(1,-5,0,22);allB.Position=UDim2.new(0,2.5,0,0);allB.BackgroundColor3=(sN==nil and aM=="All")and Color3.fromRGB(0,150,0)or Color3.fromRGB(50,50,55);allB.BorderSizePixel=0;allB.TextColor3=Color3.fromRGB(255,255,255);allB.Text="🌍 Todos (All)";allB.TextSize=10;allB.Font=Enum.Font.GothamMedium;allB.Parent=pf;Instance.new("UICorner").Parent=allB;allB.MouseButton1Click:Connect(function()sN=nil;tP=nil;aM="All";updateList();print("🌍 Modo: All")end)
    local y=25;for _,name in pairs(list)do local btn=Instance.new("TextButton");btn.Size=UDim2.new(1,-5,0,22);btn.Position=UDim2.new(0,2.5,0,y);btn.BackgroundColor3=(sN==name and aM=="Select")and Color3.fromRGB(0,150,0)or Color3.fromRGB(50,50,55);btn.BorderSizePixel=0;btn.TextColor3=Color3.fromRGB(255,255,255);btn.Text=name;btn.TextSize=10;btn.Font=Enum.Font.GothamMedium;btn.Parent=pf;Instance.new("UICorner").Parent=btn;btn.MouseButton1Click:Connect(function()sN=name;aM="Select";for _,v in pairs(plrs:GetPlayers())do if v.Name==name then tP=v break end end;updateList();print("🎯 Alvo: "..name)end);y=y+25 end
    pf.CanvasSize=UDim2.new(0,0,0,y+5)
end

-- Kill Container
local kc=Instance.new("Frame");kc.Size=UDim2.new(1,0,1,0);kc.BackgroundTransparency=1;kc.Visible=false;kc.Parent=pc
local kTog=Instance.new("TextButton");kTog.Size=UDim2.new(0,160,0,35);kTog.Position=UDim2.new(0.5,-80,0,20);kTog.BackgroundColor3=Color3.fromRGB(60,60,65);kTog.BorderSizePixel=0;kTog.TextColor3=Color3.fromRGB(255,255,255);kTog.Text="⚡ Auto Kill: OFF";kTog.TextSize=11;kTog.Font=Enum.Font.GothamMedium;kTog.Parent=kc;Instance.new("UICorner").Parent=kTog
local kTog2=Instance.new("TextButton");kTog2.Size=UDim2.new(0,160,0,35);kTog2.Position=UDim2.new(0.5,-80,0,65);kTog2.BackgroundColor3=Color3.fromRGB(60,60,65);kTog2.BorderSizePixel=0;kTog2.TextColor3=Color3.fromRGB(255,255,255);kTog2.Text="🎯 Auto Kill V2: OFF";kTog2.TextSize=11;kTog2.Font=Enum.Font.GothamMedium;kTog2.Parent=kc;Instance.new("UICorner").Parent=kTog2

-- ESP Container
local ec=Instance.new("Frame");ec.Size=UDim2.new(1,0,1,0);ec.BackgroundTransparency=1;ec.Visible=false;ec.Parent=pc
local eTog=Instance.new("TextButton");eTog.Size=UDim2.new(0,160,0,35);eTog.Position=UDim2.new(0.5,-80,0,20);eTog.BackgroundColor3=Color3.fromRGB(60,60,65);eTog.BorderSizePixel=0;eTog.TextColor3=Color3.fromRGB(255,255,255);eTog.Text="🌈 ESP RGB: OFF";eTog.TextSize=11;eTog.Font=Enum.Font.GothamMedium;eTog.Parent=ec;Instance.new("UICorner").Parent=eTog

-- Navegação
tabA.MouseButton1Click:Connect(function()ac.Visible=true;kc.Visible=false;ec.Visible=false;tabA.BackgroundColor3=Color3.fromRGB(70,70,75);tabK.BackgroundColor3=Color3.fromRGB(50,50,55);tabE.BackgroundColor3=Color3.fromRGB(50,50,55);updateList()end)
tabK.MouseButton1Click:Connect(function()ac.Visible=false;kc.Visible=true;ec.Visible=false;tabK.BackgroundColor3=Color3.fromRGB(70,70,75);tabA.BackgroundColor3=Color3.fromRGB(50,50,55);tabE.BackgroundColor3=Color3.fromRGB(50,50,55)end)
tabE.MouseButton1Click:Connect(function()ac.Visible=false;kc.Visible=false;ec.Visible=true;tabE.BackgroundColor3=Color3.fromRGB(70,70,75);tabA.BackgroundColor3=Color3.fromRGB(50,50,55);tabK.BackgroundColor3=Color3.fromRGB(50,50,55)end)

-- Funções
aTog.MouseButton1Click:Connect(function()aE=not aE;aTog.Text=aE and"🔒 Aimbot: ON"or"🔒 Aimbot: OFF";aTog.BackgroundColor3=aE and Color3.fromRGB(0,150,0)or Color3.fromRGB(60,60,65)end)
eTog.MouseButton1Click:Connect(function()espE=not espE;eTog.Text=espE and"🌈 ESP RGB: ON"or"🌈 ESP RGB: OFF";eTog.BackgroundColor3=espE and Color3.fromRGB(0,150,0)or Color3.fromRGB(60,60,65);if not espE then for pl,_ in pairs(espObj)do if espObj[pl]then espObj[pl].box:Destroy();espObj[pl].nameTag:Destroy();espObj[pl]=nil end end else updateESP()end end)
minB.MouseButton1Click:Connect(function()min=not min;cc.Visible=not min;mf.Size=min and UDim2.new(0,320,0,35)or UDim2.new(0,320,0,380);minB.Text=min and"□"or"─"end)
closeB.MouseButton1Click:Connect(function()vis=not vis;mf.Visible=vis end)

-- Arrastar
local dragging=false;local dragStart;local startPos
tb.InputBegan:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=true;dragStart=i.Position;startPos=mf.Position
        i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then dragging=false end end)
    end
end)
tb.InputChanged:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseMovement and dragging then
        local delta=i.Position-dragStart;mf.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
    end
end)

-- Aimbot
rs.RenderStepped:Connect(function()
    if not aE or not vis then return end
    local target=nil;local cd=math.huge
    if aM=="Select"and tP and tP.Character and tP.Character:FindFirstChild("Humanoid")and tP.Character.Humanoid.Health>0 then target=tP.Character
    elseif aM=="All"then for _,v in pairs(plrs:GetPlayers())do if v~=p and v.Character and v.Character:FindFirstChild("Humanoid")and v.Character.Humanoid.Health>0 then local head=v.Character:FindFirstChild("Head")if head then local sp,on=c:WorldToViewportPoint(head.Position)if on then local dist=(Vector2.new(sp.X,sp.Y)-Vector2.new(c.ViewportSize.X/2,c.ViewportSize.Y/2)).Magnitude if dist<cd then cd=dist;target=v.Character end end end end end end
    if target and target:FindFirstChild("Head")then local head=target.Head;c.CFrame=CFrame.new(c.CFrame.Position,head.Position)end
end)

-- Auto Kill
kTog.MouseButton1Click:Connect(function()
    aK=not aK;kTog.Text=aK and"⚡ Auto Kill: ON"or"⚡ Auto Kill: OFF";kTog.BackgroundColor3=aK and Color3.fromRGB(200,0,0)or Color3.fromRGB(60,60,65)
    if aK then spawn(function()while aK and vis do for _,v in pairs(plrs:GetPlayers())do if v~=p and v.Character and v.Character:FindFirstChild("Humanoid")and v.Character.Humanoid.Health>0 then local head=v.Character:FindFirstChild("Head")if head and p.Character then local hrp=p.Character:FindFirstChild("HumanoidRootPart")if hrp then hrp.CFrame=head.CFrame*CFrame.new(0,0,3)end;wait(0.05);c.CFrame=CFrame.new(c.CFrame.Position,head.Position);wait(0.05);for i=1,3 do shoot();wait(0.05)end end end;wait(0.3)end end)end end
end)

kTog2.MouseButton1Click:Connect(function()
    aK2=not aK2;kTog2.Text=aK2 and"🎯 Auto Kill V2: ON"or"🎯 Auto Kill V2: OFF";kTog2.BackgroundColor3=aK2 and Color3.fromRGB(200,0,0)or Color3.fromRGB(60,60,65)
    if aK2 then spawn(function()while aK2 and vis do local alive={}for _,v in pairs(plrs:GetPlayers())do if v~=p and v.Character and v.Character:FindFirstChild("Humanoid")and v.Character.Humanoid.Health>0 then table.insert(alive,v.Character)end end;if #alive>0 and p.Character then local rt=alive[math.random(1,#alive)];local head=rt:FindFirstChild("Head")if head then local hrp=p.Character:FindFirstChild("HumanoidRootPart")if hrp then hrp.CFrame=CFrame.new(head.Position+Vector3.new(math.random(-20,20),0,math.random(-20,20)))end;wait(0.05);c.CFrame=CFrame.new(c.CFrame.Position,head.Position);wait(0.05);for i=1,3 do shoot();wait(0.05)end end end;wait(0.5)end end)end end
end)

-- Eventos
plrs.PlayerAdded:Connect(function()wait(0.5);updateESP();updateList()end)
plrs.PlayerRemoving:Connect(function(pl)if espObj[pl]then espObj[pl].box:Destroy();espObj[pl].nameTag:Destroy();espObj[pl]=nil end;updateList()end)
rs.RenderStepped:Connect(function()if espE then updateESP()end end)
uis.InputBegan:Connect(function(i)if i.KeyCode==Enum.KeyCode.Insert then vis=not vis;mf.Visible=vis end end)

-- Iniciar
updateList()
print("✅ BDH UM TOQUE carregado!")
print("📌 INSERT para abrir/fechar")
print("📌 Selecione um player na lista")
