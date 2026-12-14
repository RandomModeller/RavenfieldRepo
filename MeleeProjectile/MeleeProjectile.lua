behaviour("MeleeProjectile") --v1.0.3

function MeleeProjectile:Start()
    self.dataContainer = self.gameObject.GetComponent(DataContainer)
    self.weapon = self.targets.weapon.GetComponent(MeleeWeapon)
    self.weapon.onSpawnProjectiles.AddListener(self, "OnFire")

    self.onlyCountHits = self.dataContainer.GetBool("onlyCountHits")
    self.chance = self.dataContainer.GetFloat("chance")
    
    self.projectile = self.targets.projectile
end

function MeleeProjectile:OnFire(projectile)
    local valid = true

    if self.onlyCountHits then
        valid = false
        local ray = Ray(PlayerCamera.fpCamera.transform.position + PlayerCamera.fpCamera.transform.forward * 0.55, PlayerCamera.fpCamera.transform.forward)
        local raycast = Physics.Spherecast(ray, self.weapon.radius, self.weapon.range, RaycastTarget.ProjectileHit)
        if raycast ~= nil then
            valid = raycast.transform.gameObject.layer == 8
        end
    end

    if valid and Random.Range(0, 1) <= self.chance then
        local projectile = GameObject.Instantiate(self.projectile, self.weapon.currentMuzzleTransform.position, self.weapon.currentMuzzleTransform.rotation)

        projectile = projectile.GetComponent(Projectile)

        projectile.killCredit = self.weapon.killCredit
    end
end
