-- ServerScriptService → MorphLocust.lua

local ServerStorage = game:GetService("ServerStorage")
local Players = game:GetService("Players")

local LOCUST_MODEL_NAME = "Locust"
local WALK_SPEED = 8 – медленная скорость (по умолчанию 16)
local WALK_ANIM_ID = "rbxassetid://1234567890" – ← ЗАМЕНИ на свой AnimationId

local function morphToLocust(player)
 local character = player.Character
 if not character then return end

 local humanoid = character:FindFirstChildOfClass("Humanoid")
 if not humanoid then return end

 local locustTemplate = ServerStorage:FindFirstChild(LOCUST_MODEL_NAME)
 if not locustTemplate then
  warn("[Morph] Модель 'Locust' не найдена в ServerStorage!")
  return
 end

 -- Клонируем модель
 local newCharacter = locustTemplate:Clone()
 newCharacter.Name = player.Name

 -- Переносим позицию
 local rootPart = character:FindFirstChild("HumanoidRootPart")
 if rootPart and newCharacter.PrimaryPart then
  newCharacter:SetPrimaryPartCFrame(rootPart.CFrame)
 end

 -- Настраиваем Humanoid
 local newHumanoid = newCharacter:FindFirstChildOfClass("Humanoid")
 if newHumanoid then
  newHumanoid.WalkSpeed = WALK_SPEED
  newHumanoid.JumpPower = 40
  newHumanoid.AutoRotate = true
 end

 -- Устанавливаем персонажа
 player.Character = newCharacter
 newCharacter.Parent = workspace

 -- Удаляем старый персонаж
 character:Destroy()

 -- Загружаем особую анимацию ходьбы
 task.wait(0.1)

 local animator = newHumanoid:FindFirstChildOfClass("Animator")
 if not animator then
  animator = Instance.new("Animator")
  animator.Parent = newHumanoid
 end

 local walkAnimation = Instance.new("Animation")
 walkAnimation.AnimationId = WALK_ANIM_ID

 local walkTrack = animator:LoadAnimation(walkAnimation)
 walkTrack.Looped = true
 walkTrack.Priority = Enum.AnimationPriority.Movement

 -- Управление анимацией по движению
 local isPlaying = false

 newHumanoid.Running:Connect(function(speed)
  if speed > 0.5 then
   if not isPlaying then
    walkTrack:Play()
    isPlaying = true
   end
  else
   if isPlaying then
    walkTrack:Stop()
    isPlaying = false
   end
  end
 end)
end

-- Команда в чате
Players.PlayerAdded:Connect(function(player)
 player.Chatted:Connect(function(message)
  if message:lower() == "/locust" then
   morphToLocust(player)
  end
 end)
end)

-- Можно вызывать из других скриптов
_G.MorphToLocust = morphToLo
