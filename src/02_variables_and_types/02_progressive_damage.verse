ApplyDamage(Health : int, Damage : int) : int =
    var RemainingHealth: int = Health
    set RemainingHealth -= Damage
    return RemainingHealth