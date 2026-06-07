
function CommandUnBotSetting(index)
	UnBotHideAllSubFrame();
	UnBotCloseAllBagsFrame();
	OnlineFrame:Hide();
	NPCFrame:Hide();
	
	if (InspectFrame and InspectFrame:IsShown()) then
		DisplayInfomation("InspectFrame_Show "..UnitName(InspectFrame.unit)..", Name "..InspectFrame:GetName());
	end
end

function CommandShowOnlineFrame(index)
	if (OnlineFrame:IsShown()) then
		OnlineFrame:Hide();
	else
		OnlineFrame:Show();
	end
end

function CommandShowNPCFrame(index)
	if (NPCFrame:IsShown()) then
		NPCFrame:Hide();
	else
		NPCFrame:Show();
	end
end

function CommandShowStrategyFrame(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end

	UnBotShowStrategyFrame(targetName, targetClass);
end

function CommandFriendsOnline(index)
	local num= GetNumFriends();
	if num>0 then
		for x=1,num,1 do
			local name,level,className,un2,online,un4 = GetFriendInfo(x);
			if (name ~= nil) then
				SendChatMessage(".playerbot bot add "..name, "SAY");
			end
		end
	else
		DisplayInfomation(UnBotL.MSG.NO_FRIENDS);
	end
end

function CommandFriendsInvite(index)
	local num= GetNumFriends();
	if num>0 then
		local partyCount = GetNumPartyMembers();
		local raidCount = GetNumRaidMembers();
		for x=1,num,1 do
			local name,level,className,un2,online,un4 = GetFriendInfo(x);
			if (name ~= nil) then
				local isParty = UnitInParty(name);
				local isRaid = UnitInRaid(name);
				if (isParty == nil and isRaid == nil) then
					if (partyCount == 4 and raidCount == 0) then
						ConvertToRaid();
					end
					InviteUnit(name);
				end
			end
		end
	else
		DisplayInfomation(UnBotL.MSG.NO_FRIENDS);
	end
end

function CommandListIcons(index)
	local iconsList = {};
	for i=1, #UnBotCommandIconsPath do iconsList[i] = {[1]=i} end
	CreateIconsByUnBotBagsFrame(0, "UnBotBagsFrameIcon",0,false,iconsList,UnitName("player"),UnitClass("player"),UnBotL.BAGS.WIN_ICONS,nil,nil,GetIconFunc);
end

function CommandInspectFrame(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	InspectFrame_Show("target");
end

function CommandInitForLevel(index)
	local targetName = UnitName("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	local lv = UnitLevel("player");
	SendChatMessage(UnBotExecuteCommand[index]..tostring(lv), "SAY");
end

function CommandReadyCheck(index)
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	DoReadyCheck();
end

function CommandCombatStop(index)
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end

	if (UnitInRaid("player") ~= nil) then
		if (GetNumRaidMembers()>0) then
			for i=1, GetNumRaidMembers(), 1 do
				local name = (UnitName("raid"..i));
				if (name) then
					DisplayInfomation(string.format(UnBotL.MSG.COMBATSTOP_RAID, name));
					SendChatMessage(UnBotExecuteCommand[index]..name, "PARTY");
				end
			end
		end
	else
		SendChatMessage(UnBotExecuteCommand[index]..UnitName("player"), "PARTY");
		if (GetNumPartyMembers()>0) then
			for i=1, GetNumPartyMembers(), 1 do
				local name = (UnitName("party"..i));
				if (name) then
					DisplayInfomation(string.format(UnBotL.MSG.COMBATSTOP_PARTY, name));
					SendChatMessage(UnBotExecuteCommand[index]..name, "PARTY");
				end
			end
		end
	end
end

function CommandUninvite(index)
	-- if (not UnitIsPartyLeader("player")) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	SendChatMessage("nc +grind", "PARTY");
	SendChatMessage("stay", "PARTY");
	if (UnitInRaid("player") ~= nil) then
		if (GetNumRaidMembers()>0) then
			for i=1, GetNumRaidMembers(), 1 do
				local name = (UnitName("raid"..i));
				if (name and name ~= UnitName("player")) then
					UninviteUnit(name);
				end
			end
		end
	else
		if (GetNumPartyMembers()>0) then
			for i=1, GetNumPartyMembers(), 1 do
				local name = (UnitName("party"..i));
				if (name and name ~= UnitName("player")) then
					UninviteUnit(name);
				end
			end
		end
	end
end

function CommandUnBotItemList(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(1, "UnBotItemList"..targetName,1,false,{},targetName,targetClass,UnBotL.BAGS.WIN_VIEW,FlushItemsToBags,nil,GetItemFunc);
end

function CommandUnBotDestroyItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(3, "UnBotDestroyItem"..targetName,1,true,{},targetName,targetClass,UnBotL.BAGS.WIN_DROP,FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotEquipItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(2, "UnBotEquipItem"..targetName,1,true,{},targetName,targetClass,UnBotL.BAGS.WIN_EQUIP,FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotSellItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(4, "UnBotSellItem"..targetName,1,true,{},targetName,targetClass,UnBotL.BAGS.WIN_SELL,FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotUseItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(5, "UnBotUseItem"..targetName,1,true,{},targetName,targetClass,UnBotL.BAGS.WIN_USE,FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotSpells(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation(UnBotL.MSG.NO_TARGET);
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation(UnBotL.MSG.NEED_PLAYER_BOT);
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation(UnBotL.MSG.NOT_IN_PARTY);
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation(UnBotL.MSG.NOT_LEADER);
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(0, "UnBotSpells"..targetName,2,false,{},targetName,targetClass,UnBotL.BAGS.WIN_SPELLS,FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandAddFriends(index)
	if (UnitInRaid("player") ~= nil) then
		if (GetNumRaidMembers()>0) then
			for i=1, GetNumRaidMembers(), 1 do
				local name = (UnitName("raid"..i));
				if (name and name ~= UnitName("player")) then
					AddFriend(name);
					-- DisplayInfomation("Added friend "..name);
				end
			end
		end
	else
		if (GetNumPartyMembers()>0) then
			for i=1, GetNumPartyMembers(), 1 do
				local name = (UnitName("party"..i));
				if (name and name ~= UnitName("player")) then
					AddFriend(name);
					-- DisplayInfomation("Added friend "..name);
				end
			end
		end
	end
end
