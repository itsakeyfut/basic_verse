MainOrBackupItem(Bag : []string, MainIndex : int, BackupIndex : int) : string =
    if (Item := Bag[MainIndex]):
        return Item
    else:
        if (BackupItem := Bag[BackupIndex]):
            return BackupItem
        else:
            return "empty"
