behaviour("DisplayClock") --v1.0.0

function DisplayClock:Start()
    if self.targets.label == nil then
        self.label = self.gameObject.GetComponent(Text)
    else
        self.label = self.targets.label.GetComponent(Text)
    end
end

function DisplayClock:Update()
    local text = ""

    if Time.systemTimeHour < 10 then
        text = text .. "0"
    end

    text = text .. tostring(Time.systemTimeHour) .. ":"

    if Time.systemTimeMinute < 10 then
        text = text .. "0"
    end

    text = text .. tostring(Time.systemTimeMinute) .. ":"

    if Time.systemTimeSecond < 10 then
        text = text .. "0"
    end

    text = text .. tostring(Time.systemTimeSecond)

    self.label.text = text
end