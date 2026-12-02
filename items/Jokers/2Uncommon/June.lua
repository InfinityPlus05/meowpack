SMODS.Joker {
  key = "june",
  loc_txt = {
    name = "June",
    text = {
      "{element:7}{element:8}{element:9}{element:10}{element:18}{element:11}{element:21}/{element:12}{element:13}",
      "{C:inactive}({element:14}{element:15}{element:16}{C:inactive})",
      "{C:inactive}({element:17}/{element:19}, {element:20}{C:inactive})",
      "{s:0.8,C:00ff96}\"{element:1}{element:2}{element:3}{element:4}{element:5}{element:6}{s:0.8,C:00ff96}\""
    }
  },
  config = { extra = {active = true, create = false, card_created = false} },
  loc_vars = function (self, info_queue, card)
    local suit_map = {
      Hearts = 2,
      Clubs = 1,
      Diamonds = 3,
      Spades = 0,
      paperback_Stars = 4,
      paperback_Crowns = 5,
      bunc_Fleurons = 6,
      bunc_Halberds = 7,
      minty_3s = 8,
    }
    local rank_map = {
      Ace = 13,
      Jack = 10,
      Queen = 11,
      King = 12,
      paperback_Apostle = 14
    }
    local rank = (G.GAME.current_round.meow_june_card or {}).rank or 'Ace'
    local id = (G.GAME.current_round.meow_june_card or {}).id or 13

    local played = MeowCollab.emoji(self,0,2)
    local card_rank = nil
    if (id <= 10 and id >= 0) then
      card_rank = MeowCollab.emoji(self, id - 1, 0)
    else
      card_rank = MeowCollab.emoji(self, rank_map[rank] or 0, 0)
    end

    local suit = MeowCollab.emoji(self, suit_map[(G.GAME.current_round.meow_june_card or {}).suit or 'Spades'], 1)

    local gives = MeowCollab.emoji(self,1,2)
    local uncommon = MeowCollab.emoji(self,2,2)
    local rare = MeowCollab.emoji(self,3,2)
    local joker = MeowCollab.emoji(self,4,2)
    local joker2 = MeowCollab.emoji(self,4,2)
    
    local reset = MeowCollab.emoji(self,5,2)
    local end_of = MeowCollab.emoji(self,6,2)
    local round = MeowCollab.emoji(self,7,2)

    local once = MeowCollab.emoji(self,0,0)
    local random = MeowCollab.emoji(self,8,2)
    local round2 = MeowCollab.emoji(self,7,2)

    local active = card.ability.extra.active and MeowCollab.emoji(self,6,3) or MeowCollab.emoji(self,7,3)

    local flavor1 = MeowCollab.emoji(self, 0, 3, true)
    local flavor2 = MeowCollab.emoji(self, 1, 3, true)
    local flavor3 = MeowCollab.emoji(self, 2, 3, true)
    local flavor4 = MeowCollab.emoji(self, 3, 3, true)
    local flavor5 = MeowCollab.emoji(self, 4, 3, true)
    local flavor6 = MeowCollab.emoji(self, 5, 3, true)

    return {
      vars = {
        elements = { flavor1, flavor2, flavor3, flavor4, flavor5, flavor6, -- 1 - 6
        played, card_rank, suit, gives, uncommon, rare, joker, -- 7 - 13
        reset, end_of, round, once, random, round2, active, joker2 }, -- 14 - 21
      },
    }
  end,
  rarity = 2,
  cost = 9,
  atlas = "JennaJokers",
  pos = { x = 9, y = 2 },
  blueprint_compat = false,
  calculate = function (self, card, context)
    if context.end_of_round and not context.blueprint then
      card.ability.extra.active = true
    end
    if context.individual and context.cardarea == G.play and card.ability.extra.active and not context.blueprint and
      context.other_card:get_id() == G.GAME.current_round.meow_june_card.id and
      context.other_card:is_suit(G.GAME.current_round.meow_june_card.suit) then
      card.ability.extra.active = false
      card.ability.extra.create = true
    end
    if context.after and card.ability.extra.create and not context.blueprint then
      card.ability.extra.create = false
      local jokers_to_create = math.min(1,
            G.jokers.config.card_limit - (#G.jokers.cards + G.GAME.joker_buffer))
        G.GAME.joker_buffer = G.GAME.joker_buffer + jokers_to_create
      if jokers_to_create >= 0 then
        card.ability.extra.card_created = true
      end
        G.E_MANAGER:add_event(Event({
          func = function()
            for _ = 1, jokers_to_create do
              if pseudorandom('june',0,1) < 0.66 then
                SMODS.add_card {
                  set = 'Joker',
                  rarity = 'Uncommon',
                  key_append = 'june_uncommon',
                }
              else
                SMODS.add_card {
                  set = 'Joker',
                  rarity = 'Rare',
                  key_append = 'june_rare',
                }
              end
              G.GAME.joker_buffer = 0
            end
            return true
          end
        }))
        if card.ability.extra.card_created then
          card.ability.extra.card_created = false
          return {
            message = "Eep!",
            colour = G.C.BLUE,
          }
        end
        
    end
  end
}