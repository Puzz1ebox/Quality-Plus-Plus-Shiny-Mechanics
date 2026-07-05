require("__Quality-Plus-Plus-Shiny-Mechanics__.prototypes.quality")

-- reorder the standard qualities

    local std_bases = {"normal", "uncommon", "rare", "epic"}
    local std_shinies = {"uncommon-shiny", "rare-shiny", "epic-shiny", "legendary-shiny"}

    for i = 1, #std_bases do
        local base_q = data.raw.quality[std_bases[i]]
        local shiny_name = std_shinies[i]
        local shiny_q = data.raw.quality[shiny_name]

        if base_q and shiny_q then
            base_q.next = shiny_name
        end
    end

    
    local all_shiny_qualities = {
      "uncommon-shiny", "rare-shiny", "epic-shiny", "legendary-shiny",
      "mythical-shiny", "masterwork-shiny", "wondrous-shiny", "artifactual-shiny"
    }

    for _, q in ipairs(all_shiny_qualities) do
      local proto = data.raw.quality[q]
      if proto then
        -- Data parsing for fractional fields on the settings menu (e.g. 1/8192)
        local stay_str = tostring(settings.startup[q.. "-chain-probability"].value)
        local stay_num, stay_den = string.match(stay_str, "^%s*(%d+)%s*/%s*(%d+)%s*$")
        local stay_val = 1/8192
        if stay_num and stay_den and tonumber(stay_den) ~= 0 then
          stay_val = tonumber(stay_num) / tonumber(stay_den)
        else
          stay_val = tonumber(stay_str) or (1/8192)
        end
        
        proto.level                                  = settings.startup[q.. "-level"].value
        proto.chain_probability                      = 1 - stay_val
        proto.beacon_power_usage_multiplier          = settings.startup[q.. "-beacon-power-usage-multiplier"].value
        proto.mining_drill_resource_drain_multiplier = settings.startup[q.. "-mining-drill-resource-drain-multiplier"].value
        proto.science_pack_drain_multiplier          = settings.startup[q.. "-science-pack-drain-multiplier"].value
        proto.crafting_machine_energy_usage_multiplier =
          settings.startup[q .. "-crafting-machine-energy-usage-multiplier"].value
        proto.locomotive_power_multiplier =
          settings.startup[q .. "-locomotive-power-multiplier"].value
        proto.rolling_stock_max_speed_multiplier =
          settings.startup[q .. "-rolling-stock-max-speed-multiplier"].value
      end
    end


-- TODO: Write dynamic compatibility for Customizable Quality Names mod

require("__Quality-Plus-Plus-Shiny-Mechanics__.prototypes.compatibility.customizable-quality-names")