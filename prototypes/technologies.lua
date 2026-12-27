data:extend{
{
    type = "technology",
    name = "rabbasca-underground",
    icons = PlanetsLib.technology_icon_planet("__rabbasca-assets__/graphics/by-hurricane/atom-forge-icon.png", 640),
    prerequisites = { "interplanetary-construction-2", "rabbasca-ears-technology-2", "harene-synthesis", "foundation" },
    essential = true,
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-locate-stabilizer"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-spacetime-sensor"
      },
      {
        type = "unlock-space-location",
        space_location = "rabbasca-underground",
        use_icon_overlay_constant = true
      },
      {
        type = "unlock-recipe",
        hidden = true,
        recipe = "rabbasca-emergency-fuel"
      },
      {
        type = "unlock-recipe",
        hidden = true,
        recipe = "rabbasca-warp-trace"
      },
      {
        type = "unlock-recipe",
        hidden = true,
        recipe = "rabbasca-abandon-stabilizer"
      },
      {
        type = "unlock-recipe",
        hidden = true,
        recipe = "rabbasca-stabilizer-warp-sequence"
      },
      {
        type = "unlock-recipe",
        hidden = true,
        recipe = "rabbasca-stabilizer-warp-sequence-unlock"
      },
    },
    unit = {
      time = 60,
      count = 1000,
      ingredients = {
        {"metallurgic-science-pack", 1},
        {"electromagnetic-science-pack", 1},
        {"agricultural-science-pack", 1},
        {"athletic-science-pack", 1},
        {"cryogenic-science-pack", 1},
      }
    }
},
{
    type = "technology",
    name = "rabbasca-anomaly-studies-1",
    prerequisites = { "rabbasca-underground" },
    icons = Rabbasca.icons({
      {proto = data.raw["item"]["rabbasca-warpfield-excitement-rod"], shift = {-8, -8} },
      {proto = data.raw["item"]["rabbasca-warpfield-engine"], shift = {8, 8} },
    }),
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warpfield-excitement-rod"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warpfield-engine",
      },
    },
    research_trigger =
    {
        type = "mine-entity",
        entities = { "rabbasca-warp-anomaly" },
    }
},
{
    type = "technology",
    name = "rabbasca-anomaly-studies-2",
    icon = "__rabbasca-assets__/graphics/icons/warp-anomaly.png",
    icon_size = 256,
    prerequisites = { "rabbasca-relicary-remote" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-amplify-anomaly"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-hunt-anomalies"
      },
    },
    localised_description = { "technology-description.rabbasca-anomaly-studies-floor" },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-obscure-theories",
        count = 200
    }
},
{
    type = "technology",
    name = "rabbasca-lithium-amide-fission",
    icons = Rabbasca.icons({{proto = data.raw["recipe"]["rabbasca-lithium-amide-fission"]}}, 256),
    prerequisites = { "rabbasca-underground" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-lithium-amide-fission"
      },
    },
    research_trigger = {
      type = "mine-entity",
      entities = { "rabbasca-lithium-amide" }
    }
},
{
    type = "technology",
    name = "rabbasca-plastic-from-petroleum-gas",
    icons = Rabbasca.icons({ {proto = data.raw["recipe"]["rabbasca-plastic-from-petroleum-gas"]} }, 256),
    prerequisites = { "rabbasca-lithium-amide-fission" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-plastic-from-petroleum-gas"
      },
    },
    research_trigger = {
      type = "scripted",
      trigger_description = { "rabbasca-extra.unlock-tech-on-warp", "rabbasca" }
    }
},
{
    type = "technology",
    name = "rabbasca-beta-carotene-from-yumako",
    icons = Rabbasca.icons({{proto = data.raw["recipe"]["rabbasca-beta-carotene-from-yumako"]}}, 256),
    prerequisites = { "rabbasca-lithium-amide-fission" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-beta-carotene-from-yumako"
      }
    },
    research_trigger = {
      type = "mine-entity",
      entities = { "rabbasca-yumako-mashup" }
    }
},
{
    type = "technology",
    name = "rabbasca-warpfield-science-pack",
    icon = "__rabbasca-assets__/graphics/recolor/technologies/warp-science-pack-big.png",
    icon_size = 256,
    prerequisites = { "rabbasca-warp-core", "rabbasca-anomaly-studies-2" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warpfield-science-pack"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warpfield-science-pack-wi-download"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warpfield-science-pack-wi-upload"
      },
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-restored-knowledge",
        count = 100
    }
},
{
    type = "technology",
    name = "rabbasca-headstart-1",
    icons = Rabbasca.icons({ 
      { proto = data.raw["item"]["rabbasca-collector-pylon"] },
      { constant = "capacity" }
    }, 256),
    icon_size = 640,
    prerequisites = { "rabbasca-powerspike-upgrades" },
    effects = {
      {
        type = "nothing",
        icons = Rabbasca.icons{ { proto = data.raw["item"]["rabbasca-collector-pylon"] } },
        effect_description = { "rabbasca-extra.headstart-bonus-collector" }
      }
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-collector-pylon",
        count = 1
    }
},
{
    type = "technology",
    name = "rabbasca-headstart-2",
    icons = Rabbasca.icons({ 
      { proto = data.raw["item"]["rabbasca-stability-pylon"] },
      { constant = "capacity" }
    }, 256),
    prerequisites = { "rabbasca-headstart-1" },
    effects = {
      {
        type = "nothing",
        icons = Rabbasca.icons{ { proto = data.raw["item"]["rabbasca-powerspike"] } },
        effect_description = { "rabbasca-extra.headstart-bonus-powerspike" }
      },
      {
        type = "nothing",
        icons = Rabbasca.icons{ { proto = data.raw["item"]["rabbasca-stability-pylon"] } },
        effect_description = { "rabbasca-extra.headstart-bonus-stability" }
      }
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-stability-pylon",
        count = 1
    }
},
{
    type = "technology",
    name = "rabbasca-headstart-3",
    icons = Rabbasca.icons({ 
      { proto = data.raw["item-with-inventory"]["rabbasca-warp-cell-recharging"] },
      { constant = "capacity" }
    }, 256),
    prerequisites = { "rabbasca-headstart-2" },
    effects = {
      {
        type = "nothing",
        icons = Rabbasca.icons{ { proto = data.raw["item"]["rabbasca-powerspike"] } },
        effect_description = { "rabbasca-extra.headstart-bonus-powerspike" }
      },
      {
        type = "nothing",
        icons = Rabbasca.icons{ { proto = data.raw["item-with-inventory"]["rabbasca-warp-cell-recharging"] } },
        effect_description = { "rabbasca-extra.headstart-bonus-warpcell" }
      }
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-warp-cell-recharging",
        count = 1
    }
},
{
    type = "technology",
    name = "rabbasca-archives",
    icon = "__rabbasca-assets__/graphics/by-hurricane/research-center-icon-big.png",
    icon_size = 640,
    prerequisites = { "rabbasca-anomaly-studies-1" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-relichunter"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-hunt-relicaries"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-obscure-theories"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-restored-knowledge"
      },
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-warpfield-engine",
        count = 5
    }
},
{
    type = "technology",
    name = "rabbasca-relicary-remote",
    icons = Rabbasca.icons({{ proto = data.raw["item"]["rabbasca-relicary-remote"] }}),
    prerequisites = { "rabbasca-archives" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-relicary-remote"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-powershard"
      },
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-obscure-theories",
        count = 75
    }
},
{
    type = "technology",
    name = "rabbasca-quantum-device",
    icons = Rabbasca.icons({ proto = data.raw["item"]["rabbasca-quantum-device"] }),
    prerequisites = { "rabbasca-archives" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-quantum-device"
      },
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-restored-knowledge",
        count = 25
    }
},
{
    type = "technology",
    name = "rabbasca-warp-core",
    icon = "__rabbasca-assets__/graphics/recolor/icons/warp-core.png",
    icon_size = 64,
    prerequisites = { "rabbasca-quantum-device" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warp-core"
      },
    },
    research_trigger =
    {
        type = "craft-item",
        item = "rabbasca-quantum-device",
        count = 10
    }
},
{
    type = "technology",
    name = "rabbasca-self-made-warp-pylon",
    icon = "__rabbasca-assets__/graphics/by-hurricane/conduit-icon-big.png",
    icon_size = 640,
    prerequisites = { "rabbasca-warpfield-science-pack" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warp-pylon"
      },
    },
    unit = {
      time = 60,
      count = 600,
      ingredients = {
        {"athletic-science-pack", 1},
        {"rabbasca-warpfield-science-pack", 1},
      }
    },
},
{
    type = "technology",
    name = "rabbasca-ufo",
    icon = "__rabbasca-assets__/graphics/recolor/icons/warpotron.png",
    icon_size = 64,
    prerequisites = { "rabbasca-warpfield-science-pack", "tesla-weapons", "spidertron", "rabbasca-imaginary-science-pack" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-ufo"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-summon-ufo"
      },
    },
    unit = {
      time = 60,
      count = 1000,
      ingredients = {
        {"space-science-pack", 1},
        {"military-science-pack", 1},
        {"utility-science-pack", 1},
        {"production-science-pack", 1},
        {"athletic-science-pack", 1},
        {"rabbasca-warpfield-science-pack", 1},
        {"rabbasca-imaginary-science-pack", 1},
      }
    },
},
{
    type = "technology",
    name = "rabbasca-ufo-control-groups",
    icons = Rabbasca.icons({
      { icon = "__rabbasca-assets__/graphics/recolor/icons/warpotron.png" },
      { icon = "__base__/graphics/icons/shortcut-toolbar/mip/new-green-wire-x56.png", icon_size = 56, scale = 0.5, shift = {-8,8} },
      { icon = "__base__/graphics/icons/shortcut-toolbar/mip/new-red-wire-x56.png", icon_size = 56, scale = 0.5, shift = {8,8} },
    }, 256),
    prerequisites = { "rabbasca-ufo", "circuit-network" },
    effects = { 
      {
        type = "nothing",
        icons = Rabbasca.icons({
          { proto = data.raw["item"]["rabbasca-ufo"] },
          { icon = "__base__/graphics/icons/shortcut-toolbar/mip/new-green-wire-x56.png", icon_size = 56, scale = 0.5, shift = {-8,8} },
          { icon = "__base__/graphics/icons/shortcut-toolbar/mip/new-red-wire-x56.png", icon_size = 56, scale = 0.5, shift = {8,8} },
        }),
        effect_description = { "rabbasca-extra.unlock-ufo-filtering" }
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-summon-ufo-with-filter-green"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-summon-ufo-with-filter-red"
      },
    },
    unit = {
      time = 60,
      count = 2000,
      ingredients = {
        {"space-science-pack", 1},
        {"military-science-pack", 1},
        {"utility-science-pack", 1},
        {"production-science-pack", 1},
        {"athletic-science-pack", 1},
        {"rabbasca-warpfield-science-pack", 1},
        {"rabbasca-imaginary-science-pack", 1},
      }
    },
},
{
    type = "technology",
    name = "rabbasca-knowledge-efficiency",
    icons = Rabbasca.icons({
      { proto = data.raw["item"]["rabbasca-restored-knowledge"] },
      { constant = "recipe-productivity" }
    }, 256),
    prerequisites = { "rabbasca-warpfield-science-pack", "rabbasca-insanity-2" },
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "rabbasca-restored-knowledge",
        change = 0.25
      },
    },
    ignore_tech_cost_multiplier = settings.startup["rabbasca-knowledge-efficiency-ignores-multiplier"].value,
    max_level = 10,
    unit = {
      time = 60,
      count_formula = "25 * L * L",
      ingredients = {
        {"rabbasca-warpfield-science-pack", 1},
      }
    }
},
{
    type = "technology",
    name = "rabbasca-knowledge-efficiency-11",
    icons = Rabbasca.icons({
      { proto = data.raw["item"]["rabbasca-restored-knowledge"] },
      { constant = "recipe-productivity" }
    }, 256),
    prerequisites = { "rabbasca-warpfield-science-pack", "rabbasca-imaginary-science-pack", "rabbasca-restored-knowledge-mastery" },
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "rabbasca-restored-knowledge",
        change = 0.25
      },
      {
        type = "change-recipe-productivity",
        recipe = "rabbasca-restored-knowledge-2",
        change = 0.25
      },
    },
    ignore_tech_cost_multiplier = settings.startup["rabbasca-knowledge-efficiency-ignores-multiplier"].value,
    max_level = "infinite",
    unit = {
      time = 60,
      count_formula = "25 * L * L",
      ingredients = {
        {"rabbasca-imaginary-science-pack", 1},
        {"rabbasca-warpfield-science-pack", 1},
      }
    }
},
{
    type = "technology",
    name = "rabbasca-warp-trace-productivity",
    icons = Rabbasca.icons({
      { proto = data.raw["item"]["rabbasca-warp-trace"] },
      { constant = "recipe-productivity" }
    }, 256),
    prerequisites = { "rabbasca-warpfield-science-pack", "rabbasca-insanity-2" },
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "rabbasca-warp-trace",
        change = 0.1
      },
    },
    max_level = "infinite",
    unit = {
      time = 60,
      count_formula = "25 + 25 * L * (L + 3)",
      ingredients = {
        {"rabbasca-warpfield-science-pack", 1},
      }
    }
},
{
    type = "technology",
    name = "rabbasca-harene-efficiency",
    icons = Rabbasca.icons({
      { icon = "__rabbasca-assets__/graphics/recolor/icons/harene.png" },
      { constant = "recipe-productivity" }
    }, 256),
    prerequisites = { "rabbasca-warpfield-science-pack" },
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "harene",
        change = 0.08
      },
    },
    max_level = "infinite",
    unit = {
      time = 60,
      count_formula = "75 + 82 * L * (L + 7)",
      ingredients = {
        {"metallurgic-science-pack", 1},
        {"electromagnetic-science-pack", 1},
        {"cryogenic-science-pack", 1},
        {"athletic-science-pack", 1},
        {"rabbasca-warpfield-science-pack", 1},
      }
    }
},
{
    type = "technology",
    name = "rabbasca-supercharged-module",
    icons = Rabbasca.icons({proto = data.raw["technology"]["modules"]}),
    prerequisites = { "rabbasca-warpfield-science-pack", "interplanetary-construction-3", "speed-module-3", "rabbasca-imaginary-science-pack" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-supercharged-module"
      },
    },
    unit = {
      time = 60,
      count = 1000,
      ingredients = {
        {"athletic-science-pack", 1},
        {"rabbasca-imaginary-science-pack", 1},
        {"rabbasca-warpfield-science-pack", 1},
      }
    },
},
{
    type = "technology",
    name = "rabbasca-nearby-access",
    icon = "__rabbasca-assets__/graphics/recolor/icons/nearby-access.png",
    icon_size = 64,
    prerequisites = { "rabbasca-warpfield-science-pack" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-remote-access-chest"
      },
    },
    unit = {
      time = 60,
      count = 2000,
      ingredients = {
        {"metallurgic-science-pack", 1},
        {"electromagnetic-science-pack", 1},
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"cryogenic-science-pack", 1},
        {"utility-science-pack", 1},
        {"production-science-pack", 1},
        {"athletic-science-pack", 1},
        {"rabbasca-warpfield-science-pack", 1},
      }
    },
},
{
    type = "technology",
    name = "rabbasca-powerspike-upgrades",
    icons = Rabbasca.icons({
      {proto = data.raw["item"]["rabbasca-powerspike"]},
    }, 256),
    prerequisites = { "rabbasca-underground" },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rabbasca-collector-pylon"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-stability-pylon"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-warp-cell-recharging"
      },
      {
        type = "unlock-recipe",
        recipe = "rabbasca-expand-warpcell-inventory"
      },
    },
    research_trigger =
    {
      type = "scripted",
      trigger_description = { "rabbasca-extra.trigger-unlock-upgrades" }
    }
},
}