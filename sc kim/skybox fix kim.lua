-- [[ KONFIGURASI ]] --
local ANIM_ID_CALC = (4096^3 * 1024) + (999^2 * 516158) + (37^4 * 43) - (123^3 * 7) + (8888 * 9) - 314159 - 66^4 - 47471589
local TIME_POSITION = 1678 * 0.00000323
local ANIM_SPEED = 0 -- Set ke 0 untuk freeze pose, atau 1 untuk animasi normal

local player = game.Players.LocalPlayer

-- Fungsi utama untuk menerapkan pose
local function applyCustomPose(character)
    local humanoid = character:WaitForChild("Humanoid")
    local animator = humanoid:WaitForChild("Animator") -- Menggunakan Animator (Standar Baru)

    -- 1. Hentikan semua animasi yang sedang berjalan
    for _, track in pairs(animator:GetPlayingAnimationTracks()) do
        track:Stop()
    end

    -- 2. Nonaktifkan script Animate bawaan agar tidak bentrok
    local animateScript = character:FindFirstChild("Animate")
    if animateScript then
        animateScript.Disabled = true -- Lebih aman daripada :Destroy()
    end

    -- 3. Buat dan jalankan animasi baru
    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://" .. ANIM_ID_CALC

    local track = animator:LoadAnimation(anim)
    track:Play()
    track:AdjustSpeed(ANIM_SPEED)
    track.TimePosition = TIME_POSITION
    
    print("Custom Pose Applied Successfully!")
end

-- Jalankan saat pertama kali load
if player.Character then
    applyCustomPose(player.Character)
end

-- Jalankan otomatis setiap kali karakter respawn
player.CharacterAdded:Connect(function(char)
    applyCustomPose(char)
end)