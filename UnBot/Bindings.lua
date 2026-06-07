--=============================================================================
-- Key binding names (localized via UnBotL.BIND; English is the default).
--=============================================================================
BINDING_HEADER_UnBotFrame = UnBotL.BIND.HEADER;
for i = 1, 10 do
	_G["BINDING_NAME_CLICK UnBotCommandButton" .. i .. ":LeftButton"] = string.format(UnBotL.BIND.CMD, i);
end
_G["BINDING_NAME_CLICK UnBotCommandButtonFunc:LeftButton"] = UnBotL.BIND.CLOSE;
