-- Configuration / Pengaturan
local lockButton = script.Parent
local baseFolder = lockButton.Parent

local door = baseFolder:WaitForChild("BaseDoor")
local statusLight = baseFolder:WaitForChild("StatusLight")

local isLocked = false
local cooldown = false
local COOLDOWN_TIME = 3 -- Cooldown dalam detik

-- Fungsi untuk Mengubah Status Lock
local function toggleLock()
	if cooldown then return end
	cooldown = true
	
	isLocked = not isLocked
	
	if isLocked then
		-- Status: TERKUNCI
		door.CanCollide = true
		door.Transparency = 0.3
		door.BrickColor = BrickColor.new("Really red")
		statusLight.BrickColor = BrickColor.new("Really red")
		print("Base Locked!")
	else
		-- Status: TERBUKA
		door.CanCollide = false
		door.Transparency = 0.8
		door.BrickColor = BrickColor.new("Really blue")
		statusLight.BrickColor = BrickColor.new("Lime green")
		print("Base Unlocked!")
	end
	
	task.wait(COOLDOWN_TIME)
	cooldown = false
end

-- Event Listener saat tombol disentuh
lockButton.Touched:Connect(function(hit)
	local character = hit.Parent
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	
	-- Memastikan hanya Player yang bisa menekan tombol
	if humanoid then
		toggleLock()
	end
end)

