
function NPCCommand_OnEnter(self,tipType,title,text,command)
	GameTooltip:SetOwner(self, "ANCHOR_TOPRIGHT");
	GameTooltip:AddLine(title,0,0.7,0.7,1);
	if (tipType == 1) then
		GameTooltip:AddLine(UnBotL.NPC.SUMMON_DESC_PRE..text,0,1,0,1);
	elseif (tipType == 2) then
		GameTooltip:AddLine(text,0,1,0,1);
		GameTooltip:AddLine(UnBotL.NPC.SELECT_SELF_NPC,1,0,0,1);
	end
	if (command ~= nil) then
		GameTooltip:AddDoubleLine(UnBotL.TT.CMD_SENT,command,0,0.85,0.85,0,0.85,0.85);
	end
	GameTooltip:Show();
end
