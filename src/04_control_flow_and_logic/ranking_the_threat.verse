RankThreat(HP : int) : string =
    if (HP > 100):
        return "high"
    else:
        if (HP > 30):
            return "medium"
        else:
            return "low"
