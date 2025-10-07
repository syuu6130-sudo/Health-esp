-- このスクリプトをServerScriptServiceに配置してください

local function createHealthDisplay(character)
	local humanoid = character:WaitForChild("Humanoid")
	local head = character:WaitForChild("Head")
	
	-- 既存のBillboardGuiを削除
	local existingGui = head:FindFirstChild("HealthDisplay")
	if existingGui then
		existingGui:Destroy()
	end
	
	-- BillboardGuiを作成
	local billboardGui = Instance.new("BillboardGui")
	billboardGui.Name = "HealthDisplay"
	billboardGui.Size = UDim2.new(4, 0, 1, 0)
	billboardGui.StudsOffset = Vector3.new(0, 2, 0)
	billboardGui.AlwaysOnTop = true
	billboardGui.Parent = head
	
	-- 背景フレーム
	local background = Instance.new("Frame")
	background.Size = UDim2.new(1, 0, 0.2, 0)
	background.Position = UDim2.new(0, 0, 0.4, 0)
	background.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	background.BorderSizePixel = 0
	background.Parent = billboardGui
	
	-- Health バー
	local healthBar = Instance.new("Frame")
	healthBar.Name = "HealthBar"
	healthBar.Size = UDim2.new(1, 0, 1, 0)
	healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
	healthBar.BorderSizePixel = 0
	healthBar.Parent = background
	
	-- Health テキスト
	local healthText = Instance.new("TextLabel")
	healthText.Name = "HealthText"
	healthText.Size = UDim2.new(1, 0, 1, 0)
	healthText.BackgroundTransparency = 1
	healthText.Font = Enum.Font.GothamBold
	healthText.TextScaled = true
	healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
	healthText.TextStrokeTransparency = 0.5
	healthText.Text = humanoid.Health .. " / " .. humanoid.MaxHealth
	healthText.Parent = background
	
	-- Health更新関数
	local function updateHealth()
		local healthPercent = humanoid.Health / humanoid.MaxHealth
		healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
		healthText.Text = math.floor(humanoid.Health) .. " / " .. humanoid.MaxHealth
		
		-- Healthに応じて色を変更
		if healthPercent > 0.5 then
			healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- 緑
		elseif healthPercent > 0.25 then
			healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 0) -- 黄色
		else
			healthBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- 赤
		end
	end
	
	-- Healthが変更されたときに更新
	humanoid.HealthChanged:Connect(updateHealth)
	
	-- 初期表示を更新
	updateHealth()
end

-- プレイヤーが参加したときに処理
game.Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		createHealthDisplay(character)
	end)
end)

-- 既に参加しているプレイヤーに対しても適用
for _, player in pairs(game.Players:GetPlayers()) do
	if player.Character then
		createHealthDisplay(player.Character)
	end
	player.CharacterAdded:Connect(function(character)
		createHealthDisplay(character)
	end)
end
