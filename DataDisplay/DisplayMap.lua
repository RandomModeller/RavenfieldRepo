behaviour("DisplayMap") --v1.0.0

function DisplayMap:Start()
    self.dataContainer = self.gameObject.GetComponent(DataContainer)
    self.image = self.targets.image.GetComponent(RawImage)
    self.imageTransform = self.targets.image.GetComponent(RectTransform)
    self.radar = self.targets.radar.GetComponent(ScriptedBehaviour).self
    self.navigation = self.targets.navigation.GetComponent(ScriptedBehaviour).self

    self.rotateParent = self.transform.parent.parent
    self.scaleParent = self.transform.parent
    self.image.texture = Minimap.texture
    self.lastTime = Time.time - 0.1
end

function DisplayMap:Update()
    if (Time.time - self.lastTime < 0.1) then
        return
    else
        self.lastTime = Time.time
    end

    if not self.radar.isFreezeMode then
        self.imageTransform.anchoredPosition = self.navigation.mapPosition * 100
        self.rotateParent.localEulerAngles = Vector3(0, 0, self.navigation.mapRotation)
    end
    
    self.scaleParent.localScale = Vector3.one * self.navigation.mapScale / self.radar:GetRange()
end