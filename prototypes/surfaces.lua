data:extend { 
  {
    type = "surface-property",
    name = "rabbasca-underground",
    default_value = 0,
    hidden = true,
    hidden_in_factoriopedia = true
  },
  {
    type = "font",
    name = "rabbasca-spacemap-mini",
    size = 11,
    from = "default-semibold",
    border = true,
    spacing = -0.5,
    color = { 0.1, 0.7, 1 },
    border_color = { 0.15, 0.15, 0.15 }
  }
}

PlanetsLib:extend { 
  {
    type = "planet",
    name = "rabbasca-underground",
    icon = "__rabbasca-assets__/graphics/by-hurricane/atom-forge-icon.png", 
    icon_size = 640,
    hidden = false,
    hidden_in_factoriopedia = false, -- does nothing when hidden = true
    draw_orbit = false,
    label_orientation = 0.55,
    magnitude = 0.45,
    starmap_icon_orientation = 0,
    subgroup = "satellites",
    -- subgroup = "rabbasca-warp-stabilizer",
    order = "c[gleba]-r[rabbasca]-a[surface]",
    orbit = {
      orientation = 0.45,
      distance = 0.75,
      parent = {
        type = "planet",
        name = "aquilo",
      },
    },
    surface_properties = {
        ["rabbasca-underground"] = 1,
        ["gravity"] = 15,
        ["robot-energy-usage"] = 0.5,
        ["solar-power"] = 0,
        ["pressure"] = Rabbasca.underground_pressure(),
        ["magnetic-field"] = 45,
        ["harenic-energy-signatures"] = Rabbasca.surface_megawatts() * 0.1,
        ["rabbasca-or-space"] = 1,
    },
    map_gen_settings = {
      property_expression_names = {
        elevation = "rabbasca_underground_elevation",
      },
      autoplace_controls = { },
      autoplace_settings = {
        tile = { settings = {
          ["rabbasca-underground-rubble"] = {},
          ["rabbasca-underground-out-of-map"] = {},
        }},
        entity = { settings = { 
          ["rabbasca-warp-stabilizer"] = { },
          ["rabbasca-warp-anomaly"] = { },
        } }
      },
    },
    surface_render_parameters = {
      shadow_opacity = 0.3,
      draw_sprite_clouds = false,
      clouds = nil,
      day_night_cycle_color_lookup = {
          -- fill in final-fixes
          {0.0, "identity"},
          {1.0, "identity"},
      },
      fog = util.merge {
        data.raw["planet"]["vulcanus"].surface_render_parameters.fog,
        {
          color1 = {0.7, 0.7, 0.7},
          color2 = {0.4, 0.4,  0.4},
          tick_factor = 0.000005,
        }
      }
    },
  },
}