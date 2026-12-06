UpdateScore(CurrentScore : int, BasePoints : int, Multiplier : int) : int =
    Bonus: int  = BasePoints * Multiplier
    var UpdatedScore: int = CurrentScore
    set UpdatedScore += Bonus
    return UpdatedScore