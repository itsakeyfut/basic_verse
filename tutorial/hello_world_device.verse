using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

hello_world_device := class(creative_device):

    # Runs when the device is started in a running game
    OnBegin<override>()<suspends> : void =

        Print("5 + -2 = {5 + -2}")
        Print("15.0 / 7.0 = {15.0 / 7.0}")
        Print("I + Love + Verse = {"I" + "Love" + "Verse"}")
        Print("🐈💗🐟 = {"🐈💗🐟"}")
