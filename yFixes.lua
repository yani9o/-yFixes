local revert = nil
-- DEFAULT_CHAT_FRAME:AddMessage("yFixes Start!")

-- suppress errors
local suppressedErrors = {
    ["Must be in Cat Form"] = true,
    ["Must be in Bear Form, Dire Bear Form"] = true,
    ["Must be in Cat Form, Bear Form, Dire Bear Form"] = true,
    ["You are in shapeshift form"] = true,
    ["Can't speak while shapeshifted."] = true,
    ["You can't do that while shapeshifted."] = true,
    ["Can only use while swimming"] = true,
    ["Cannot use while swimming"] = true,
    ["You are mounted"] = true,
}
local originalErrorFunc = UIErrorsFrame.AddMessage
UIErrorsFrame.AddMessage = function(self, msg, r, g, b, id)
    if not suppressedErrors[msg] then
        originalErrorFunc(self, msg, r, g, b, id)
    end
end



-- suppress addon load messages
local suppressedMessages = {
  "loaded",
  "use /"
}

local function isSuppressed(msg)
  if type(msg) ~= "string" then return false end
  for i = 1, table.getn(suppressedMessages) do
    if string.find(msg, suppressedMessages[i], 1, true) then
      return true
    end
  end
  return false
end

local DEFAULToriginal = DEFAULT_CHAT_FRAME.AddMessage
DEFAULT_CHAT_FRAME.AddMessage = function(self, msg, r, g, b, id)
	if msg == nil then return end
	if not isSuppressed(string.lower(msg)) and revert ~= 2 then
		msg = string.gsub(msg, "|c%x%x%x%x%x%x%x%x", "")
		msg = string.gsub(msg, "|r", "")
		msg = string.gsub(msg, "^[^a-zA-Z]*", "")
		if string.find(msg, "XP gain is ", 1, true) and revert == 1 then
			revert = 2
		end
		DEFAULToriginal(self, msg, r, g, b, id)
	elseif revert == 2 then
		DEFAULToriginal(self, msg, r, g, b, id)
	end
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function(self, event)
    -- DEFAULT_CHAT_FRAME:AddMessage("yFixes initiated!")
	if pfUI then
		-- DEFAULT_CHAT_FRAME:AddMessage("Patch: pfUI")
		yfixesPFUI()
	end
	revert = 1
    f:UnregisterEvent("PLAYER_ENTERING_WORLD")
end)

local bcs = CreateFrame("Frame")
bcs:RegisterEvent("ADDON_LOADED")
bcs:SetScript("OnEvent", function(self, event, arg1)
    if arg1 == "BetterCharacterStats" then
        -- Replace "Label" and "StatText" with the actual suffixes used in BCS
        for _, suffix in ipairs({"Label", "StatText"}) do
            local fontString = _G["BetterCharacterStatsFrame"..suffix]
            if fontString and fontString.SetFont then
                fontString:SetFont("Fonts\\FRIZQT__.TTF", 11)
            end
        end
		bcs:UnregisterEvent("ADDON_LOADED")
    end
end)
