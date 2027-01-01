local env = (getgenv and getgenv()) or shared or _G
if env._starlight and env._starlight.destroy then
	pcall(env._starlight.destroy, env._starlight)
end

local StarlightUI = {}
StarlightUI.__index = StarlightUI

local rgb = Color3.fromRGB

local icons = {
	crosshair = "rbxassetid://10709818534",
	zap = "rbxassetid://10747383470",
	eye = "rbxassetid://10723346959",
	user = "rbxassetid://10747373176",
	globe = "rbxassetid://10723404337",
	cpu = "rbxassetid://10709813383",
	sparkles = "rbxassetid://10734966248",
	settings = "rbxassetid://10734950309",
	search = "rbxassetid://10734943674",
	chevronDown = "rbxassetid://10709790948",
	arrowDownRight = "rbxassetid://10709767750",
	check = "rbxassetid://10709790644",
	x = "rbxassetid://10747384394",
	star = "rbxassetid://10734966248",
}

local presets = {
	["Sync Monochrome"] = rgb(255, 255, 255),
	["Starlight Ice"] = rgb(125, 211, 252),
	["Midnight Violet"] = rgb(192, 132, 252),
	["Crimson Dark"] = rgb(251, 113, 133),
	["Emerald Glass"] = rgb(52, 211, 153),
}

local swatches = {
	rgb(255, 255, 255),
	rgb(125, 211, 252),
	rgb(165, 180, 252),
	rgb(192, 132, 252),
	rgb(251, 113, 133),
	rgb(251, 191, 36),
	rgb(52, 211, 153),
	rgb(56, 189, 248),
}

local sizePresets = {
	{ label = "Compact (85%)", short = "85%", scale = 0.85, width = 920, height = 560 },
	{ label = "Standard (100%)", short = "100%", scale = 1.00, width = 920, height = 560 },
	{ label = "Large (108%)", short = "108%", scale = 1.08, width = 920, height = 560 },
	{ label = "Wide (100%)", short = "Wide", scale = 1.00, width = 1080, height = 650 },
}

local EVASION_MODES = {
	"Random", "Circle", "Spiral", "Figure8", "Helix", "Star", "Triangle", "Square",
	"Pentagon", "Hexagon", "Octagon", "Diamond", "Cross", "Zigzag", "Wave", "Sine",
	"Lemniscate", "Rose", "Butterfly", "Cardioid", "Epicycloid", "Hypocycloid", "Astroid",
}

local VOID_BURST_PATTERNS = {
	"Spiral", "Figure8", "Star", "Butterfly", "Square", "Diamond", "Circle", "Triangle",
	"Hexagon", "Octagon", "Cross", "Zigzag", "Wave", "Lemniscate", "Rose", "Helix3D",
	"Vortex", "Galaxy", "Tornado3D", "Nova",
}

local VOID_MORE_PATTERNS = {
	"random", "spiral", "wave", "bounce", "chaos", "cross", "helix", "strobe",
	"rhombus", "infinity", "flower", "butterfly", "tornado", "heart", "star", "vortex",
}

local COSMETIC_CATALOG = {
	skins = {
		{ id = "sk_akey_47", name = "AKEY-47", weapon = "Assault Rifle", rarity = "Mythical", source = "Legendary Key Bundle" },
		{ id = "sk_aug_rifle", name = "Augmented Rifle", weapon = "Assault Rifle", rarity = "Legendary", source = "Skin Case 2" },
		{ id = "sk_drum_gun", name = "Drum Gun", weapon = "Assault Rifle", rarity = "Legendary", source = "Skin Case 3" },
		{ id = "sk_gothic_rifle", name = "Gothic Rifle", weapon = "Assault Rifle", rarity = "Legendary", source = "Gothic Bundle" },
		{ id = "sk_ak_47", name = "AK-47", weapon = "Assault Rifle", rarity = "Rare", source = "Skin Case 1" },
		{ id = "sk_keyper", name = "Keyper", weapon = "Sniper", rarity = "Mythical", source = "Legendary Key Bundle" },
		{ id = "sk_crystal_sniper", name = "Crystal Sniper", weapon = "Sniper", rarity = "Mythical", source = "Crystal Bundle" },
		{ id = "sk_event_horizon", name = "Event Horizon", weapon = "Sniper", rarity = "Legendary", source = "Skin Case 3" },
		{ id = "sk_hyper_sniper", name = "Hyper Sniper", weapon = "Sniper", rarity = "Legendary", source = "Skin Case 2" },
		{ id = "sk_pixel_sniper", name = "Pixel Sniper", weapon = "Sniper", rarity = "Legendary", source = "Skin Case 1" },
		{ id = "sk_keylisong", name = "Keylisong", weapon = "Knife", rarity = "Mythical", source = "Legendary Key Bundle" },
		{ id = "sk_keyrambit", name = "Keyrambit", weapon = "Knife", rarity = "Mythical", source = "Legendary Key Bundle" },
		{ id = "sk_karambit", name = "Karambit", weapon = "Knife", rarity = "Legendary", source = "Skin Case 2" },
		{ id = "sk_crystal_scythe", name = "Crystal Scythe", weapon = "Scythe", rarity = "Mythical", source = "Festive Bundle" },
		{ id = "sk_keythe", name = "Keythe", weapon = "Scythe", rarity = "Mythical", source = "Legendary Key Bundle" },
		{ id = "sk_scythe_death", name = "Scythe of Death", weapon = "Scythe", rarity = "Legendary", source = "Skin Case 1" },
		{ id = "sk_keyvolver", name = "Keyvolver", weapon = "Revolver", rarity = "Mythical", source = "Ultra Key Bundle" },
		{ id = "sk_deagle", name = "Desert Eagle", weapon = "Revolver", rarity = "Rare", source = "Skin Case 1" },
		{ id = "sk_arch_katana", name = "Arch Katana", weapon = "Katana", rarity = "Mythical", source = "Top 200 Ranked" },
		{ id = "sk_keytana", name = "Keytana", weapon = "Katana", rarity = "Mythical", source = "Legendary Key Bundle" },
		{ id = "sk_riptide_katana", name = "Riptide Katana", weapon = "Katana", rarity = "Mythical", source = "Pearl Bundle" },
		{ id = "sk_shotkey", name = "Shotkey", weapon = "Shotgun", rarity = "Mythical", source = "Legendary Key Bundle" },
		{ id = "sk_hyper_shotgun", name = "Hyper Shotgun", weapon = "Shotgun", rarity = "Legendary", source = "Skin Case 2" },
		{ id = "sk_keyst_rifle", name = "Keyst Rifle", weapon = "Burst Rifle", rarity = "Mythical", source = "Legendary Key Bundle" },
	},
	wraps = {
		{ id = "wr_dark_matter", name = "Dark Matter", rarity = "Mythical", source = "Weapon Contracts" },
		{ id = "wr_celestial", name = "Celestial", rarity = "Mythical", source = "Prize Wheel" },
		{ id = "wr_borealis", name = "Borealis", rarity = "Mythical", source = "Season Pass" },
		{ id = "wr_solar", name = "Solar", rarity = "Mythical", source = "Wrap Box 1" },
		{ id = "wr_neon_lights", name = "Neon Lights", rarity = "Mythical", source = "Wrap Box 3" },
		{ id = "wr_polaris", name = "Polaris", rarity = "Mythical", source = "Festive Flash" },
		{ id = "wr_diamond", name = "Diamond", rarity = "Rare", source = "Weapon Contracts" },
		{ id = "wr_gold", name = "Gold", rarity = "Rare", source = "Weapon Contracts" },
		{ id = "wr_nebula", name = "Nebula", rarity = "Rare", source = "Exogun Bundle" },
		{ id = "wr_obsidian", name = "Obsidian", rarity = "Rare", source = "Wrap Box" },
		{ id = "wr_chrome", name = "Chrome", rarity = "Rare", source = "Wrap Box" },
		{ id = "wr_iridescent", name = "Iridescent", rarity = "Rare", source = "Wrap Box" },
	},
	charms = {
		{ id = "ch_chibi_ar", name = "Chibi Assault Rifle", rarity = "Legendary", source = "AR Contract" },
		{ id = "ch_chibi_sniper", name = "Chibi Sniper", rarity = "Legendary", source = "Sniper Contract" },
		{ id = "ch_chibi_knife", name = "Chibi Knife", rarity = "Legendary", source = "Knife Contract" },
		{ id = "ch_chibi_scythe", name = "Chibi Scythe", rarity = "Legendary", source = "Scythe Contract" },
		{ id = "ch_ban_hammer", name = "Mini Ban Hammer", rarity = "Legendary", source = "Classic Bundle" },
		{ id = "ch_alien_head", name = "Alien Head", rarity = "Legendary", source = "Exogun Bundle" },
		{ id = "ch_disco_ball", name = "Mini Disco Ball", rarity = "Legendary", source = "Standard Bundle" },
		{ id = "ch_clover", name = "Four-Leaf Clover", rarity = "Legendary", source = "Lucky Bundle" },
		{ id = "ch_ez", name = "EZ", rarity = "Legendary", source = "Pixel Bundle" },
		{ id = "ch_black_cat", name = "Black Cat", rarity = "Legendary", source = "Haunted Chest" },
	},
	finishers = {
		{ id = "fn_acid_splash", name = "Acid Splash", rarity = "Legendary", source = "Shop" },
		{ id = "fn_balloons", name = "Balloons", rarity = "Legendary", source = "Finisher Pack" },
		{ id = "fn_bang", name = "BANG!", rarity = "Legendary", source = "Season 3 Contraband" },
		{ id = "fn_beacon", name = "Beacon", rarity = "Legendary", source = "Energy Bundle" },
		{ id = "fn_bat", name = "Become Bat", rarity = "Legendary", source = "Bat Bundle" },
		{ id = "fn_bonk", name = "BONK!", rarity = "Legendary", source = "Finisher Pack" },
		{ id = "fn_boogie", name = "Boogie", rarity = "Legendary", source = "Standard Bundle" },
		{ id = "fn_ascend", name = "Ascend", rarity = "Rare", source = "Finisher Pack 2" },
		{ id = "fn_collapse", name = "Collapse", rarity = "Rare", source = "Finisher Pack" },
	},
}

local pal = {
	windowBg = rgb(13, 14, 19),
	sidebarBg = rgb(9, 10, 14),
	footerBg = rgb(8, 9, 13),
	canvasBg = rgb(11, 12, 17),
	cardBg = rgb(20, 22, 30),
	cardHover = rgb(26, 28, 38),
	surfaceBg = rgb(28, 31, 42),
	overlayBg = rgb(15, 16, 22),
	toggleOff = rgb(35, 38, 48),
	knobOff = rgb(154, 160, 173),
	accentInk = rgb(14, 16, 21),
	textPrimary = rgb(245, 246, 248),
	textSecondary = rgb(141, 147, 161),
	textMuted = rgb(93, 99, 112),
	border = rgb(255, 255, 255),
	emerald = rgb(52, 211, 153),
	amber = rgb(251, 191, 36),
	rose = rgb(244, 63, 94),
	sky = rgb(56, 189, 248),
}

-- services
local cref = cloneref or function(inst) return inst end
local plrs = cref(game:GetService("Players"))
local TS = cref(game:GetService("TweenService"))
local UIS = cref(game:GetService("UserInputService"))
local RS = cref(game:GetService("RunService"))
local HS = cref(game:GetService("HttpService"))
local SS = cref(game:GetService("SoundService"))
local cg = cref(game:GetService("CoreGui"))
local RepStorage = cref(game:GetService("ReplicatedStorage"))

local lp = plrs.LocalPlayer
local isMobile = UIS.TouchEnabled

local railW = isMobile and 46 or 68
local railOpenW = 204
local topH = isMobile and 38 or 54
local botH = isMobile and 0 or 36
local tabH = isMobile and 28 or 38
local tabGap = isMobile and 2 or 4

local tSpring = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local tFast = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local tEase = TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local tSnap = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

-- helpers
local function uiParent()
	if gethui then
		local ok, hui = pcall(gethui)
		if ok and hui then
			return hui
		end
	end
	local ok = pcall(function()
		return cg.Name
	end)
	if ok then
		return cg
	end
	return lp and lp:WaitForChild("PlayerGui")
end

local function mk(className, props, children)
	local inst = Instance.new(className)
	if props then
		for k, v in pairs(props) do
			inst[k] = v
		end
	end
	if children then
		for _, child in ipairs(children) do
			child.Parent = inst
		end
	end
	return inst
end

local function tw(inst, info, goals)
	local t = TS:Create(inst, info, goals)
	t:Play()
	return t
end

local function corner(parent, radius)
	return mk("UICorner", {
		CornerRadius = UDim.new(0, radius),
		Parent = parent,
	})
end

local function outline(parent, color, transparency, thickness)
	return mk("UIStroke", {
		Color = color or pal.border,
		Transparency = transparency or 0.91,
		Thickness = thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = parent,
	})
end

local function padding(parent, top, right, bottom, left)
	return mk("UIPadding", {
		PaddingTop = UDim.new(0, top or 0),
		PaddingRight = UDim.new(0, right or top or 0),
		PaddingBottom = UDim.new(0, bottom or top or 0),
		PaddingLeft = UDim.new(0, left or right or top or 0),
		Parent = parent,
	})
end

local function newIcon(parent, iconName, sizePx, color, zIndex)
	return mk("ImageLabel", {
		Name = "Icon_" .. tostring(iconName),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(sizePx or 16, sizePx or 16),
		BackgroundTransparency = 1,
		Image = icons[iconName] or icons.star,
		ImageColor3 = color or pal.textSecondary,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = zIndex or 3,
		Parent = parent,
	})
end

local logoB64 = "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"

local function b64dec(data)
	local nativeDecode = (crypt and crypt.base64decode) or base64_decode or (syn and syn.crypt and syn.crypt.base64 and syn.crypt.base64.decode)
	if type(nativeDecode) == "function" then
		local ok, decoded = pcall(nativeDecode, data)
		if ok and type(decoded) == "string" and #decoded > 0 then
			return decoded
		end
	end
	local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	data = string.gsub(data, "[^" .. b .. "=]", "")
	return (string.gsub(string.gsub(data, ".", function(x)
		if x == "=" then
			return ""
		end
		local r, f = "", (string.find(b, x) - 1)
		for i = 6, 1, -1 do
			r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
		end
		return r
	end), "%d%d%d?%d?%d?%d?%d?%d?", function(x)
		if #x ~= 8 then
			return ""
		end
		local c = 0
		for i = 1, 8 do
			c = c + (string.sub(x, i, i) == "1" and 2 ^ (8 - i) or 0)
		end
		return string.char(c)
	end))
end

local logoAsset = icons.star
do
	local getAsset = getcustomasset or getsynasset
	if type(writefile) == "function" and type(getAsset) == "function" then
		local fileName = "starlight_hub_logo_v2.png"
		local okWrite = pcall(function()
			local raw = b64dec(logoB64)
			if type(raw) == "string" and #raw > 100 then
				writefile(fileName, raw)
			end
		end)
		if okWrite then
			local okAsset, assetUrl = pcall(getAsset, fileName)
			if okAsset and type(assetUrl) == "string" and #assetUrl > 0 then
				logoAsset = assetUrl
			end
		end
	end
end

local function newLogo(parent, sizePx, accentColor, zIndex)
	local wrap = mk("Frame", {
		Name = "StarlightLogo",
		Size = UDim2.fromOffset(sizePx, sizePx),
		BackgroundTransparency = 1,
		ZIndex = zIndex or 4,
		Parent = parent,
	})

	local halo = mk("Frame", {
		Name = "Halo",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(math.floor(sizePx * 1.15), math.floor(sizePx * 1.15)),
		BackgroundColor3 = accentColor or rgb(255, 255, 255),
		BackgroundTransparency = 0.9,
		ZIndex = zIndex or 4,
		Parent = wrap,
	})
	corner(halo, 99)

	local starImg = mk("ImageLabel", {
		Name = "StarImage",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = logoAsset,
		ImageColor3 = rgb(255, 255, 255),
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = (zIndex or 4) + 1,
		Parent = wrap,
	})

	return wrap, starImg, halo
end

local function toHex(c)
	return string.format(
		"#%02X%02X%02X",
		math.clamp(math.floor(c.R * 255 + 0.5), 0, 255),
		math.clamp(math.floor(c.G * 255 + 0.5), 0, 255),
		math.clamp(math.floor(c.B * 255 + 0.5), 0, 255)
	)
end

local function fromHex(hex)
	local clean = tostring(hex or ""):gsub("#", ""):gsub("%s+", "")
	if #clean ~= 6 then
		return nil
	end
	local r = tonumber(clean:sub(1, 2), 16)
	local g = tonumber(clean:sub(3, 4), 16)
	local b = tonumber(clean:sub(5, 6), 16)
	if not (r and g and b) then
		return nil
	end
	return rgb(r, g, b)
end

local function fmtNum(val, step)
	if step and step < 1 then
		local decimals = math.max(1, math.ceil(-math.log10(step)))
		return string.format("%." .. tostring(decimals) .. "f", val)
	end
	return tostring(math.floor(val + 0.5))
end

local function keyStr(input)
	if typeof(input) == "EnumItem" then
		if input == Enum.UserInputType.MouseButton2 then
			return "RMB"
		elseif input == Enum.UserInputType.MouseButton3 then
			return "MMB"
		end
		local name = input.Name
		if name == "RightShift" then return "RShift" end
		if name == "LeftShift" then return "LShift" end
		if name == "RightControl" then return "RCtrl" end
		if name == "LeftControl" then return "LCtrl" end
		if name == "LeftAlt" then return "Alt" end
		if name == "RightAlt" then return "RAlt" end
		return name
	end
	return tostring(input or "None")
end

local function setLine(frame, x1, y1, x2, y2, thickness, color, transparency)
	local dx = x2 - x1
	local dy = y2 - y1
	local len = math.sqrt(dx * dx + dy * dy)
	frame.Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5)
	frame.Size = UDim2.fromOffset(math.max(len, 1), thickness or 2)
	frame.Rotation = math.deg(math.atan2(dy, dx))
	if color then
		frame.BackgroundColor3 = color
	end
	if transparency ~= nil then
		frame.BackgroundTransparency = transparency
	end
end

local Window = {}
Window.__index = Window

local Tab = {}
Tab.__index = Tab

local Subtab = {}
Subtab.__index = Subtab

local Section = {}
Section.__index = Section

function StarlightUI.new(config)
	config = config or {}
	local self = setmetatable({}, Window)

	self.title = config.title or "Starlight Hub"
	self.shortTitle = config.shortTitle or "Starlight"
	self.version = config.version or "v1"
	self.profileName = config.profileName or "Default"
	self.toggleKey = config.toggleKey or Enum.KeyCode.RightShift
	self.accent = config.accent or presets["Sync Monochrome"]
	self.windowOpacity = config.opacity or 0.86
	self.notificationsEnabled = true
	self.sfxEnabled = true
	self.visible = true
	self.hudEditMode = false
	self.sidebarExpanded = false
	self.sizeIndex = 2

	self.state = {}
	self.controlApi = {}
	self.defaults = {}
	self.savedProfiles = { Default = {} }
	self.equippedCosmetics = {
		skin = "sk_akey_47",
		wrap = "wr_dark_matter",
		charm = "ch_chibi_ar",
		finisher = "fn_acid_splash",
	}
	self.skinChoices = { All = { Skin = nil, Wrap = nil, InvertedWrap = false, Charm = nil, Finisher = nil } }
	self.curvePoints = {
		{ x = 0.0, y = 0.92 },
		{ x = 0.2, y = 0.72 },
		{ x = 0.4, y = 0.48 },
		{ x = 0.6, y = 0.28 },
		{ x = 0.8, y = 0.14 },
		{ x = 1.0, y = 0.05 },
	}

	self.connections = {}
	self.tabs = {}
	self.activeTab = nil
	self.activeSubtab = nil
	self.accentBindings = {}
	self.logoHalos = {}
	self.controlsRegistry = {}
	self.keybindRegistry = {}
	self.activeToggles = {}
	self.listeningBind = nil
	self.activePortalClose = nil
	self.hudElements = {}
	self.widgetUpdaters = {}

	self:_buildGui()
	self:_bindGlobalInput()
	self:_startAnimationLoop()
	self:_playBootSplash(config.skipBoot)

	env._starlight = self
	return self
end

function Window:_track(conn)
	table.insert(self.connections, conn)
	return conn
end

function Window:_bindAccent(fn)
	table.insert(self.accentBindings, fn)
	fn(self.accent)
end

function Window:playSfx(kind)
	if not self.sfxEnabled then
		return
	end
	pcall(function()
		local snd = Instance.new("Sound")
		snd.SoundId = "rbxassetid://6895079853"
		snd.Volume = kind == "toggle" and 0.18 or 0.12
		snd.PlaybackSpeed = kind == "toggle" and 1.15 or (kind == "tab" and 0.95 or 1.05)
		snd.Parent = SS
		snd:Play()
		snd.Ended:Once(function()
			snd:Destroy()
		end)
	end)
end

function Window:_updateActiveCount()
	local count = 0
	for _, enabled in pairs(self.activeToggles) do
		if enabled then
			count = count + 1
		end
	end
	if self.activeCountLabel then
		self.activeCountLabel.Text = tostring(count) .. " active"
	end
end

function Window:_refreshWidgets()
	for _, fn in pairs(self.widgetUpdaters) do
		pcall(fn)
	end
end

function Window:_refreshKeybindsHud()
	if not self.kbHudList then
		return
	end
	for _, child in ipairs(self.kbHudList:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end

	local activeCount = 0
	for _, entry in ipairs(self.keybindRegistry) do
		local keyName = entry.getKey()
		local isOn = entry.isActive and entry.isActive() or false
		if keyName and keyName ~= "None" and isOn then
			activeCount = activeCount + 1
			local pill = mk("Frame", {
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 0, 20),
				BackgroundColor3 = pal.surfaceBg,
				BackgroundTransparency = 0.25,
				Parent = self.kbHudList,
			}, {
				mk("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 5),
				}),
				mk("TextLabel", {
					AutomaticSize = Enum.AutomaticSize.X,
					Size = UDim2.new(0, 0, 1, 0),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamMedium,
					Text = entry.label,
					TextColor3 = pal.textPrimary,
					TextSize = 11,
				}),
			})
			local keyBadge = mk("TextLabel", {
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 0, 16),
				BackgroundColor3 = self.accent,
				BackgroundTransparency = 0.1,
				Font = Enum.Font.Code,
				Text = " " .. keyName .. " ",
				TextColor3 = pal.accentInk,
				TextSize = 10,
				Parent = pill,
			})
			corner(keyBadge, 4)
			corner(pill, 5)
			padding(pill, 0, 6, 0, 6)
		end
	end

	self.kbCountLabel.Text = tostring(activeCount)
end

function Window:_closePortals()
	if self.activePortalClose then
		local fn = self.activePortalClose
		self.activePortalClose = nil
		fn()
	end
end

function Window:_makeDraggable(handle, target, onDoubleClick, onlyWhenEditMode)
	local dragging = false
	local dragStart = nil
	local startPos = nil
	local lastClick = 0

	self:_track(handle.InputBegan:Connect(function(input)
		if onlyWhenEditMode and not self.hudEditMode then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local now = os.clock()
			if onDoubleClick and (now - lastClick) < 0.28 then
				lastClick = 0
				onDoubleClick()
				return
			end
			lastClick = now
			dragging = true
			dragStart = input.Position
			startPos = target.Position
			self:_closePortals()
		end
	end))

	self:_track(UIS.InputChanged:Connect(function(input)
		if not dragging then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local delta = input.Position - dragStart
			target.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end))

	self:_track(UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
end

function Window:_startAnimationLoop()
	local frameCount = 0
	local lastFpsTick = os.clock()
	local t0 = os.clock()

	self:_track(RS.RenderStepped:Connect(function(dt)
		if self.visible then
			if not UIS.MouseIconEnabled then
				UIS.MouseIconEnabled = true
			end
			if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
				UIS.MouseBehavior = Enum.MouseBehavior.Default
			end
		end
		local now = os.clock()
		local elapsed = now - t0

		frameCount = frameCount + 1
		if now - lastFpsTick >= 0.45 then
			local fps = math.floor(frameCount / (now - lastFpsTick) + 0.5)
			if self.wmFpsLabel then
				self.wmFpsLabel.Text = tostring(fps) .. " fps"
			end
			frameCount = 0
			lastFpsTick = now
		end

		local bloom = 0.8 + 0.1 * math.sin(elapsed * 2.2)
		for _, halo in ipairs(self.logoHalos) do
			if halo and halo.Parent then
				halo.BackgroundTransparency = bloom
			end
		end

		if self.espBobUpdater then
			self.espBobUpdater(elapsed)
		end
		if self.crosshairSpinUpdater then
			self.crosshairSpinUpdater(dt)
		end
		if self.patternAnimUpdater then
			self.patternAnimUpdater(dt)
		end

		if self.screenFovRing and self.screenFovRing.Visible then
			local m = UIS:GetMouseLocation()
			self.screenFovRing.Position = UDim2.fromOffset(m.X, m.Y)
		end
	end))
end

function Window:_buildGui()
	self.gui = mk("ScreenGui", {
		Name = "StarlightHubV1",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		Parent = uiParent(),
	})

	self.screenFovRing = mk("Frame", {
		Name = "ScreenFovRing",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(240, 240),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 5,
		Parent = self.gui,
	})
	corner(self.screenFovRing, 999)
	self.screenFovStroke = outline(self.screenFovRing, rgb(255, 255, 255), 0.35, 1.5)

	self.screenCrosshair = mk("Frame", {
		Name = "ScreenCrosshair",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(80, 80),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 6,
		Parent = self.gui,
	})

	self.portalLayer = mk("Frame", {
		Name = "PortalLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 60,
		Parent = self.gui,
	})

	self.portalDismiss = mk("TextButton", {
		Name = "PortalDismiss",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		Visible = false,
		ZIndex = 59,
		Parent = self.portalLayer,
	})
	self:_track(self.portalDismiss.MouseButton1Click:Connect(function()
		self:_closePortals()
	end))

	self:_buildHudOverlays()
	self:_buildMainWindow()
	self:_buildSearchModal()
	self:_buildConfigModal()
	self:_buildToastContainer()
	if UIS.TouchEnabled then
		self:_track(self.gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			if self.mainFrame and self.windowScale then
				local w, h, sc = self:_getWindowMetrics(self.sizeIndex)
				self.mainFrame.Size = UDim2.fromOffset(w, h)
				if self.visible then
					self.windowScale.Scale = sc
				end
			end
		end))
	end
end

-- hud
function Window:_buildHudOverlays()

	self.hudEditBanner = mk("Frame", {
		Name = "HudEditBanner",
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 48),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 36),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.12,
		Visible = false,
		ZIndex = 55,
		Parent = self.gui,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 10),
		}),
	})
	corner(self.hudEditBanner, 18)
	outline(self.hudEditBanner, pal.border, 0.78, 1)
	padding(self.hudEditBanner, 0, 14, 0, 14)

	local editDot = mk("Frame", {
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = pal.amber,
		Parent = self.hudEditBanner,
	})
	corner(editDot, 99)

	mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = "Drag the Starlight button or HUD bars to reposition",
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		Parent = self.hudEditBanner,
	})

	local saveHudBtn = mk("TextButton", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 24),
		BackgroundColor3 = self.accent,
		Font = Enum.Font.GothamBold,
		Text = "Save Positions",
		TextColor3 = pal.accentInk,
		TextSize = 11,
		AutoButtonColor = false,
		Parent = self.hudEditBanner,
	})
	corner(saveHudBtn, 12)
	padding(saveHudBtn, 0, 12, 0, 12)
	self:_bindAccent(function(c)
		saveHudBtn.BackgroundColor3 = c
	end)
	self:_track(saveHudBtn.MouseButton1Click:Connect(function()
		self:playSfx("click")
		self:setHudEditMode(false)
		self:notify("HUD Layout", "Positions saved")
	end))

	local resetHudBtn = mk("TextButton", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 24),
		BackgroundColor3 = pal.surfaceBg,
		Font = Enum.Font.GothamMedium,
		Text = "Reset",
		TextColor3 = pal.textPrimary,
		TextSize = 11,
		AutoButtonColor = false,
		Parent = self.hudEditBanner,
	})
	corner(resetHudBtn, 12)
	padding(resetHudBtn, 0, 10, 0, 10)
	self:_track(resetHudBtn.MouseButton1Click:Connect(function()
		self:playSfx("click")
		for _, item in ipairs(self.hudElements) do
			tw(item.frame, tSpring, { Position = item.defaultPos })
		end
		self:notify("HUD Layout", "Reset to default positions")
	end))

	local wmDefault = UDim2.new(0, 14, 0, isMobile and 54 or 12)
	self.watermarkHud = mk("Frame", {
		Name = "WatermarkHud",
		Position = wmDefault,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 30),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.16,
		Visible = not isMobile,
		ZIndex = 30,
		Parent = self.gui,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
		}),
	})
	corner(self.watermarkHud, 8)
	local wmStroke = outline(self.watermarkHud, pal.border, 0.88, 1)
	padding(self.watermarkHud, 0, 11, 0, 10)

	local _, _, wmHalo = newLogo(self.watermarkHud, 18, self.accent, 31)
	table.insert(self.logoHalos, wmHalo)
	self:_bindAccent(function(c)
		wmHalo.BackgroundColor3 = c
	end)

	mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = self.title,
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		Parent = self.watermarkHud,
	})

	local wmVer = mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 18),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.9,
		Font = Enum.Font.Code,
		Text = " " .. self.version .. " ",
		TextColor3 = pal.textSecondary,
		TextSize = 10,
		Parent = self.watermarkHud,
	})
	corner(wmVer, 4)

	mk("TextLabel", {
		Size = UDim2.fromOffset(6, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "|",
		TextColor3 = pal.textMuted,
		TextSize = 12,
		Parent = self.watermarkHud,
	})

	self.wmFpsLabel = mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = "60 fps",
		TextColor3 = pal.textSecondary,
		TextSize = 11,
		Parent = self.watermarkHud,
	})

	mk("TextLabel", {
		Size = UDim2.fromOffset(6, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "|",
		TextColor3 = pal.textMuted,
		TextSize = 12,
		Parent = self.watermarkHud,
	})

	self.wmProfileLabel = mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = self.profileName,
		TextColor3 = pal.textMuted,
		TextSize = 11,
		Parent = self.watermarkHud,
	})

	local kbDefault = UDim2.new(1, -14, 0, isMobile and 54 or 12)
	self.keybindsHud = mk("Frame", {
		Name = "KeybindsHud",
		AnchorPoint = Vector2.new(1, 0),
		Position = kbDefault,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 30),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.16,
		Visible = not isMobile,
		ZIndex = 30,
		Parent = self.gui,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 7),
		}),
	})
	corner(self.keybindsHud, 8)
	local kbStroke = outline(self.keybindsHud, pal.border, 0.88, 1)
	padding(self.keybindsHud, 0, 10, 0, 10)

	mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = "BINDS",
		TextColor3 = pal.textMuted,
		TextSize = 10,
		Parent = self.keybindsHud,
	})

	self.kbCountLabel = mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 18, 0, 18),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.9,
		Font = Enum.Font.Code,
		Text = "0",
		TextColor3 = pal.textPrimary,
		TextSize = 10,
		Parent = self.keybindsHud,
	})
	corner(self.kbCountLabel, 4)

	self.kbHudList = mk("Frame", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Parent = self.keybindsHud,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
		}),
	})

	local targetDefault = UDim2.new(0.5, 0, 1, -18)
	self.targetHud = mk("Frame", {
		Name = "TargetHud",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = targetDefault,
		Size = UDim2.fromOffset(256, 54),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.16,
		Visible = false,
		ZIndex = 30,
		Parent = self.gui,
	})
	corner(self.targetHud, 12)
	local targetStroke = outline(self.targetHud, pal.border, 0.88, 1)
	padding(self.targetHud, 9, 12, 9, 10)

	local targetAvatar = mk("Frame", {
		Size = UDim2.fromOffset(36, 36),
		BackgroundColor3 = pal.surfaceBg,
		Parent = self.targetHud,
	})
	corner(targetAvatar, 8)
	outline(targetAvatar, pal.border, 0.85, 1)
	local tLogo = newLogo(targetAvatar, 22, self.accent, 31)
	tLogo.AnchorPoint = Vector2.new(0.5, 0.5)
	tLogo.Position = UDim2.fromScale(0.5, 0.5)

	local targetInfo = mk("Frame", {
		Position = UDim2.fromOffset(46, 0),
		Size = UDim2.new(1, -46, 1, 0),
		BackgroundTransparency = 1,
		Parent = self.targetHud,
	})

	self.targetNameLabel = mk("TextLabel", {
		Size = UDim2.new(0.68, 0, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = "RivalPlayer_01",
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = targetInfo,
	})

	self.targetHpLabel = mk("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0.32, 0, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = "84 HP",
		TextColor3 = pal.emerald,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = targetInfo,
	})

	local hpTrack = mk("Frame", {
		Position = UDim2.fromOffset(0, 24),
		Size = UDim2.new(1, 0, 0, 6),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.88,
		Parent = targetInfo,
	})
	corner(hpTrack, 99)

	self.targetHpFill = mk("Frame", {
		Size = UDim2.fromScale(0.84, 1),
		BackgroundColor3 = self.accent,
		Parent = hpTrack,
	})
	corner(self.targetHpFill, 99)
	self:_bindAccent(function(c)
		self.targetHpFill.BackgroundColor3 = c
	end)

	local floatDefault = isMobile and UDim2.new(0, 12, 0.5, 0) or UDim2.new(1, -22, 1, -22)
	self.floatingBtn = mk("TextButton", {
		Name = "FloatingToggleBtn",
		AnchorPoint = isMobile and Vector2.new(0, 0.5) or Vector2.new(1, 1),
		Position = floatDefault,
		Size = UDim2.fromOffset(isMobile and 42 or 48, isMobile and 42 or 48),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.14,
		Text = "",
		AutoButtonColor = false,
		Visible = UIS.TouchEnabled,
		ZIndex = 45,
		Parent = self.gui,
	})
	corner(self.floatingBtn, 99)
	local floatStroke = outline(self.floatingBtn, pal.border, 0.78, 1.2)
	local fLogo, _, fHalo = newLogo(self.floatingBtn, isMobile and 24 or 28, self.accent, 46)
	fLogo.AnchorPoint = Vector2.new(0.5, 0.5)
	fLogo.Position = UDim2.fromScale(0.5, 0.5)
	table.insert(self.logoHalos, fHalo)
	self:_bindAccent(function(c)
		fHalo.BackgroundColor3 = c
	end)

	local floatScale = mk("UIScale", { Scale = 1, Parent = self.floatingBtn })
	if not isMobile then
		self:_track(self.floatingBtn.MouseEnter:Connect(function()
			tw(floatScale, tFast, { Scale = 1.09 })
		end))
		self:_track(self.floatingBtn.MouseLeave:Connect(function()
			tw(floatScale, tFast, { Scale = 1 })
		end))
	end

	-- tap to toggle, drag anytime to move
	do
		local fDrag, fMoved, fStart, fStartPos = false, false, nil, nil
		self:_track(self.floatingBtn.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				fDrag = true
				fMoved = false
				fStart = input.Position
				fStartPos = self.floatingBtn.Position
			end
		end))
		self:_track(UIS.InputChanged:Connect(function(input)
			if not fDrag then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local delta = input.Position - fStart
				if delta.Magnitude >= 8 then
					fMoved = true
					self.floatingBtn.Position = UDim2.new(
						fStartPos.X.Scale, fStartPos.X.Offset + delta.X,
						fStartPos.Y.Scale, fStartPos.Y.Offset + delta.Y
					)
				end
			end
		end))
		self:_track(UIS.InputEnded:Connect(function(input)
			if fDrag and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				fDrag = false
				if not fMoved and not self.hudEditMode then
					self:playSfx("click")
					tw(floatScale, tSnap, { Scale = 0.9 })
					task.delay(0.1, function()
						tw(floatScale, tFast, { Scale = 1 })
					end)
					self:toggle()
				end
			end
		end))
	end

	self.hudElements = {
		{ frame = self.watermarkHud, stroke = wmStroke, defaultPos = wmDefault },
		{ frame = self.keybindsHud, stroke = kbStroke, defaultPos = kbDefault },
		{ frame = self.targetHud, stroke = targetStroke, defaultPos = targetDefault },
		{ frame = self.floatingBtn, stroke = floatStroke, defaultPos = floatDefault },
	}
	for i = 1, 3 do
		self:_makeDraggable(self.hudElements[i].frame, self.hudElements[i].frame, nil, true)
	end
end

-- main window
function Window:_buildMainWindow()
	local initW, initH = self:_getWindowMetrics(self.sizeIndex)

	self.mainFrame = mk("Frame", {
		Name = "MainWindow",
		Active = true,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = isMobile and UDim2.new(0.5, 0, 0.54, 0) or UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(initW, initH),
		BackgroundColor3 = pal.windowBg,
		BackgroundTransparency = 1 - self.windowOpacity,
		ClipsDescendants = true,
		Visible = false,
		ZIndex = 10,
		Parent = self.gui,
	})
	corner(self.mainFrame, 16)
	self.mainStroke = outline(self.mainFrame, pal.border, 0.91, 1)

	self.windowScale = mk("UIScale", {
		Scale = 0.88,
		Parent = self.mainFrame,
	})

	self.cursorModal = mk("TextButton", {
		Name = "CursorModal",
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 1,
		Text = "",
		Active = false,
		Modal = true,
		Visible = true,
		Parent = self.mainFrame,
	})

	mk("TextButton", {
		Name = "TouchSink",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		Selectable = false,
		ZIndex = 1,
		Parent = self.mainFrame,
	})

	local topGlow = mk("Frame", {
		Name = "TopSheen",
		Position = UDim2.fromOffset(16, 0),
		Size = UDim2.new(1, -32, 0, 1),
		BackgroundColor3 = self.accent,
		BackgroundTransparency = 0.72,
		BorderSizePixel = 0,
		ZIndex = 16,
		Parent = self.mainFrame,
	})
	mk("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Parent = topGlow,
	})
	self:_bindAccent(function(c)
		topGlow.BackgroundColor3 = c
	end)

	self.sidebar = mk("Frame", {
		Name = "Sidebar",
		Active = true,
		Size = UDim2.new(0, railW, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 14,
		Parent = self.mainFrame,
	})
	self.sidebarBg = mk("Frame", {
		Name = "SidebarBg",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 16, 1, 0),
		BackgroundColor3 = pal.sidebarBg,
		BackgroundTransparency = 0.22,
		BorderSizePixel = 0,
		ZIndex = 0,
		Parent = self.sidebar,
	})
	corner(self.sidebarBg, 16)
	mk("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 1, 1, 0),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.92,
		BorderSizePixel = 0,
		Parent = self.sidebar,
	})

	self.brandHeader = mk("Frame", {
		Name = "BrandHeader",
		Size = UDim2.new(1, 0, 0, isMobile and 40 or 62),
		BackgroundTransparency = 1,
		Parent = self.sidebar,
	})
	mk("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 10, 1, 0),
		Size = UDim2.new(1, -20, 0, 1),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.93,
		BorderSizePixel = 0,
		Parent = self.brandHeader,
	})

	local bSize = isMobile and 24 or 36
	self.brandLogoWrap, self.brandLogoImg, self.brandLogoHalo = newLogo(self.brandHeader, bSize, self.accent, 15)
	self.brandLogoWrap.Position = UDim2.fromOffset(math.floor((railW - bSize) * 0.5), isMobile and 8 or 13)
	table.insert(self.logoHalos, self.brandLogoHalo)
	self:_bindAccent(function(c)
		self.brandLogoHalo.BackgroundColor3 = c
	end)
	self.brandLogoScale = mk("UIScale", { Scale = 1, Parent = self.brandLogoWrap })

	self.brandNameLabel = mk("TextLabel", {
		Position = UDim2.fromOffset(62, 14),
		Size = UDim2.new(0, 130, 0, 19),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = self.shortTitle,
		TextColor3 = pal.textPrimary,
		TextTransparency = 1,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self.brandHeader,
	})
	self.brandVerLabel = mk("TextLabel", {
		Position = UDim2.fromOffset(62, 34),
		Size = UDim2.new(0, 130, 0, 14),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = string.upper(self.version),
		TextColor3 = pal.textMuted,
		TextTransparency = 1,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self.brandHeader,
	})

	self.navScroll = mk("ScrollingFrame", {
		Name = "NavScroll",
		Active = true,
		Position = UDim2.fromOffset(0, isMobile and 44 or 70),
		Size = UDim2.new(1, 0, 1, isMobile and -48 or -128),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = isMobile and 0 or 2,
		ScrollBarImageColor3 = pal.border,
		ScrollBarImageTransparency = 0.84,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Parent = self.sidebar,
	})
	local navPadX = isMobile and 6 or 11
	local navInner = mk("Frame", {
		Name = "NavInner",
		Position = UDim2.fromOffset(navPadX, 2),
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, -(navPadX * 2), 0, 0),
		BackgroundTransparency = 1,
		Parent = self.navScroll,
	})
	padding(navInner, 0, 0, 6, 0)

	self.navActiveIndicator = mk("Frame", {
		Name = "ActiveIndicator",
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 0, tabH),
		BackgroundColor3 = self.accent,
		ZIndex = 1,
		Visible = false,
		Parent = navInner,
	})
	corner(self.navActiveIndicator, isMobile and 8 or 10)
	self:_bindAccent(function(c)
		self.navActiveIndicator.BackgroundColor3 = c
	end)

	self.navList = mk("Frame", {
		Name = "NavList",
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = navInner,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, tabGap),
		}),
	})

	self.sidebarFooter = mk("Frame", {
		Name = "SidebarFooter",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 54),
		BackgroundTransparency = 1,
		Visible = not isMobile,
		Parent = self.sidebar,
	})
	mk("Frame", {
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -24, 0, 1),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.93,
		BorderSizePixel = 0,
		Parent = self.sidebarFooter,
	})

	local footerAvatar = mk("Frame", {
		Position = UDim2.fromOffset(math.floor((railW - 32) * 0.5), 12),
		Size = UDim2.fromOffset(32, 32),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.92,
		Parent = self.sidebarFooter,
	})
	corner(footerAvatar, 99)
	outline(footerAvatar, pal.border, 0.85, 1)
	local faLogo = newLogo(footerAvatar, 20, self.accent, 15)
	faLogo.AnchorPoint = Vector2.new(0.5, 0.5)
	faLogo.Position = UDim2.fromScale(0.5, 0.5)

	self.footerNameLabel = mk("TextLabel", {
		Position = UDim2.fromOffset(60, 12),
		Size = UDim2.new(0, 110, 0, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = self.shortTitle,
		TextColor3 = pal.textPrimary,
		TextTransparency = 1,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self.sidebarFooter,
	})

	self.footerSubLabel = mk("TextLabel", {
		Position = UDim2.fromOffset(60, 28),
		Size = UDim2.new(0, 110, 0, 14),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "Lifetime • " .. self.version,
		TextColor3 = pal.textMuted,
		TextTransparency = 1,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self.sidebarFooter,
	})

	self.footerStatusDot = mk("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = pal.emerald,
		BackgroundTransparency = 1,
		Parent = self.sidebarFooter,
	})
	corner(self.footerStatusDot, 99)

	if not isMobile then
		self:_track(self.sidebar.MouseEnter:Connect(function()
			self:_setSidebarExpanded(true)
		end))
		self:_track(self.sidebar.MouseLeave:Connect(function()
			self:_setSidebarExpanded(false)
		end))
	end

	self.rightPanel = mk("Frame", {
		Name = "RightPanel",
		Active = true,
		Position = UDim2.fromOffset(railW, 0),
		Size = UDim2.new(1, -railW, 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 12,
		Parent = self.mainFrame,
	})

	self.header = mk("Frame", {
		Name = "Header",
		Active = true,
		Size = UDim2.new(1, 0, 0, topH),
		BackgroundTransparency = 1,
		ZIndex = 13,
		Parent = self.rightPanel,
	})
	mk("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.92,
		BorderSizePixel = 0,
		Parent = self.header,
	})

	self.subtabStrip = mk("ScrollingFrame", {
		Name = "SubtabStrip",
		Active = true,
		Position = UDim2.fromOffset(isMobile and 10 or 16, 0),
		Size = UDim2.new(1, isMobile and -84 or -140, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.X,
		AutomaticCanvasSize = Enum.AutomaticSize.X,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Parent = self.header,
	})

	self.subtabList = mk("Frame", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Parent = self.subtabStrip,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 3),
		}),
	})

	self.subtabIndicator = mk("Frame", {
		Name = "SubtabIndicator",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.fromOffset(48, 3),
		BackgroundColor3 = self.accent,
		Visible = false,
		ZIndex = 5,
		Parent = self.subtabStrip,
	})
	corner(self.subtabIndicator, 3)
	self:_bindAccent(function(c)
		self.subtabIndicator.BackgroundColor3 = c
	end)

	local headerRight = mk("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 30),
		BackgroundTransparency = 1,
		Parent = self.header,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
		}),
	})

	self.activeCountLabel = mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = "0 active",
		TextColor3 = pal.textMuted,
		TextSize = 11,
		Visible = not isMobile,
		Parent = headerRight,
	})

	local searchBtn = mk("TextButton", {
		Size = UDim2.fromOffset(28, 28),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.96,
		Text = "",
		AutoButtonColor = false,
		Parent = headerRight,
	})
	corner(searchBtn, 7)
	local searchIcon = newIcon(searchBtn, "search", 15, pal.textSecondary, 14)
	self:_track(searchBtn.MouseEnter:Connect(function()
		tw(searchBtn, tSnap, { BackgroundTransparency = 0.9 })
		tw(searchIcon, tSnap, { ImageColor3 = pal.textPrimary })
	end))
	self:_track(searchBtn.MouseLeave:Connect(function()
		tw(searchBtn, tSnap, { BackgroundTransparency = 0.96 })
		tw(searchIcon, tSnap, { ImageColor3 = pal.textSecondary })
	end))
	self:_track(searchBtn.MouseButton1Click:Connect(function()
		self:playSfx("click")
		self:openSearch()
	end))

	if isMobile then
		local closeWinBtn = mk("TextButton", {
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.94,
			Text = "",
			AutoButtonColor = false,
			Parent = headerRight,
		})
		corner(closeWinBtn, 7)
		newIcon(closeWinBtn, "x", 14, pal.textSecondary, 14)
		self:_track(closeWinBtn.MouseButton1Click:Connect(function()
			self:playSfx("click")
			self:toggle(false)
		end))
	end

	self.contentHost = mk("Frame", {
		Name = "ContentHost",
		Active = true,
		Position = UDim2.fromOffset(0, topH),
		Size = UDim2.new(1, 0, 1, -(topH + botH)),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = self.rightPanel,
	})

	self.footer = mk("Frame", {
		Name = "Footer",
		Active = true,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, botH),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Visible = not isMobile,
		Parent = self.rightPanel,
	})
	local footerBg = mk("Frame", {
		Name = "FooterBg",
		Position = UDim2.fromOffset(-16, -16),
		Size = UDim2.new(1, 16, 1, 16),
		BackgroundColor3 = pal.footerBg,
		BackgroundTransparency = 0.45,
		BorderSizePixel = 0,
		ZIndex = 0,
		Parent = self.footer,
	})
	corner(footerBg, 16)
	mk("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.94,
		BorderSizePixel = 0,
		Parent = self.footer,
	})

	mk("TextLabel", {
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(0.55, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = self.title .. " " .. self.version .. "  •  Drag logo or header to move",
		TextColor3 = pal.textMuted,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self.footer,
	})

	local footerRight = mk("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -6, 0.5, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 26),
		BackgroundTransparency = 1,
		Parent = self.footer,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 5),
		}),
	})

	local resizeGrip = mk("TextButton", {
		Size = UDim2.fromOffset(24, 24),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.94,
		Text = "",
		AutoButtonColor = false,
		Parent = footerRight,
	})
	corner(resizeGrip, 6)
	local gripStroke = outline(resizeGrip, pal.border, 0.88, 1)
	local gripIcon = newIcon(resizeGrip, "arrowDownRight", 13, pal.textSecondary, 14)

	self.sizeBtn = mk("TextButton", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 24),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.94,
		Text = "",
		AutoButtonColor = false,
		Parent = footerRight,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 5),
		}),
	})
	corner(self.sizeBtn, 6)
	outline(self.sizeBtn, pal.border, 0.9, 1)
	padding(self.sizeBtn, 0, 8, 0, 9)

	self.sizeLabel = mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = "100%",
		TextColor3 = pal.textPrimary,
		TextSize = 11,
		Parent = self.sizeBtn,
	})
	local sizeChevWrap = mk("Frame", {
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		Parent = self.sizeBtn,
	})
	local sizeChev = newIcon(sizeChevWrap, "chevronDown", 11, pal.textSecondary, 14)

	self:_track(self.sizeBtn.MouseButton1Click:Connect(function()
		self:playSfx("click")
		local labels = {}
		for _, s in ipairs(sizePresets) do
			table.insert(labels, s.label)
		end
		tw(sizeChev, tFast, { Rotation = 180 })
		self:_openDropdownPortal(self.sizeBtn, labels, sizePresets[self.sizeIndex].label, function(chosen)
			tw(sizeChev, tFast, { Rotation = 0 })
			for idx, s in ipairs(sizePresets) do
				if s.label == chosen then
					self:setSizePreset(idx)
					break
				end
			end
		end)
		local origClose = self.activePortalClose
		self.activePortalClose = function()
			tw(sizeChev, tFast, { Rotation = 0 })
			if origClose then
				origClose()
			end
		end
	end))

	local resizing = false
	local resizeStart = nil
	local startW, startH = 0, 0
	self:_track(resizeGrip.MouseEnter:Connect(function()
		tw(gripStroke, tSnap, { Color = self.accent, Transparency = 0.25 })
		tw(gripIcon, tSnap, { ImageColor3 = pal.textPrimary })
	end))
	self:_track(resizeGrip.MouseLeave:Connect(function()
		if not resizing then
			tw(gripStroke, tSnap, { Color = pal.border, Transparency = 0.88 })
			tw(gripIcon, tSnap, { ImageColor3 = pal.textSecondary })
		end
	end))
	self:_track(resizeGrip.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			resizing = true
			resizeStart = input.Position
			startW = self.mainFrame.Size.X.Offset
			startH = self.mainFrame.Size.Y.Offset
		end
	end))
	self:_track(UIS.InputChanged:Connect(function(input)
		if not resizing then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local delta = input.Position - resizeStart
			local w = math.clamp(startW + delta.X, 680, 1200)
			local h = math.clamp(startH + delta.Y, 440, 760)
			self.mainFrame.Size = UDim2.fromOffset(w, h)
		end
	end))
	self:_track(UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			resizing = false
		end
	end))

	local function recenterWindow()
		tw(self.mainFrame, tSpring, { Position = isMobile and UDim2.new(0.5, 0, 0.54, 0) or UDim2.fromScale(0.5, 0.5) })
	end
	if not isMobile then
		self:_makeDraggable(self.header, self.mainFrame, recenterWindow, false)
	end
	self:_makeDraggable(self.brandHeader, self.mainFrame, recenterWindow, false)
	self:_makeDraggable(self.sidebarFooter, self.mainFrame, recenterWindow, false)
end

function Window:_setSidebarExpanded(expanded)
	if isMobile or self.sidebarExpanded == expanded then
		return
	end
	self.sidebarExpanded = expanded
	local targetW = expanded and railOpenW or railW
	local textAlpha = expanded and 0 or 1

	tw(self.sidebar, tSpring, { Size = UDim2.new(0, targetW, 1, 0) })
	tw(self.rightPanel, tSpring, {
		Position = UDim2.fromOffset(targetW, 0),
		Size = UDim2.new(1, -targetW, 1, 0),
	})
	tw(self.brandLogoImg, tFast, { Rotation = expanded and 15 or 0 })
	tw(self.brandLogoScale, tFast, { Scale = expanded and 1.08 or 1 })
	tw(self.brandNameLabel, tSnap, { TextTransparency = textAlpha })
	tw(self.brandVerLabel, tSnap, { TextTransparency = textAlpha })
	tw(self.footerNameLabel, tSnap, { TextTransparency = textAlpha })
	tw(self.footerSubLabel, tSnap, { TextTransparency = textAlpha })
	tw(self.footerStatusDot, tSnap, { BackgroundTransparency = textAlpha })

	for _, tab in ipairs(self.tabs) do
		tw(tab.labelEl, tSnap, { TextTransparency = textAlpha })
	end
end

-- modals
function Window:_buildSearchModal()
	self.searchOverlay = mk("Frame", {
		Name = "SearchModal",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = rgb(0, 0, 0),
		BackgroundTransparency = 0.45,
		Visible = false,
		ZIndex = 70,
		Parent = self.gui,
	})

	local dismissBg = mk("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 70,
		Parent = self.searchOverlay,
	})
	self:_track(dismissBg.MouseButton1Click:Connect(function()
		self:closeSearch()
	end))

	self.searchCard = mk("Frame", {
		Active = true,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, isMobile and 24 or 74),
		Size = isMobile and UDim2.new(0.86, 0, 0.78, 0) or UDim2.fromOffset(500, 350),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.04,
		ClipsDescendants = true,
		ZIndex = 72,
		Parent = self.searchOverlay,
	})
	corner(self.searchCard, 12)
	outline(self.searchCard, pal.border, 0.84, 1)
	self.searchScale = mk("UIScale", { Scale = 0.94, Parent = self.searchCard })

	local topRow = mk("Frame", {
		Size = UDim2.new(1, 0, 0, 44),
		BackgroundTransparency = 1,
		ZIndex = 73,
		Parent = self.searchCard,
	})
	mk("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.9,
		BorderSizePixel = 0,
		Parent = topRow,
	})

	local sIconWrap = mk("Frame", {
		Position = UDim2.fromOffset(14, 12),
		Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1,
		Parent = topRow,
	})
	newIcon(sIconWrap, "search", 15, pal.textMuted, 74)

	self.searchInput = mk("TextBox", {
		Position = UDim2.fromOffset(42, 0),
		Size = UDim2.new(1, -100, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		PlaceholderText = "Search any feature, skin, or HvH Helper control...",
		PlaceholderColor3 = pal.textMuted,
		Text = "",
		TextColor3 = pal.textPrimary,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ZIndex = 74,
		Parent = topRow,
	})

	local escBtn = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(36, 22),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.9,
		Font = Enum.Font.Code,
		Text = "ESC",
		TextColor3 = pal.textSecondary,
		TextSize = 10,
		AutoButtonColor = false,
		ZIndex = 74,
		Parent = topRow,
	})
	corner(escBtn, 5)
	self:_track(escBtn.MouseButton1Click:Connect(function()
		self:closeSearch()
	end))

	self.searchResults = mk("ScrollingFrame", {
		Position = UDim2.fromOffset(0, 44),
		Size = UDim2.new(1, 0, 1, -44),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = pal.border,
		ScrollBarImageTransparency = 0.82,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ZIndex = 73,
		Parent = self.searchCard,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 4),
		}),
	})
	padding(self.searchResults, 8, 8, 8, 8)

	self:_track(self.searchInput:GetPropertyChangedSignal("Text"):Connect(function()
		self:_renderSearchResults(self.searchInput.Text)
	end))
end

function Window:_renderSearchResults(query)
	for _, child in ipairs(self.searchResults:GetChildren()) do
		if child:IsA("TextButton") or child:IsA("TextLabel") then
			child:Destroy()
		end
	end

	local q = string.lower(query or "")
	local shown = 0
	for _, item in ipairs(self.controlsRegistry) do
		local hay = string.lower(item.label .. " " .. (item.desc or "") .. " " .. item.tab.label .. " " .. item.subtab.label)
		if q == "" or string.find(hay, q, 1, true) then
			shown = shown + 1
			if shown > 35 then
				break
			end
			local row = mk("TextButton", {
				Size = UDim2.new(1, 0, 0, 38),
				BackgroundColor3 = pal.border,
				BackgroundTransparency = 0.96,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 74,
				Parent = self.searchResults,
			})
			corner(row, 8)
			padding(row, 0, 10, 0, 10)

			mk("TextLabel", {
				Size = UDim2.new(0.62, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				Text = item.label,
				TextColor3 = pal.textPrimary,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				ZIndex = 75,
				Parent = row,
			})

			mk("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.fromScale(1, 0),
				Size = UDim2.new(0.38, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.Code,
				Text = item.tab.label .. " / " .. item.subtab.label,
				TextColor3 = pal.textMuted,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Right,
				ZIndex = 75,
				Parent = row,
			})

			row.MouseEnter:Connect(function()
				tw(row, tSnap, { BackgroundTransparency = 0.9 })
			end)
			row.MouseLeave:Connect(function()
				tw(row, tSnap, { BackgroundTransparency = 0.96 })
			end)
			row.MouseButton1Click:Connect(function()
				self:playSfx("tab")
				self:selectTab(item.tab)
				item.tab:selectSubtab(item.subtab)
				self:closeSearch()
			end)
		end
	end

	if shown == 0 then
		mk("TextLabel", {
			Size = UDim2.new(1, 0, 0, 48),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = "No matching controls found",
			TextColor3 = pal.textMuted,
			TextSize = 12,
			ZIndex = 74,
			Parent = self.searchResults,
		})
	end
end

function Window:openSearch()
	self:_closePortals()
	self.searchOverlay.Visible = true
	self.searchInput.Text = ""
	self.searchScale.Scale = 0.94
	tw(self.searchScale, tFast, { Scale = 1 })
	self:_renderSearchResults("")
	self.searchInput:CaptureFocus()
end

function Window:closeSearch()
	self.searchInput:ReleaseFocus()
	self.searchOverlay.Visible = false
end

function Window:_buildConfigModal()
	self.configOverlay = mk("Frame", {
		Name = "ConfigModal",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = rgb(0, 0, 0),
		BackgroundTransparency = 0.45,
		Visible = false,
		ZIndex = 75,
		Parent = self.gui,
	})

	local dismiss = mk("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 75,
		Parent = self.configOverlay,
	})
	self:_track(dismiss.MouseButton1Click:Connect(function()
		self.configOverlay.Visible = false
	end))

	self.configCard = mk("Frame", {
		Active = true,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = isMobile and UDim2.new(0.86, 0, 0.78, 0) or UDim2.fromOffset(440, 290),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.04,
		ZIndex = 77,
		Parent = self.configOverlay,
	})
	corner(self.configCard, 12)
	outline(self.configCard, pal.border, 0.84, 1)
	padding(self.configCard, 14, 14, 14, 14)
	self.configScale = mk("UIScale", { Scale = 0.94, Parent = self.configCard })

	self.configTitleLbl = mk("TextLabel", {
		Size = UDim2.new(1, -30, 0, 22),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = "Export Config JSON",
		TextColor3 = pal.textPrimary,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 78,
		Parent = self.configCard,
	})

	local closeBtn = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.fromOffset(24, 24),
		BackgroundTransparency = 1,
		Text = "",
		ZIndex = 78,
		Parent = self.configCard,
	})
	newIcon(closeBtn, "x", 15, pal.textSecondary, 79)
	self:_track(closeBtn.MouseButton1Click:Connect(function()
		self.configOverlay.Visible = false
	end))

	local boxWrap = mk("ScrollingFrame", {
		Position = UDim2.fromOffset(0, 32),
		Size = UDim2.new(1, 0, 1, -78),
		BackgroundColor3 = pal.canvasBg,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ZIndex = 78,
		Parent = self.configCard,
	})
	corner(boxWrap, 8)
	outline(boxWrap, pal.border, 0.9, 1)
	padding(boxWrap, 8, 8, 8, 8)

	self.configTextBox = mk("TextBox", {
		Size = UDim2.new(1, 0, 0, 165),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		MultiLine = true,
		TextWrapped = true,
		ClearTextOnFocus = false,
		Text = "",
		TextColor3 = pal.textPrimary,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 79,
		Parent = boxWrap,
	})

	local btnRow = mk("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.fromScale(1, 1),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 32),
		BackgroundTransparency = 1,
		ZIndex = 78,
		Parent = self.configCard,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
		}),
	})

	self.configCopyBtn = mk("TextButton", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 30),
		BackgroundColor3 = pal.surfaceBg,
		Font = Enum.Font.GothamMedium,
		Text = "Copy",
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		AutoButtonColor = false,
		ZIndex = 79,
		Parent = btnRow,
	})
	corner(self.configCopyBtn, 8)
	padding(self.configCopyBtn, 0, 14, 0, 14)
	self:_track(self.configCopyBtn.MouseButton1Click:Connect(function()
		self:playSfx("click")
		if setclipboard then
			pcall(setclipboard, self.configTextBox.Text)
			self:notify("Config Copied", "JSON copied to clipboard")
		else
			self:notify("Copy Ready", "Select and copy the JSON text")
		end
	end))

	self.configApplyBtn = mk("TextButton", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 30),
		BackgroundColor3 = self.accent,
		Font = Enum.Font.GothamBold,
		Text = "Apply Config",
		TextColor3 = pal.accentInk,
		TextSize = 12,
		AutoButtonColor = false,
		Visible = false,
		ZIndex = 79,
		Parent = btnRow,
	})
	corner(self.configApplyBtn, 8)
	padding(self.configApplyBtn, 0, 14, 0, 14)
	self:_bindAccent(function(c)
		self.configApplyBtn.BackgroundColor3 = c
	end)
	self:_track(self.configApplyBtn.MouseButton1Click:Connect(function()
		self:playSfx("click")
		local ok, data = pcall(HS.JSONDecode, HS, self.configTextBox.Text)
		if ok and type(data) == "table" then
			self:applySnapshot(data)
			self.configOverlay.Visible = false
			self:notify("Config Imported", "Applied settings from JSON")
		else
			self:notify("Import Failed", "Invalid JSON format")
		end
	end))
end

function Window:openConfigModal(mode)
	self:_closePortals()
	self.configOverlay.Visible = true
	self.configScale.Scale = 0.94
	tw(self.configScale, tFast, { Scale = 1 })

	if mode == "export" then
		self.configTitleLbl.Text = "Export Config JSON"
		self.configApplyBtn.Visible = false
		local ok, encoded = pcall(HS.JSONEncode, HS, self:captureSnapshot())
		self.configTextBox.Text = ok and encoded or "{}"
	else
		self.configTitleLbl.Text = "Import Config JSON"
		self.configApplyBtn.Visible = true
		self.configTextBox.Text = ""
		self.configTextBox:CaptureFocus()
	end
end

function Window:captureSnapshot()
	local snap = {
		profile = self.profileName,
		accent = toHex(self.accent),
		opacity = math.floor(self.windowOpacity * 100 + 0.5),
		state = {},
		cosmetics = {},
	}
	for k, v in pairs(self.state) do
		if typeof(v) == "Color3" then
			snap.state[k] = toHex(v)
		elseif type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
			snap.state[k] = v
		end
	end
	for k, v in pairs(self.equippedCosmetics) do
		snap.cosmetics[k] = v
	end
	return snap
end

function Window:applySnapshot(snap)
	if type(snap) ~= "table" then
		return
	end
	if snap.accent then
		local col = fromHex(snap.accent)
		if col then
			self:setAccent(col)
		end
	end
	if type(snap.opacity) == "number" then
		self:setOpacity(snap.opacity)
	end
	if type(snap.state) == "table" then
		for id, val in pairs(snap.state) do
			local api = self.controlApi[id]
			if api and api.set then
				if type(val) == "string" and val:sub(1, 1) == "#" and #val == 7 then
					local c = fromHex(val)
					if c then
						api.set(c, false)
					end
				else
					api.set(val, false)
				end
			end
		end
	end
	if type(snap.cosmetics) == "table" then
		for k, v in pairs(snap.cosmetics) do
			self.equippedCosmetics[k] = v
		end
	end
	self:_refreshWidgets()
end

function Window:resetAllSettings()
	for id, def in pairs(self.defaults) do
		local api = self.controlApi[id]
		if api and api.set then
			api.set(def, false)
		end
	end
	self:setTheme("Sync Monochrome")
	self:setOpacity(86)
	self:setSizePreset(2)
	self:_refreshWidgets()
	self:notify("Settings Reset", "Restored all defaults")
end

function Window:_buildToastContainer()
	self.toastContainer = mk("Frame", {
		Name = "ToastContainer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 16, 1, -16),
		Size = UDim2.fromOffset(300, 320),
		BackgroundTransparency = 1,
		ZIndex = 85,
		Parent = self.gui,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			Padding = UDim.new(0, 8),
		}),
	})
end

function Window:_playBootSplash(skipBoot)
	if skipBoot then
		self.mainFrame.Visible = true
		self.windowScale.Scale = self:_getTargetScale()
		self:_syncCursor(true)
		return
	end

	local splash = mk("TextButton", {
		Name = "BootSplash",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = rgb(0, 0, 0),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		ZIndex = 100,
		Parent = self.gui,
	})

	local starSize = isMobile and 78 or 104
	local textW = isMobile and 172 or 230
	local gap = isMobile and 14 or 18
	local totalW = starSize + gap + textW
	local boxH = isMobile and 96 or 124

	local stage = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(totalW, boxH),
		BackgroundTransparency = 1,
		ZIndex = 101,
		Parent = splash,
	})
	local stageScale = mk("UIScale", { Scale = 1, Parent = stage })

	-- Star starts above the top of the screen, centered horizontally
	local logoWrap, logoImg, logoHalo = newLogo(stage, starSize, rgb(255, 255, 255), 103)
	logoWrap.AnchorPoint = Vector2.new(0.5, 0.5)
	logoWrap.Position = UDim2.new(0.5, 0, 0, -420)
	logoImg.ImageTransparency = 0
	logoImg.Rotation = -14
	logoHalo.BackgroundColor3 = rgb(255, 255, 255)
	logoHalo.BackgroundTransparency = 0.72

	-- Clipped container to the right of the star's final spot so text slides out cleanly
	local textClip = mk("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, starSize + gap, 0.5, 0),
		Size = UDim2.fromOffset(textW, boxH),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 102,
		Parent = stage,
	})

	local textGroup = mk("Frame", {
		Position = UDim2.fromOffset(-textW, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 102,
		Parent = textClip,
	})

	local fontSz = isMobile and 28 or 38
	local lineH = isMobile and 30 or 40
	local topPad = math.floor((boxH - (lineH * 2)) * 0.5)

	local line1 = mk("TextLabel", {
		Position = UDim2.fromOffset(0, topPad),
		Size = UDim2.new(1, 0, 0, lineH),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBlack,
		Text = "STARLIGHT",
		TextColor3 = rgb(255, 255, 255),
		TextTransparency = 1,
		TextSize = fontSz,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 102,
		Parent = textGroup,
	})

	local line2 = mk("TextLabel", {
		Position = UDim2.fromOffset(0, topPad + lineH),
		Size = UDim2.new(1, 0, 0, lineH),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBlack,
		Text = "HUB",
		TextColor3 = rgb(255, 255, 255),
		TextTransparency = 1,
		TextSize = fontSz,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 102,
		Parent = textGroup,
	})

	local finished = false
	local function finishBoot()
		if finished then
			return
		end
		finished = true
		tw(splash, tEase, { BackgroundTransparency = 1 })
		tw(stageScale, tEase, { Scale = 1.04 })
		tw(logoImg, tEase, { ImageTransparency = 1 })
		tw(logoHalo, tEase, { BackgroundTransparency = 1 })
		tw(line1, tEase, { TextTransparency = 1 })
		tw(line2, tEase, { TextTransparency = 1 })

		task.delay(0.22, function()
			self.mainFrame.Visible = true
			local targetScale = self:_getTargetScale()
			self.windowScale.Scale = targetScale * 0.88
			tw(self.windowScale, tSpring, { Scale = targetScale })
		end)

		task.delay(0.45, function()
			if splash and splash.Parent then
				splash:Destroy()
			end
		end)
	end

	self:_track(splash.MouseButton1Click:Connect(finishBoot))

	-- 1. Darken background slightly & drop star from top into center
	tw(splash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.38 })
	tw(logoWrap, TweenInfo.new(0.85, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.fromScale(0.5, 0.5) })
	tw(logoImg, TweenInfo.new(0.85, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Rotation = 0 })

	-- 2. Slide star left & reveal "STARLIGHT / HUB" from behind it
	task.delay(1.15, function()
		if finished or not splash.Parent then return end
		tw(logoWrap, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.new(0, starSize * 0.5, 0.5, 0),
		})
		tw(textGroup, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Position = UDim2.fromOffset(0, 0),
		})
		tw(line1, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 })
		tw(line2, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 })
	end)

	-- 3. Hold briefly, then fade out and open main UI
	task.delay(3.15, finishBoot)
end

function Window:_bindGlobalInput()
	self:_track(UIS.InputBegan:Connect(function(input, gameProcessed)
		if self.listeningBind then
			if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
				local bind = self.listeningBind
				self.listeningBind = nil
				if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
					bind.finish(nil)
				else
					local keyVal = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType
					bind.finish(keyVal)
				end
				return
			end
		end

		if input.KeyCode == Enum.KeyCode.Escape then
			if self.searchOverlay.Visible then
				self:closeSearch()
				return
			end
			if self.configOverlay.Visible then
				self.configOverlay.Visible = false
				return
			end
		end

		if gameProcessed then
			return
		end

		if input.KeyCode == Enum.KeyCode.K and (UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl)) then
			if self.visible then
				self:openSearch()
			end
			return
		end

		if self.toggleKey and input.KeyCode == self.toggleKey then
			self:toggle()
			return
		end

		for _, entry in ipairs(self.keybindRegistry) do
			if entry.keyItem and entry.onTrigger then
				if input.KeyCode == entry.keyItem or input.UserInputType == entry.keyItem then
					entry.onTrigger()
				end
			end
		end
	end))
end

function Window:toggle(forceState)
	if forceState ~= nil then
		self.visible = forceState
	else
		self.visible = not self.visible
	end
	self:_closePortals()
	if not self.visible then
		self:closeSearch()
		self.configOverlay.Visible = false
	end

	local targetScale = self:_getTargetScale()
	if self.visible then
		self:_syncCursor(true)
		self.mainFrame.Visible = true
		self.windowScale.Scale = targetScale * 0.88
		tw(self.windowScale, tSpring, { Scale = targetScale })
		tw(self.mainFrame, tEase, { BackgroundTransparency = 1 - self.windowOpacity })
	else
		self:_syncCursor(false)
		local t = tw(self.windowScale, tSnap, { Scale = targetScale * 0.88 })
		tw(self.mainFrame, tSnap, { BackgroundTransparency = 1 })
		t.Completed:Once(function()
			if not self.visible then
				self.mainFrame.Visible = false
			end
		end)
	end
end

function Window:setAccent(color)
	self.accent = color
	for _, fn in ipairs(self.accentBindings) do
		fn(color)
	end
	self:_refreshKeybindsHud()
	self:_refreshWidgets()
end

function Window:setTheme(presetName)
	local col = presets[presetName]
	if col then
		self:setAccent(col)
	end
end

function Window:_syncCursor(show)
	if self.cursorModal then
		self.cursorModal.Visible = show
	end
	if show then
		if self._cursorSaved == nil then
			self._cursorSaved = {
				icon = UIS.MouseIconEnabled,
				behavior = UIS.MouseBehavior,
			}
		end
		UIS.MouseIconEnabled = true
		UIS.MouseBehavior = Enum.MouseBehavior.Default
	else
		if self._cursorSaved ~= nil then
			UIS.MouseIconEnabled = self._cursorSaved.icon
			UIS.MouseBehavior = self._cursorSaved.behavior
			self._cursorSaved = nil
		end
	end
end

function Window:setOpacity(percent)
	self.windowOpacity = math.clamp(percent / 100, 0.5, 0.98)
	if self.visible then
		self.mainFrame.BackgroundTransparency = 1 - self.windowOpacity
	end
	self.sidebarBg.BackgroundTransparency = math.clamp(1 - self.windowOpacity + 0.08, 0.06, 0.55)
end

function Window:_getWindowMetrics(idx)
	local cfg = sizePresets[idx or self.sizeIndex] or sizePresets[2]
	if not isMobile then
		return cfg.width, cfg.height, cfg.scale
	end
	local cam = workspace.CurrentCamera
	local view = (self.gui and self.gui.AbsoluteSize.X > 100 and self.gui.AbsoluteSize)
		or (cam and cam.ViewportSize)
		or Vector2.new(840, 390)
	local w = math.clamp(math.floor(view.X * 0.76), 460, 620)
	local h = math.clamp(math.floor(view.Y * 0.76), 278, 355)
	return w, h, 1
end

function Window:_getTargetScale(idx)
	local _, _, sc = self:_getWindowMetrics(idx)
	return sc
end

function Window:setSizePreset(idx)
	local cfg = sizePresets[idx] or sizePresets[2]
	self.sizeIndex = idx
	self.sizeLabel.Text = cfg.short
	local w, h, sc = self:_getWindowMetrics(idx)
	tw(self.mainFrame, tEase, { Size = UDim2.fromOffset(w, h) })
	tw(self.windowScale, tSpring, { Scale = sc })
end

function Window:setHudEditMode(enabled)
	self.hudEditMode = enabled
	self.hudEditBanner.Visible = enabled
	for _, item in ipairs(self.hudElements) do
		item.stroke.Color = enabled and self.accent or pal.border
		item.stroke.Transparency = enabled and 0.15 or 0.88
		item.stroke.Thickness = enabled and 1.8 or 1
	end
	if enabled then
		self.floatingBtn.Visible = true
	else
		self.floatingBtn.Visible = UIS.TouchEnabled or (self.state.set_float_btn == true)
	end
end

function Window:notify(title, message)
	if not self.notificationsEnabled then
		return
	end

	local toast = mk("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(-24, 0),
		Parent = self.toastContainer,
	})
	corner(toast, 10)
	local stroke = outline(toast, pal.border, 1, 1)
	padding(toast, 9, 12, 9, 12)

	local dot = mk("Frame", {
		Position = UDim2.fromOffset(0, 4),
		Size = UDim2.fromOffset(7, 7),
		BackgroundColor3 = self.accent,
		Parent = toast,
	})
	corner(dot, 99)

	local textWrap = mk("Frame", {
		Position = UDim2.fromOffset(15, 0),
		Size = UDim2.new(1, -15, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		Parent = toast,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 2),
		}),
	})

	local titleLbl = mk("TextLabel", {
		Size = UDim2.new(1, 0, 0, 15),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = title,
		TextColor3 = pal.textPrimary,
		TextTransparency = 1,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = textWrap,
	})

	local msgLbl = nil
	if message and message ~= "" then
		msgLbl = mk("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = message,
			TextColor3 = pal.textSecondary,
			TextTransparency = 1,
			TextSize = 11,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = textWrap,
		})
	end

	tw(toast, tFast, { BackgroundTransparency = 0.1, Position = UDim2.fromOffset(0, 0) })
	tw(stroke, tSnap, { Transparency = 0.85 })
	tw(titleLbl, tSnap, { TextTransparency = 0 })
	if msgLbl then
		tw(msgLbl, tSnap, { TextTransparency = 0 })
	end

	task.delay(2.4, function()
		if not toast or not toast.Parent then
			return
		end
		tw(toast, tSnap, { BackgroundTransparency = 1, Position = UDim2.fromOffset(-16, 0) })
		tw(stroke, tSnap, { Transparency = 1 })
		tw(titleLbl, tSnap, { TextTransparency = 1 })
		if msgLbl then
			tw(msgLbl, tSnap, { TextTransparency = 1 })
		end
		task.delay(0.2, function()
			if toast and toast.Parent then
				toast:Destroy()
			end
		end)
	end)
end

function Window:_openDropdownPortal(anchorBtn, options, currentVal, onSelect, iconMap)
	self:_closePortals()

	local absPos = anchorBtn.AbsolutePosition
	local absSize = anchorBtn.AbsoluteSize
	local viewSize = self.gui.AbsoluteSize

	local popW = math.max(absSize.X, 170)
	local menuHeight = math.min(#options * 30 + 12, 224)
	local posX = math.clamp(absPos.X, 8, viewSize.X - popW - 8)
	local posY = absPos.Y + absSize.Y + 6
	if posY + menuHeight > viewSize.Y - 8 then
		posY = absPos.Y - menuHeight - 6
	end

	self.portalDismiss.Visible = true
	local popup = mk("Frame", {
		Name = "DropdownPortal",
		Active = true,
		Position = UDim2.fromOffset(posX, posY),
		Size = UDim2.fromOffset(popW, menuHeight),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.04,
		ClipsDescendants = true,
		ZIndex = 65,
		Parent = self.portalLayer,
	})
	corner(popup, 10)
	outline(popup, pal.border, 0.84, 1)
	local scale = mk("UIScale", { Scale = 0.92, Parent = popup })
	tw(scale, tFast, { Scale = 1 })

	local scroll = mk("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = pal.border,
		ScrollBarImageTransparency = 0.8,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		ZIndex = 66,
		Parent = popup,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 2),
		}),
	})
	padding(scroll, 5, 5, 5, 5)

	self.activePortalClose = function()
		self.portalDismiss.Visible = false
		if popup and popup.Parent then
			popup:Destroy()
		end
	end

	for _, opt in ipairs(options) do
		local selected = (opt == currentVal)
		local btn = mk("TextButton", {
			Size = UDim2.new(1, 0, 0, 28),
			BackgroundColor3 = selected and self.accent or pal.border,
			BackgroundTransparency = selected and 0.84 or 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 67,
			Parent = scroll,
		})
		corner(btn, 7)
		padding(btn, 0, 10, 0, 10)

		local optIcon = iconMap and iconMap[opt]
		local textOff = 0
		if type(optIcon) == "string" and optIcon ~= "" then
			textOff = 24
			mk("ImageLabel", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 0, 0.5, 0),
				Size = UDim2.fromOffset(18, 18),
				BackgroundTransparency = 1,
				Image = optIcon,
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 68,
				Parent = btn,
			})
		end

		mk("TextLabel", {
			Position = UDim2.fromOffset(textOff, 0),
			Size = UDim2.new(1, -(20 + textOff), 1, 0),
			BackgroundTransparency = 1,
			Font = selected and Enum.Font.GothamBold or Enum.Font.GothamMedium,
			Text = opt,
			TextColor3 = selected and pal.textPrimary or pal.textSecondary,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 68,
			Parent = btn,
		})

		if selected then
			local chkWrap = mk("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1,
				ZIndex = 68,
				Parent = btn,
			})
			newIcon(chkWrap, "check", 13, self.accent, 69)
		end

		btn.MouseEnter:Connect(function()
			if not selected then
				tw(btn, tSnap, { BackgroundTransparency = 0.92 })
			end
		end)
		btn.MouseLeave:Connect(function()
			if not selected then
				tw(btn, tSnap, { BackgroundTransparency = 1 })
			end
		end)
		btn.MouseButton1Click:Connect(function()
			self:playSfx("click")
			onSelect(opt)
			self:_closePortals()
		end)
	end
end

function Window:_openColorPortal(anchorBtn, initialColor, onChange)
	self:_closePortals()

	local h, s, v = Color3.toHSV(initialColor)
	local absPos = anchorBtn.AbsolutePosition
	local absSize = anchorBtn.AbsoluteSize
	local viewSize = self.gui.AbsoluteSize

	local popW, popH = 232, 248
	local posX = math.clamp(absPos.X + absSize.X - popW, 8, viewSize.X - popW - 8)
	local posY = absPos.Y + absSize.Y + 6
	if posY + popH > viewSize.Y - 8 then
		posY = absPos.Y - popH - 6
	end

	self.portalDismiss.Visible = true
	local popup = mk("Frame", {
		Name = "ColorPickerPortal",
		Active = true,
		Position = UDim2.fromOffset(posX, posY),
		Size = UDim2.fromOffset(popW, popH),
		BackgroundColor3 = pal.overlayBg,
		BackgroundTransparency = 0.04,
		ZIndex = 65,
		Parent = self.portalLayer,
	})
	corner(popup, 12)
	outline(popup, pal.border, 0.84, 1)
	padding(popup, 10, 10, 10, 10)

	local scale = mk("UIScale", { Scale = 0.92, Parent = popup })
	tw(scale, tFast, { Scale = 1 })

	local svBox = mk("Frame", {
		Size = UDim2.new(1, 0, 0, 120),
		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
		ClipsDescendants = true,
		ZIndex = 66,
		Parent = popup,
	})
	corner(svBox, 8)
	outline(svBox, pal.border, 0.84, 1)

	local whiteLayer = mk("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = rgb(255, 255, 255),
		BorderSizePixel = 0,
		ZIndex = 67,
		Parent = svBox,
	})
	mk("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Parent = whiteLayer,
	})

	local blackLayer = mk("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = rgb(0, 0, 0),
		BorderSizePixel = 0,
		ZIndex = 68,
		Parent = svBox,
	})
	mk("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0),
		}),
		Parent = blackLayer,
	})

	local svCursor = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(s, 1 - v),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		ZIndex = 70,
		Parent = svBox,
	})
	corner(svCursor, 99)
	outline(svCursor, rgb(255, 255, 255), 0, 2)

	local hueBar = mk("Frame", {
		Position = UDim2.fromOffset(0, 130),
		Size = UDim2.new(1, 0, 0, 14),
		BackgroundColor3 = rgb(255, 255, 255),
		ZIndex = 66,
		Parent = popup,
	})
	corner(hueBar, 99)
	outline(hueBar, pal.border, 0.85, 1)
	mk("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, rgb(255, 0, 0)),
			ColorSequenceKeypoint.new(0.17, rgb(255, 255, 0)),
			ColorSequenceKeypoint.new(0.33, rgb(0, 255, 0)),
			ColorSequenceKeypoint.new(0.50, rgb(0, 255, 255)),
			ColorSequenceKeypoint.new(0.67, rgb(0, 0, 255)),
			ColorSequenceKeypoint.new(0.83, rgb(255, 0, 255)),
			ColorSequenceKeypoint.new(1.00, rgb(255, 0, 0)),
		}),
		Parent = hueBar,
	})

	local hueCursor = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(h, 0, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = rgb(255, 255, 255),
		ZIndex = 68,
		Parent = hueBar,
	})
	corner(hueCursor, 99)
	outline(hueCursor, rgb(10, 10, 14), 0.2, 2)

	local hexRow = mk("Frame", {
		Position = UDim2.fromOffset(0, 154),
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 1,
		ZIndex = 66,
		Parent = popup,
	})

	local previewSwatch = mk("Frame", {
		Size = UDim2.fromOffset(28, 28),
		BackgroundColor3 = initialColor,
		ZIndex = 67,
		Parent = hexRow,
	})
	corner(previewSwatch, 6)
	outline(previewSwatch, pal.border, 0.78, 1)

	local hexInput = mk("TextBox", {
		Position = UDim2.fromOffset(36, 0),
		Size = UDim2.new(1, -36, 1, 0),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.93,
		Font = Enum.Font.Code,
		Text = toHex(initialColor),
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		ClearTextOnFocus = false,
		ZIndex = 67,
		Parent = hexRow,
	})
	corner(hexInput, 6)
	outline(hexInput, pal.border, 0.88, 1)

	local presetRow = mk("Frame", {
		Position = UDim2.fromOffset(0, 192),
		Size = UDim2.new(1, 0, 0, 24),
		BackgroundTransparency = 1,
		ZIndex = 66,
		Parent = popup,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
		}),
	})

	local function applyColor()
		local c = Color3.fromHSV(h, s, v)
		svBox.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		svCursor.Position = UDim2.fromScale(s, 1 - v)
		hueCursor.Position = UDim2.new(h, 0, 0.5, 0)
		previewSwatch.BackgroundColor3 = c
		hexInput.Text = toHex(c)
		onChange(c)
	end

	for _, sw in ipairs(swatches) do
		local swBtn = mk("TextButton", {
			Size = UDim2.fromOffset(20, 20),
			BackgroundColor3 = sw,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 67,
			Parent = presetRow,
		})
		corner(swBtn, 5)
		outline(swBtn, pal.border, 0.78, 1)
		swBtn.MouseButton1Click:Connect(function()
			self:playSfx("click")
			h, s, v = Color3.toHSV(sw)
			applyColor()
		end)
	end

	hexInput.FocusLost:Connect(function()
		local parsed = fromHex(hexInput.Text)
		if parsed then
			h, s, v = Color3.toHSV(parsed)
			applyColor()
		else
			hexInput.Text = toHex(Color3.fromHSV(h, s, v))
		end
	end)

	local dragMode = nil
	local function updateFromInput(pos)
		if dragMode == "sv" then
			s = math.clamp((pos.X - svBox.AbsolutePosition.X) / math.max(svBox.AbsoluteSize.X, 1), 0, 1)
			v = 1 - math.clamp((pos.Y - svBox.AbsolutePosition.Y) / math.max(svBox.AbsoluteSize.Y, 1), 0, 1)
			applyColor()
		elseif dragMode == "hue" then
			h = math.clamp((pos.X - hueBar.AbsolutePosition.X) / math.max(hueBar.AbsoluteSize.X, 1), 0, 0.999)
			applyColor()
		end
	end

	local svConn = svBox.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragMode = "sv"
			updateFromInput(input.Position)
		end
	end)
	local hueConn = hueBar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragMode = "hue"
			updateFromInput(input.Position)
		end
	end)
	local moveConn = UIS.InputChanged:Connect(function(input)
		if dragMode and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromInput(input.Position)
		end
	end)
	local endConn = UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragMode = nil
		end
	end)

	self.activePortalClose = function()
		self.portalDismiss.Visible = false
		svConn:Disconnect()
		hueConn:Disconnect()
		moveConn:Disconnect()
		endConn:Disconnect()
		if popup and popup.Parent then
			popup:Destroy()
		end
	end
end

function Window:addTab(label, iconName)
	local tab = setmetatable({}, Tab)
	tab.window = self
	tab.label = label
	tab.icon = iconName or "star"
	tab.subtabs = {}
	tab.activeSubtab = nil

	local btn = mk("TextButton", {
		Name = "Tab_" .. label,
		LayoutOrder = #self.tabs + 1,
		Size = UDim2.new(1, 0, 0, tabH),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 2,
		Parent = self.navList,
	})
	corner(btn, isMobile and 8 or 10)

	local iconWrap = mk("Frame", {
		Position = UDim2.fromOffset(0, 0),
		Size = isMobile and UDim2.fromScale(1, 1) or UDim2.fromOffset(46, tabH),
		BackgroundTransparency = 1,
		ZIndex = 3,
		Parent = btn,
	})
	local iconImg = newIcon(iconWrap, tab.icon, isMobile and 15 or 16, pal.textSecondary, 3)

	local textLbl = mk("TextLabel", {
		Position = UDim2.fromOffset(48, 0),
		Size = UDim2.new(1, -54, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = label,
		TextColor3 = pal.textSecondary,
		TextTransparency = self.sidebarExpanded and 0 or 1,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Parent = btn,
	})

	tab.button = btn
	tab.iconEl = iconImg
	tab.labelEl = textLbl

	self:_track(btn.MouseEnter:Connect(function()
		if self.activeTab ~= tab then
			tw(btn, tSnap, { BackgroundTransparency = 0.95 })
			tw(iconImg, tSnap, { ImageColor3 = pal.textPrimary })
			tw(textLbl, tSnap, { TextColor3 = pal.textPrimary })
		end
	end))
	self:_track(btn.MouseLeave:Connect(function()
		if self.activeTab ~= tab then
			tw(btn, tSnap, { BackgroundTransparency = 1 })
			tw(iconImg, tSnap, { ImageColor3 = pal.textSecondary })
			tw(textLbl, tSnap, { TextColor3 = pal.textSecondary })
		end
	end))
	self:_track(btn.MouseButton1Click:Connect(function()
		self:playSfx("tab")
		self:selectTab(tab)
	end))

	table.insert(self.tabs, tab)
	if #self.tabs == 1 then
		task.defer(function()
			self:selectTab(tab)
		end)
	end
	return tab
end

function Window:selectTab(targetTab)
	if self.activeTab == targetTab then
		return
	end
	self:_closePortals()
	self.activeTab = targetTab

	for i, tab in ipairs(self.tabs) do
		local isSelected = (tab == targetTab)
		tab.button.BackgroundTransparency = 1
		tab.labelEl.Font = isSelected and Enum.Font.GothamBold or Enum.Font.GothamMedium
		tw(tab.iconEl, tSnap, { ImageColor3 = isSelected and pal.accentInk or pal.textSecondary })
		tw(tab.labelEl, tSnap, { TextColor3 = isSelected and pal.accentInk or pal.textSecondary })

		if isSelected then
			local targetY = (i - 1) * (tabH + tabGap)
			self.navActiveIndicator.Visible = true
			tw(self.navActiveIndicator, tSpring, { Position = UDim2.fromOffset(0, targetY) })
		end
	end

	for _, child in ipairs(self.subtabList:GetChildren()) do
		if child:IsA("TextButton") then
			child.Visible = false
		end
	end
	for _, sub in ipairs(targetTab.subtabs) do
		sub.button.Visible = true
	end

	for _, tab in ipairs(self.tabs) do
		for _, sub in ipairs(tab.subtabs) do
			sub.page.Visible = false
		end
	end

	local nextSub = targetTab.activeSubtab or targetTab.subtabs[1]
	if nextSub then
		targetTab:selectSubtab(nextSub, true)
	end
end

function Tab:addSubtab(label, singleColumn)
	local sub = setmetatable({}, Subtab)
	sub.tab = self
	sub.window = self.window
	sub.label = label
	sub.sections = {}

	local btn = mk("TextButton", {
		Name = "Subtab_" .. label,
		LayoutOrder = #self.subtabs + 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = label,
		TextColor3 = pal.textSecondary,
		TextSize = isMobile and 11 or 12,
		AutoButtonColor = false,
		Visible = (self.window.activeTab == self),
		Parent = self.window.subtabList,
	})
	padding(btn, 0, isMobile and 9 or 11, 0, isMobile and 9 or 11)

	local ind = mk("Frame", {
		Name = "ActiveLine",
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.5, 1),
		Size = UDim2.new(0, 0, 0, 2),
		BackgroundColor3 = self.window.accent,
		BorderSizePixel = 0,
		Parent = btn,
	})
	corner(ind, 99)
	self.window:_bindAccent(function(c)
		ind.BackgroundColor3 = c
	end)
	sub.indicator = ind

	self.window:_track(btn.MouseEnter:Connect(function()
		if self.activeSubtab ~= sub then
			tw(btn, tSnap, { TextColor3 = pal.textPrimary })
		end
	end))
	self.window:_track(btn.MouseLeave:Connect(function()
		if self.activeSubtab ~= sub then
			tw(btn, tSnap, { TextColor3 = pal.textSecondary })
		end
	end))
	self.window:_track(btn.MouseButton1Click:Connect(function()
		self.window:playSfx("tab")
		self:selectSubtab(sub)
	end))

	local page = mk("ScrollingFrame", {
		Name = "Page_" .. label,
		Active = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = pal.border,
		ScrollBarImageTransparency = 0.84,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Visible = false,
		Parent = self.window.contentHost,
	})
	local padX = isMobile and 10 or 16
	local columnsWrap = mk("Frame", {
		Position = UDim2.fromOffset(padX, isMobile and 10 or 16),
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, -(padX * 2 + 4), 0, 0),
		BackgroundTransparency = 1,
		Parent = page,
	})
	padding(columnsWrap, 0, 0, 20, 0)

	local colGap = isMobile and 5 or 7
	if singleColumn then
		sub.fullCol = mk("Frame", {
			Name = "FullColumn",
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 1,
			Parent = columnsWrap,
		}, {
			mk("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, 12),
			}),
		})
		sub.leftCol = sub.fullCol
		sub.rightCol = sub.fullCol
	else
		sub.leftCol = mk("Frame", {
			Name = "LeftColumn",
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(0.5, -colGap, 0, 0),
			BackgroundTransparency = 1,
			Parent = columnsWrap,
		}, {
			mk("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, isMobile and 8 or 12),
			}),
		})

		sub.rightCol = mk("Frame", {
			Name = "RightColumn",
			AutomaticSize = Enum.AutomaticSize.Y,
			Position = UDim2.new(0.5, colGap, 0, 0),
			Size = UDim2.new(0.5, -colGap, 0, 0),
			BackgroundTransparency = 1,
			Parent = columnsWrap,
		}, {
			mk("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, isMobile and 8 or 12),
			}),
		})
	end

	sub.button = btn
	sub.page = page

	table.insert(self.subtabs, sub)
	if self.window.activeTab == self and #self.subtabs == 1 then
		task.defer(function()
			self:selectSubtab(sub, true)
		end)
	end
	return sub
end

function Tab:selectSubtab(targetSub, force)
	if not force and self.activeSubtab == targetSub and targetSub.page.Visible then
		return
	end
	self.window:_closePortals()
	self.activeSubtab = targetSub
	self.window.activeSubtab = targetSub

	self.window.subtabIndicator.Visible = false
	for _, sub in ipairs(self.subtabs) do
		local active = (sub == targetSub)
		sub.page.Visible = active
		sub.button.Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium
		tw(sub.button, tSnap, { TextColor3 = active and pal.textPrimary or pal.textSecondary })
		if sub.indicator then
			local goal = active and UDim2.new(1, 0, 0, 2) or UDim2.new(0, 0, 0, 2)
			if force then
				sub.indicator.Size = goal
			else
				tw(sub.indicator, tSpring, { Size = goal })
			end
		end
	end

	for i, sec in ipairs(targetSub.sections) do
		local card = sec.card
		card.BackgroundTransparency = 0.88
		local pad = sec.animOffset
		pad.PaddingTop = UDim.new(0, 10)
		task.delay((i - 1) * 0.04, function()
			if card and card.Parent then
				tw(card, tEase, { BackgroundTransparency = 0.45 })
				tw(pad, tEase, { PaddingTop = UDim.new(0, 0) })
			end
		end)
	end

	self.window:_refreshWidgets()
end

function Subtab:addSection(title, side, rightTag)
	local sec = setmetatable({}, Section)
	sec.subtab = self
	sec.tab = self.tab
	sec.window = self.window
	sec.title = title

	local colParent = (side == "right" or side == 2) and self.rightCol or self.leftCol

	local wrapper = mk("Frame", {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		Parent = colParent,
	})
	sec.animOffset = padding(wrapper, 0, 0, 0, 0)

	local card = mk("Frame", {
		Name = "Section_" .. title,
		Active = true,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundColor3 = pal.cardBg,
		BackgroundTransparency = 0.45,
		Parent = wrapper,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 6),
		}),
	})
	corner(card, 12)
	local stroke = outline(card, pal.border, 0.92, 1)
	padding(card, isMobile and 10 or 13, isMobile and 12 or 15, isMobile and 10 or 13, isMobile and 12 or 15)

	self.window:_track(card.MouseEnter:Connect(function()
		tw(stroke, tSnap, { Transparency = 0.86 })
		tw(card, tSnap, { BackgroundColor3 = pal.cardHover })
	end))
	self.window:_track(card.MouseLeave:Connect(function()
		tw(stroke, tSnap, { Transparency = 0.92 })
		tw(card, tSnap, { BackgroundColor3 = pal.cardBg })
	end))

	local headRow = mk("Frame", {
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundTransparency = 1,
		Parent = card,
	})
	mk("TextLabel", {
		Size = UDim2.new(0.7, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = string.upper(title),
		TextColor3 = pal.textMuted,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = headRow,
	})
	sec.rightTagLabel = mk("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0.35, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = rightTag or "",
		TextColor3 = pal.textSecondary,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = headRow,
	})

	sec.card = card
	table.insert(self.sections, sec)
	return sec
end

function Section:_registerSearch(label, desc)
	table.insert(self.window.controlsRegistry, {
		label = label,
		desc = desc,
		tab = self.tab,
		subtab = self.subtab,
	})
end

function Section:_createRow(height)
	return mk("Frame", {
		AutomaticSize = height and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, height or 0),
		BackgroundTransparency = 1,
		Parent = self.card,
	})
end

function Section:addToggle(opts)
	self:_registerSearch(opts.label, opts.desc)
	local state = opts.default == true
	local id = opts.id or (self.subtab.label .. "_" .. opts.label)
	self.window.state[id] = state
	self.window.defaults[id] = state
	self.window.activeToggles[id] = state
	self.window:_updateActiveCount()

	local showKb = (opts.keybind ~= nil) and (not isMobile)
	local rightReserve = 44 + (opts.color and 28 or 0) + (showKb and 54 or 0)
	local row = self:_createRow(opts.desc and (isMobile and 34 or 38) or 28)

	local labelStack = mk("Frame", {
		Size = UDim2.new(1, -rightReserve, 1, 0),
		BackgroundTransparency = 1,
		Parent = row,
	})
	mk("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16),
		Position = UDim2.fromOffset(0, opts.desc and 2 or 6),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = opts.label,
		TextColor3 = pal.textPrimary,
		TextSize = isMobile and 11 or 12,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = labelStack,
	})
	if opts.desc then
		mk("TextLabel", {
			Position = UDim2.fromOffset(0, isMobile and 18 or 20),
			Size = UDim2.new(1, 0, 0, 13),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			Text = opts.desc,
			TextColor3 = pal.textMuted,
			TextSize = isMobile and 9 or 10,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = labelStack,
		})
	end

	local rightGroup = mk("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 22),
		BackgroundTransparency = 1,
		Parent = row,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 6),
		}),
	})

	local currentColor = opts.color
	if currentColor then
		self.window.state[id .. "_color"] = currentColor
		local swatch = mk("TextButton", {
			Size = UDim2.fromOffset(22, 18),
			BackgroundColor3 = currentColor,
			Text = "",
			AutoButtonColor = false,
			Parent = rightGroup,
		})
		corner(swatch, 5)
		outline(swatch, pal.border, 0.72, 1)
		self.window:_track(swatch.MouseButton1Click:Connect(function()
			self.window:playSfx("click")
			self.window:_openColorPortal(swatch, currentColor, function(newCol)
				currentColor = newCol
				swatch.BackgroundColor3 = newCol
				self.window.state[id .. "_color"] = newCol
				self.window:_refreshWidgets()
				if opts.onColorChanged then
					opts.onColorChanged(newCol)
				end
			end)
		end))
	end

	local keyEntry = nil
	if showKb then
		local currentKey = opts.keybind ~= "None" and opts.keybind or nil
		local kbBtn = mk("TextButton", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 0, 20),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.93,
			Font = Enum.Font.Code,
			Text = currentKey and keyStr(currentKey) or "None",
			TextColor3 = pal.textSecondary,
			TextSize = 10,
			AutoButtonColor = false,
			Parent = rightGroup,
		})
		corner(kbBtn, 5)
		outline(kbBtn, pal.border, 0.88, 1)
		padding(kbBtn, 0, 7, 0, 7)

		keyEntry = {
			label = opts.label,
			keyItem = typeof(currentKey) == "EnumItem" and currentKey or nil,
			getKey = function()
				return currentKey and keyStr(currentKey) or "None"
			end,
			isActive = function()
				return state
			end,
			onTrigger = nil,
		}
		table.insert(self.window.keybindRegistry, keyEntry)

		self.window:_track(kbBtn.MouseButton1Click:Connect(function()
			self.window:playSfx("click")
			kbBtn.Text = "..."
			kbBtn.BackgroundColor3 = self.window.accent
			kbBtn.BackgroundTransparency = 0.1
			kbBtn.TextColor3 = pal.accentInk
			self.window.listeningBind = {
				finish = function(newKey)
					currentKey = newKey
					keyEntry.keyItem = newKey
					kbBtn.Text = newKey and keyStr(newKey) or "None"
					kbBtn.BackgroundColor3 = pal.border
					kbBtn.BackgroundTransparency = 0.93
					kbBtn.TextColor3 = pal.textSecondary
					self.window:_refreshKeybindsHud()
				end,
			}
		end))
	end

	local pill = mk("TextButton", {
		Size = UDim2.fromOffset(38, 21),
		BackgroundColor3 = state and self.window.accent or pal.toggleOff,
		Text = "",
		AutoButtonColor = false,
		Parent = rightGroup,
	})
	corner(pill, 99)
	local pillStroke = outline(pill, pal.border, state and 1 or 0.9, 1)

	local knob = mk("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, state and 20 or 3, 0.5, 0),
		Size = UDim2.fromOffset(15, 15),
		BackgroundColor3 = state and pal.accentInk or pal.knobOff,
		Parent = pill,
	})
	corner(knob, 99)

	local function applyVisual(animate)
		local targetBg = state and self.window.accent or pal.toggleOff
		local targetKnob = state and pal.accentInk or pal.knobOff
		local targetPos = UDim2.new(0, state and 20 or 3, 0.5, 0)
		pillStroke.Transparency = state and 1 or 0.9
		if animate then
			tw(pill, tEase, { BackgroundColor3 = targetBg })
			tw(knob, tFast, { Position = targetPos, Size = UDim2.fromOffset(15, 15), BackgroundColor3 = targetKnob })
		else
			pill.BackgroundColor3 = targetBg
			knob.Position = targetPos
			knob.BackgroundColor3 = targetKnob
		end
	end

	self.window:_bindAccent(function()
		if state then
			pill.BackgroundColor3 = self.window.accent
		end
	end)

	local function setValue(newVal, silent)
		state = newVal == true
		self.window.state[id] = state
		self.window.activeToggles[id] = state
		self.window:_updateActiveCount()
		applyVisual(true)
		self.window:_refreshKeybindsHud()
		self.window:_refreshWidgets()
		if not silent and opts.callback then
			opts.callback(state)
		end
	end

	if keyEntry then
		keyEntry.onTrigger = function()
			self.window:playSfx("toggle")
			setValue(not state, false)
			self.window:notify(opts.label, state and "Enabled" or "Disabled")
		end
	end

	self.window:_track(pill.MouseButton1Down:Connect(function()
		tw(knob, tSnap, { Size = UDim2.fromOffset(19, 15) })
	end))
	self.window:_track(pill.MouseButton1Click:Connect(function()
		self.window:playSfx("toggle")
		setValue(not state, false)
	end))

	local api = { set = setValue, get = function() return state end }
	self.window.controlApi[id] = api
	self.window:_refreshKeybindsHud()
	return api
end

function Section:addSlider(opts)
	self:_registerSearch(opts.label, opts.desc)
	local id = opts.id or (self.subtab.label .. "_" .. opts.label)
	local minVal = opts.min or 0
	local maxVal = opts.max or 100
	local step = opts.step or 1
	local unit = opts.unit or ""
	local value = math.clamp(opts.default or minVal, minVal, maxVal)

	self.window.state[id] = value
	self.window.defaults[id] = value

	local row = self:_createRow(44)

	mk("TextLabel", {
		Size = UDim2.new(0.7, 0, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = opts.label,
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = row,
	})

	local valLabel = mk("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0.3, 0, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = fmtNum(value, step) .. unit,
		TextColor3 = pal.textSecondary,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = row,
	})

	local hitArea = mk("Frame", {
		Position = UDim2.fromOffset(0, 22),
		Size = UDim2.new(1, 0, 0, 20),
		BackgroundTransparency = 1,
		Parent = row,
	})

	local track = mk("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.new(1, 0, 0, 5),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.9,
		Parent = hitArea,
	})
	corner(track, 99)

	local pct = (value - minVal) / math.max(maxVal - minVal, 0.0001)
	local fill = mk("Frame", {
		Size = UDim2.fromScale(pct, 1),
		BackgroundColor3 = self.window.accent,
		Parent = track,
	})
	corner(fill, 99)

	local thumb = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(pct, 0, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		BackgroundColor3 = self.window.accent,
		ZIndex = 3,
		Parent = track,
	})
	corner(thumb, 99)
	outline(thumb, pal.accentInk, 0, 2)
	local thumbScale = mk("UIScale", { Scale = 1, Parent = thumb })

	local bubble = mk("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(pct, 0, 0, -9),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 18),
		BackgroundColor3 = self.window.accent,
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = fmtNum(value, step) .. unit,
		TextColor3 = pal.accentInk,
		TextTransparency = 1,
		TextSize = 10,
		ZIndex = 6,
		Parent = track,
	})
	corner(bubble, 5)
	padding(bubble, 0, 6, 0, 6)

	self.window:_bindAccent(function(c)
		fill.BackgroundColor3 = c
		thumb.BackgroundColor3 = c
		bubble.BackgroundColor3 = c
	end)

	local function setValue(newVal, silent)
		local snapped = math.floor((newVal - minVal) / step + 0.5) * step + minVal
		value = math.clamp(snapped, minVal, maxVal)
		self.window.state[id] = value
		local p = (value - minVal) / math.max(maxVal - minVal, 0.0001)
		local txt = fmtNum(value, step) .. unit
		valLabel.Text = txt
		bubble.Text = txt
		fill.Size = UDim2.fromScale(p, 1)
		thumb.Position = UDim2.new(p, 0, 0.5, 0)
		bubble.Position = UDim2.new(p, 0, 0, -9)
		self.window:_refreshWidgets()
		if not silent and opts.callback then
			opts.callback(value)
		end
	end

	local dragging = false
	local function updateFromX(x)
		local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		setValue(minVal + rel * (maxVal - minVal), false)
	end

	self.window:_track(hitArea.MouseEnter:Connect(function()
		tw(thumbScale, tFast, { Scale = 1.24 })
	end))
	self.window:_track(hitArea.MouseLeave:Connect(function()
		if not dragging then
			tw(thumbScale, tFast, { Scale = 1 })
		end
	end))
	self.window:_track(hitArea.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			tw(thumbScale, tFast, { Scale = 1.28 })
			tw(bubble, tSnap, { BackgroundTransparency = 0, TextTransparency = 0 })
			updateFromX(input.Position.X)
		end
	end))
	self.window:_track(UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromX(input.Position.X)
		end
	end))
	self.window:_track(UIS.InputEnded:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
			dragging = false
			tw(thumbScale, tFast, { Scale = 1 })
			tw(bubble, tSnap, { BackgroundTransparency = 1, TextTransparency = 1 })
		end
	end))

	local api = { set = setValue, get = function() return value end }
	self.window.controlApi[id] = api
	return api
end

function Section:addDropdown(opts)
	self:_registerSearch(opts.label, opts.desc)
	local id = opts.id or (self.subtab.label .. "_" .. opts.label)
	local options = opts.options or {}
	local value = opts.default or options[1] or ""

	self.window.state[id] = value
	self.window.defaults[id] = value

	local row = self:_createRow(54)

	mk("TextLabel", {
		Size = UDim2.new(1, 0, 0, 18),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = opts.label,
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = row,
	})

	local trigger = mk("TextButton", {
		Position = UDim2.fromOffset(0, 22),
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.95,
		Text = "",
		AutoButtonColor = false,
		Parent = row,
	})
	corner(trigger, 8)
	local trigStroke = outline(trigger, pal.border, 0.9, 1)
	padding(trigger, 0, 10, 0, 10)

	local valLbl = mk("TextLabel", {
		Size = UDim2.new(1, -20, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = value,
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = trigger,
	})

	local chevWrap = mk("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		BackgroundTransparency = 1,
		Parent = trigger,
	})
	local chevron = newIcon(chevWrap, "chevronDown", 13, pal.textSecondary, 4)

	local function setValue(newVal, silent)
		value = newVal
		self.window.state[id] = newVal
		valLbl.Text = newVal
		self.window:_refreshWidgets()
		if not silent and opts.callback then
			opts.callback(newVal)
		end
	end

	self.window:_track(trigger.MouseEnter:Connect(function()
		tw(trigStroke, tSnap, { Transparency = 0.8 })
		tw(trigger, tSnap, { BackgroundTransparency = 0.92 })
	end))
	self.window:_track(trigger.MouseLeave:Connect(function()
		tw(trigStroke, tSnap, { Transparency = 0.9 })
		tw(trigger, tSnap, { BackgroundTransparency = 0.95 })
	end))
	self.window:_track(trigger.MouseButton1Click:Connect(function()
		self.window:playSfx("click")
		tw(chevron, tFast, { Rotation = 180, ImageColor3 = self.window.accent })
		self.window:_openDropdownPortal(trigger, options, value, function(chosen)
			tw(chevron, tFast, { Rotation = 0, ImageColor3 = pal.textSecondary })
			setValue(chosen, false)
		end)
		local origClose = self.window.activePortalClose
		self.window.activePortalClose = function()
			tw(chevron, tFast, { Rotation = 0, ImageColor3 = pal.textSecondary })
			if origClose then
				origClose()
			end
		end
	end))

	local api = { set = setValue, get = function() return value end }
	self.window.controlApi[id] = api
	return api
end

function Section:addMultiSelect(opts)
	self:_registerSearch(opts.label, opts.desc)
	local selected = {}
	for _, v in ipairs(opts.default or {}) do
		selected[v] = true
	end

	local row = self:_createRow(nil)
	mk("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		FillDirection = Enum.FillDirection.Vertical,
		Padding = UDim.new(0, 6),
		Parent = row,
	})

	mk("TextLabel", {
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = opts.label,
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = row,
	})

	local wrap = mk("Frame", {
		LayoutOrder = 2,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		Parent = row,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			Wraps = true,
			Padding = UDim.new(0, 6),
		}),
	})

	local chipRefs = {}
	for _, opt in ipairs(opts.options or {}) do
		local isOn = selected[opt] == true
		local chip = mk("TextButton", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 0, 24),
			BackgroundColor3 = isOn and self.window.accent or pal.border,
			BackgroundTransparency = isOn and 0 or 0.95,
			Font = isOn and Enum.Font.GothamBold or Enum.Font.GothamMedium,
			Text = opt,
			TextColor3 = isOn and pal.accentInk or pal.textSecondary,
			TextSize = 11,
			AutoButtonColor = false,
			Parent = wrap,
		})
		corner(chip, 7)
		local stroke = outline(chip, pal.border, isOn and 1 or 0.9, 1)
		padding(chip, 0, 10, 0, 10)

		local function syncChip()
			local active = selected[opt] == true
			chip.Font = active and Enum.Font.GothamBold or Enum.Font.GothamMedium
			stroke.Transparency = active and 1 or 0.9
			tw(chip, tSnap, {
				BackgroundColor3 = active and self.window.accent or pal.border,
				BackgroundTransparency = active and 0 or 0.95,
				TextColor3 = active and pal.accentInk or pal.textSecondary,
			})
		end

		chipRefs[opt] = syncChip
		self.window:_track(chip.MouseButton1Click:Connect(function()
			self.window:playSfx("click")
			selected[opt] = not selected[opt]
			syncChip()
			if opts.callback then
				local list = {}
				for k, v in pairs(selected) do
					if v then
						table.insert(list, k)
					end
				end
				opts.callback(list)
			end
		end))
	end

	self.window:_bindAccent(function()
		for _, fn in pairs(chipRefs) do
			fn()
		end
	end)

	return { get = function() return selected end }
end

function Section:addColorPicker(opts)
	self:_registerSearch(opts.label, opts.desc)
	local id = opts.id or (self.subtab.label .. "_" .. opts.label)
	local currentColor = opts.default or rgb(255, 255, 255)
	self.window.state[id] = currentColor
	self.window.defaults[id] = currentColor

	local row = self:_createRow(30)

	mk("TextLabel", {
		Size = UDim2.new(1, -60, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = opts.label,
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = row,
	})

	local swatch = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(28, 20),
		BackgroundColor3 = currentColor,
		Text = "",
		AutoButtonColor = false,
		Parent = row,
	})
	corner(swatch, 6)
	outline(swatch, pal.border, 0.72, 1)

	local function setColor(newCol, silent)
		currentColor = newCol
		self.window.state[id] = newCol
		swatch.BackgroundColor3 = newCol
		self.window:_refreshWidgets()
		if not silent and opts.callback then
			opts.callback(newCol)
		end
	end

	self.window:_track(swatch.MouseButton1Click:Connect(function()
		self.window:playSfx("click")
		self.window:_openColorPortal(swatch, currentColor, function(c)
			setColor(c, false)
		end)
	end))

	local api = { set = setColor, get = function() return currentColor end }
	self.window.controlApi[id] = api
	return api
end

function Section:addKeybind(opts)
	self:_registerSearch(opts.label, opts.desc)
	local currentKey = opts.default or Enum.KeyCode.RightShift
	local row = self:_createRow(32)

	mk("TextLabel", {
		Size = UDim2.new(1, -90, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = opts.label,
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = row,
	})

	local kbBtn = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 0, 22),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.93,
		Font = Enum.Font.Code,
		Text = keyStr(currentKey),
		TextColor3 = pal.textSecondary,
		TextSize = 11,
		AutoButtonColor = false,
		Parent = row,
	})
	corner(kbBtn, 6)
	outline(kbBtn, pal.border, 0.88, 1)
	padding(kbBtn, 0, 9, 0, 9)

	self.window:_track(kbBtn.MouseButton1Click:Connect(function()
		self.window:playSfx("click")
		kbBtn.Text = "Press key..."
		kbBtn.BackgroundColor3 = self.window.accent
		kbBtn.BackgroundTransparency = 0.1
		kbBtn.TextColor3 = pal.accentInk
		self.window.listeningBind = {
			finish = function(newKey)
				if newKey then
					currentKey = newKey
				end
				kbBtn.Text = keyStr(currentKey)
				kbBtn.BackgroundColor3 = pal.border
				kbBtn.BackgroundTransparency = 0.93
				kbBtn.TextColor3 = pal.textSecondary
				if opts.callback then
					opts.callback(currentKey)
				end
			end,
		}
	end))

	return { get = function() return currentKey end }
end

function Section:addButton(opts)
	self:_registerSearch(opts.label, opts.desc)
	local isSecondary = opts.secondary == true
	local row = self:_createRow(34)

	local btn = mk("TextButton", {
		Size = UDim2.new(1, 0, 0, 30),
		Position = UDim2.fromOffset(0, 2),
		BackgroundColor3 = isSecondary and pal.surfaceBg or self.window.accent,
		BackgroundTransparency = isSecondary and 0.2 or 0,
		Font = Enum.Font.GothamBold,
		Text = opts.label,
		TextColor3 = isSecondary and pal.textPrimary or pal.accentInk,
		TextSize = 12,
		AutoButtonColor = false,
		Parent = row,
	})
	corner(btn, 8)
	if isSecondary then
		outline(btn, pal.border, 0.88, 1)
	else
		self.window:_bindAccent(function(c)
			btn.BackgroundColor3 = c
		end)
	end

	local scale = mk("UIScale", { Scale = 1, Parent = btn })
	self.window:_track(btn.MouseEnter:Connect(function()
		tw(btn, tSnap, { BackgroundTransparency = isSecondary and 0.08 or 0.1 })
	end))
	self.window:_track(btn.MouseLeave:Connect(function()
		tw(btn, tSnap, { BackgroundTransparency = isSecondary and 0.2 or 0 })
	end))
	self.window:_track(btn.MouseButton1Down:Connect(function()
		tw(scale, tSnap, { Scale = 0.97 })
	end))
	self.window:_track(btn.MouseButton1Up:Connect(function()
		tw(scale, tFast, { Scale = 1 })
	end))
	self.window:_track(btn.MouseButton1Click:Connect(function()
		self.window:playSfx("click")
		if opts.callback then
			opts.callback()
		end
	end))

	return btn
end

-- widgets
local function buildCurveWidget(hub, subtab)
	local sec = subtab:addSection("Easing Curve (Drag Points)", "right", "Custom")
	local stage = mk("Frame", {
		Size = UDim2.new(1, 0, 0, isMobile and 138 or 172),
		BackgroundColor3 = pal.canvasBg,
		ClipsDescendants = true,
		Parent = sec.card,
	})
	corner(stage, 8)
	outline(stage, pal.border, 0.92, 1)

	for i = 1, 3 do
		mk("Frame", {
			Position = UDim2.fromScale(0, i / 4),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.95,
			BorderSizePixel = 0,
			Parent = stage,
		})
	end
	for i = 1, 5 do
		mk("Frame", {
			Position = UDim2.fromScale(i / 6, 0),
			Size = UDim2.new(0, 1, 1, 0),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.95,
			BorderSizePixel = 0,
			Parent = stage,
		})
	end

	local segments = {}
	for i = 1, #hub.curvePoints - 1 do
		segments[i] = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = hub.accent,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = stage,
		})
	end

	local handles = {}
	local dragIdx = nil

	local function redrawCurve()
		sec.rightTagLabel.Text = tostring(hub.state.aim_easing or "Custom")
		local w = stage.AbsoluteSize.X
		local h = stage.AbsoluteSize.Y
		if w < 10 or h < 10 then
			w, h = 340, 172
		end
		local pad = 18
		local coords = {}
		for i, pt in ipairs(hub.curvePoints) do
			local px = pad + pt.x * (w - pad * 2)
			local py = pad + pt.y * (h - pad * 2)
			coords[i] = { x = px, y = py }
			handles[i].btn.Position = UDim2.fromOffset(px, py)
			handles[i].stroke.Color = hub.accent
		end
		for i = 1, #segments do
			setLine(segments[i], coords[i].x, coords[i].y, coords[i + 1].x, coords[i + 1].y, 2, hub.accent, 0)
		end
	end

	for i = 1, #hub.curvePoints do
		local dot = mk("TextButton", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(12, 12),
			BackgroundColor3 = pal.accentInk,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 5,
			Parent = stage,
		})
		corner(dot, 99)
		local st = outline(dot, hub.accent, 0, 2)
		handles[i] = { btn = dot, stroke = st }

		hub:_track(dot.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragIdx = i
			end
		end))
	end

	hub:_track(UIS.InputChanged:Connect(function(input)
		if not dragIdx then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local pad = 18
			local h = math.max(stage.AbsoluteSize.Y, 60)
			local relY = math.clamp((input.Position.Y - stage.AbsolutePosition.Y - pad) / (h - pad * 2), 0.04, 0.96)
			hub.curvePoints[dragIdx].y = relY
			hub.state.aim_easing = "Custom"
			redrawCurve()
		end
	end))
	hub:_track(UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragIdx = nil
		end
	end))
	hub:_track(stage:GetPropertyChangedSignal("AbsoluteSize"):Connect(redrawCurve))

	hub.applyEasingPreset = function(preset)
		local xs = { 0, 0.2, 0.4, 0.6, 0.8, 1 }
		for i, x in ipairs(xs) do
			if preset == "Linear" then
				hub.curvePoints[i] = { x = x, y = 1 - x }
			elseif preset == "Exponential" then
				hub.curvePoints[i] = { x = x, y = math.pow(1 - x, 2.4) }
			elseif preset == "Sine Out" then
				hub.curvePoints[i] = { x = x, y = math.cos(x * math.pi * 0.5) }
			elseif preset == "Cubic" then
				hub.curvePoints[i] = { x = x, y = 1 - (3 * x * x - 2 * x * x * x) }
			end
		end
		redrawCurve()
	end

	hub.widgetUpdaters.curve = redrawCurve
	task.defer(redrawCurve)
end

local function buildPatternWidget(hub, subtab)
	local sec = subtab:addSection("Voidspam Pattern", "right", "Spiral")
	local stage = mk("Frame", {
		Size = UDim2.new(1, 0, 0, isMobile and 146 or 186),
		BackgroundColor3 = pal.canvasBg,
		ClipsDescendants = true,
		Parent = sec.card,
	})
	corner(stage, 8)
	outline(stage, pal.border, 0.92, 1)

	for _, r in ipairs({ 48, 96, 144 }) do
		local ring = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(r, r),
			BackgroundTransparency = 1,
			Parent = stage,
		})
		corner(ring, 999)
		outline(ring, pal.border, 0.94, 1)
	end

	local steps = 36
	local segs = {}
	for i = 1, steps do
		segs[i] = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = hub.accent,
			BackgroundTransparency = 0.22,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = stage,
		})
	end

	local orb = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(9, 9),
		BackgroundColor3 = hub.accent,
		ZIndex = 5,
		Parent = stage,
	})
	corner(orb, 99)

	local phase = 0
	hub.patternAnimUpdater = function(dt)
		if not subtab.page.Visible or not hub.visible then
			return
		end
		phase = phase + dt * 1.4
		local pat = string.lower(tostring(hub.state.hvh_et_ord or "spiral"))
		sec.rightTagLabel.Text = tostring(hub.state.hvh_et_ord or "Spiral")

		local cx = stage.AbsoluteSize.X * 0.5
		local cy = stage.AbsoluteSize.Y * 0.5
		if cx < 10 then
			return
		end
		local R = 64

		local prevX, prevY = nil, nil
		for i = 0, steps do
			local t = (i / steps) * math.pi * 4 + phase
			local x, y = 0, 0
			if string.find(pat, "spiral") or string.find(pat, "vortex") or string.find(pat, "galaxy") then
				local rad = (i / steps) * R
				x = math.cos(t * 1.5) * rad
				y = math.sin(t * 1.5) * rad
			elseif string.find(pat, "figure8") or string.find(pat, "lemniscate") then
				x = math.sin(t) * R
				y = math.sin(t) * math.cos(t) * R
			elseif string.find(pat, "star") or string.find(pat, "rose") then
				local rad = R * (0.55 + 0.45 * math.cos(5 * t))
				x = math.cos(t) * rad
				y = math.sin(t) * rad
			elseif string.find(pat, "butterfly") then
				local k = math.exp(math.cos(t)) - 2 * math.cos(4 * t)
				x = math.sin(t) * k * 18
				y = -math.cos(t) * k * 18
			elseif string.find(pat, "square") or string.find(pat, "diamond") then
				local a = t % (math.pi * 2)
				x = math.sign(math.cos(a)) * math.pow(math.abs(math.cos(a)), 0.5) * R * 0.85
				y = math.sign(math.sin(a)) * math.pow(math.abs(math.sin(a)), 0.5) * R * 0.85
			else
				x = math.cos(t) * R * 0.85
				y = math.sin(t * 1.5) * R * 0.65
			end

			local px, py = cx + x, cy + y
			if prevX then
				setLine(segs[i], prevX, prevY, px, py, 2, hub.accent, 0.22)
			end
			prevX, prevY = px, py
		end

		local dtOrb = phase * 2
		orb.BackgroundColor3 = hub.accent
		orb.Position = UDim2.fromOffset(cx + math.cos(dtOrb) * R * 0.55, cy + math.sin(dtOrb * 1.5) * R * 0.45)
	end
end

local function buildEspPreviewWidget(hub, subtab)
	local sec = subtab:addSection("Live ESP", "right", "ACTIVE")
	local stage = mk("Frame", {
		Size = UDim2.new(1, 0, 0, isMobile and 248 or 360),
		BackgroundColor3 = pal.canvasBg,
		ClipsDescendants = true,
		Parent = sec.card,
	})
	corner(stage, 8)
	outline(stage, pal.border, 0.92, 1)

	for i = 1, 10 do
		mk("Frame", {
			Position = UDim2.fromScale(i / 11, 0),
			Size = UDim2.new(0, 1, 1, 0),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.96,
			BorderSizePixel = 0,
			Parent = stage,
		})
		mk("Frame", {
			Position = UDim2.fromScale(0, i / 11),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.96,
			BorderSizePixel = 0,
			Parent = stage,
		})
	end

	local rig = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(128, 224),
		BackgroundTransparency = 1,
		Parent = stage,
	})
	if isMobile then
		mk("UIScale", { Scale = 0.72, Parent = rig })
	end

	local filledBox = mk("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = rgb(255, 255, 255),
		BackgroundTransparency = 0.87,
		Visible = false,
		ZIndex = 2,
		Parent = rig,
	})

	local bodyParts = {}
	local partDefs = {
		{ name = "Head", pos = UDim2.fromOffset(44, 14), size = UDim2.fromOffset(40, 40), rad = 8 },
		{ name = "Torso", pos = UDim2.fromOffset(32, 58), size = UDim2.fromOffset(64, 78), rad = 5 },
		{ name = "LArm", pos = UDim2.fromOffset(6, 58), size = UDim2.fromOffset(22, 74), rad = 5 },
		{ name = "RArm", pos = UDim2.fromOffset(100, 58), size = UDim2.fromOffset(22, 74), rad = 5 },
		{ name = "LLeg", pos = UDim2.fromOffset(32, 140), size = UDim2.fromOffset(29, 76), rad = 5 },
		{ name = "RLeg", pos = UDim2.fromOffset(67, 140), size = UDim2.fromOffset(29, 76), rad = 5 },
	}
	for _, def in ipairs(partDefs) do
		local p = mk("Frame", {
			Position = def.pos,
			Size = def.size,
			BackgroundColor3 = rgb(255, 107, 61),
			BackgroundTransparency = 0.35,
			ZIndex = 3,
			Parent = rig,
		})
		corner(p, def.rad)
		local st = outline(p, rgb(255, 59, 48), 0.1, 1.5)
		table.insert(bodyParts, { frame = p, stroke = st })
	end

	local fullBox = mk("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 5,
		Parent = rig,
	})
	local fullBoxStroke = outline(fullBox, rgb(255, 255, 255), 0, 1.5)

	local cornerBox = mk("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 5,
		Parent = rig,
	})
	local cornerLines = {}
	local cLen = 22
	local cornerDefs = {
		{ UDim2.fromOffset(0, 0), UDim2.fromOffset(cLen, 2) },
		{ UDim2.fromOffset(0, 0), UDim2.fromOffset(2, cLen) },
		{ UDim2.new(1, -cLen, 0, 0), UDim2.fromOffset(cLen, 2) },
		{ UDim2.new(1, -2, 0, 0), UDim2.fromOffset(2, cLen) },
		{ UDim2.new(0, 0, 1, -2), UDim2.fromOffset(cLen, 2) },
		{ UDim2.new(0, 0, 1, -cLen), UDim2.fromOffset(2, cLen) },
		{ UDim2.new(1, -cLen, 1, -2), UDim2.fromOffset(cLen, 2) },
		{ UDim2.new(1, -2, 1, -cLen), UDim2.fromOffset(2, cLen) },
	}
	for _, cd in ipairs(cornerDefs) do
		local ln = mk("Frame", {
			Position = cd[1],
			Size = cd[2],
			BackgroundColor3 = rgb(255, 255, 255),
			BorderSizePixel = 0,
			ZIndex = 5,
			Parent = cornerBox,
		})
		table.insert(cornerLines, ln)
	end

	local skeletonWrap = mk("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 6,
		Parent = rig,
	})
	local skelSegs = {
		{ 64, 34, 64, 134 },
		{ 17, 70, 111, 70 },
		{ 17, 70, 17, 126 },
		{ 111, 70, 111, 126 },
		{ 64, 134, 46, 210 },
		{ 64, 134, 82, 210 },
	}
	for _, s in ipairs(skelSegs) do
		local ln = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = rgb(255, 255, 255),
			BorderSizePixel = 0,
			ZIndex = 6,
			Parent = skeletonWrap,
		})
		setLine(ln, s[1], s[2], s[3], s[4], 1.6, rgb(255, 255, 255), 0)
	end

	local headDot = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(64, 34),
		Size = UDim2.fromOffset(22, 22),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 7,
		Parent = rig,
	})
	corner(headDot, 99)
	outline(headDot, pal.sky, 0, 1.8)

	local hpTrack = mk("Frame", {
		Position = UDim2.fromOffset(-10, 0),
		Size = UDim2.new(0, 4, 1, 0),
		BackgroundColor3 = rgb(0, 0, 0),
		BackgroundTransparency = 0.35,
		ZIndex = 5,
		Parent = rig,
	})
	local hpFill = mk("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 1, 1, -1),
		Size = UDim2.new(1, -2, 0.84, 0),
		BackgroundColor3 = rgb(74, 222, 128),
		BorderSizePixel = 0,
		ZIndex = 6,
		Parent = hpTrack,
	})

	local ammoTrack = mk("Frame", {
		Position = UDim2.new(0, 0, 1, 6),
		Size = UDim2.new(1, 0, 0, 4),
		BackgroundColor3 = rgb(0, 0, 0),
		BackgroundTransparency = 0.35,
		ZIndex = 5,
		Parent = rig,
	})
	mk("Frame", {
		Position = UDim2.fromOffset(1, 1),
		Size = UDim2.new(0.72, -2, 1, -2),
		BackgroundColor3 = pal.sky,
		BorderSizePixel = 0,
		ZIndex = 6,
		Parent = ammoTrack,
	})

	local nameLbl = mk("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 0, -6),
		Size = UDim2.fromOffset(140, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		Text = "BaconHair_01",
		TextColor3 = rgb(255, 255, 255),
		TextSize = 11,
		ZIndex = 6,
		Parent = rig,
	})

	local wepLbl = mk("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 1, 14),
		Size = UDim2.fromOffset(140, 14),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = "Assault Rifle",
		TextColor3 = rgb(220, 224, 232),
		TextSize = 10,
		ZIndex = 6,
		Parent = rig,
	})

	local distLbl = mk("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 1, 28),
		Size = UDim2.fromOffset(140, 14),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = "48 studs",
		TextColor3 = pal.textMuted,
		TextSize = 10,
		ZIndex = 6,
		Parent = rig,
	})

	local flagsWrap = mk("Frame", {
		Position = UDim2.new(1, 8, 0, 2),
		Size = UDim2.fromOffset(80, 32),
		BackgroundTransparency = 1,
		ZIndex = 6,
		Parent = rig,
	}, {
		mk("TextLabel", {
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundTransparency = 1,
			Font = Enum.Font.Code,
			Text = "NEMESIS",
			TextColor3 = pal.amber,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Left,
		}),
		mk("TextLabel", {
			Position = UDim2.fromOffset(0, 14),
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundTransparency = 1,
			Font = Enum.Font.Code,
			Text = "14 STREAK",
			TextColor3 = pal.rose,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Left,
		}),
	})

	local tracerLine = mk("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = rgb(255, 255, 255),
		BackgroundTransparency = 0.35,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 4,
		Parent = stage,
	})

	local function refreshEsp()
		local on = hub.state.esp_enabled == true
		sec.rightTagLabel.Text = on and "ACTIVE" or "OFF"

		local boxCol = hub.state.esp_box_color or rgb(255, 255, 255)
		local chamsOn = on and hub.state.esp_chams == true
		local chamsCol = hub.state.esp_chams_color or rgb(255, 107, 61)
		local chamsAlpha = math.clamp((hub.state.esp_chams_alpha or 38) / 100, 0.05, 0.92)
		local outCol = hub.state.esp_outline_color or rgb(255, 59, 48)

		for _, bp in ipairs(bodyParts) do
			bp.frame.BackgroundColor3 = chamsOn and chamsCol or rgb(48, 52, 66)
			bp.frame.BackgroundTransparency = chamsOn and chamsAlpha or 0.15
			bp.stroke.Color = chamsOn and outCol or rgb(90, 96, 114)
			bp.stroke.Transparency = chamsOn and 0.1 or 0.65
		end

		local style = hub.state.esp_box_style or "Corner Box"
		fullBox.Visible = on and style == "Full Box"
		fullBoxStroke.Color = boxCol
		cornerBox.Visible = on and style == "Corner Box"
		for _, ln in ipairs(cornerLines) do
			ln.BackgroundColor3 = boxCol
		end

		filledBox.Visible = on and hub.state.esp_filled_box == true
		filledBox.BackgroundColor3 = boxCol
		skeletonWrap.Visible = on and hub.state.esp_skeleton == true
		headDot.Visible = on and hub.state.esp_head_dot == true
		hpTrack.Visible = on and hub.state.esp_health_bar == true
		ammoTrack.Visible = on and hub.state.esp_ammo_bar == true
		nameLbl.Visible = on and hub.state.esp_name == true
		wepLbl.Visible = on and hub.state.esp_weapon == true
		distLbl.Visible = on and hub.state.esp_distance == true
		flagsWrap.Visible = on and hub.state.esp_flags == true
		tracerLine.Visible = on and hub.state.esp_tracer == true
		tracerLine.BackgroundColor3 = boxCol

		local wepY = (hub.state.esp_ammo_bar == true) and 14 or 6
		wepLbl.Position = UDim2.new(0.5, 0, 1, wepY)
		distLbl.Position = UDim2.new(0.5, 0, 1, wepY + (wepLbl.Visible and 14 or 0))
	end

	hub.espBobUpdater = function(elapsed)
		if not subtab.page.Visible or not hub.visible then
			return
		end
		local bob = math.sin(elapsed * 2.4) * 3.5
		rig.Position = UDim2.new(0.5, 0, 0.5, bob)
		if tracerLine.Visible then
			local w = stage.AbsoluteSize.X
			local h = stage.AbsoluteSize.Y
			setLine(tracerLine, w * 0.5, h, w * 0.5, h * 0.5 + 112 + bob, 1.3, nil, nil)
		end
	end

	hub.widgetUpdaters.esp = refreshEsp
	task.defer(refreshEsp)
end

local function buildCrosshairWidget(hub, subtab)
	local sec = subtab:addSection("Crosshair", "right", "VISIBLE")
	local stage = mk("Frame", {
		Size = UDim2.new(1, 0, 0, isMobile and 204 or 310),
		BackgroundColor3 = pal.canvasBg,
		ClipsDescendants = true,
		Parent = sec.card,
	})
	corner(stage, 8)
	outline(stage, pal.border, 0.92, 1)

	for i = 1, 9 do
		mk("Frame", {
			Position = UDim2.fromScale(i / 10, 0),
			Size = UDim2.new(0, 1, 1, 0),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.96,
			BorderSizePixel = 0,
			Parent = stage,
		})
		mk("Frame", {
			Position = UDim2.fromScale(0, i / 10),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.96,
			BorderSizePixel = 0,
			Parent = stage,
		})
	end

	local function buildReticle(parent)
		local root = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(4, 4),
			BackgroundTransparency = 1,
			Parent = parent,
		})
		local arms = {}
		for i = 1, 4 do
			local arm = mk("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = rgb(255, 255, 255),
				BorderSizePixel = 0,
				Parent = root,
			})
			local st = outline(arm, rgb(0, 0, 0), 0.15, 1)
			arms[i] = { frame = arm, stroke = st }
		end
		local dot = mk("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(3, 3),
			BackgroundColor3 = rgb(255, 255, 255),
			BorderSizePixel = 0,
			Parent = root,
		})
		corner(dot, 99)
		return { root = root, arms = arms, dot = dot }
	end

	local previewReticle = buildReticle(stage)
	local screenReticle = buildReticle(hub.screenCrosshair)

	local starLbl = mk("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0.5, 26),
		Size = UDim2.fromOffset(100, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.Code,
		Text = "starlight",
		TextColor3 = rgb(255, 255, 255),
		TextSize = 11,
		Parent = stage,
	})

	local function applyReticle(ret)
		local on = hub.state.xh_enabled == true
		local col = hub.state.xh_color or rgb(255, 255, 255)
		local len = hub.state.xh_size or 10
		local gap = hub.state.xh_gap or 4
		local thick = hub.state.xh_thick or 2
		local outlineOn = hub.state.xh_outline == true

		ret.root.Visible = on
		local half = gap + len * 0.5
		local configs = {
			{ UDim2.new(0.5, 0, 0.5, -half), UDim2.fromOffset(thick, len) },
			{ UDim2.new(0.5, 0, 0.5, half), UDim2.fromOffset(thick, len) },
			{ UDim2.new(0.5, -half, 0.5, 0), UDim2.fromOffset(len, thick) },
			{ UDim2.new(0.5, half, 0.5, 0), UDim2.fromOffset(len, thick) },
		}
		for i, c in ipairs(configs) do
			local a = ret.arms[i]
			a.frame.Position = c[1]
			a.frame.Size = c[2]
			a.frame.BackgroundColor3 = col
			a.stroke.Transparency = outlineOn and 0.15 or 1
		end
		ret.dot.Visible = hub.state.xh_dot == true
		ret.dot.Size = UDim2.fromOffset(math.max(2, thick + 1), math.max(2, thick + 1))
		ret.dot.BackgroundColor3 = col
	end

	local function refreshCrosshair()
		local on = hub.state.xh_enabled == true
		sec.rightTagLabel.Text = on and "VISIBLE" or "HIDDEN"
		applyReticle(previewReticle)
		applyReticle(screenReticle)
		hub.screenCrosshair.Visible = on and (hub.state.xh_on_screen == true)
		starLbl.Visible = on and (hub.state.xh_text == true)
		starLbl.TextColor3 = hub.state.xh_color or rgb(255, 255, 255)
		starLbl.Position = UDim2.new(0.5, 0, 0.5, (hub.state.xh_gap or 4) + (hub.state.xh_size or 10) + 12)
	end

	local angle = 0
	hub.crosshairSpinUpdater = function(dt)
		if hub.state.xh_spin == true then
			angle = (angle + dt * (hub.state.xh_spin_spd or 90)) % 360
			previewReticle.root.Rotation = angle
			screenReticle.root.Rotation = angle
		else
			previewReticle.root.Rotation = 0
			screenReticle.root.Rotation = 0
		end
	end

	hub.widgetUpdaters.crosshair = refreshCrosshair
	task.defer(refreshCrosshair)
end

local function buildConfigsPanel(hub, subtab)
	local profSec = subtab:addSection("Config Profiles", "left", "Active: " .. hub.profileName)

	local createRow = mk("Frame", {
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundTransparency = 1,
		Parent = profSec.card,
	})
	local nameInput = mk("TextBox", {
		Size = UDim2.new(1, -80, 1, 0),
		BackgroundColor3 = pal.border,
		BackgroundTransparency = 0.95,
		Font = Enum.Font.GothamMedium,
		PlaceholderText = "New profile name...",
		PlaceholderColor3 = pal.textMuted,
		Text = "",
		TextColor3 = pal.textPrimary,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		Parent = createRow,
	})
	corner(nameInput, 8)
	outline(nameInput, pal.border, 0.9, 1)
	padding(nameInput, 0, 10, 0, 10)

	local createBtn = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.fromOffset(72, 32),
		BackgroundColor3 = hub.accent,
		Font = Enum.Font.GothamBold,
		Text = "Create",
		TextColor3 = pal.accentInk,
		TextSize = 12,
		AutoButtonColor = false,
		Parent = createRow,
	})
	corner(createBtn, 8)
	hub:_bindAccent(function(c)
		createBtn.BackgroundColor3 = c
	end)

	local listWrap = mk("Frame", {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		Parent = profSec.card,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 6),
		}),
	})

	local function renderProfiles()
		profSec.rightTagLabel.Text = "Active: " .. hub.profileName
		hub.wmProfileLabel.Text = hub.profileName
		for _, ch in ipairs(listWrap:GetChildren()) do
			if ch:IsA("Frame") then
				ch:Destroy()
			end
		end

		local names = {}
		for k in pairs(hub.savedProfiles) do
			table.insert(names, k)
		end
		table.sort(names)

		for _, pName in ipairs(names) do
			local isAct = (pName == hub.profileName)
			local row = mk("Frame", {
				Size = UDim2.new(1, 0, 0, 36),
				BackgroundColor3 = pal.border,
				BackgroundTransparency = 0.96,
				Parent = listWrap,
			})
			corner(row, 8)
			outline(row, pal.border, isAct and 0.72 or 0.93, 1)
			padding(row, 0, 8, 0, 10)

			local dot = mk("Frame", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 0, 0.5, 0),
				Size = UDim2.fromOffset(7, 7),
				BackgroundColor3 = isAct and pal.emerald or pal.textMuted,
				Parent = row,
			})
			corner(dot, 99)

			mk("TextLabel", {
				Position = UDim2.fromOffset(15, 0),
				Size = UDim2.new(1, -145, 1, 0),
				BackgroundTransparency = 1,
				Font = isAct and Enum.Font.GothamBold or Enum.Font.GothamMedium,
				Text = pName,
				TextColor3 = pal.textPrimary,
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				Parent = row,
			})

			local actions = mk("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.new(0, 0, 0, 24),
				BackgroundTransparency = 1,
				Parent = row,
			}, {
				mk("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					Padding = UDim.new(0, 5),
				}),
			})

			local function makeMiniBtn(lbl, bg, col, cb)
				local mb = mk("TextButton", {
					AutomaticSize = Enum.AutomaticSize.X,
					Size = UDim2.new(0, 0, 0, 22),
					BackgroundColor3 = bg,
					BackgroundTransparency = 0.84,
					Font = Enum.Font.GothamMedium,
					Text = lbl,
					TextColor3 = col,
					TextSize = 10,
					AutoButtonColor = false,
					Parent = actions,
				})
				corner(mb, 5)
				padding(mb, 0, 8, 0, 8)
				mb.MouseButton1Click:Connect(function()
					hub:playSfx("click")
					cb()
				end)
			end

			makeMiniBtn("Load", pal.border, pal.textPrimary, function()
				hub.profileName = pName
				if hub.savedProfiles[pName] then
					hub:applySnapshot(hub.savedProfiles[pName])
				end
				renderProfiles()
				hub:notify("Profile Loaded", pName)
			end)
			makeMiniBtn("Save", pal.border, pal.textPrimary, function()
				hub.profileName = pName
				hub.savedProfiles[pName] = hub:captureSnapshot()
				renderProfiles()
				hub:notify("Profile Saved", pName)
			end)
			if pName ~= "Default" then
				makeMiniBtn("Del", pal.rose, pal.rose, function()
					hub.savedProfiles[pName] = nil
					if hub.profileName == pName then
						hub.profileName = "Default"
					end
					renderProfiles()
					hub:notify("Profile Deleted", pName)
				end)
			end
		end
	end

	hub:_track(createBtn.MouseButton1Click:Connect(function()
		hub:playSfx("click")
		local name = (nameInput.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
		if name == "" then
			return
		end
		hub.profileName = name
		hub.savedProfiles[name] = hub:captureSnapshot()
		nameInput.Text = ""
		renderProfiles()
		hub:notify("Profile Created", name)
	end))

	local ioSec = subtab:addSection("Import / Export", "right")
	mk("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		Text = "Export your Starlight Hub v1 profile, cosmetics loadout, ESP colors, and settings as JSON, or import a shared config.",
		TextColor3 = pal.textSecondary,
		TextSize = 11,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = ioSec.card,
	})
	ioSec:addButton({
		label = "Export JSON",
		callback = function()
			hub:openConfigModal("export")
		end,
	})
	ioSec:addButton({
		label = "Import JSON",
		secondary = true,
		callback = function()
			hub:openConfigModal("import")
		end,
	})

	hub.savedProfiles.Default = hub:captureSnapshot()
	renderProfiles()
end


-- cosmetics engine & browser
local function createSkinEngine(hub)
	local eng = {
		ready = false,
		catalog = { Skins = {}, Wraps = {}, Charms = {}, Finishers = {}, Images = {}, WeaponImages = {}, Weapons = {} },
		hooks = {},
		mods = {},
		wrapModel = nil,
		wrapTextures = nil,
		charmsFolder = nil,
	}

	local function safeReq(inst)
		if not inst then return nil end
		local ok, mod = pcall(require, inst)
		return ok and mod or nil
	end

	local function findPath(root, parts, waitSec)
		local cur = root
		for _, p in ipairs(parts) do
			if not cur then return nil end
			if waitSec and waitSec > 0 then
				cur = cur:FindFirstChild(p) or cur:WaitForChild(p, waitSec)
			else
				cur = cur:FindFirstChild(p)
			end
		end
		return cur
	end

	local function normAsset(val)
		if type(val) == "number" and val > 0 then
			return "rbxassetid://" .. tostring(val)
		end
		if type(val) == "string" and val ~= "" then
			if val:match("^%d+$") then
				return "rbxassetid://" .. val
			end
			return val
		end
		return nil
	end

	function eng:refreshAssets()
		if not lp then return end
		if not self.wrapModel then
			local m = findPath(lp, { "PlayerScripts", "Assets", "Misc", "Wrap" })
			if m and m:IsA("Model") then self.wrapModel = m end
		end
		if not self.wrapTextures then
			self.wrapTextures = findPath(lp, { "PlayerScripts", "Assets", "WrapTextures" })
		end
		if not self.charmsFolder then
			self.charmsFolder = findPath(lp, { "PlayerScripts", "Assets", "Charms" })
		end
	end

	function eng:applyWrapToModel(model, wrapName, inverted)
		local cosMod = self.mods.CosmeticLibrary
		if not cosMod or type(cosMod.Cosmetics) ~= "table" then return end
		local info = cosMod.Cosmetics[wrapName]
		if type(info) ~= "table" or type(info.WrapGroups) ~= "table" then return end
		local wrapGroups = info.WrapGroups
		self:refreshAssets()
		local texRoot = self.wrapTextures

		local list = model:GetDescendants()
		table.insert(list, model)
		for _, inst in ipairs(list) do
			if inst:HasTag("Wrappable") then
				local grpIdx = inst:GetAttribute("WrapGroup")
				if type(grpIdx) == "number" then
					if inverted then
						if grpIdx == 1 then grpIdx = 2 elseif grpIdx == 2 then grpIdx = 1 end
					end
					local g = wrapGroups[grpIdx] or {}
					local ignTrans = inst:GetAttribute("IgnoreTransparency") == true
					local ignMat = inst:GetAttribute("IgnoreMaterial") == true

					for _, ch in ipairs(inst:GetChildren()) do
						if ch:IsA("SurfaceAppearance") then
							ch:Destroy()
						end
					end

					if inst:IsA("BasePart") then
						if g.Color then inst.Color = g.Color end
						if g.Reflectance ~= nil then inst.Reflectance = g.Reflectance end
						if not ignTrans and g.Transparency ~= nil then
							inst.Transparency = g.Transparency
						end
						if not ignMat then
							if g.Material then
								local skipT = ignTrans and g.Material == Enum.Material.ForceField
								if not skipT then inst.Material = g.Material end
							end
							if g.MaterialVariant then inst.MaterialVariant = g.MaterialVariant end
						end
						if inst:IsA("MeshPart") then
							inst.TextureID = ""
						end
						if not ignMat and g.Textures and texRoot then
							local tFolder = texRoot:FindFirstChild(g.Textures)
							if tFolder then
								for _, tx in ipairs(tFolder:GetChildren()) do
									tx:Clone().Parent = inst
								end
							end
						end
					elseif inst:IsA("Decal") then
						if not ignTrans and g.Transparency ~= nil then inst.Transparency = g.Transparency end
					elseif inst:IsA("Beam") or inst:IsA("Trail") or inst:IsA("ParticleEmitter") then
						if g.Color then inst.Color = ColorSequence.new(g.Color) end
					elseif inst:IsA("Frame") then
						if g.Color then inst.BackgroundColor3 = g.Color end
						if not ignTrans and g.Transparency ~= nil then inst.BackgroundTransparency = g.Transparency end
					elseif inst:IsA("ImageLabel") then
						if g.Color then inst.ImageColor3 = g.Color end
						if not ignTrans and g.Transparency ~= nil then inst.ImageTransparency = g.Transparency end
					elseif inst:IsA("Light") then
						if g.Color then inst.Color = g.Color end
						if not ignTrans and g.Transparency ~= nil then
							inst.Brightness = inst.Brightness * (1 - g.Transparency)
						end
					elseif inst:IsA("RopeConstraint") or inst:IsA("SpringConstraint") then
						if g.Color then inst.Color = BrickColor.new(g.Color) end
					end
				end
			end
		end
	end

	function eng:loadCatalog()
		local cosMod = safeReq(findPath(RepStorage, { "Modules", "CosmeticLibrary" }))
		local itemMod = safeReq(findPath(RepStorage, { "Modules", "ItemLibrary" }))
		self.mods.CosmeticLibrary = cosMod
		self.mods.ItemLibrary = itemMod
		self:refreshAssets()

		local cat = { Skins = {}, Wraps = {}, Charms = {}, Finishers = {}, Images = {}, WeaponImages = {}, Weapons = {} }
		local wepSet = {}

		if itemMod and type(itemMod.Items) == "table" then
			for wName, wInfo in pairs(itemMod.Items) do
				wepSet[wName] = true
				if type(wInfo) == "table" then
					local wImg = normAsset(wInfo.Image or wInfo.Icon or wInfo.Thumbnail)
					if wImg then
						cat.WeaponImages[wName] = wImg
					end
				end
			end
		end

		if cosMod and type(cosMod.Cosmetics) == "table" then
			for name, info in pairs(cosMod.Cosmetics) do
				if type(info) == "table" then
					local cType = info.Type
					local img = normAsset(info.Image or info.Icon or info.Texture or info.TextureID)
					if img then
						cat.Images[name] = img
					end
					if cType == "Skin" then
						local w = info.ItemName or "Unknown"
						wepSet[w] = true
						cat.Skins[w] = cat.Skins[w] or {}
						table.insert(cat.Skins[w], { id = name, name = name, weapon = w, image = img })
						if not cat.WeaponImages[w] and img then
							cat.WeaponImages[w] = img
						end
					elseif cType == "Wrap" then
						local c1, c2 = nil, nil
						if type(info.WrapGroups) == "table" then
							if type(info.WrapGroups[1]) == "table" and typeof(info.WrapGroups[1].Color) == "Color3" then
								c1 = info.WrapGroups[1].Color
							end
							if type(info.WrapGroups[2]) == "table" and typeof(info.WrapGroups[2].Color) == "Color3" then
								c2 = info.WrapGroups[2].Color
							end
						end
						table.insert(cat.Wraps, { id = name, name = name, image = img, color1 = c1, color2 = c2 })
					elseif cType == "Charm" then
						table.insert(cat.Charms, { id = name, name = name, image = img })
					elseif cType == "Finisher" then
						table.insert(cat.Finishers, { id = name, name = name, image = img })
					end
				end
			end
			self.ready = true
		else
			for _, s in ipairs(COSMETIC_CATALOG.skins) do
				local w = s.weapon or "Assault Rifle"
				wepSet[w] = true
				cat.Skins[w] = cat.Skins[w] or {}
				table.insert(cat.Skins[w], { id = s.id, name = s.name, weapon = w })
			end
			for _, w in ipairs(COSMETIC_CATALOG.wraps) do
				table.insert(cat.Wraps, { id = w.id, name = w.name })
			end
			for _, c in ipairs(COSMETIC_CATALOG.charms) do
				table.insert(cat.Charms, { id = c.id, name = c.name })
			end
			for _, f in ipairs(COSMETIC_CATALOG.finishers) do
				table.insert(cat.Finishers, { id = f.id, name = f.name })
			end
		end

		for w in pairs(wepSet) do
			table.insert(cat.Weapons, w)
		end
		table.sort(cat.Weapons)
		for _, list in pairs(cat.Skins) do
			table.sort(list, function(a, b) return a.name < b.name end)
		end
		table.sort(cat.Wraps, function(a, b) return a.name < b.name end)
		table.sort(cat.Charms, function(a, b) return a.name < b.name end)
		table.sort(cat.Finishers, function(a, b) return a.name < b.name end)

		self.catalog = cat
	end

	function eng:getChoice(weapon, kind)
		local wTbl = hub.skinChoices[weapon]
		if wTbl and wTbl[kind] ~= nil then
			return wTbl[kind]
		end
		local allTbl = hub.skinChoices.All
		return allTbl and allTbl[kind] or nil
	end

	function eng:setChoice(weapon, kind, val)
		local key = weapon or "All"
		hub.skinChoices[key] = hub.skinChoices[key] or {}
		hub.skinChoices[key][kind] = val
		if kind == "Skin" then hub.equippedCosmetics.skin = val or "" end
		if kind == "Wrap" then hub.equippedCosmetics.wrap = val or "" end
		if kind == "Charm" then hub.equippedCosmetics.charm = val or "" end
		if kind == "Finisher" then hub.equippedCosmetics.finisher = val or "" end
		self:applyLive()
	end

	function eng:installHooks()
		if not self.ready then return end
		local ps = lp and lp:FindFirstChild("PlayerScripts")
		if not ps then return end

		local pdc = safeReq(findPath(ps, { "Controllers", "PlayerDataController" }))
		local fc = safeReq(findPath(ps, { "Controllers", "FighterController" }))
		local cItem = safeReq(findPath(ps, { "Modules", "ClientReplicatedClasses", "ClientFighter", "ClientItem" }))
		self.mods.PlayerDataController = pdc
		self.mods.FighterController = fc
		self.mods.ClientItem = cItem

		local hf = hookfunction
		if pdc and type(pdc.Get) == "function" then
			local origGet = pdc.Get
			local function hookedGet(selfArg, key, ...)
				local res = origGet(selfArg, key, ...)
				if hub.state.cos_en and hub.state.cos_unlock and key == "Cosmetics" and type(res) == "table" then
					local out = table.clone(res)
					local cosLib = self.mods.CosmeticLibrary
					if cosLib and type(cosLib.Cosmetics) == "table" then
						for cName, info in pairs(cosLib.Cosmetics) do
							if out[cName] == nil then
								if info.Type == "Wrap" or info.Type == "Charm" or info.Type == "Finisher" then
									local allW = {}
									for _, w in ipairs(self.catalog.Weapons) do
										allW[w] = true
									end
									out[cName] = allW
								else
									out[cName] = true
								end
							end
						end
					end
					return out
				end
				return res
			end
			if type(hf) == "function" then
				local ok, old = pcall(hf, pdc.Get, hookedGet)
				if ok then
					origGet = old
					table.insert(self.hooks, function() pcall(hf, pdc.Get, origGet) end)
				end
			else
				pdc.Get = hookedGet
				table.insert(self.hooks, function() pdc.Get = origGet end)
			end
		end

		if cItem and type(cItem.GetCosmetic) == "function" then
			local origCos = cItem.GetCosmetic
			local function hookedCos(itemSelf, cType, ...)
				if hub.state.cos_en and hub.state.cos_custom_loadout and type(itemSelf) == "table" then
					local owner = itemSelf.ClientFighter and itemSelf.ClientFighter.Player
					if owner == lp or owner == nil then
						local wName = itemSelf.Name or (itemSelf.Info and itemSelf.Info.Name)
						if wName then
							local picked = self:getChoice(wName, cType)
							if picked and picked ~= "" then
								if cType == "Wrap" and self:getChoice(wName, "InvertedWrap") then
									return picked, true
								end
								return picked
							end
						end
					end
				end
				return origCos(itemSelf, cType, ...)
			end
			if type(hf) == "function" then
				local ok, old = pcall(hf, cItem.GetCosmetic, hookedCos)
				if ok then
					origCos = old
					table.insert(self.hooks, function() pcall(hf, cItem.GetCosmetic, origCos) end)
				end
			else
				cItem.GetCosmetic = hookedCos
				table.insert(self.hooks, function() cItem.GetCosmetic = origCos end)
			end
		end
	end

	function eng:applyLive()
		if not self.ready or not hub.state.cos_en then return end
		local fc = self.mods.FighterController
		if not fc then return end
		pcall(function()
			local fighter = (type(fc.GetFighter) == "function" and fc:GetFighter(lp)) or fc.LocalFighter
			if not fighter or type(fighter.Items) ~= "table" then return end
			for _, item in pairs(fighter.Items) do
				if type(item) == "table" then
					local wName = item.Name
					if wName and type(item.UpdateCosmetics) == "function" then
						pcall(item.UpdateCosmetics, item)
					elseif wName and type(item.RefreshViewModel) == "function" then
						pcall(item.RefreshViewModel, item)
					end
				end
			end
		end)
	end

	function eng:reroll(targetWeapon)
		local weps = (targetWeapon and targetWeapon ~= "All") and { targetWeapon } or self.catalog.Weapons
		for _, w in ipairs(weps) do
			local skins = self.catalog.Skins[w]
			if skins and #skins > 0 then
				self:setChoice(w, "Skin", skins[math.random(1, #skins)].id)
			end
			if #self.catalog.Wraps > 0 then
				self:setChoice(w, "Wrap", self.catalog.Wraps[math.random(1, #self.catalog.Wraps)].id)
			end
			if #self.catalog.Charms > 0 then
				self:setChoice(w, "Charm", self.catalog.Charms[math.random(1, #self.catalog.Charms)].id)
			end
			if #self.catalog.Finishers > 0 then
				self:setChoice(w, "Finisher", self.catalog.Finishers[math.random(1, #self.catalog.Finishers)].id)
			end
		end
		hub:_refreshWidgets()
	end

	function eng:destroy()
		for _, unhook in ipairs(self.hooks) do
			pcall(unhook)
		end
		table.clear(self.hooks)
	end

	eng:loadCatalog()
	eng:installHooks()
	return eng
end

local WRAP_CAM_CF = CFrame.Angles(0, 3.4906585039886591, 0) * CFrame.Angles(-0.26179938779914941, 0, 0) * CFrame.new(0, 0, 1.05)

local function buildCosmeticsBrowser(hub, subtab)
	local eng = hub.skinEngine
	local activeKind = "Skin"
	local activeWeapon = "All"
	local renderGen = 0
	local trackedCards = {}

	local cats = {
		{ kind = "Skin", label = "Skins" },
		{ kind = "Wrap", label = "Wraps" },
		{ kind = "Charm", label = "Charms" },
		{ kind = "Finisher", label = "Finishers" },
	}

	local sec = subtab:addSection("Cosmetics", "left", "0 items")

	-- Row 1: categories on left + weapon dropdown (with weapon image) on right
	local row1 = mk("Frame", {
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 1,
		Parent = sec.card,
	})

	local catRow = mk("Frame", {
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, 0),
		BackgroundTransparency = 1,
		Parent = row1,
	}, {
		mk("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 4),
		}),
	})

	local wepBtn = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(isMobile and 146 or 184, 26),
		BackgroundColor3 = pal.surfaceBg,
		BackgroundTransparency = 0.25,
		Text = "",
		AutoButtonColor = false,
		Parent = row1,
	})
	corner(wepBtn, 7)
	outline(wepBtn, pal.border, 0.88, 1)
	padding(wepBtn, 0, 8, 0, 7)

	local wepIcon = mk("ImageLabel", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		BackgroundTransparency = 1,
		Image = icons.crosshair,
		ImageColor3 = pal.textSecondary,
		ScaleType = Enum.ScaleType.Fit,
		Parent = wepBtn,
	})

	local wepLbl = mk("TextLabel", {
		Position = UDim2.fromOffset(21, 0),
		Size = UDim2.new(1, -35, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		Text = "All Weapons",
		TextColor3 = pal.textPrimary,
		TextSize = 11,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = wepBtn,
	})
	local wepChevWrap = mk("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(11, 11),
		BackgroundTransparency = 1,
		Parent = wepBtn,
	})
	local wepChev = newIcon(wepChevWrap, "chevronDown", 10, pal.textSecondary, 4)

	-- Row 2: search bar + Invert (on Wraps) + Clear
	local row2 = mk("Frame", {
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundTransparency = 1,
		Parent = sec.card,
	})

	local searchBox = mk("TextBox", {
		Size = UDim2.new(1, -68, 1, 0),
		BackgroundColor3 = pal.canvasBg,
		BackgroundTransparency = 0.2,
		Font = Enum.Font.GothamMedium,
		PlaceholderText = "Search...",
		PlaceholderColor3 = pal.textMuted,
		Text = "",
		TextColor3 = pal.textPrimary,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		Parent = row2,
	})
	corner(searchBox, 7)
	outline(searchBox, pal.border, 0.9, 1)
	padding(searchBox, 0, 9, 0, 9)

	local invBtn = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -66, 0.5, 0),
		Size = UDim2.fromOffset(64, 28),
		BackgroundColor3 = pal.surfaceBg,
		BackgroundTransparency = 0.25,
		Font = Enum.Font.GothamMedium,
		Text = "Invert",
		TextColor3 = pal.textSecondary,
		TextSize = 10,
		AutoButtonColor = false,
		Visible = false,
		Parent = row2,
	})
	corner(invBtn, 7)
	outline(invBtn, pal.border, 0.88, 1)

	local clearBtn = mk("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(60, 28),
		BackgroundColor3 = pal.surfaceBg,
		BackgroundTransparency = 0.2,
		Font = Enum.Font.GothamMedium,
		Text = "Clear",
		TextColor3 = pal.textPrimary,
		TextSize = 11,
		AutoButtonColor = false,
		Parent = row2,
	})
	corner(clearBtn, 7)
	outline(clearBtn, pal.border, 0.88, 1)

	-- 4-column box grid with name below
	local gridWrap = mk("Frame", {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		BackgroundTransparency = 1,
		Parent = sec.card,
	}, {
		mk("UIGridLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			CellSize = isMobile and UDim2.new(0.25, -6, 0, 94) or UDim2.new(0.25, -7, 0, 128),
			CellPadding = UDim2.fromOffset(isMobile and 7 or 9, isMobile and 8 or 10),
		}),
	})

	local catBtns = {}
	local function getItems()
		local cat = eng.catalog
		if activeKind == "Skin" then
			if activeWeapon == "All" then
				local all = {}
				for _, w in ipairs(cat.Weapons) do
					for _, s in ipairs(cat.Skins[w] or {}) do
						table.insert(all, s)
					end
				end
				return all
			end
			return cat.Skins[activeWeapon] or {}
		elseif activeKind == "Wrap" then
			return cat.Wraps
		elseif activeKind == "Charm" then
			return cat.Charms
		else
			return cat.Finishers
		end
	end

	local function mountViewport(entry)
		if entry.vp and entry.vp.Parent then return end
		eng:refreshAssets()
		if entry.kind == "Wrap" then
			local tpl = eng.wrapModel
			if not tpl then return end
			local ok, vf = pcall(function()
				local frame = mk("ViewportFrame", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Ambient = rgb(215, 215, 225),
					LightColor = rgb(255, 255, 255),
					LightDirection = Vector3.new(-1, -1, -1),
					ZIndex = 2,
					Parent = entry.content,
				})
				local cam = Instance.new("Camera")
				cam.FieldOfView = 25
				cam.CFrame = WRAP_CAM_CF
				cam.Parent = frame
				frame.CurrentCamera = cam
				local clone = tpl:Clone()
				clone:PivotTo(CFrame.identity)
				eng:applyWrapToModel(clone, entry.name, entry.inv)
				clone.Parent = frame
				return frame
			end)
			if ok and vf then
				entry.vp = vf
				if entry.fb then entry.fb.Visible = false end
			end
		elseif entry.kind == "Charm" then
			local folder = eng.charmsFolder
			if not folder then return end
			local mdl = folder:FindFirstChild(entry.name)
			if not mdl then return end
			local ok, vf = pcall(function()
				local frame = mk("ViewportFrame", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Ambient = rgb(215, 215, 225),
					LightColor = rgb(255, 255, 255),
					LightDirection = Vector3.new(-1, -1, -1),
					ZIndex = 2,
					Parent = entry.content,
				})
				local clone = mdl:Clone()
				local dist = 0.42
				if clone:IsA("Model") then
					local prim = clone:FindFirstChild("Primary")
					if prim and prim:IsA("BasePart") then
						clone.PrimaryPart = prim
					end
					local hook = clone:FindFirstChild("Hook")
					if hook then hook:Destroy() end
					clone:PivotTo(CFrame.identity)
					local cf, sz = clone:GetBoundingBox()
					clone:PivotTo(CFrame.new(-cf.Position))
					local maxDim = math.max(sz.X, sz.Y, sz.Z, 0.08)
					dist = maxDim * 2.4
				elseif clone:IsA("BasePart") then
					clone.CFrame = CFrame.identity
					local maxDim = math.max(clone.Size.X, clone.Size.Y, clone.Size.Z, 0.08)
					dist = maxDim * 2.4
				end
				local cam = Instance.new("Camera")
				cam.FieldOfView = 28
				cam.CFrame = CFrame.Angles(0, 3.628, 0) * CFrame.Angles(-0.26, 0, 0) * CFrame.new(0, 0, dist)
				cam.Parent = frame
				frame.CurrentCamera = cam
				clone.Parent = frame
				return frame
			end)
			if ok and vf then
				entry.vp = vf
				if entry.fb then entry.fb.Visible = false end
			end
		end
	end

	local function unmountViewport(entry)
		if entry.vp then
			entry.vp:Destroy()
			entry.vp = nil
			if entry.fb then entry.fb.Visible = true end
		end
	end

	-- only keep 3D Viewports mounted for cards currently visible on screen (prevents mobile GPU blanking/lag)
	local function syncVisibleViewports()
		if not subtab.page.Visible or #trackedCards == 0 then return end
		local pTop = subtab.page.AbsolutePosition.Y - 120
		local pBot = subtab.page.AbsolutePosition.Y + subtab.page.AbsoluteSize.Y + 120
		local activeCount = 0
		local maxActive = isMobile and 16 or 28

		for _, entry in ipairs(trackedCards) do
			if entry.cell and entry.cell.Parent then
				local y = entry.cell.AbsolutePosition.Y
				local h = entry.cell.AbsoluteSize.Y
				local inView = (y + h >= pTop) and (y <= pBot)
				if inView and activeCount < maxActive then
					activeCount = activeCount + 1
					mountViewport(entry)
				else
					unmountViewport(entry)
				end
			end
		end
	end

	hub:_track(subtab.page:GetPropertyChangedSignal("CanvasPosition"):Connect(syncVisibleViewports))

	local function renderGrid()
		renderGen = renderGen + 1
		local myGen = renderGen
		table.clear(trackedCards)

		for _, ch in ipairs(gridWrap:GetChildren()) do
			if ch:IsA("Frame") or ch:IsA("TextButton") or ch:IsA("TextLabel") then
				ch:Destroy()
			end
		end

		for k, b in pairs(catBtns) do
			local on = (k == activeKind)
			b.Font = on and Enum.Font.GothamBold or Enum.Font.GothamMedium
			b.BackgroundColor3 = on and hub.accent or pal.border
			b.BackgroundTransparency = on and 0 or 0.94
			b.TextColor3 = on and pal.accentInk or pal.textSecondary
		end

		local showInv = (activeKind == "Wrap")
		invBtn.Visible = showInv
		searchBox.Size = UDim2.new(1, showInv and -136 or -66, 1, 0)
		local invOn = eng:getChoice(activeWeapon, "InvertedWrap") == true
		invBtn.Text = invOn and "Invert ✓" or "Invert"
		invBtn.TextColor3 = invOn and pal.accentInk or pal.textSecondary
		invBtn.BackgroundColor3 = invOn and hub.accent or pal.surfaceBg
		invBtn.BackgroundTransparency = invOn and 0 or 0.25

		local q = string.lower(searchBox.Text or "")
		local list = getItems()
		local shown = 0
		local nameH = isMobile and 18 or 22

		for _, item in ipairs(list) do
			local hay = string.lower(item.name .. " " .. (item.weapon or ""))
			if q == "" or string.find(hay, q, 1, true) then
				shown = shown + 1
				local slotWep = (activeKind == "Skin" and item.weapon) or activeWeapon
				local equipped = (eng:getChoice(slotWep, activeKind) == item.id)

				local cell = mk("Frame", {
					BackgroundTransparency = 1,
					Parent = gridWrap,
				})

				local box = mk("TextButton", {
					Size = UDim2.new(1, 0, 1, -(nameH + 4)),
					BackgroundColor3 = equipped and pal.surfaceBg or pal.surfaceBg,
					BackgroundTransparency = equipped and 0.15 or 0.48,
					Text = "",
					AutoButtonColor = false,
					ClipsDescendants = true,
					Parent = cell,
				})
				corner(box, 9)
				local bStroke = outline(box, equipped and hub.accent or pal.border, equipped and 0.1 or 0.88, equipped and 1.5 or 1)

				if equipped then
					local badge = mk("Frame", {
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, -4, 0, 4),
						Size = UDim2.fromOffset(16, 16),
						BackgroundColor3 = hub.accent,
						ZIndex = 6,
						Parent = box,
					})
					corner(badge, 99)
					newIcon(badge, "check", 10, pal.accentInk, 7)

					local glow = mk("Frame", {
						AnchorPoint = Vector2.new(0.5, 1),
						Position = UDim2.fromScale(0.5, 1),
						Size = UDim2.new(0.65, 0, 0, 2),
						BackgroundColor3 = hub.accent,
						BorderSizePixel = 0,
						ZIndex = 5,
						Parent = box,
					})
					corner(glow, 99)
				end

				local content = mk("Frame", {
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Parent = box,
				})

				if activeKind == "Wrap" then
					local c1 = item.color1 or rgb(72, 78, 98)
					local c2 = item.color2 or c1
					local fb = mk("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						Size = UDim2.fromScale(0.58, 0.58),
						BackgroundColor3 = rgb(255, 255, 255),
						BorderSizePixel = 0,
						Parent = content,
					})
					corner(fb, 8)
					mk("UIGradient", {
						Rotation = 45,
						Color = ColorSequence.new(invOn and c2 or c1, invOn and c1 or c2),
						Parent = fb,
					})
					table.insert(trackedCards, { kind = "Wrap", cell = cell, content = content, name = item.name, fb = fb, inv = invOn })
				elseif activeKind == "Charm" then
					if type(item.image) == "string" and item.image ~= "" then
						mk("ImageLabel", {
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromScale(0.5, 0.5),
							Size = UDim2.fromScale(0.78, 0.78),
							BackgroundTransparency = 1,
							Image = item.image,
							ScaleType = Enum.ScaleType.Fit,
							Parent = content,
						})
					else
						local fb = newIcon(content, "sparkles", 20, pal.textMuted, 1)
						table.insert(trackedCards, { kind = "Charm", cell = cell, content = content, name = item.name, fb = fb })
					end
				else
					local hasImg = type(item.image) == "string" and item.image ~= ""
					mk("ImageLabel", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						Size = UDim2.fromScale(0.8, 0.8),
						BackgroundTransparency = 1,
						Image = hasImg and item.image or icons.sparkles,
						ImageColor3 = hasImg and rgb(255, 255, 255) or pal.textMuted,
						ScaleType = Enum.ScaleType.Fit,
						Parent = content,
					})
				end

				-- item name centered below box
				mk("TextLabel", {
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.new(1, 0, 0, nameH),
					BackgroundTransparency = 1,
					Font = equipped and Enum.Font.GothamBold or Enum.Font.GothamMedium,
					Text = item.name,
					TextColor3 = equipped and hub.accent or pal.textPrimary,
					TextSize = isMobile and 10 or 11,
					TextTruncate = Enum.TextTruncate.AtEnd,
					TextXAlignment = Enum.TextXAlignment.Center,
					Parent = cell,
				})

				if not isMobile then
					box.MouseEnter:Connect(function()
						if not equipped then
							tw(bStroke, tSnap, { Transparency = 0.65 })
						end
					end)
					box.MouseLeave:Connect(function()
						if not equipped then
							tw(bStroke, tSnap, { Transparency = 0.88 })
						end
					end)
				end

				box.MouseButton1Click:Connect(function()
					hub:playSfx("click")
					if equipped then
						eng:setChoice(slotWep, activeKind, nil)
						hub:notify("Cosmetics", "Cleared " .. item.name)
					else
						eng:setChoice(slotWep, activeKind, item.id)
						hub:notify("Cosmetics", "Equipped " .. item.name)
					end
					renderGrid()
				end)
			end
		end

		sec.rightTagLabel.Text = tostring(shown) .. " items"
		if shown == 0 then
			mk("TextLabel", {
				Size = UDim2.new(1, 0, 0, 32),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				Text = "No matching cosmetics",
				TextColor3 = pal.textMuted,
				TextSize = 11,
				Parent = gridWrap,
			})
		end

		if #trackedCards > 0 then
			RS.RenderStepped:Once(function()
				if renderGen == myGen then
					syncVisibleViewports()
				end
			end)
			task.delay(0.08, function()
				if renderGen == myGen then
					syncVisibleViewports()
				end
			end)
		end
	end

	for _, c in ipairs(cats) do
		local b = mk("TextButton", {
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 0, 26),
			BackgroundColor3 = pal.border,
			BackgroundTransparency = 0.94,
			Font = Enum.Font.GothamMedium,
			Text = c.label,
			TextColor3 = pal.textSecondary,
			TextSize = isMobile and 10 or 11,
			AutoButtonColor = false,
			Parent = catRow,
		})
		corner(b, 7)
		padding(b, 0, isMobile and 8 or 10, 0, isMobile and 8 or 10)
		catBtns[c.kind] = b
		hub:_track(b.MouseButton1Click:Connect(function()
			hub:playSfx("tab")
			activeKind = c.kind
			renderGrid()
		end))
	end

	hub:_track(wepBtn.MouseButton1Click:Connect(function()
		hub:playSfx("click")
		local opts = { "All Weapons" }
		for _, w in ipairs(eng.catalog.Weapons) do
			table.insert(opts, w)
		end
		tw(wepChev, tFast, { Rotation = 180 })
		local wIcons = { ["All Weapons"] = icons.crosshair }
		for wName, wImg in pairs(eng.catalog.WeaponImages) do
			wIcons[wName] = wImg
		end
		hub:_openDropdownPortal(wepBtn, opts, activeWeapon == "All" and "All Weapons" or activeWeapon, function(chosen)
			tw(wepChev, tFast, { Rotation = 0 })
			activeWeapon = (chosen == "All Weapons") and "All" or chosen
			wepLbl.Text = chosen
			local wi = eng.catalog.WeaponImages[activeWeapon]
			if activeWeapon == "All" or not wi then
				wepIcon.Image = icons.crosshair
				wepIcon.ImageColor3 = pal.textSecondary
			else
				wepIcon.Image = wi
				wepIcon.ImageColor3 = rgb(255, 255, 255)
			end
			renderGrid()
		end, wIcons)
		local origClose = hub.activePortalClose
		hub.activePortalClose = function()
			tw(wepChev, tFast, { Rotation = 0 })
			if origClose then origClose() end
		end
	end))

	hub:_track(invBtn.MouseButton1Click:Connect(function()
		hub:playSfx("toggle")
		local cur = eng:getChoice(activeWeapon, "InvertedWrap") == true
		eng:setChoice(activeWeapon, "InvertedWrap", not cur)
		renderGrid()
	end))

	hub:_track(clearBtn.MouseButton1Click:Connect(function()
		hub:playSfx("click")
		if searchBox.Text ~= "" then
			searchBox.Text = ""
		else
			eng:setChoice(activeWeapon, activeKind, nil)
			hub:notify("Cosmetics", "Cleared " .. activeKind .. " for " .. activeWeapon)
		end
		renderGrid()
	end))

	hub:_track(searchBox:GetPropertyChangedSignal("Text"):Connect(renderGrid))
	hub.widgetUpdaters.cosmeticsBrowser = renderGrid
	task.defer(renderGrid)
end

function Window:destroy()
	if self.skinEngine then pcall(self.skinEngine.destroy, self.skinEngine) end
	self:_syncCursor(false)
	self:_closePortals()
	for _, conn in ipairs(self.connections) do
		if conn and conn.Connected then
			conn:Disconnect()
		end
	end
	table.clear(self.connections)
	if self.gui and self.gui.Parent then
		self.gui:Destroy()
	end
	if env._starlight == self then
		env._starlight = nil
	end
end

-- init
local function init()
	local hub = StarlightUI.new({
		title = "Starlight Hub",
		shortTitle = "Starlight",
		version = "v1",
		profileName = "Default",
		toggleKey = Enum.KeyCode.RightShift,
	})
	hub.skinEngine = createSkinEngine(hub)

	local function syncFovCircle()
		local show = hub.state.aim_draw_fov == true and hub.state.aim_fov_overlay == true
		hub.screenFovRing.Visible = show
		local rad = hub.state.aim_fov or 120
		hub.screenFovRing.Size = UDim2.fromOffset(rad * 2, rad * 2)
		hub.screenFovStroke.Color = hub.state.aim_draw_fov_color or rgb(255, 255, 255)
	end
	hub.widgetUpdaters.fovRing = syncFovCircle

	local combatTab = hub:addTab("Combat", "crosshair")

	local aimSub = combatTab:addSubtab("Aimbot")
	local actSec = aimSub:addSection("Activation", "left")
	actSec:addToggle({ id = "aim_enabled", label = "Enabled", desc = "Toggle aim assist state", default = true, keybind = Enum.UserInputType.MouseButton2 })
	actSec:addDropdown({ id = "aim_keymode", label = "Key Mode", options = { "Hold", "Toggle", "Always" }, default = "Hold" })
	actSec:addDropdown({ id = "aim_mode", label = "Mode", options = { "Mouse Move", "Camera", "Hybrid" }, default = "Mouse Move" })
	actSec:addDropdown({ id = "aim_part", label = "Target Part", options = { "Head", "Upper Torso", "HumanoidRootPart", "Closest Part", "Random" }, default = "Head" })
	actSec:addDropdown({ id = "aim_priority", label = "Priority", options = { "Closest to Crosshair", "Lowest Distance", "Lowest Health", "Threat Level" }, default = "Closest to Crosshair" })
	actSec:addDropdown({ id = "aim_style", label = "Style", options = { "Sticky", "Dynamic", "Switch on Kill" }, default = "Sticky" })

	local chkSec = aimSub:addSection("Checks & Filtering", "left")
	chkSec:addToggle({ id = "aim_team_check", label = "Team Check", desc = "Ignore teammates when locking", default = true })
	chkSec:addToggle({ id = "aim_wall_check", label = "Wall Check", desc = "Require line of sight visibility", default = true })
	chkSec:addToggle({ id = "aim_alive_check", label = "Alive Check", desc = "Skip knocked or eliminated players", default = true })
	chkSec:addToggle({ id = "aim_prediction", label = "Velocity Prediction", desc = "Lead moving targets smoothly", default = false })
	chkSec:addSlider({ id = "aim_pred_amt", label = "Prediction Factor", min = 0, max = 3, step = 0.1, unit = "x", default = 1.2 })

	local fovSec = aimSub:addSection("FOV & Smoothing", "right")
	fovSec:addSlider({ id = "aim_fov", label = "FOV Radius", min = 10, max = 500, step = 1, unit = " px", default = 120 })
	fovSec:addSlider({ id = "aim_max_dist", label = "Max Distance", min = 50, max = 3000, step = 25, unit = " studs", default = 1500 })
	fovSec:addToggle({ id = "aim_draw_fov", label = "Draw FOV Circle", desc = "Display target radius ring", default = true, color = rgb(255, 255, 255) })
	fovSec:addToggle({ id = "aim_fov_overlay", label = "Show Live FOV Ring", desc = "Render visual FOV ring on screen", default = false })
	fovSec:addToggle({ id = "aim_dynamic_fov", label = "Dynamic FOV", desc = "Scale radius with camera zoom", default = false })
	fovSec:addDropdown({
		id = "aim_easing",
		label = "Easing Preset",
		options = { "Custom", "Linear", "Exponential", "Sine Out", "Cubic" },
		default = "Custom",
		callback = function(preset)
			if hub.applyEasingPreset and preset ~= "Custom" then
				hub.applyEasingPreset(preset)
			end
		end,
	})
	fovSec:addSlider({ id = "aim_curve_strength", label = "Curve Strength", min = 0, max = 100, step = 1, unit = "%", default = 55 })
	fovSec:addSlider({ id = "aim_smoothness", label = "Smoothness", min = 0, max = 100, step = 1, unit = "%", default = 32 })
	fovSec:addSlider({ id = "aim_sensitivity", label = "Sensitivity", min = 10, max = 100, step = 1, unit = "%", default = 82 })

	buildCurveWidget(hub, aimSub)

	local silentSub = combatTab:addSubtab("Silent Aim")
	local silentL = silentSub:addSection("Silent Activation", "left")
	silentL:addToggle({ id = "silent_enabled", label = "Silent Aim", desc = "Redirect shots without moving camera", default = false, keybind = "None" })
	silentL:addToggle({ id = "silent_manip", label = "Manipulate", desc = "Expand valid firing angles", default = false })
	silentL:addToggle({ id = "silent_magic", label = "Magic Bullet", desc = "Wall-edge penetration redirect", default = false })
	silentL:addSlider({ id = "silent_hitchance", label = "Hit Chance", min = 0, max = 100, step = 1, unit = "%", default = 85 })
	silentL:addDropdown({ id = "silent_part", label = "Target Hitbox", options = { "Head", "Upper Torso", "HumanoidRootPart", "Closest Part" }, default = "Head" })
	silentL:addToggle({ id = "silent_follow_gun", label = "Follow Gunpoint", desc = "Anchor FOV to weapon muzzle", default = false })

	local silentR = silentSub:addSection("Silent FOV & Checks", "right")
	silentR:addToggle({ id = "silent_show_fov", label = "Show FOV", desc = "Render silent aim circle", default = true, color = rgb(165, 180, 252) })
	silentR:addToggle({ id = "silent_fill_fov", label = "Fill FOV", desc = "Soft translucent circle fill", default = false })
	silentR:addSlider({ id = "silent_fov_rad", label = "Silent FOV Radius", min = 10, max = 500, step = 1, unit = " px", default = 140 })
	silentR:addToggle({ id = "silent_wall_check", label = "Check Walls", desc = "Verify unobstructed target", default = true })
	silentR:addToggle({ id = "silent_team_check", label = "Team Check", desc = "Ignore allied players", default = true })

	local fireSub = combatTab:addSubtab("Fire Assist")
	local trigSec = fireSub:addSection("Triggerbot", "left")
	trigSec:addToggle({ id = "trig_enabled", label = "Triggerbot", desc = "Fire automatically when crosshair enters hitbox", default = false, keybind = Enum.KeyCode.LeftAlt })
	trigSec:addDropdown({ id = "trig_mode", label = "Key Mode", options = { "Hold", "Toggle", "Always" }, default = "Always" })
	trigSec:addMultiSelect({ id = "trig_parts", label = "Target Parts", options = { "Head", "Torso", "Arms", "Legs" }, default = { "Head", "Torso" } })
	trigSec:addSlider({ id = "trig_delay", label = "Reaction Delay", min = 0, max = 250, step = 1, unit = " ms", default = 12 })
	trigSec:addSlider({ id = "trig_duration", label = "Click Duration", min = 5, max = 150, step = 1, unit = " ms", default = 20 })

	local flickSec = fireSub:addSection("Flickbot", "right")
	flickSec:addToggle({ id = "flick_enabled", label = "Flickbot", desc = "Rapid snap-and-fire micro-flick", default = false, keybind = "None" })
	flickSec:addSlider({ id = "flick_speed", label = "Flick Speed", min = 1, max = 100, step = 1, unit = "%", default = 75 })
	flickSec:addToggle({ id = "flick_return", label = "Auto Return", desc = "Snap crosshair back after shot", default = true })
	flickSec:addSlider({ id = "flick_fov", label = "Flick FOV", min = 15, max = 300, step = 5, unit = " px", default = 95 })

	local wepSub = combatTab:addSubtab("Weapons")
	local gunSec = wepSub:addSection("Gun Handling", "left")
	gunSec:addToggle({ id = "wep_no_spread", label = "No Spread", desc = "Remove bullet dispersion", default = false })
	gunSec:addToggle({ id = "wep_no_recoil", label = "No Recoil", desc = "Eliminate vertical & horizontal kick", default = false })
	gunSec:addToggle({ id = "wep_rapid_fire", label = "Rapid Fire", desc = "Remove fire rate cooldowns", default = false })
	gunSec:addToggle({ id = "wep_auto_fire", label = "Automatic Fire", desc = "Convert semi-auto weapons to full-auto", default = false })
	gunSec:addToggle({ id = "wep_no_muzzle", label = "No Muzzle Flash", desc = "Disable muzzle particles & flash light", default = false })
	gunSec:addToggle({ id = "wep_instant_reload", label = "Cooldown Reduction", desc = "Minimize weapon equip & reload delay", default = false })

	local meleeSec = wepSub:addSection("Melee & Grenades", "right")
	meleeSec:addToggle({ id = "wep_backstab", label = "Always Backstab", desc = "Force backstab hit angle registration", default = false })
	meleeSec:addSlider({ id = "wep_melee_reach", label = "Melee Reach", min = 1, max = 20, step = 0.5, unit = " studs", default = 6 })
	meleeSec:addToggle({ id = "wep_nade_arc", label = "Grenade Trajectory", desc = "Render predicted throw arc", default = true, color = rgb(56, 189, 248) })
	meleeSec:addToggle({ id = "wep_anti_katana", label = "Anti Katana", desc = "Pause fire when target is deflecting", default = true })

	local hitSub = combatTab:addSubtab("Hit Feedback")
	local hitL = hitSub:addSection("Hit Effects", "left")
	hitL:addToggle({ id = "hit_sound", label = "Hit Sound", desc = "Play custom sound on hit confirm", default = true })
	hitL:addDropdown({ id = "hit_sound_pack", label = "Sound Preset", options = { "Neverlose", "Skeet", "Rust Headshot", "Bell", "Starlight Chime" }, default = "Starlight Chime" })
	hitL:addSlider({ id = "hit_volume", label = "Hit Volume", min = 0, max = 100, step = 1, unit = "%", default = 70 })
	hitL:addToggle({ id = "hit_chams", label = "Hit Chams", desc = "Highlight target briefly on hit", default = false, color = rgb(244, 63, 94) })
	hitL:addToggle({ id = "hit_dmg_nums", label = "Damage Numbers", desc = "Floating stylized damage indicators", default = true })

	local hitR = hitSub:addSection("Elimination Effects", "right")
	hitR:addToggle({ id = "kill_sound", label = "Elimination Sound", desc = "Audio cue on elimination", default = true })
	hitR:addToggle({ id = "kill_flash", label = "Elimination Flash", desc = "Subtle screen edge pulse on kill", default = false, color = rgb(255, 255, 255) })
	hitR:addToggle({ id = "kill_notif", label = "Hit Notification", desc = "Show hit log toast notification", default = true })
	hitR:addToggle({ id = "kill_aura", label = "Soul Particles", desc = "Visual particle burst on elimination", default = false })

	local hvhTab = hub:addTab("HvH Helper", "zap")

	local rbSub = hvhTab:addSubtab("Ragebot")
	local rbL = rbSub:addSection("Ragebot", "left")
	rbL:addToggle({ id = "hvh_rb_enabled", label = "Ragebot", desc = "Targets enemies based on mode", default = false, keybind = "None" })
	rbL:addDropdown({ id = "hvh_rb_mode", label = "Attack Mode", options = { "Melee", "Gun", "Knife" }, default = "Melee" })
	rbL:addDropdown({ id = "hvh_rb_strat", label = "Ragebot Strategy", options = { "Orbit", "TP" }, default = "TP" })
	rbL:addDropdown({ id = "hvh_rb_wep", label = "Weapon", options = { "None", "Primary", "Secondary" }, default = "None" })
	rbL:addDropdown({ id = "hvh_rb_box", label = "Targeting", options = { "Head", "Upper torso", "HumanoidRootPart", "Lower torso" }, default = "Head" })
	rbL:addDropdown({ id = "hvh_rb_pos", label = "Position", options = { "Front", "Behind", "Above", "Below", "Inside" }, default = "Inside" })
	rbL:addSlider({ id = "hvh_rb_attempts", label = "Shoot Attempts", min = 1, max = 3, step = 1, unit = "", default = 1 })

	local rbR = rbSub:addSection("Prediction & Adjustments", "right")
	rbR:addToggle({ id = "hvh_pred_e", label = "Bullet Prediction", desc = "Predicts where enemy will move", default = false, keybind = "None" })
	rbR:addSlider({ id = "hvh_pred_m", label = "Prediction Multiplier", min = 0.1, max = 3.0, step = 0.1, unit = "x", default = 1.2 })
	rbR:addToggle({ id = "hvh_tp_pred_e", label = "Teleport Prediction", desc = "Teleports based on prediction", default = false, keybind = "None" })
	rbR:addSlider({ id = "hvh_tp_rad", label = "TP Radius", min = 0, max = 100, step = 0.5, unit = "", default = 2 })
	rbR:addSlider({ id = "hvh_orbit_spd", label = "Orbit Speed", min = 10, max = 5000, step = 10, unit = "", default = 500 })
	rbR:addToggle({ id = "hvh_rb_spin", label = "Spin", desc = "High velocity rotation across axes", default = false, keybind = "None" })

	local evSub = hvhTab:addSubtab("Evasion & AA")
	local evL = evSub:addSection("Evasion", "left")
	evL:addToggle({ id = "hvh_ev_e", label = "Evasion", desc = "Spins and repositions using pattern", default = false, keybind = "None" })
	evL:addDropdown({ id = "hvh_ev_mode", label = "Evasion Mode", options = EVASION_MODES, default = "Random" })
	evL:addSlider({ id = "hvh_ev_burst", label = "Burst Count", min = 100, max = 1000, step = 10, unit = "", default = 500 })
	evL:addSlider({ id = "hvh_ev_int", label = "Interval", min = 1, max = 1000, step = 1, unit = " ms", default = 1 })

	local aaR = evSub:addSection("Anti Aim", "right")
	aaR:addToggle({ id = "hvh_aa_e", label = "Anti Aim", desc = "Scrambles orientation to reduce accuracy", default = false, keybind = "None" })
	aaR:addDropdown({ id = "hvh_aa_meth", label = "Anti Aim Method", options = { "Pixelated", "Static", "Spin", "Jitter", "Desync", "Sway", "Breaker", "Orbit", "Custom" }, default = "Static" })
	aaR:addSlider({ id = "hvh_aa_yaw", label = "Yaw", min = 0, max = 180, step = 1, unit = "°", default = 0 })
	aaR:addSlider({ id = "hvh_aa_pit", label = "Pitch", min = 0, max = 180, step = 1, unit = "°", default = 0 })
	aaR:addSlider({ id = "hvh_aa_rol", label = "Roll", min = 0, max = 180, step = 1, unit = "°", default = 0 })
	aaR:addToggle({ id = "hvh_aa_floor", label = "Floor Hide / Fake Pos", desc = "Desync visual character position", default = false })

	local vsSub = hvhTab:addSubtab("Voidspam")
	local vsL = vsSub:addSection("Void Teleport", "left")
	vsL:addToggle({ id = "hvh_vs_e", label = "Voidspam", desc = "Fast customizable void pattern", default = false, keybind = "None" })
	vsL:addDropdown({ id = "hvh_et_mod", label = "Voidspam Type", options = { "Random", "Camera", "Forward", "Directional" }, default = "Random" })
	vsL:addDropdown({ id = "hvh_et_ord", label = "Burst Pattern", options = VOID_BURST_PATTERNS, default = "Spiral" })
	vsL:addSlider({ id = "hvh_et_tot", label = "Burst Count", min = 1, max = 500, step = 1, unit = "", default = 500 })

	local vsMore = vsSub:addSection("More Patterns", "left")
	vsMore:addDropdown({ id = "hvh_vp_d", label = "Pattern Settings", options = VOID_MORE_PATTERNS, default = "spiral" })
	vsMore:addToggle({ id = "hvh_vp_x", label = "Axis X", desc = "Enable X Axis offset", default = true })
	vsMore:addToggle({ id = "hvh_vp_y", label = "Axis Y", desc = "Enable Y Axis offset", default = true })
	vsMore:addToggle({ id = "hvh_vp_z", label = "Axis Z", desc = "Enable Z Axis offset", default = true })
	vsMore:addToggle({ id = "hvh_vp_s", label = "Smooth Mode", desc = "Lerp instead of instant snap", default = true })
	vsMore:addSlider({ id = "hvh_vp_sa", label = "Smoothness", min = 1, max = 100, step = 1, unit = "%", default = 50 })

	buildPatternWidget(hub, vsSub)
	local vsDir = vsSub:addSection("Directions", "right")
	vsDir:addSlider({ id = "hvh_vs_min", label = "Min Distance", min = 0, max = 50000, step = 100, unit = "", default = 0 })
	vsDir:addSlider({ id = "hvh_vs_max", label = "Max Distance", min = 10, max = 500000, step = 1000, unit = "", default = 50000 })
	vsDir:addSlider({ id = "hvh_vs_xp", label = "X+", min = 0, max = 50000, step = 250, unit = "", default = 5000 })
	vsDir:addSlider({ id = "hvh_vs_yp", label = "Y+", min = 0, max = 50000, step = 250, unit = "", default = 5000 })
	vsDir:addSlider({ id = "hvh_vs_zp", label = "Z+", min = 0, max = 50000, step = 250, unit = "", default = 5000 })

	local riotSub = hvhTab:addSubtab("Riot & Utility")
	local riotL = riotSub:addSection("Riot Abuser", "left")
	riotL:addToggle({ id = "hvh_ra_e", label = "Riot Abuser", desc = "Spins and jitters position", default = false, keybind = "None" })
	riotL:addSlider({ id = "hvh_ra_dist", label = "Riot Distance", min = 100, max = 2000, step = 10, unit = "", default = 500 })
	riotL:addSlider({ id = "hvh_ra_x", label = "X Jitter", min = 1, max = 500, step = 1, unit = "", default = 50 })
	riotL:addSlider({ id = "hvh_ra_y", label = "Y Jitter", min = 1, max = 200, step = 1, unit = "", default = 15 })

	local wpSec = riotSub:addSection("Teleport Loop", "left")
	wpSec:addToggle({ id = "hvh_tl_e", label = "Teleport Loop", desc = "Cycles through saved waypoints", default = false, keybind = "None" })
	wpSec:addSlider({ id = "hvh_tl_d", label = "Loop Delay", min = 10, max = 1000, step = 10, unit = " ms", default = 50 })
	wpSec:addButton({ label = "Add Waypoint", callback = function() hub:notify("Waypoints", "Waypoint saved") end })
	wpSec:addButton({ label = "Clear Waypoints", secondary = true, callback = function() hub:notify("Waypoints", "Cleared all waypoints") end })

	local utilR = riotSub:addSection("Utility & Misc", "right")
	utilR:addToggle({ id = "hvh_ac_e", label = "Auto Collect", desc = "Automatically collects nearby drops", default = false })
	utilR:addSlider({ id = "hvh_ac_r", label = "Collect Radius", min = 10, max = 300, step = 5, unit = " studs", default = 120 })
	utilR:addToggle({ id = "hvh_sz_e", label = "Safe Zone Rescue", desc = "Prevents void fall elimination", default = false })
	utilR:addToggle({ id = "hvh_afk", label = "Anti AFK", desc = "Prevents idle disconnect", default = true })
	utilR:addToggle({ id = "hvh_md", label = "Staff Detector", desc = "Instant alert if staff joins", default = true })

	local visualsTab = hub:addTab("Visuals", "eye")

	local espSub = visualsTab:addSubtab("Player ESP")
	local espSec = espSub:addSection("ESP Master & Chams", "left")
	espSec:addToggle({ id = "esp_enabled", label = "ESP Enabled", desc = "Master toggle for player overlays", default = true })
	espSec:addToggle({ id = "esp_teammates", label = "Show Teammates", desc = "Render ESP on allied players", default = false })
	espSec:addDropdown({ id = "esp_box_style", label = "Box Style", options = { "Off", "Full Box", "Corner Box" }, default = "Corner Box" })
	espSec:addColorPicker({ id = "esp_box_color", label = "Box Color", default = rgb(255, 255, 255) })
	espSec:addToggle({ id = "esp_filled_box", label = "Filled Box", desc = "Subtle tinted backdrop inside box", default = false })
	espSec:addToggle({ id = "esp_chams", label = "Chams", desc = "Highlight character silhouette", default = true })
	espSec:addColorPicker({ id = "esp_chams_color", label = "Chams Fill Color", default = rgb(255, 107, 61) })
	espSec:addSlider({ id = "esp_chams_alpha", label = "Chams Transparency", min = 0, max = 100, step = 1, unit = "%", default = 38 })
	espSec:addColorPicker({ id = "esp_outline_color", label = "Outline Color", default = rgb(255, 59, 48) })
	espSec:addToggle({ id = "esp_skeleton", label = "Skeleton", desc = "Draw bone rig connections", default = false })
	espSec:addToggle({ id = "esp_head_dot", label = "Head Marker", desc = "Circle indicator over head hitbox", default = false })
	espSec:addToggle({ id = "esp_health_bar", label = "Health Bar", desc = "Side vertical HP gauge", default = true })
	espSec:addToggle({ id = "esp_ammo_bar", label = "Ammo Bar", desc = "Bottom weapon magazine bar", default = true })
	espSec:addToggle({ id = "esp_name", label = "Player Name", desc = "Display username above box", default = true })
	espSec:addToggle({ id = "esp_weapon", label = "Held Weapon", desc = "Show equipped weapon label", default = true })
	espSec:addToggle({ id = "esp_distance", label = "Distance", desc = "Show range in studs", default = true })
	espSec:addToggle({ id = "esp_flags", label = "Rank & Streak Flags", desc = "Show rank badge and win streak", default = true })
	espSec:addToggle({ id = "esp_tracer", label = "Snapline Tracer", desc = "Draw line from screen bottom", default = false })

	buildEspPreviewWidget(hub, espSub)

	local xhSub = visualsTab:addSubtab("Crosshair")
	local xhSec = xhSub:addSection("Crosshair Settings", "left")
	xhSec:addToggle({ id = "xh_enabled", label = "Custom Crosshair", desc = "Overlay custom center reticle", default = true })
	xhSec:addToggle({ id = "xh_on_screen", label = "Render On Screen", desc = "Display reticle at screen center", default = false })
	xhSec:addColorPicker({ id = "xh_color", label = "Crosshair Color", default = rgb(255, 255, 255) })
	xhSec:addSlider({ id = "xh_size", label = "Line Length", min = 2, max = 30, step = 1, unit = " px", default = 10 })
	xhSec:addSlider({ id = "xh_gap", label = "Center Gap", min = 0, max = 24, step = 1, unit = " px", default = 4 })
	xhSec:addSlider({ id = "xh_thick", label = "Thickness", min = 1, max = 6, step = 1, unit = " px", default = 2 })
	xhSec:addToggle({ id = "xh_dot", label = "Center Dot", desc = "Draw single dot in center", default = true })
	xhSec:addToggle({ id = "xh_outline", label = "Outline", desc = "Dark contrast border around lines", default = true })
	xhSec:addToggle({ id = "xh_spin", label = "Animated Spin", desc = "Smooth continuous rotation", default = false })
	xhSec:addSlider({ id = "xh_spin_spd", label = "Spin Speed", min = 10, max = 360, step = 5, unit = "°/s", default = 90 })
	xhSec:addToggle({ id = "xh_text", label = "Starlight Label", desc = "Display watermark text under reticle", default = true })

	buildCrosshairWidget(hub, xhSub)

	local camSub = visualsTab:addSubtab("Viewmodel & Camera")
	local vmSec = camSub:addSection("Weapon Visuals", "left")
	vmSec:addToggle({ id = "vm_enabled", label = "Viewmodel Offset", desc = "Customize first-person weapon position", default = false })
	vmSec:addSlider({ id = "vm_x", label = "Offset X", min = -5, max = 5, step = 0.1, unit = "", default = 0 })
	vmSec:addSlider({ id = "vm_y", label = "Offset Y", min = -5, max = 5, step = 0.1, unit = "", default = 0 })
	vmSec:addSlider({ id = "vm_z", label = "Offset Z", min = -5, max = 5, step = 0.1, unit = "", default = 0 })
	vmSec:addToggle({ id = "vm_arm_chams", label = "Arms Chams", desc = "ForceField / Neon material on arms", default = false, color = rgb(129, 140, 248) })
	vmSec:addToggle({ id = "vm_tracers", label = "Bullet Tracers", desc = "Glowing beam trails after shots", default = true, color = rgb(56, 189, 248) })

	local camSec = camSub:addSection("Camera & Screen", "right")
	camSec:addToggle({ id = "cam_tp", label = "Third Person", desc = "Pull camera behind character", default = false, keybind = Enum.KeyCode.V })
	camSec:addSlider({ id = "cam_tp_dist", label = "Third Person Distance", min = 4, max = 30, step = 1, unit = " studs", default = 12 })
	camSec:addToggle({ id = "cam_fov_en", label = "Camera FOV Changer", desc = "Override default field of view", default = true })
	camSec:addSlider({ id = "cam_fov_val", label = "Field of View", min = 60, max = 120, step = 1, unit = "°", default = 95 })
	camSec:addToggle({ id = "cam_no_flash", label = "Anti Flashbang & Smoke", desc = "Clear screen blinding overlays", default = true })
	camSec:addToggle({ id = "cam_sound_esp", label = "Sound ESP (Footsteps)", desc = "Ring ripples on nearby footsteps", default = false })

	local playerTab = hub:addTab("Player", "user")

	local moveSub = playerTab:addSubtab("Movement")
	local movL = moveSub:addSection("Ground Movement", "left")
	movL:addToggle({ id = "mov_speed_en", label = "Walk Speed", desc = "Override base sprint velocity", default = false, keybind = "None" })
	movL:addSlider({ id = "mov_speed_val", label = "Speed Value", min = 16, max = 150, step = 1, unit = "", default = 28 })
	movL:addToggle({ id = "mov_slide", label = "Auto Slide Boost", desc = "Maintain momentum across slides", default = false })
	movL:addToggle({ id = "mov_strafe", label = "Auto Strafe", desc = "Smooth air-strafe acceleration", default = false })
	movL:addToggle({ id = "mov_noclip", label = "Noclip", desc = "Disable wall collisions", default = false, keybind = "None" })

	local movR = moveSub:addSection("Air & Flight", "right")
	movR:addToggle({ id = "mov_jump_en", label = "Jump Power", desc = "Boost vertical jump impulse", default = false })
	movR:addSlider({ id = "mov_jump_val", label = "Jump Height", min = 50, max = 200, step = 2, unit = "", default = 75 })
	movR:addToggle({ id = "mov_fly", label = "Flight", desc = "Free directional movement", default = false, keybind = Enum.KeyCode.F })
	movR:addSlider({ id = "mov_fly_spd", label = "Flight Speed", min = 10, max = 250, step = 5, unit = "", default = 65 })
	movR:addToggle({ id = "mov_inf_dj", label = "Infinite Double Jumps", desc = "Unlimited mid-air jump resets", default = false })

	local recSub = playerTab:addSubtab("Recorder")
	local recL = recSub:addSection("Movement Recorder", "left")
	recL:addToggle({ id = "rec_en", label = "Enable Recorder", desc = "Capture and replay movement paths", default = false })
	recL:addToggle({ id = "rec_markers", label = "Show Path Markers", desc = "Render glowing route breadcrumbs", default = true, color = rgb(56, 189, 248) })
	recL:addToggle({ id = "rec_align", label = "Playback Alignment", desc = "Auto-walk to start node before replay", default = true })
	recL:addButton({ label = "Record / Stop Path", callback = function() hub:notify("Recorder", "Toggled path recording") end })
	recL:addButton({ label = "Replay Active Route", secondary = true, callback = function() hub:notify("Recorder", "Replaying route") end })

	local chrR = recSub:addSection("Character Appearance", "right")
	chrR:addToggle({ id = "chr_anim_en", label = "Animation Player", desc = "Loop custom character emotes", default = false })
	chrR:addDropdown({ id = "chr_anim_sel", label = "Animation Preset", options = { "Levitate", "Spin Idle", "Ninja Run", "Zombie", "Astronaut" }, default = "Levitate" })
	chrR:addToggle({ id = "chr_chams", label = "Self Character Chams", desc = "Apply custom glow material to self", default = false, color = rgb(192, 132, 252) })

	local spfSub = playerTab:addSubtab("Identity Spoof")
	local spfL = spfSub:addSection("Device & Network Spoofer", "left")
	spfL:addToggle({ id = "spf_device_en", label = "Device Spoof", desc = "Spoof displayed platform icon", default = false })
	spfL:addDropdown({ id = "spf_device_type", label = "Platform", options = { "Mobile", "PC", "Console", "VR" }, default = "Mobile" })
	spfL:addToggle({ id = "spf_fps_en", label = "FPS Spoofer", desc = "Override reported client framerate", default = false })
	spfL:addToggle({ id = "spf_ms_en", label = "Ping / MS Spoofer", desc = "Override leaderboard latency readout", default = false })
	spfL:addDropdown({ id = "spf_region", label = "Region Spoof", options = { "Auto", "US-East", "EU-West", "Asia-SG", "JP-Tokyo" }, default = "Auto" })

	local spfR = spfSub:addSection("Player Profile Spoofer", "right")
	spfR:addToggle({ id = "spf_anon", label = "Anonymous Mode", desc = "Hide usernames in local HUD", default = false })
	spfR:addToggle({ id = "spf_name", label = "Display Name Spoof", desc = "Replace local display name", default = false })
	spfR:addToggle({ id = "spf_avatar", label = "Avatar Spoof", desc = "Client-side avatar override", default = false })
	spfR:addToggle({ id = "spf_streak", label = "Win Streak Spoof", desc = "Visual streak badge override", default = false })

	local worldTab = hub:addTab("World", "globe")

	local lightSub = worldTab:addSubtab("Lighting")
	local wldL = lightSub:addSection("Time & Atmosphere", "left")
	wldL:addToggle({ id = "wld_override", label = "Lighting Override", desc = "Master toggle for world lighting", default = false })
	wldL:addSlider({ id = "wld_clock", label = "Clock Time", min = 0, max = 24, step = 0.5, unit = " h", default = 21 })
	wldL:addSlider({ id = "wld_exposure", label = "Exposure", min = -3, max = 3, step = 0.1, unit = "", default = 0.2 })
	wldL:addSlider({ id = "wld_bright", label = "Brightness", min = 0, max = 10, step = 0.2, unit = "", default = 2.0 })
	wldL:addToggle({ id = "wld_no_shadows", label = "Disable Global Shadows", desc = "Boost clarity and performance", default = true })

	local wldR = lightSub:addSection("Ambient & Fog", "right")
	wldR:addToggle({ id = "wld_amb_en", label = "Ambient Colors", desc = "Tint outdoor & indoor lighting", default = false, color = rgb(99, 102, 241) })
	wldR:addToggle({ id = "wld_fog_en", label = "Fog & Atmosphere", desc = "Stylized distance haze", default = false, color = rgb(30, 41, 59) })
	wldR:addSlider({ id = "wld_fog_dens", label = "Atmosphere Density", min = 0, max = 100, step = 1, unit = "%", default = 30 })

	local postSub = worldTab:addSubtab("Post FX & Sky")
	local pfxL = postSub:addSection("Post Processing", "left")
	pfxL:addToggle({ id = "pfx_bloom", label = "Bloom", desc = "Soft glow around bright highlights", default = true })
	pfxL:addSlider({ id = "pfx_bloom_int", label = "Bloom Intensity", min = 0, max = 100, step = 1, unit = "%", default = 42 })
	pfxL:addToggle({ id = "pfx_cc", label = "Color Correction", desc = "Adjust saturation & contrast", default = false })
	pfxL:addToggle({ id = "pfx_dof", label = "Depth of Field", desc = "Background cinematic blur", default = false })
	pfxL:addToggle({ id = "pfx_sunrays", label = "Sun Rays", desc = "Volumetric light shafts", default = false })

	local skyR = postSub:addSection("Live Sky & World Effects", "right")
	skyR:addToggle({ id = "sky_en", label = "Live Backdrop FX", desc = "Tint window backdrop atmosphere", default = true })
	skyR:addDropdown({
		id = "sky_preset",
		label = "Sky Theme",
		options = { "Alpine Snow", "Crimson Sunset", "Aurora Glass", "Obsidian Void", "Midnight Grid" },
		default = "Alpine Snow",
		callback = function(name)
			hub:notify("Sky Theme", name)
		end,
	})
	skyR:addDropdown({ id = "sky_weather", label = "World Particle Effect", options = { "Snowfall", "Sparkles", "Falling Stars", "Sakura", "None" }, default = "Sparkles" })
	skyR:addSlider({ id = "sky_amount", label = "Particle Density", min = 20, max = 140, step = 5, unit = "", default = 75 })

	local autoTab = hub:addTab("Automation", "cpu")

	local mfSub = autoTab:addSubtab("Match Flow")
	local mfL = mfSub:addSection("Queue & Voting", "left")
	mfL:addToggle({ id = "auto_queue", label = "Auto Queue", desc = "Automatically join next duel", default = false })
	mfL:addToggle({ id = "auto_requeue", label = "Instant Requeue", desc = "Skip post-match countdown screen", default = false })
	mfL:addToggle({ id = "auto_map", label = "Auto Map Vote", desc = "Vote for preferred arena automatically", default = false })
	mfL:addDropdown({ id = "auto_map_pref", label = "Preferred Map", options = { "Arena", "Station", "Construction", "Docks", "Crossroads" }, default = "Arena" })
	mfL:addToggle({ id = "auto_ban", label = "Auto Weapon Ban", desc = "Auto-select weapon ban vote", default = false })
	mfL:addDropdown({ id = "auto_ban_wep", label = "Ban Target", options = { "Katana", "Riot Shield", "RPG", "Sniper", "Subspace Tripmine" }, default = "Katana" })
	mfL:addToggle({ id = "auto_respawn", label = "Auto Respawn", desc = "Fast respawn in FFA / Arcade", default = true })

	local mfR = mfSub:addSection("Loadout & In-Match", "right")
	mfR:addToggle({ id = "auto_loadout", label = "Auto Loadout", desc = "Lock in preferred slots on round start", default = false })
	mfR:addDropdown({ id = "auto_slot1", label = "Primary Slot", options = { "Assault Rifle", "Sniper", "Burst Rifle", "Shotgun", "Bow" }, default = "Assault Rifle" })
	mfR:addDropdown({ id = "auto_slot2", label = "Secondary Slot", options = { "Revolver", "Uzi", "Handgun", "Exogun", "Daggers" }, default = "Revolver" })
	mfR:addDropdown({ id = "auto_slot3", label = "Melee Slot", options = { "Scythe", "Katana", "Fists", "Knife", "Battle Axe" }, default = "Scythe" })
	mfR:addToggle({ id = "auto_pickup", label = "Auto Pickup", desc = "Grab medkits & ammo automatically", default = false })
	mfR:addToggle({ id = "det_hacker", label = "Hacker Detector", desc = "Flag suspicious velocity or angles", default = true })
	mfR:addToggle({ id = "det_mod", label = "Moderator Detector", desc = "Alert immediately on staff join", default = true })

	local cosTab = hub:addTab("Cosmetics", "sparkles")

	local cosOverSub = cosTab:addSubtab("Overview")
	local cosL = cosOverSub:addSection("Cosmetic Runtime", "left")
	cosL:addToggle({ id = "cos_en", label = "Enable Cosmetic Changes", desc = "Master switch for all cosmetic overrides", default = true })
	cosL:addToggle({ id = "cos_custom_loadout", label = "Use Custom Loadout", desc = "Apply equipped weapon skins, wraps, charms & finishers", default = true })
	cosL:addButton({
		label = "Reroll Random Cosmetics",
		callback = function()
			hub.skinEngine:reroll("All")
			hub:notify("Cosmetics", "Rerolled random cosmetic loadout")
		end,
	})

	local cosUnl = cosOverSub:addSection("Unlock All", "left")
	cosUnl:addToggle({ id = "cos_unlock", label = "Unlock All Cosmetics", desc = "Unlock every catalog item in-client", default = true })
	cosUnl:addMultiSelect({ id = "cos_unlock_types", label = "Cosmetic Types to Unlock", options = { "Skins", "Wraps", "Charms", "Finishers", "Emotes", "Cases" }, default = { "Skins", "Wraps", "Charms", "Finishers" } })

	local cosComm = cosOverSub:addSection("Community", "right")
	cosComm:addToggle({ id = "cos_share_skins", label = "Share Skins", desc = "Sync equipped cosmetics with Starlight users", default = true })

	local cosBrowserSub = cosTab:addSubtab("Cosmetics", true)
	buildCosmeticsBrowser(hub, cosBrowserSub)

	local settingsTab = hub:addTab("Settings", "settings")

	local genSub = settingsTab:addSubtab("General")
	local hudSec = genSub:addSection("Menu & HUD", "left")
	hudSec:addKeybind({
		label = "Menu Toggle Key",
		default = Enum.KeyCode.RightShift,
		callback = function(newKey)
			hub.toggleKey = newKey
			hub:notify("Menu Keybind", "Bound to " .. keyStr(newKey))
		end,
	})
	hudSec:addToggle({
		id = "set_watermark",
		label = "Show Watermark",
		desc = "Floating Starlight status bar",
		default = not isMobile,
		callback = function(v)
			hub.watermarkHud.Visible = v
		end,
	})
	hudSec:addToggle({
		id = "set_kb_hud",
		label = "Show Keybinds HUD",
		desc = "Floating bar of active bound features",
		default = not isMobile,
		callback = function(v)
			hub.keybindsHud.Visible = v
		end,
	})
	hudSec:addToggle({
		id = "set_target_hud",
		label = "Show Target HUD",
		desc = "Floating target health card",
		default = false,
		callback = function(v)
			hub.targetHud.Visible = v
		end,
	})
	hudSec:addToggle({
		id = "set_float_btn",
		label = "Mobile Floating Star",
		desc = "Quick toggle star button on screen",
		default = UIS.TouchEnabled,
		callback = function(v)
			hub.floatingBtn.Visible = v or hub.hudEditMode
		end,
	})
	hudSec:addButton({
		label = "Move Floating Button & Keybinds",
		callback = function()
			hub:setHudEditMode(not hub.hudEditMode)
		end,
	})
	hudSec:addToggle({
		id = "set_notifs",
		label = "Toast Notifications",
		desc = "Show crisp popups on state changes",
		default = true,
		callback = function(v)
			hub.notificationsEnabled = v
		end,
	})
	hudSec:addToggle({
		id = "set_ui_sfx",
		label = "UI Micro-Sounds",
		desc = "Subtle tactile click audio",
		default = true,
		callback = function(v)
			hub.sfxEnabled = v
		end,
	})

	local themeSec = genSub:addSection("Theme & Appearance", "right")
	local accentPicker
	themeSec:addDropdown({
		id = "thm_preset",
		label = "Theme Preset",
		options = { "Sync Monochrome", "Starlight Ice", "Midnight Violet", "Crimson Dark", "Emerald Glass" },
		default = "Sync Monochrome",
		callback = function(preset)
			hub:setTheme(preset)
			if accentPicker and presets[preset] then
				accentPicker.set(presets[preset], true)
			end
			hub:notify("Theme Updated", preset)
		end,
	})
	accentPicker = themeSec:addColorPicker({
		id = "thm_accent",
		label = "Accent Color",
		default = presets["Sync Monochrome"],
		callback = function(col)
			hub:setAccent(col)
		end,
	})
	themeSec:addSlider({
		id = "thm_blur",
		label = "Glass Blur",
		min = 4,
		max = 36,
		step = 1,
		unit = " px",
		default = 24,
	})
	themeSec:addSlider({
		id = "thm_opacity",
		label = "Window Opacity",
		min = 55,
		max = 98,
		step = 1,
		unit = "%",
		default = 86,
		callback = function(v)
			hub:setOpacity(v)
		end,
	})
	themeSec:addButton({
		label = "Reset All Settings",
		secondary = true,
		callback = function()
			hub:resetAllSettings()
		end,
	})

	local cfgSub = settingsTab:addSubtab("Configs")
	buildConfigsPanel(hub, cfgSub)

	task.delay(1.05, function()
		if hub.gui and hub.gui.Parent then
			hub:notify("Starlight Hub v1", "RightShift to toggle • Ctrl+K to search")
		end
	end)

	return hub
end

local ok, err = xpcall(init, debug.traceback)
if not ok then
	warn(err)
end

return StarlightUI
