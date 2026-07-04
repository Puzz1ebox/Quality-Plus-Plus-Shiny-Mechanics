if mods["Quality-Plus-Plus"] then
    require("__Quality-Plus-Plus__.prototypes.quality")
end

local shiny_qualities = {
	"uncommonShiny",
	"rareShiny",
	"epicShiny",
	"legendaryShiny",
}


local shiny_std_defs = {
	uncommonShiny = {
		type = "quality",
		name = "uncommon-shiny",
		hidden = true,
		level = 6,
		order = "z-1",
		color = {65.9, 87.5, 0, 255},
		next = "uncommon",
		next_probability = 1,
		chain_probability = 8191/8192,
		subgroup = "qualities",
		icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-uncommon-shiny.png",
		beacon_power_usage_multiplier = 1/8,
		mining_drill_resource_drain_multiplier = 1/8,
		science_pack_drain_multiplier = 94/100,
		crafting_machine_energy_usage_multiplier = 2/3,
		locomotive_power_multiplier=2.2,
		rolling_stock_max_speed_multiplier=1.18,
	},
	rareShiny = {
		type = "quality",
		name = "rare-shiny",
		hidden = true,
		level = 6,
		order = "z-2",
		color = {0, 66.7, 54.9, 255},
		next = "rare",
		next_probability = 1,
		chain_probability = 8191/8192,
		subgroup = "qualities",
		icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-rare-shiny.png",
		beacon_power_usage_multiplier = 1/8,
		mining_drill_resource_drain_multiplier = 1/8,
		science_pack_drain_multiplier = 94/100,
		crafting_machine_energy_usage_multiplier = 2/3,
		locomotive_power_multiplier=2.2,
		rolling_stock_max_speed_multiplier=1.18,
	},
	epicShiny = {
		type = "quality",
		name = "epic-shiny",
		hidden = true,
		level = 6,
		order = "z-3",
		color = {100, 0, 47.8, 255},
		next = "epic",
		next_probability = 1,
		chain_probability = 8191/8192,
		subgroup = "qualities",
		icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-epic-shiny.png",
		beacon_power_usage_multiplier = 1/8,
		mining_drill_resource_drain_multiplier = 1/8,
		science_pack_drain_multiplier = 94/100,
		crafting_machine_energy_usage_multiplier = 2/3,
		locomotive_power_multiplier=2.2,
		rolling_stock_max_speed_multiplier=1.18,
	},
	legendaryShiny = {
		type = "quality",
		name = "legendary-shiny",
		hidden = true,
		level = 6,
		order = "z-4",
		color = {50.6, 65.9, 100, 255},
		next = "legendary",
		next_probability = 1,
		chain_probability = 8191/8192,
		subgroup = "qualities",
		icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-legendary-shiny.png",
		beacon_power_usage_multiplier = 1/8,
		mining_drill_resource_drain_multiplier = 1/8,
		science_pack_drain_multiplier = 94/100,
		crafting_machine_energy_usage_multiplier = 2/3,
		locomotive_power_multiplier=2.2,
		rolling_stock_max_speed_multiplier=1.18,
	},
}

if mods["Quality-Plus-Plus"] then

	local mod_qualities = {"mythical","masterwork","wondrous","artifactual"}

	local mod_shiny_qualities = {
		"mythicalShiny",
		"masterworkShiny",
		"wondrousShiny",
		"artifactualShiny",
	}

	local shiny_mod_defs = {
		mythicalShiny = {
			type = "quality",
			name = "mythical-shiny",
			hidden = true,
			level = 11,
			order = "z-5",
			color = {98.8, 75.7, 100, 255},
			next = "mythical",
			next_probability = 1,
			chain_probability = 8191/8192,
			subgroup = "qualities",
			icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-mythical-shiny.png",
			beacon_power_usage_multiplier = 1/25,
			mining_drill_resource_drain_multiplier = 1/25,
			science_pack_drain_multiplier = 89/100,
			crafting_machine_energy_usage_multiplier = 1/5,
			locomotive_power_multiplier=3.4,
			rolling_stock_max_speed_multiplier=1.33,
		},
		masterworkShiny = {
			type = "quality",
			name = "masterwork-shiny",
			hidden = true,
			level = 11,
			order = "z-6",
			color = {63.9, 44.3, 100, 255},
			next = "masterwork",
			next_probability = 1,
			chain_probability = 8191/8192,
			subgroup = "qualities",
			icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-masterwork-shiny.png",
			beacon_power_usage_multiplier = 1/25,
			mining_drill_resource_drain_multiplier = 1/25,
			science_pack_drain_multiplier = 89/100,
			crafting_machine_energy_usage_multiplier = 1/5,
			locomotive_power_multiplier=3.4,
			rolling_stock_max_speed_multiplier=1.33,
		},
		wondrousShiny = {
			type = "quality",
			name = "wondrous-shiny",
			hidden = true,
			level = 11,
			order = "z-7",
			color = {32.9, 67.1, 34.5, 255},
			next = "wondrous",
			next_probability = 1,
			chain_probability = 8191/8192,
			subgroup = "qualities",
			icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-wondrous-shiny.png",
			beacon_power_usage_multiplier = 1/25,
			mining_drill_resource_drain_multiplier = 1/25,
			science_pack_drain_multiplier = 89/100,
			crafting_machine_energy_usage_multiplier = 1/5,
			locomotive_power_multiplier=3.4,
			rolling_stock_max_speed_multiplier=1.33,
		},
		artifactualShiny = {
			type = "quality",
			name = "artifactual-shiny",
			hidden = true,
			level = 11,
			order = "z-8",
			color = {71.4, 85.5, 70.2, 255},
			next = "artifactual",
			next_probability = 1,
			chain_probability = 8191/8192,
			subgroup = "qualities",
			icon = "__Quality-Plus-Plus-Shiny-Mechanics__/graphics/icons/quality-artifactual-shiny.png",
			beacon_power_usage_multiplier = 1/25,
			mining_drill_resource_drain_multiplier = 1/25,
			science_pack_drain_multiplier = 89/100,
			crafting_machine_energy_usage_multiplier = 1/5,
			locomotive_power_multiplier=3.4,
			rolling_stock_max_speed_multiplier=1.33,
		},
	}

	-- Mapping from "mythical-shiny" to "mythicalShiny"
	local shiny_key_map = {
		["mythical-shiny"] = "mythicalShiny",
		["masterwork-shiny"] = "masterworkShiny",
		["wondrous-shiny"] = "wondrousShiny",
		["artifactual-shiny"] = "artifactualShiny",
	}

	local enabled = {}
	for _, q in ipairs(mod_qualities) do
		if settings.startup["sep-multiplier-header-m-"..q].value then
			table.insert(enabled, q.."-shiny")
		end
	end

	for _, q in ipairs(mod_shiny_qualities) do
		local def_shiny = table.deepcopy(shiny_mod_defs[q])
		data:extend{ def_shiny }
	end

	for idx, q in ipairs(enabled) do
		local shiny_key = shiny_key_map[q]
		local def_shiny = shiny_key and table.deepcopy(shiny_mod_defs[shiny_key])
		local def = data.raw.quality[q:gsub("-shiny", "")]
		local next_q = enabled[idx+1]
		if def_shiny and def then
			-- Always set .next for def_shiny
			def_shiny.next = def.name
			-- UNCOMMENT FOR TESTING ONLY: def_shiny.hidden = false
			-- Only set .next for def if there is a next_q
			if next_q then
				def.next = next_q
			end
			data:extend{ def_shiny }
		end
	end

	local first_q = enabled[1]
	if first_q and data.raw.quality["legendary"] then
		local legendary = data.raw.quality["legendary"]
		legendary.next = first_q
	end
end

-- If you are using the mod, you definitely want this.

for _, q in ipairs(shiny_qualities) do
	local def_shiny = table.deepcopy(shiny_std_defs[q])
	-- UNCOMMENT FOR TESTING ONLY: def_shiny.hidden = false
	data:extend{ def_shiny }
end
