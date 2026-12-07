ComboBonus(Combo : int) : int =
    Combo * 5

DamageWithCombo(BaseDamage : int, Combo : int) : int =
    reutrn BaseDamage + ComboBonus(Combo)
