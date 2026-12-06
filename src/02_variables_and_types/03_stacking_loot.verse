StackLoot(Start : int, Gain1 : int, Gain2 : int) : int =
    var Total: int = Start
    set Total += Gain1
    set Total += Gain2
    return Total