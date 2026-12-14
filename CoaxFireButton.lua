behaviour("CoaxFireButton") --v1.4.0

function CoaxFireButton:Start()
    self.coax = self.targets.coax.GetComponent(Weapon)

    self.audio = self.targets.coax.GetComponent(AudioSource)
    self.seat = self.targets.seatTarget.GetComponent(Seat)
    self.dataContainer = self.gameObject.GetComponent(DataContainer)
    self.keybind = self.dataContainer.GetString("keybind")

    self.reloadTime = -1
end

function CoaxFireButton:LateUpdate()
    if not self.coax.user then
        return
    end

    if not self.coax.user.isPlayer then
        return
    end

    if self.seat.activeWeapon == self.coax then
        if not Input.GetKeyBindButton(KeyBinds.Fire) then
            if self.audio.isPlaying then
                self.audio.Stop()
            end
        end

        self.reloadTime = -1
    else
        if Input.GetKey(self.keybind) and self.seat.occupant == Player.actor then
            print(tostring(self.coax.ammo) .. " " .. tostring(Time.time) .. " " .. tostring(self.coax.isReloading) .. " " .. tostring(self.coax.canFire))
            if self.coax.canFire then
                if Input.GetKeyDown(self.keybind) then
                    self.audio.Play()
                    self.audio.volume = 1
                end

                self.coax.Shoot(true)
            elseif self.coax.isReloading or self.coax.isOverheating or self.coax.ammo == 0 then
                self.audio.Stop()
            end
        end

        if not Input.GetKey(self.keybind) then
            self.audio.Stop()
        end

        if self.reloadTime == -1 then
            if self.coax.ammo == 0 then
                self.reloadTime = Time.time + self.coax.reloadTime
            end
        else
            if self.reloadTime <= Time.time then
                self.coax:InstantlyReload()
                if Input.GetKey(self.keybind) and self.seat.occupant == Player.actor then -- without this the audio gets choppy
                    self.audio.Play()
                end
                self.reloadTime = -1
            end
        end
    end
end
