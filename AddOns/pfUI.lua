function yfixesPFUI()

	-- QUICKFOCUS
	BINDING_HEADER_QUICKFOCUS = "QuickFocus"
	BINDING_NAME_QUICKFOCUS_SET = "Set Focus"
	BINDING_NAME_QUICKFOCUS_TARGET = "Target Focus"
	BINDING_NAME_QUICKFOCUS_ASSIST = "Assist Focus"

	function QuickFocus_Set()
	  if not pfUI.uf or not pfUI.uf.focus then return end
	  if UnitName("target") then
		SlashCmdList.PFFOCUS()
	  else
		SlashCmdList.PFCLEARFOCUS()
	  end
	end

	function QuickFocus_Target()
	  if pfUI.uf and pfUI.uf.focus then
		if pfUI.uf.focus.unitname then
		  TargetByName(pfUI.uf.focus.unitname, true)
		end
	  end
	end

	function QuickFocus_Assist()
	  if pfUI.uf and pfUI.uf.focus then
		if pfUI.uf.focus.unitname then
		  TargetByName(pfUI.uf.focus.unitname, true)
		end
		AssistUnit("target")
	  end
	end



	-- ADDON BUTTONS
	local buttonsToRestore = {
	  "LFTMinimapButton",
	  "AtlasLootMinimapButton"
	}

	local function RestoreButtonByName(name)
	  local btn = _G[name]
	  if not btn then return end
	  btn:SetScale(0.75)

	  if pfUI_cache and pfUI_cache["abuttons"] then
		local addList = pfUI_cache["abuttons"]["add"]
		local delList = pfUI_cache["abuttons"]["del"]

		if type(addList) == "table" then
		  for i = table.getn(addList), 1, -1 do
			if addList[i] == name then
			  table.remove(addList, i)
			end
		  end
		end

		if type(delList) == "table" then
		  local exists = false
		  for _, n in ipairs(delList) do
			if n == name then
			  exists = true
			  break
			end
		  end
		  if not exists then
			table.insert(delList, name)
		  end
		end
	  end

	  if pfUI and pfUI.addonbuttons and pfUI.addonbuttons.ProcessButtons then
		pfUI.addonbuttons:ProcessButtons()
	  end
	end

	for _, name in ipairs(buttonsToRestore) do
	  RestoreButtonByName(name)
	end
	
	

	-- pfUI autoshift
	-- if not pfUI or not pfUI.autoshift or not pfUI.autoshift.shapeshifts then return end
	-- for i = table.getn(pfUI.autoshift.shapeshifts), 1, -1 do
	-- print(pfUI.autoshift.shapeshifts[i])
	--   if pfUI.autoshift.shapeshifts[i] == "spell_nature_forceofnature" then
	-- 	print("remove")
		-- table.remove(pfUI.autoshift.shapeshifts, i)
	--   end
	-- end

	-- local _, class = UnitClass("player")
	-- if class == "DRUID" then
	--   local _, _, _, _, moonkin = GetTalentInfo(1, 15) -- Turtle WoW Moonkin at slot 15, not 16
	--   if moonkin == 1 then
	--   print("add")
		-- table.insert(pfUI.autoshift.shapeshifts, "spell_nature_forceofnature")
	--   end
	-- end
end