using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

conditions := class(creative_device):

    # 実行中のゲームで仕掛けが開始されたときに実行します
    OnBegin<override>()<suspends> : void =


        # プレイヤー設定
        var  PlayerHealth : float = 100.0
        MaxHealth : float = 100.0
        MinHealth : float = 1.0

        # ポーション設定
        var PotionType : string = "heal"
        PotionHealAmount : float = 10.0

        # 敵の攻撃設定
        PotionDamageAmount : float = 20.0

        # プレイヤーが回復ポーションを飲んだ場合に実行されるコード。
        # 回復された場合にプレイヤーの体力値が MaxHealth を超えなければ、
        # 全量を回復させます。
        if (PotionType = "heal"):
            if ((PlayerHealth + PotionHealAmount) < MaxHealth):
                set PlayerHealth = PlayerHealth + PotionHealAmount
                Print("Full heal")
            else:
                # そうでなければ、PlayerHealth を MaxHealth に設定します。
                set PlayerHealth = MaxHealth
                Print("PlayerHealth too high for full heal")

	    # プレイヤーがダメージ ポーションを飲んだ場合に実行されるコード。
        # 体力値が MinHealth より大きいが PotionDamageAmount より小さければ、プレイヤーを倒しません。
        # 体力値がすでに MinHealth 以下であれば、プレイヤーを倒します。
        if (PotionType = "damage"):
            if ((PlayerHealth > PotionDamageAmount)):
                set PlayerHealth = PlayerHealth - PotionDamageAmount
                Print("Full damage)
            else if (PlayerHealth > MinHealth):
                # 体力値が小さければ、プレイヤーにもう一度チャンスを与えます。
                set PlayerHealth = 1.0
                Print("PlayerHealth set to 1.0")
            else:
                set PlayerHealth = 0.0
                Print("Player eliminated!")

        Print("PlayerHealth now {PlayerHealth}")