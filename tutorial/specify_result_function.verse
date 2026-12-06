using { /Fortnite.com/Devices}
using { /Fortnite.com/Characters}
using { /Fortnite.com/Playspaces}
using { /Verse.org/Simulation}
using { /Verse.org/Verse}
 
specify_result_function := class(creative_device):
 
    # 実行中のゲームで仕掛けが開始されたときに実行します
    OnBegin<override>()<suspends>:void=

        HurtPlayer()
        Print("Player Hurt")

    CalculateDamage() : float =
        MaxHealth : float = 100.0
        MinHealth : float = 1.0
        PotionDamageAmount : float = 80.0
        var PlayerHealth : float = 100.0

        # そのダメージ量でプレイヤーが倒されない場合は、そのダメージ量をプレイヤーに与えます。
        if (PlayerHealth > PotionDamageAmount):
            return PotionDamageAmount
        else if (PlayerHealth > MinHealth):
            # 体力値が小さければ、プレイヤーにもう一度チャンスを与えます。
            return PlayerHealth - MinHealth
        else:
            # プレイヤーを倒します。
            return PlayerHealth

    HurtPlayer() : void =
	    Playspace: fort_playspace = GetPlayspace()
        AllPlayers: []player = Playspace.GetPlayers()
        if (FirstPlayer : player = AllPlayers[0]):
            if (FortniteCharacter : fort_character = FirstPlayer.GetFortCharacter[]):
                DamageToDo: float = CalculateDamage()
                Print("DamageToDo: {DamageToDo}")
                FortniteCharacter.Damage(DamageToDo)
