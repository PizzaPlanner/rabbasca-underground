local M = { 
    ENERGY_PER_CELL      = prototypes.item["rabbasca-warp-cell"].fuel_value,
    ENERGY_PER_BUFFER =    prototypes.item["rabbasca-warp-cell-internal"].fuel_value,
    ENERGY_PER_STAB_CELL = prototypes.item["rabbasca-warp-cell-internal-big"].fuel_value,
    WARP_CELL_SPOIL_PERCENT_PER_TICK = 1 / prototypes.item["rabbasca-warp-cell"].get_spoil_ticks()
}

function M.tether(item, target, player)
    local stack = item.item_stack
    if not stack then return end
    local burner = target and target.valid and target.burner
    if not burner then return end
    local cell_name = prototypes.item["rabbasca-warp-cell-indicator-"..target.name] and "rabbasca-warp-cell-indicator-"..target.name or "rabbasca-warp-cell"
    local new_spoil_percent = item.name == "rabbasca-warp-cell-recharging" and 1 or 1 - (1 - stack.spoil_percent) / 2
    local new_cell = { name = cell_name, count = 1, quality = item.quality, spoil_percent = math.min(0.95, new_spoil_percent) }
    if not stack.can_set_stack(new_cell) then return end
    if new_spoil_percent >= 1 then
        if storage.stabilizer.entity.burner.remaining_burning_fuel < M.ENERGY_PER_CELL * 0.1 then
            if player then 
                player.print({ "rabbasca-extra.not-enough-charge-to-tether" })
            end
            return
        end
        storage.stabilizer.entity.burner.remaining_burning_fuel = storage.stabilizer.entity.burner.remaining_burning_fuel - M.ENERGY_PER_CELL * 0.1
    end
    storage.stabilizer.fuel.cells[item.item_number] = nil
    local label = item.label
    stack.set_stack(new_cell)
    stack.label = label or ""
    burner.currently_burning = burner.currently_burning or "rabbasca-warp-cell-internal"
    storage.stabilizer.fuel.cells[stack.item_number] = { item = stack.item, tether = target, tether_capacity = burner.currently_burning.name.fuel_value }
end

function M.untether(item, force_relocation)
    local stack = (not force_relocation) and item.item_stack
    if not stack then
        for i = 1, #storage.stabilizer.fuel.inventory do
            local maybe_stack = storage.stabilizer.fuel.inventory[i]
            if not maybe_stack.valid_for_read then
                stack = maybe_stack
                break
            end
        end
    end
    if not stack then return end
    storage.stabilizer.fuel.cells[item.item_number] = nil
    local label = item.label
    local empty_cell = { name = "rabbasca-warp-cell-recharging", count = 1, quality = item.quality }
    stack.set_stack(empty_cell)
    stack.label = label or ""
    storage.stabilizer.fuel.cells[stack.item_number] = { item = stack.item, tether = nil, tether_capacity = 0 }
    if force_relocation and item.item_stack and item.item_stack ~= stack then
        item.item_stack.clear()
    end
    return storage.stabilizer.fuel.cells[stack.item_number]
end

function M.update_cells()
    local ticks_per_second = 6
    local is_frozen = storage.stabilizer.fuel.is_frozen
    local can_fuel = storage.stabilizer.entity.burner.remaining_burning_fuel > 0
    local refuelled = 0
    local refuel_spoilage_per_tick = 0.025 / ticks_per_second
    for n, data in pairs(storage.stabilizer.fuel.cells) do
        local cell = data.item
        if not cell.valid then
            storage.stabilizer.fuel.cells[n] = nil
            break
        else
            local stack = cell.item_stack
            if (not stack) or cell.item_stack.spoil_percent >= 0.995 then
                M.untether(cell)
                break
            elseif data.tether then
                if data.tether.valid and data.tether.burner then
                    stack.health = math.max(0, math.min(1, data.tether.burner.remaining_burning_fuel / (data.tether_capacity or 1)))
                    if is_frozen then
                        stack.spoil_percent = stack.spoil_percent - M.WARP_CELL_SPOIL_PERCENT_PER_TICK * 60 / ticks_per_second
                    else
                        local delta = (1 - cell.item_stack.spoil_percent) * M.ENERGY_PER_CELL / ticks_per_second
                        if not data.tether.burner.currently_burning then
                            data.tether.burner.currently_burning = "rabbasca-warp-cell-internal"
                            data.tether.burner.remaining_burning_fuel = delta
                        else
                            data.tether.burner.remaining_burning_fuel = data.tether.burner.remaining_burning_fuel + delta
                        end
                        if can_fuel and cell.item_stack.spoil_percent > refuel_spoilage_per_tick then
                            refuelled = refuelled + 1
                            cell.item_stack.spoil_percent = math.max(0, cell.item_stack.spoil_percent - refuel_spoilage_per_tick)
                        end
                    end
                else
                    M.untether(cell)
                    break
                end
            end
        end
    end
    storage.stabilizer.entity.burner.remaining_burning_fuel = storage.stabilizer.entity.burner.remaining_burning_fuel - refuelled * M.ENERGY_PER_CELL * 0.05 / ticks_per_second
end

function M.on_consumer_died(id)
    if storage.stabilizer and storage.stabilizer.fuel.consumers then
        storage.stabilizer.fuel.consumers[id] = nil
    end
end

function M.register_consumer(e)
    if not (storage.stabilizer and storage.stabilizer.entity.valid) then return end
    local id, _, _ = script.register_on_object_destroyed(e)
    storage.stabilizer.fuel.consumers[id] = { entity = e, targeted_by = { }  }
    if e.burner.currently_burning == nil then
        e.burner.currently_burning = "rabbasca-warp-cell-internal"
    end
    -- game.print("Registered fuel consumer: "..e.gps_tag..", now have "..table_size(storage.stabilizer.fuel.consumers))
end

function M.create_inventory()
    return game.create_inventory(10, { "rabbasca-extra.warp-cell-inventory-title" })
end

script.on_event(prototypes.recipe["rabbasca-expand-warpcell-inventory"].on_crafted_event, function(_)
    if not storage.stabilizer then return end
    local inv = storage.stabilizer.fuel.inventory
    if not inv then return end
    inv.resize(#inv + 5)
end)

return M