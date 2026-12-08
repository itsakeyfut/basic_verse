ItemAtIndex(Items: []string, Index : int) : string =
    # 配列 `Item` の `Index` 番目の要素を取得し、その値を `Item` に束縛する処理
    # Point: Verse の配列アクセスは指定したインデックスが有効とは限らないため、失敗する可能性のある式（failable expression）です。
    # そのため、次のように `if` の条件式で使用できます。
    if (Item := Items[Index]):
        return Item
    else:
        "empty"
