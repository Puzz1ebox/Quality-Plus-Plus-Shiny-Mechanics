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

	-- Construct the exact active sequence of Mod qualities (and their Shinies)
	local full_chain = {}
	for _, q in ipairs(mod_qualities) do
		local base_enabled = settings.startup["sep-multiplier-header-m-"..q].value
		if base_enabled then
			local shiny_enabled = settings.startup["sep-multiplier-header-s-"..q.."-shiny"].value
			if shiny_enabled then
				table.insert(full_chain, q.."-shiny")
			end
			table.insert(full_chain, q)
		end
	end

	-- Interweave them safely based on what is actually present in the chain
	for i = 1, #full_chain do
		local current_q = full_chain[i]
		local next_q = full_chain[i+1] -- Can be nil at the end
		
		if string.match(current_q, "%-shiny$") then
			-- It is a Shiny quality: create it, point to next, and extend
			local shiny_key = shiny_key_map[current_q]
			local def_shiny = shiny_key and table.deepcopy(shiny_mod_defs[shiny_key])
			if def_shiny then
				if next_q then
					def_shiny.next = next_q
				else
					def_shiny.next = nil
				end
				data:extend{ def_shiny }
			end
		else
			-- It is a Base quality (already made by Quality++): just update its .next pointer
			local def_base = data.raw.quality[current_q]
			if def_base then
				if next_q then
					def_base.next = next_q
				else
					def_base.next = nil
				end
			end
		end
	end

	-- Connect the end of the vanilla qualities (Legendary) to the start of our mod chain
	local first_in_chain = full_chain[1]
	if first_in_chain and data.raw.quality["legendary"] then
		data.raw.quality["legendary"].next = first_in_chain
	end
end

-- Standard shiny qualities
for _, q in ipairs(shiny_qualities) do
	local def_shiny = table.deepcopy(shiny_std_defs[q])
	if settings.startup["sep-multiplier-header-s-" .. def_shiny.name].value then
		data:extend{ def_shiny }
	end
end

