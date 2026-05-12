local player = game.Players.LocalPlayer
local mainGui = player.PlayerGui:WaitForChild("MainGui")
local inventoryList = mainGui.RightPanel.Inventory.List

-- wait for inventory to load
task.wait(2)

for _, frame in ipairs(inventoryList:GetChildren()) do
    if frame.Name == "Bloodfruit" then
        print("Found Bloodfruit frame!")
        local btn = frame:FindFirstChild("ImageButton")
        if btn then
            print("Found ImageButton!")
            -- hook all signals
            btn.InputBegan:Connect(function(input)
                print("InputBegan:", input.UserInputType)
            end)
            btn.TouchTap:Connect(function()
                print("TouchTap fired!")
            end)
            btn.Activated:Connect(function()
                print("Activated fired!")
            end)
            btn.MouseButton1Click:Connect(function()
                print("MouseButton1Click fired!")
            end)
            print("All hooks set! Now tap the Bloodfruit in your inventory!")
        else
            print("No ImageButton found in Bloodfruit frame!")
        end
    end
end

print("Done scanning inventory!")