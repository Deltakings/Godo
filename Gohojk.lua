-- [[ Blox Fruits Premium Script UI ]] --
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Blox Fruits Premium Hub",
   LoadingTitle = "Loading Survival Suite...",
   LoadingSubtitle = "by 1 Developer",
   Theme = "DarkPurple", -- Фиолетовая тема
   DisableRayfieldPrompts = false,
   DisableBuildWarnings = true,

   ConfigurationSaving = {
      Enabled = true,
      FolderName = "BloxFruitsSurvival",
      FileName = "Config"
   },

   KeySystem = false
})

-- Вкладки (Tabs)
local MainTab = Window:CreateTab("Main Farm", 4483362458)
local TeleportTab = Window:CreateTab("Teleports", 4483362458)
local SecurityTab = Window:CreateTab("Security", 4483362458)
local CreditsTab = Window:CreateTab("Credits", 4483362458)

-- Переменные для функций
local AutoFarm = false
local AutoChest = false

-- [[ Вкладка: Автофарм ]] --
local FarmToggle = MainTab:CreateToggle({
   Name = "Автофарм (Auto Farm Level)",
   CurrentValue = false,
   Callback = function(Value)
      AutoFarm = Value
      spawn(function()
         while AutoFarm do
            task.wait(0.1)
            -- Базовая логика поиска ближайших NPC и атаки
            pcall(function()
               for _, v in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                  if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                     repeat
                        if not AutoFarm then break end
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)
                        game:GetService("VirtualUser"):CaptureController()
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 720))
                        task.wait()
                     until v.Humanoid.Health <= 0
                  end
               end
            </pcall())
         end
      end)
   end,
})

-- [[ Вкладка: Телепорт к сундукам ]] --
local ChestToggle = TeleportTab:CreateToggle({
   Name = "Телепорт к сундукам (Auto Chest)",
   CurrentValue = false,
   Callback = function(Value)
      AutoChest = Value
      spawn(function()
         while AutoChest do
            task.wait(0.5)
            pcall(function()
               for _, v in pairs(game:GetService("Workspace"):GetChildren()) do
                  if string.find(v.Name, "Chest") and v:IsA("Part") then
                     game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                     task.wait(0.5)
                  end
               end
            </pcall())
         end
      end)
   end,
})

-- [[ Вкладка: Безопасность ]] --
SecurityTab:CreateButton({
   Name = "Активировать Антибан & Антидетекст",
   Callback = function()
      -- Отключение отслеживания вызовов удаленных событий со стороны сервера
      local g = hookmetamethod(game, "__namecall", function(self, ...)
         local method = getnamecallmethod()
         if method == "FireServer" or method == "InvokeServer" then
            if tostring(self) == "ReportBypass" or tostring(self) == "AdminRemote" then
               return nil
            end
         end
         return g(self, ...)
      end)
      Rayfield:Notify({Title = "Security", Content = "Anti-Ban & Anti-Detect successfully loaded.", Duration = 5})
   end,
})

-- [[ Вкладка: Авторы ]] --
CreditsTab:CreateLabel("Скрипт полностью сделан 1 разработчиком!")
CreditsTab:CreateLabel("Ссылка: https://t.me/deltakings")
