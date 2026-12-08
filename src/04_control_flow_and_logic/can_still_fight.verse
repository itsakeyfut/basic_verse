CanStillFight(HP : int, IsStunned : logic) : logic =
    if (HP > 0 and not IsStunned):
        return true
    else:
        return false
