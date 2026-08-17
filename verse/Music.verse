
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

Music := class():
    @editable
    SwitchChangeMusics : []switch_device = array{}

    @editable
    AudioPlayer : audio_player_device = audio_player_device{}

    Init(Player : player):void=
        for(SwitchChangeMusic : SwitchChangeMusics):
            SwitchChangeMusic.TurnedOnEvent.Subscribe(ChangeMusic)
            SwitchChangeMusic.TurnedOffEvent.Subscribe(ChangeMusic)
        PlayMusic(Player)

    PlayMusic(Player : player):void=
        if(PlayMusicValue := PlayerData[Player].PlayingMusic = true):
            Print("Register player")
            AudioPlayer.Register(Player)
        else:
            AudioPlayer.Unregister(Player)
            Print("Unregister player")

    ChangeMusic(Agent : agent):void=
        if(Player := player[Agent]):
            if(PlayMusicValue := PlayerData[Player].PlayingMusic = true):
                MusicChangeValue(Player, false)
                for(SwitchChangeMusic : SwitchChangeMusics):
            else:
                MusicChangeValue(Player, true)
                for(SwitchChangeMusic : SwitchChangeMusics):
            PlayMusic(Player)



            
    

