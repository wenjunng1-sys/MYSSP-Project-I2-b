--make sure the gimbal sensor is to the right of the computer--
local gimbal = peripheral.wrap("right")
local CW = peripheral.wrap("Create_RotationSpeedController_number")
local CCW = peripheral.wrap("Create_RotationSpeedController_number")
--Rename 'Create_RotationSpeedController_number' exactly the peripheral name of the connected rotation speed controllers.
--CW means clockwise, and it must connect to the propeller that produces a counterclockwise moment, same for CCW which mean Counterclockwise.

local integral = 0
local lastError = 0
local lasttarget = 0
local Oldtime = 0

--This is where you enter your PID values.
local Kp = 0
local Kd = 0
local Ki = 0

while true do
 local pitch, roll = table.unpack(gimbal.getAngles())
 --pitch = -pitch
 --roll = -roll
 --the two lines above are used depending on the direction your system is facing. Facing outwards the white woll section, if system is pointng:
	--West doesnt need any correction
	--East need to enable the pitch sign change code. 
	--south doesnt need any correction
	--North need to enable the roll sign change code.
 --However, if using the provided Minecraft world file, you will not need any correction.
	
 local reference = 0
 
 local newError = reference - pitch --depending on setup, it can be either pitch or roll, but if using the provided Minecraft file in Github, use pitch.
 
	local point = (newError) * Kp

	local dt = (newError - lastError)

 derivative = (dt/0.05)*Kd
 
 integral = integral + (newError*0.05)*Ki

	correction = point + derivative + integral

 if correction > 0 then
 
 CW.setTargetSpeed(0)
 CCW.setTargetSpeed(correction)

else

 CW.setTargetSpeed(-correction)
 CCW.setTargetSpeed(0)

end
lastError = newError
sleep(0)
end
