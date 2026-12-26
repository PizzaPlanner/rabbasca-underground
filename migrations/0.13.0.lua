local surface = game.surfaces["rabbasca-underground"]
if surface then
    surface.localised_name = { "space-location-name.rabbasca-underground-discovered" }
end

if not storage.stabilizer then return end

local techs = storage.stabilizer.entity.force.technologies
if storage.stabilizer.powerspikes.created > 0 then
    techs["rabbasca-powerspike-upgrades"].research_recursive()
end

local inv = storage.stabilizer.fuel.inventory
local rows = math.ceil(math.max(2, #inv.get_contents() / 5))
inv.resize((rows + 1) * 5)
game.print("[planet=rabbasca-underground] Update 0.13 modified the warp cell inventory and resource manifestation. Check [recipe=rabbasca-expand-warpcell-inventory] and [tip=rabbasca-manifest-anomaly]")
