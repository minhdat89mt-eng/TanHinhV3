-- SCRIPT TÀNG HÌNH GỘP (ALL-IN-ONE)
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local active = false

-- Hàm quét và ẩn tất cả bộ phận
local function SetInvisibility(char, state)
    local trans = state and 1 or 0
    for _, v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") or v:IsA("Decal") then
            if v.Name ~= "HumanoidRootPart" then
                v.Transparency = trans
            end
        end
    end
end

-- TẠO GIAO DIỆN (GUI)
local sg = Instance.new("ScreenGui", game.CoreGui)
local btn = Instance.new("TextButton", sg)
btn.Size = UDim2.new(0, 150, 0, 50)
btn.Position = UDim2.new(0.5, -75, 0.8, 0)
btn.Text = "TÀNG HÌNH: TẮT"
btn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
btn.TextColor3 = Color3.new(1, 1, 1)

-- XỬ LÝ KHI BẤM NÚT
btn.MouseButton1Click:Connect(function()
    active = not active
    if active then
        btn.Text = "TÀNG HÌNH: BẬT"
        btn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
        SetInvisibility(Character, true)
    else
        btn.Text = "TÀNG HÌNH: TẮT"
        btn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        SetInvisibility(Character, false)
    end
end)

-- VÒNG LẶP ĐẢM BẢO TÀNG HÌNH (Chống bị game tự động hiện hình)
game:GetService("RunService").RenderStepped:Connect(function()
    if active and Character then
        SetInvisibility(Character, true)
    end
end)

-- Tự động nhận diện khi nhân vật hồi sinh (Reset)
Player.CharacterAdded:Connect(function(newChar)
    Character = newChar
end)
