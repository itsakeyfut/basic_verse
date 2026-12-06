using { /Fortnite.com/Devices }
using { /Fornite.com/Characters }
using { /Fornite.com/Playspaces }
using { /Verse.org/Simulation }
using { /Verse.org/Verse }

call_function := class(creative_device):

    # Runs when the device is started in a running game
    OnBeing<override>()<suspeds> : void =

        Playerspace: fort_playspace = GetPlayspace()
        AllPlayers: []Player = Playspace.GetPlayers()
        if (FirstPlayer : Player = AllPlayers[0]):
            if (FortniteCharacter : fort_character = FirstPlayer.GetFortCharacterp[]):
                FortniteCharacter.Damage(50.0)
