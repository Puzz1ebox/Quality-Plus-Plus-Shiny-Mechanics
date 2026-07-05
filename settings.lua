-- Quality ++ Shiny Mechanics settings.lua --

local shiny_std_qualities = {
  "uncommon-shiny", "rare-shiny", "epic-shiny", "legendary-shiny"
}

local shiny_mod_qualities = {
  "mythical-shiny", "masterwork-shiny", "wondrous-shiny", "artifactual-shiny"
}

local default_std = {
  level = 6,
  chain_probability = "1/8192",
  beacon_power_usage_multiplier = 1/8,
  mining_drill_resource_drain_multiplier = 1/8,
  science_pack_drain_multiplier = 94/100,
  crafting_machine_energy_usage_multiplier = 2/3,
  locomotive_power_multiplier = 2.2,
  rolling_stock_max_speed_multiplier = 1.18,
}

local default_mod = {
  level = 11,
  chain_probability = "1/8192",
  beacon_power_usage_multiplier = 1/25,
  mining_drill_resource_drain_multiplier = 1/25,
  science_pack_drain_multiplier = 89/100,
  crafting_machine_energy_usage_multiplier = 1/5,
  locomotive_power_multiplier = 3.4,
  rolling_stock_max_speed_multiplier = 1.33,
}

data:extend({
  {
    type         = "bool-setting",
    name         = "sep-shiny-multiplier-header",
    setting_type = "startup",
    order        = "1-a-0",
    default_value= false,
    allow_blank   = true,
    localised_name = {"", "[font=default-bold]======== Shiny Balancing Settings ========[/font]"}
  }
})

local function firstToUpper(str)
  return (str:gsub("^%l", string.upper))
end
local function formatName(str)
  local parts = {}
  for part in str:gmatch("[^-]+") do
    table.insert(parts, firstToUpper(part))
  end
  return table.concat(parts, " ")
end

local function generate_settings(qualities, default_vals, order_prefix)
  for i, q in ipairs(qualities) do
    data:extend({
      {
        type         = "bool-setting",
        name         = "sep-multiplier-header-s-"..q,
        setting_type = "startup",
        order        = order_prefix.. i.. "-a-"..q,
        default_value= true,
        allow_blank  = true,
        localised_name = {"", "[font=default-bold]============ ".. formatName(q) .." ============[/font]"}
      },
      {
        type         = "int-setting",
        name         = q.."-level",
        setting_type = "startup",
        order        = order_prefix.. i.. "-b-"..q,
        minimum      = 1,
        default_value= default_vals.level,
      },
      {
        type         = "string-setting",
        name         = q.."-chain-probability",
        setting_type = "startup",
        order        = order_prefix.. i.. "-c-"..q,
        allow_blank  = false,
        default_value= default_vals.chain_probability,
      },
      {
        type         = "double-setting",
        name         = q.."-beacon-power-usage-multiplier",
        setting_type = "startup",
        order        = order_prefix.. i.. "-d-"..q,
        minimum      = 0.0,
        default_value= default_vals.beacon_power_usage_multiplier,
      },
      {
        type         = "double-setting",
        name         = q.."-mining-drill-resource-drain-multiplier",
        setting_type = "startup",
        order        = order_prefix.. i.. "-e-"..q,
        minimum      = 0.0,
        maximum      = 1.0,
        default_value= default_vals.mining_drill_resource_drain_multiplier,
      },
      {
        type         = "double-setting",
        name         = q.."-science-pack-drain-multiplier",
        setting_type = "startup",
        order        = order_prefix.. i.. "-f-"..q,
        minimum      = 0.0,
        maximum      = 1.0,
        default_value= default_vals.science_pack_drain_multiplier,
      },
      {
        type         = "double-setting",
        name         = q.."-crafting-machine-energy-usage-multiplier",
        setting_type = "startup",
        order        = order_prefix.. i.. "-g-"..q,
        minimum      = 0.01,
        default_value= default_vals.crafting_machine_energy_usage_multiplier,
      },
      {
        type         = "double-setting",
        name         = q.."-locomotive-power-multiplier",
        setting_type = "startup",
        order        = order_prefix.. i.. "-h-"..q,
        minimum      = 0.01,
        default_value= default_vals.locomotive_power_multiplier,
      },
      {
        type         = "double-setting",
        name         = q.."-rolling-stock-max-speed-multiplier",
        setting_type = "startup",
        order        = order_prefix.. i.. "-i-"..q,
        minimum      = 0.01,
        default_value= default_vals.rolling_stock_max_speed_multiplier,
      },
    })
  end
end

generate_settings(shiny_std_qualities, default_std, "2-")

if mods["Quality-Plus-Plus"] then
  generate_settings(shiny_mod_qualities, default_mod, "3-")
end

-- Code Credit: https://mods.factorio.com/mod/customizable-quality-names --

if mods["customizable-quality-names"] then
  local default_names = {
    ["uncommon-shiny"]   = "Improved: Shiny",
    ["rare-shiny"]       = "Superior: Shiny",
    ["epic-shiny"]       = "Exceptional: Shiny",
    ["legendary-shiny"]  = "Flawless: Shiny",
    ["mythical-shiny"]   = "Refined: Shiny",
    ["masterwork-shiny"] = "Masterwork: Shiny",
    ["wondrous-shiny"]   = "Precise: Shiny",
    ["artifactual-shiny"]= "Perfect: Shiny",
  }

  local quality_settings = {}
  
  local seperator = {
    type = "bool-setting",
    name = "sep-shiny-custom-names",
    setting_type = "startup",
    order = "4-0",
    default_value = false,
    allow_blank = true,
    localised_name = {"", "[font=default-bold]=== Customizable Shiny Quality Names ===[/font]"}
  }
  table.insert(quality_settings, seperator)

  local function add_custom_name_settings(qs, order_start)
    for i, quality_name in ipairs(qs) do
      local quality_setting = {
        type = "string-setting",
        name = quality_name .. "-custom-name-compat",
        setting_type = "startup",
        order = "4-".. tostring(order_start + i),
        default_value = default_names[quality_name],
        localised_name = {"", {"quality-name."..quality_name}, " ([img=quality."..quality_name.."])"}
      }
      table.insert(quality_settings, quality_setting)
    end
  end

  add_custom_name_settings(shiny_std_qualities, 0)
  if mods["Quality-Plus-Plus"] then
    add_custom_name_settings(shiny_mod_qualities, #shiny_std_qualities)
  end

  local ender = {
    type = "bool-setting",
    name = "sep-shiny-custom-names-end",
    setting_type = "startup",
    order = "4-999",
    default_value = false,
    allow_blank = true,
    localised_name = {"", "[font=default-bold]======================================[/font]"}
  }
  table.insert(quality_settings, ender)

  data:extend(quality_settings)
end

-- End Code Credit --
