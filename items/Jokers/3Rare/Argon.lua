local sell_card_hook = Card.sell_card
function Card:sell_card()
  local hook = sell_card_hook(self)
  if G.jokers and self.ability.set == 'Joker' then
    G.GAME.meow.last_sold_joker = {}
    local copied_card = copy_card(self, nil, 0) -- Creates a copy with 0 scale
    G.GAME.meow.last_sold_joker[1] = copied_card
  end
  return hook
end
SMODS.Tag {
  key = "front",
  pos = { x = 0, y = 0 },
  atlas = 'tag_atlas',
  min_ante = 3,
  ability = { },
  loc_vars = function(self, info_queue, tag)
    local other_joker = G.GAME.meow.last_sold_joker and localize({ type = "name_text", set = "Joker", key = G.GAME.meow.last_sold_joker[1].config.center.key }) or localize("meow_none")
    return {vars = {other_joker}}
  end,
  loc_txt = {
    name = "Front Tag",
    text = {
      "Shop has the",
      "last {C:attention}Joker{} sold",
      "{C:inactive}(Currently {C:attention}#1#{C:inactive})",
    }
  },
  in_pool = function(self, args)
    return G.GAME.meow.last_sold_joker ~= nil
  end,
  apply = function(self, tag, context)
    if context.type == 'store_joker_create' then
      local other_joker = G.GAME.meow.last_sold_joker and G.GAME.meow.last_sold_joker[1] or nil
      local card = SMODS.create_card {
        key = other_joker and other_joker.config.center.key or "j_joker"
      }
      create_shop_card_ui(card, 'Joker', context.area)
      card.states.visible = false
      tag:yep('+', G.C.GREEN, function()
        card:start_materialize()
        card:set_cost()
        return true
      end)
      tag.triggered = true
      return card
    end
  end
}

SMODS.Joker{ 
  name = "Argon",
  key = "argon",
  config = {
    extra = {
      cost = 10
    }
  },
  pos = {
    x = 3,
    y = 1
  },
  cost = 8,
  rarity = 3,
  blueprint_compat = true,
  eternal_compat = true,
  unlocked = true,
  discovered = false,
  atlas = 'JennaJokers',
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_TAGS.tag_meow_front
    return {vars = {localize { type = 'name_text', set = 'Tag', key = 'tag_meow_front' }, card.ability.extra.cost}}
  end,
  loc_txt = {
    name = "Argon",
    text = {
      "Selling a {C:attention}Joker{}",
      "creates a {C:attention}#1#",
      "and costs {C:red}-$#2#{}",
	    "{s:0.8,C:868188}\"AWRUFF!\""
    }
  },
  calculate = function(self, card, context)
    if context.selling_card then
      if context.card.ability.set == 'Joker' then
        G.E_MANAGER:add_event(Event({
        func = (function()
          add_tag({ key = 'tag_meow_front' })
          play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
          play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
          return true
        end)
      }))
        G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) - card.ability.extra.cost
        return {
          dollars = -card.ability.extra.cost,
          func = function() -- This is for timing purposes, it runs after the dollar manipulation
            G.E_MANAGER:add_event(Event({
              func = function()
                G.GAME.dollar_buffer = 0
                return true
              end
            }))
          end
        }
      end
    end
  end
}