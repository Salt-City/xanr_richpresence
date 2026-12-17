-- ส่งจำนวนผู้เล่นให้ทุกคนผ่าน GlobalState (ฝั่งผู้เล่นนับคนทั้งเซิร์ฟเองไม่ได้)
local function update()
    GlobalState.presencePlayers = #GetPlayers()
    GlobalState.presenceMax = GetConvarInt('sv_maxclients', 48)
end
AddEventHandler('playerJoining', update)
AddEventHandler('playerDropped', function() SetTimeout(500, update) end)   -- รอให้คนที่ออกหลุดจากรายชื่อก่อน
CreateThread(function() while true do update() Wait(30000) end end)
