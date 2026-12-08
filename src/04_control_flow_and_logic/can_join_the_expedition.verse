CanJoinExpedition(Supplies : int, RequiredSupplies : int, Stamina : int, RequiredStamina : int, HasSpecialPass : logic) : logic =
    if ((Supplies >= RequiredSupplies and Stamina >= RequiredStamina) or HasSpecialPass):
        return true
    else:
        return false