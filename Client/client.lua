CreateThread(function()
    SetDiscordAppId(Config.AppId)
    SetDiscordRichPresenceAsset(Config.BigImage.name)
    SetDiscordRichPresenceAssetText(Config.BigImage.text)
    SetDiscordRichPresenceAssetSmall(Config.SmallImage.name)
    SetDiscordRichPresenceAssetSmallText(Config.SmallImage.text)
    for i, b in ipairs(Config.Buttons) do
        if i > 2 then break end  
        SetDiscordRichPresenceAction(i - 1, b.label, b.url)
    end
    while true do
        SetRichPresence((Config.Text:gsub('{players}', tostring(GlobalState.presencePlayers or '?'))
                                    :gsub('{max}', tostring(GlobalState.presenceMax or '?'))))
        Wait(Config.Refresh * 1000)
    end
end)
