-- Version: Lua 5.3.5
SetPayload(200,{0, 0})
DO(01, OFF)           -- vacuum
DO(02, OFF)           -- pressure

local home = P4
local pick = P1 --จุดหยิบ
local car = P6 --จุดวางรถรอไว้ก่อน
local place = P9  --จุดวาง
local offset_pick = {0,0,100,0} --อย่าลืมแก้ offset ให้ถูกต้อง
local offset_car = {0,0,100,90} --แก้เป็น 90 แล้ว อย่าลืมแก้ offset ให้ถูกต้อง
local offset_place = {0,0,100,90} --แก้เป็น 90 แล้ว อย่าลืมแก้ offset ให้ถูกต้อง
local offset_pickGarage = {0,0,100,0} --อย่าลืมแก้ offset ให้ถูกต้อง
local offset_placeGarage = {0,0,100,90} --แก้เป็น 90 แล้ว อย่าลืมแก้ offset ให้ถูกต้อง
local Upper_pick = RelPoint(pick,offset_pick) --บนจุดหยิบ
local Upper_car = RelPoint(car,offset_car) --บนจุดวางรถรอไว้ก่อน
local Upper_place = RelPoint(place,offset_place) --บนจุดวาง
local pickGarage = RelPoint(pick,offset_pickGarage) --จุดหยิบถาดดำ
local placeGarage = RelPoint(place,offset_placeGarage) --จุดวางถาดดำ


MovL(home)
while(true) do
  Sync()
  if DI(07) == 1  then --รอเซนเซนเซอร์เปิดเมื่อหุ่นตัวก่อนหน้าจบการทำงาน
  
    --Stage หยิบรถออกจากโรงรถก่อน--
    MovL(home)
    MovL(Upper_pick)
    MovL(pick) 
    DO(01, ON)           -- vacuum
    DO(02, OFF)           -- pressure
    Wait(1000)
    MovL(Upper_pick)
    Wait(500)
    MovL(home)
    MovL(Upper_car)
    MovL(car) 
    DO(01, OFF)           -- vacuum
    DO(02, ON)           -- pressure
    Wait(1000)
    DO(01, OFF)           -- vacuum
    DO(02, OFF)           -- pressure
    MovL(Upper_car)
    Wait(500)
    
    --Stage หยิบถาดดำ--
    MovL(home)
    MovL(Upper_pick)
    MovL(pickGarage) 
    DO(01, ON)           -- vacuum
    DO(02, OFF)           -- pressure
    Wait(1000)
    MovL(Upper_pick)
    Wait(500)
    MovL(home)
    MovL(Upper_place)
    MovL(placeGarage) 
    DO(01, OFF)           -- vacuum
    DO(02, ON)           -- pressure
    Wait(1000)
    DO(01, OFF)           -- vacuum
    DO(02, OFF)           -- pressure
    Wait(1000)
    MovL(Upper_place)
    Wait(500)


    --Stage หยิบรถออกจากจุดรอ--
    MovL(home)
    MovL(Upper_car)
    MovL(car)
    DO(01, ON)           -- vacuum
    DO(02, OFF)           -- pressure
    Wait(1000)
    MovL(Upper_car)
    MovL(home)
    MovL(Upper_place)
    MovL(place)
    DO(01, OFF)           -- vacuum
    DO(02, ON)           -- pressure
    Wait(1000)
    DO(01, OFF)           -- vacuum
    DO(02, OFF)           -- pressure
    Wait(1000)

    --จบการทำงาน--
    MovL(Upper_place)
    Wait(500)
    MovL(home)
  end
end