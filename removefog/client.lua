-- Remove all fog and maximize view distance
local modifierCreated = false

CreateThread(function()
    -- Create custom no-fog timecycle modifier once
    local modifierName = "removefog_nofog"
    local index = CreateTimecycleModifier(modifierName)

    if index ~= -1 then
        -- Set fog variables to remove fog
        SetTimecycleModifierVar(modifierName, "fog_start", 10000.0, 10000.0)
        SetTimecycleModifierVar(modifierName, "fog_density", 0.0, 0.0)
        SetTimecycleModifierVar(modifierName, "fog_falloff", 0.0, 0.0)
        SetTimecycleModifierVar(modifierName, "fog_base_height", 0.0, 0.0)
        SetTimecycleModifierVar(modifierName, "far_clip", 50000.0, 50000.0)
        modifierCreated = true
        print("[removefog] Created no-fog timecycle modifier")
    else
        print("[removefog] Failed to create timecycle modifier")
    end

    while true do
        -- Apply the modifier continuously
        if modifierCreated then
            SetTimecycleModifier(modifierName)
            SetTimecycleModifierStrength(1.0)
        end

        -- Disable fog volume rendering (newer FiveM builds)
        if SetFogVolumeRenderDisabled then
            SetFogVolumeRenderDisabled(true)
        end

        -- Enable far vehicle rendering
        SetFarDrawVehicles(true)

        Wait(0)
    end
end)
