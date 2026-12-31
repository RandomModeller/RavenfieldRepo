behaviour("Clock") --v1.0.2

function Clock:Start()
    self.dataContainer = self.gameObject.GetComponent(DataContainer)
    
    self.hour = self.targets.hour.transform
    self.minute = self.targets.minute.transform
    if self.targets.second then
        self.second = self.targets.second.transform
    end

    self.rotationVector = Vector3(0, 1, 0)

    if self.dataContainer then
        if self.dataContainer.HasVector("rotation") then
            self.rotationVector = self.dataContainer.GetVector("rotation")
        end
    end
end

function Clock:Update()
    self.hour.localEulerAngles = self.rotationVector * (Time.systemTimeHour + Time.systemTimeMinute / 60 + Time.systemTimeSecond / 3600) * 30
    self.minute.localEulerAngles = self.rotationVector * (Time.systemTimeMinute + Time.systemTimeSecond / 60) * 6
    if self.second then
        self.second.localEulerAngles = self.rotationVector * Time.systemTimeSecond * 6
    end
end
