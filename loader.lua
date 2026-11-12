to_big = to_big or function(x) return x end -- i hate everything
MeowCollab = SMODS.current_mod


-- Enable optional features
MeowCollab.optional_features = {
  retrigger_joker = true,
}

if next(SMODS.find_mod("Retcon"))~=nil then Retcon.load("items/") end