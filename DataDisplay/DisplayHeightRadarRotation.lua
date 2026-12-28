behaviour("DisplayHeightRadarRotation") --v1.0.0

function DisplayHeightRadarRotation:Start()
    self.dataCon = self.gameObject.GetComponent(DataContainer)

    self.checker = self.targets.checker.GetComponent(ScriptedBehaviour).self
    self.transform = self.gameObject.transform

    self.multiplier = self.dataCon.GetFloat("multiplier")
    self.vector = self.dataCon.GetVector("rotation")
    self.offset = Vector3.zero
    if self.dataCon.HasVector("offset") then
        self.offset = self.dataCon.GetVector("offset")
    end
end

function DisplayHeightRadarRotation:Update()
    self.transform.localEulerAngles = self.vector * self.checker.height * self.multiplier + self.offset
end