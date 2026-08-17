
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

Save_stats_table := class<final><persistable>():
    Version : int = 0
    Wins : int = 0
    Dead : int = 0
    RankValue : int = 0
    Money : int = 0
    SpeedValue : int = 1
    CubeValue : int = 1
    RpgRange : int = 5
    ShopBuyed : int = 0
    PlayingMusic : logic = true
    FirstJoin : logic = true

var PlayerData : weak_map(player, Save_stats_table) = map{}

MakeInstance<constructor>(OldStats : Save_stats_table)<transacts> := Save_stats_table:
    Version := OldStats.Version
    Wins := OldStats.Wins
    Dead := OldStats.Dead
    RankValue := OldStats.RankValue
    Money := OldStats.Money
    SpeedValue := OldStats.SpeedValue
    CubeValue := OldStats.CubeValue
    RpgRange := OldStats.RpgRange
    ShopBuyed:= OldStats.ShopBuyed    
    PlayingMusic := OldStats.PlayingMusic   
    FirstJoin := OldStats.FirstJoin
    
MusicChangeValue(Player : player, Logic : logic):void=
    if:
        Player.IsActive[]
        Data := PlayerData[Player]
        set PlayerData[Player] = Save_stats_table:
            MakeInstance<constructor>(Data)
            PlayingMusic := Logic

AddRpg(Range : int, Player : player):void=
    if:
        Player.IsActive[]
        Data := PlayerData[Player]
        set PlayerData[Player] = Save_stats_table:
            MakeInstance<constructor>(Data)
            RpgRange := Range

AddShop(NewValue : int, Player : player):void=
    if:
        Player.IsActive[]
        Data := PlayerData[Player]
        set PlayerData[Player] = Save_stats_table:
            MakeInstance<constructor>(Data)
            ShopBuyed := NewValue

AddRanked(Agent : agent):void=
    if:
        Player := player[Agent]
        Player.IsActive[]
        Data := PlayerData[Player]
        RankAmount := Data.RankValue
        set PlayerData[Player] = Save_stats_table:
            MakeInstance<constructor>(Data)
            RankValue := RankAmount + 1

AddMoney(Player : player, Amount : int):void=
    if:
        Player.IsActive[]
        Data := PlayerData[Player]
        OldMoney := Data.Money
        set PlayerData[Player] = Save_stats_table:
            MakeInstance<constructor>(Data)
            Money := OldMoney + Amount

AddWin(Player : player, Amount : int):void=
    if:
        Player.IsActive[]
        Data := PlayerData[Player]
        OldWins := Data.Wins
        set PlayerData[Player] = Save_stats_table:
            MakeInstance<constructor>(Data)
            Wins := OldWins + 1

AddDead(Player : player, Amount : int):void=
    if:
        Player.IsActive[]
        Data := PlayerData[Player]
        OldDead := Data.Dead
        set PlayerData[Player] = Save_stats_table:
            MakeInstance<constructor>(Data)
            Dead := OldDead + 1