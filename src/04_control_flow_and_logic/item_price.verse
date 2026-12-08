ItemPrice(Catalog : [string]int, Name : string) : int =
    if (Item := Catalog[Name]):
        return Item
    else:
        -1
