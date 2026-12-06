using { /Fortnite.com/Devices}
using { /Verse.org/Simulation}
using { /UnrealEngine.com/Temporary/Diagnostics}
using { /Fortnite.com/Characters}
using { /Fortnite.com/Playspaces}
using { /UnrealEngine.com/Temporary/SpatialMath}

failure_and_control_flow := class(creative_device):

    OnBegin<override>()<suspends>:void =
        
        Playspace: fort_playspace = GetPlayspace()
        AllPlayers: []player = Playspace.GetPlayers()

        var FirstPosition: transform = transform{}
        var SecondPosion: transform = transform{}

        if:
            Player: player = AllPlayers[0]
            FortniteCharacter: fort_character = Player.GetFortCharacter[]
            set FirstPosition = FortniteCharacter.GetTransform()
        then:
            # () を付けずに if の形式を記述するときは、if コード ブロック内のすべてのコードが成功した場合に実行されるコードに then を使用します。
            Print("Move or prepare to take damage!")
            Sleep(10.0)
        
        if:
            Player: player = AllPlayers[0]
            FortniteCharacter: fort_character = Player.GetFortCharacter[]
            set SecondPosion = FortniteCharacter.GetTransform()
            DistanceBetweenPositions: float = DistanceXY(FirstPosition.Translation, SecondPosion.Translation)
            DistanceBetweenPositions < 10000.0
        then:
            Print("Distance Moved: {DistanceBetweenPositions}")
            Print("Applying Damage")
            HurtPlayer(50.0)

    HurtPlayer(DamageAmount : float):void=
        Playspace: fort_playspace = GetPlayspace()
        AllPlayers: []player = Playspace.GetPlayers()
        if (Player : player = AllPlayers[0]):
            if (FortniteCharacter : fort_character = Player.GetFortCharacter[]):
                MyCharacterHealth : float = FortniteCharacter.GetHealth()
                DamageToDo : float = CalculateDamage(MyCharacterHealth, DamageAmount, 1.0)
                Print("Damage To Do: {DamageToDo}")
                FortniteCharacter.Damage(DamageToDo)
    
    CalculateDamage(PlayerHealth:float, DesiredDamageAmount:float, MinHealth:float):float = 
        # If the damage amount would not eliminate the player, do that amount of damage
        if (PlayerHealth > DesiredDamageAmount):
            return DesiredDamageAmount
        else if (PlayerHealth > MinHealth):
            # プレイヤーのヘルス値が低い場合は、もう一度チャンスを与えます
            return PlayerHealth - MinHealth
        else:
            # プレイヤーを倒します
            return PlayerHealth