behaviour("DisplayMap") --v1.1.0

function DisplayMap:Start()
    self.dataContainer = self.gameObject.GetComponent(DataContainer)
    self.image = self.targets.image.GetComponent(RawImage)
    self.imageTransform = self.targets.image.GetComponent(RectTransform)
    self.radar = nil
    if self.targets.radar then
        self.radar = self.targets.radar.GetComponent(ScriptedBehaviour).self
    end
    self.navigation = self.targets.navigation.GetComponent(ScriptedBehaviour).self

    self.cooldown = 0.1
    if self.dataContainer.HasFloat("cooldown") then
        self.cooldown = self.dataContainer.GetFloat("cooldown")
    end

    self.rotateParent = self.transform.parent.parent
    self.scaleParent = self.transform.parent
    self.image.texture = Minimap.texture
    self.lastTime = Time.time - self.cooldown


function DisplayMap:Update()
    if (Time.time - self.lastTime < self.cooldown) then
        return
    else
        self.lastTime = Time.time
    end

    local skip = false

    if self.radar then
        self.skip = self.radar.isFreezeMode
    end

    if not skip then
        self.imageTransform.anchoredPosition = self.navigation.mapPosition * 100
        self.rotateParent.localEulerAngles = Vector3(0, 0, self.navigation.mapRotation)
    end
    
    self.scaleParent.localScale = Vector3.one * self.navigation.mapScale / self.radar:GetRange()
end
