-- xanr_Presence: สถานะที่โชว์บนโปรไฟล์ Discord ของผู้เล่น
Config = {}

Config.AppId = 'xxxxxxxxxxxxx' ------ ClientId

Config.Text = 'ผู้เล่น {players}/{max} | Salt City เมืองเปิดใหม่ ระบบล้ำสมัย'

-- รูป: ชื่อรูปที่อัปโหลดไว้ในแอป (Rich Presence → Art Assets) · text = ข้อความตอนเอาเมาส์ชี้
Config.BigImage   = { name = 'big',   text = 'Salt City' }  --- กำหนดชื่อรูปขนาดใหญ่ 
Config.SmallImage = { name = 'small', text = 'Salt City' }  --- กำหนดชื่อรูปขนาดเล็ก


Config.Buttons = {
    { label = 'Discord', url = 'https://discord.gg/' }, -- ลิ้งดิสคอร์ด
    { label = 'Join Server', url = 'fivem://connect/1.1.1.1:30120' }, -- ไอพีเซิฟเวอร์ เปลี่ยนแค่ 1.1.1.1:30120 เป็นไอพีของคุณ
}

Config.Refresh = 30   -- อัปเดตข้อความทุกกี่วินาที
