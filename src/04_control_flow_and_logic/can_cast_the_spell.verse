CanCastSpell(Spellbook : [string]int, Mana : int, RequiredMana : int) : logic =
    if (Spell := Spellbook["Spell"], Spell >= 1, Mana >= RequiredMana):
        true
    else:
        return false
