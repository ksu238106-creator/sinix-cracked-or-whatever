local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua"))()

local Window = Rayfield:CreateWindow({
    Name = "SINIX HUB (cracked)",
    Icon = 1427344593849942058,
    LoadingTitle = "fuck is this shitty hub lmao",
    LoadingSubtitle = "cracked by rick_morty000000",
    ShowText = "Rayfield",
    Theme = "Default",
    ToggleUIKeybind = "K",

    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ShittyHub",
        FileName = "Config"
    },

    Discord = {
        Enabled = true,
        Invite = "pGZHjPa9",
        RememberJoins = true
    },

    -- ✅ KEY SYSTEM PROPRE
    KeySystem = false,
    KeySettings = {
        Title = "SINIX HUB - Key System",
        Subtitle = "Enter the key",
        Note = "Join Discord for the key\nhttps://discord.gg/pR82SwfS9K",
        FileName = "SinixKey",
        SaveKey = false,
        GrabKeyFromSite = false, -- ❌ PAS DE SITE
        Key = {"SINIX HUB"} -- ✅ TA CLÉ
    }
})



local PlayerTab = Window:CreateTab("Welcome to SINIX HUB", 1427344593849942058)
PlayerTab:CreateLabel("Welcome to SINIX HUB")
PlayerTab:CreateLabel("Join our discord for more scripts")

PlayerTab:CreateButton({
    Name = "Copy Discord",
    Callback = function()
        setclipboard("https://discord.gg/pR82SwfS9K")
    end,
})

PlayerTab:CreateLabel("Script made by LUUCASDY_YTB & L3X667 then cracked by me lmao")

local Universal = Window:CreateTab("Universal Script", 1427344593849942058)

Universal:CreateButton({
   Name = "NIX HUB",
   Callback = function()
      loadstring(game:HttpGet("https://pandadevelopment.net/virtual/file/24860004f75db473"))()
   end,
})

Universal:CreateButton({
   Name = "War Tycoon Script",
   Callback = function()
      loadstring(game:HttpGet("https://pastebin.com/raw/gf22x6st"))()
   end,
})

Universal:CreateButton({
   Name = "MM2",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/vertex-peak/vertex/refs/heads/main/loadstring"))()
   end,
})

Universal:CreateButton({
   Name = "99 NIGHTS IN THE FOREST",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/VapeVoidware/VWExtra/main/NightsInTheForest.lua",true))()
   end,
})

Universal:CreateButton({
   Name = "Kitty Hub",
   Callback = function()
      loadstring(game:HttpGet('https://whimper.xyz/kitty'))()
   end,
})

Universal:CreateLabel("Script is keyless")

Universal:CreateButton({
   Name = "VexonHub (key : VexonHub_7G)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/DiosDi/VexonHub/refs/heads/main/VexonHub"))()
   end,
})

local Settings = Window:CreateTab("Settings", 4483362458)

Settings:CreateButton({
   Name = "Infinite Yield",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
   end,
})

Settings:CreateButton({
   Name = "Bueno Script",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Bueno782/fly-/refs/heads/main/Protected_5276268864858178.lua"))()
   end,
})

Settings:CreateButton({
   Name = "Orca Snapshot",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/richie0866/orca/master/public/snapshot.lua"))()
   end,
})

Settings:CreateButton({
   Name = "Fly GUI V3",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
   end,
})

local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local function getPlayerNames() 
   local names = {}
   for _, p in pairs(Players:GetPlayers()) do
      if p ~= localPlayer then
         table.insert(names, p.Name)
      end
   end
   return names
end

local selectedPlayerName
local dropdown = Settings:CreateDropdown({
   Name = "Choisir un joueur",
   Options = getPlayerNames(),
   CurrentOption = getPlayerNames()[1],
   Callback = function(option)
      selectedPlayerName = option
   end,
})

Players.PlayerAdded:Connect(function()
   dropdown:Refresh(getPlayerNames())
end)

Players.PlayerRemoving:Connect(function()
   dropdown:Refresh(getPlayerNames())
end)

Settings:CreateButton({
   Name = "Téléporter au joueur",
   Callback = function()
      local target = Players:FindFirstChild(selectedPlayerName)
      if target and target.Character and localPlayer.Character then
         localPlayer.Character:FindFirstChild("HumanoidRootPart").CFrame =
            target.Character:FindFirstChild("HumanoidRootPart").CFrame + Vector3.new(0,3,0)
      end
   end,
})

local noclip = false
local noclipConn

Settings:CreateToggle({
   Name = "Noclip",
   CurrentValue = false,
   Callback = function(state)
      noclip = state
      if noclip then
         noclipConn = game:GetService("RunService").Stepped:Connect(function()
            for _, v in pairs(localPlayer.Character:GetDescendants()) do
               if v:IsA("BasePart") then
                  v.CanCollide = false
               end
            end
         end)
      else
         if noclipConn then noclipConn:Disconnect() end
         for _, v in pairs(localPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = true end
         end
      end
   end,
})

local espEnabled = false
local espColor = Color3.fromRGB(255,0,0)

Settings:CreateToggle({
   Name = "ESP",
   CurrentValue = false,
   Callback = function(state)
      espEnabled = state

      for _, player in pairs(Players:GetPlayers()) do
         if player ~= localPlayer and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
               if state then
                  if not hrp:FindFirstChild("ESPBox") then
                     local box = Instance.new("BoxHandleAdornment")
                     box.Name = "ESPBox"
                     box.Adornee = hrp
                     box.Color3 = espColor
                     box.Transparency = 0.3
                     box.Size = Vector3.new(4,6,2)
                     box.Parent = hrp
                  end
               else
                  local box = hrp:FindFirstChild("ESPBox")
                  if box then box:Destroy() end
               end
            end
         end
      end
   end,
})

Settings:CreateColorPicker({
   Name = "ESP Color",
   Color = Color3.fromRGB(255, 0, 0),
   Callback = function(color)
      espColor = color
      for _, p in pairs(Players:GetPlayers()) do
         if p.Character then
            local box = p.Character:FindFirstChild("HumanoidRootPart"):FindFirstChild("ESPBox")
            if box then box.Color3 = espColor end
         end
      end
   end,
})

Settings:CreateButton({
   Name = "Infinite Jump",
   Callback = function()
      game:GetService("UserInputService").JumpRequest:Connect(function()
         localPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
      end)
   end,
})

Settings:CreateButton({
   Name = "Destroy UI",
   Callback = function()
      Rayfield:Destroy()
   end,
})