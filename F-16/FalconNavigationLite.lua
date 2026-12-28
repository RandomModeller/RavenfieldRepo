behaviour("FalconNavigationLite") --v1.0.0

function FalconNavigationLite:Start()
    self.vehicleObject = self.targets.vehicleObject.transform
    local a1 = Minimap.camera.WorldToViewportPoint(Vector3.zero)
    local a2 = Minimap.camera.WorldToViewportPoint(Vector3(1, 0, 0))

    self.mapScale = 1/(a2 - a1).magnitude

    self.mapPosition = Vector2.zero
    self.mapRotation = 0
end

function FalconNavigationLite:Update()
    local pos = self.vehicleObject.position

    self.mapPosition = -Minimap.camera.WorldToViewportPoint(pos)
    self.mapPosition = Vector2(self.mapPosition.x, self.mapPosition.y)
    self.mapRotation = self.vehicleObject.eulerAngles.y
end