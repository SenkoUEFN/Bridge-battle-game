
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /Verse.org/Simulation/Tags }
using { /Verse.org/Random }

S2M<localizes>(String : string):message = "{String}"

Game_Manager := class(creative_device):

    @editable 
    CinematicParkour : []cinematic_sequence_device = array{}

    @editable
    InputLeftInventory : input_trigger_device = input_trigger_device{}
    
    @editable
    InputRightInventory : input_trigger_device = input_trigger_device{}

    @editable
    InputShoot : input_trigger_device = input_trigger_device{}

    @editable
    GrantRocketItem : item_granter_device = item_granter_device{}

    @editable
    RemoveRocketItem : item_remover_device = item_remover_device{}

    @editable
    RocketVfxs : []visual_effect_powerup_device = array{}
    
    @editable
    CubeVfx : visual_effect_powerup_device = visual_effect_powerup_device{}

    @editable
    TriggerRemoveVFXRocket : trigger_device = trigger_device{}

    @editable
    TriggerRemoveVFXCube : trigger_device = trigger_device{}

    @editable
    HudWaitPlayers : hud_message_device = hud_message_device{}

    @editable
    HudWinners : hud_message_device = hud_message_device{}

    @editable
    HudLoosers : hud_message_device = hud_message_device{}

    @editable
    HudRvbCount : hud_message_device = hud_message_device{}

    @editable
    TeleporterLobby : teleporter_device = teleporter_device{}

    @editable
    ButtonShops : []button_device = array{}

    @editable
    Speeds : []movement_modulator_device = array{}

    @editable
    Elims : elimination_manager_device = elimination_manager_device{}

    @editable
    VolumeParkour : volume_device = volume_device{}

    @editable
    Spawners : []player_spawner_device = array{}

    @editable
    GameManagers : []Game_manager_device = array{}

    @editable
    CubePrices : []int = array{}

    @editable
    CubeNewValues : []int = array{}

    @editable
    SpeedPrices : []int = array{}

    @editable
    SpeedNewValues : []int = array{}

    @editable
    SpeedTheoricValues : []int = array{}
    
    @editable
    PlayerForStart : int = 0

    @editable
    VoteTimer : float = 10.0

    @editable
    RpgPrices : []int = array{}

    @editable
    GunCoolDown : float = 10.0

    @editable
    RpgRange : []int = array{}

    @editable 
    HudMoney : hud_message_device = hud_message_device{}

    @editable
    HudWins : hud_message_device = hud_message_device{}

    @editable 
    HudDead : hud_message_device = hud_message_device{}

    @editable
    PlaceCubeSong : audio_player_device = audio_player_device{}    

    @editable
    WinAudio : audio_player_device = audio_player_device{}

    @editable
    AddShopAudio : audio_player_device = audio_player_device{}

    @editable
    BuyAudio : audio_player_device = audio_player_device{}

    @editable
    EquipedAudio : audio_player_device = audio_player_device{}

    @editable
    BadAudio : audio_player_device = audio_player_device{}

    @editable
    TookCubeAudio : audio_player_device = audio_player_device{}

    @editable
    HudGood : hud_message_device = hud_message_device{}

    @editable
    HudBad : hud_message_device = hud_message_device{}

    @editable
    SpeedsCubesHud : hud_message_device = hud_message_device{}

    @editable
    TimerReset : timer_device = timer_device{}

    @editable
    MusicManager : Music = Music{}


    @editable
    KillExp : accolades_device = accolades_device{}

    @editable
    ParkourExp : accolades_device = accolades_device{}

    @editable
    WinExp : accolades_device = accolades_device{}

    @editable
    AddPropsExp : accolades_device = accolades_device{}

    @editable
    BuyExp : accolades_device = accolades_device{}
    
    var WinCount : int = 0
    var CanShoot : [agent]logic = map{}
    var RpgShop : [agent]Rpg_shop_ui = map{}
    var WinRed : int = 0
    var WinBlue : int = 0
    var PlayingGame : logic = false
    var TeamsArrays : [][]player = array{}
    var Count : int = 0
    var RocketProgression : int = 0
    var Inventory : [agent]InventoryUI = map{}
    var Vote : [agent]Vote_systems = map{}
    var VoteClass : Vote_systems = Vote_systems{}
    var Teams : Team_Manager = Team_Manager{}
    var Game : int = 0
    var PlayingTutorial : [player]logic = map{}
    var AllPlayers : []player = array{}

    OnBegin<override>()<suspends>:void=
        Print("Start________________________________________")
        GetPlayspace().PlayerAddedEvent().Subscribe(InitializePlayer)
        GetPlayspace().PlayerAddedEvent().Subscribe(OnPlayerJoined)
        GetPlayspace().PlayerRemovedEvent().Subscribe(OnPlayerLeaved)
        TimerReset.Start()
        spawn{ResetTimer()}
        VolumeParkour.AgentEntersEvent.Subscribe(ParkourFinish)
        Elims.EliminatedEvent.Subscribe(OnDead)
        Elims.EliminationEvent.Subscribe(OnKill)
        InputShoot.PressedEvent.Subscribe(SpawnOnShoot)
        InputLeftInventory.PressedEvent.Subscribe(OnInputLeft)
        InputRightInventory.PressedEvent.Subscribe(OnInputRight)
        spawn{StartVerif()}
        for(Spawner : Spawners):
            Spawner.SpawnedEvent.Subscribe(OnSpawn)
        for(GameManager : GameManagers):
            for(Bridge : GameManager.Bridges):
                Bridge.SetOtherClass(Self)
        for(Player : GetPlayspace().GetPlayers()):
            InitializePlayer(Player)
        for(ButtonShop : ButtonShops):
            ButtonShop.InteractedWithEvent.Subscribe(AddShopUI)

    OnPlayerLeaved(Player : player):void=
        if(Index := AllPlayers.Find[Player]):
            if(AllPlayers.RemoveFirstElement[Index]):

    VerifTutorial(Player : player):void=
        if(Player.IsActive[]
        FirstJoin := PlayerData[Player].FirstJoin = true):
            if(set PlayingTutorial[Player] = true):
        else:
            if(set PlayingTutorial[Player] = false):


    PlayTutorial(Player : player):void=
        {}



    OnKill(MaybeAgent : ?agent):void=
        if(Agent := MaybeAgent?):
            KillExp.Award(Agent)

    SpawnOnShoot(Agent : agent):void=
        spawn{OnShoot(Agent)}

    ResetTimer()<suspends>:void=
        loop:
            Sleep(5.0)
            TimerReset.Reset()
            TimerReset.Start()

    OnDead(Agent : agent):void=
        if(Player := player[Agent]):
            BadAudio.Play(Player)
            AddDead(Player, 1)
            UpdateUI(Player)
            if(ClassInstance := RpgShop[Agent]):
                ClassInstance.SetOtherClass(Self)
                ClassInstance.RemoveUI2(Player)

    UpdateSpeedCube(Speed : int, Cube : int, Player : player):void=
        SpeedsCubesHud.SetText(S2M("SPEED : {Speed}\n CUBE : {Cube}"))
        SpeedsCubesHud.Show(Player)

    UpdateUI(Player : player):void=
        if(Data := PlayerData[Player]):
                HudMoney.SetText(S2M("{Data.Money}"))
                HudWins.SetText(S2M("{Data.Wins}"))
                HudDead.SetText(S2M("{Data.Dead}"))
                HudMoney.Show(Player)
                HudWins.Show(Player)
                HudDead.Show(Player)
        else:
            Print("Failed2")

    LoadSpeed(Agent : agent):void=
        if(Player := player[Agent], SpeedValue := PlayerData[Player].SpeedValue):
            if(Speed := Speeds[SpeedValue]):
                Speed.Activate(Agent)
            
    ParkourFinish(Agent : agent):void=
        ParkourExp.Award(Agent)
        if(Player := player[Agent]):
            AddMoney(Player, 10)
            UpdateUI(Player)
            
    OnSpawn(Agent : agent):void=
        LoadSpeed(Agent)
        if(PlayingGame = true):
            if(ActualGame := GameManagers[Game]):
                for(GameTeleporter : ActualGame.Teleporters):
                    GameTeleporter.Teleport(Agent)

    AddShopUI(Agent : agent):void=
        AddShopAudio.Play(Agent)
        if(ClassInstance := RpgShop[Agent]):
            ClassInstance.SetOtherClass(Self)
            ClassInstance.AddUI(Agent)

    RandomParkour():void=
        RandomCinematicParkour := Shuffle(CinematicParkour)
        if. Cinematic := RandomCinematicParkour[0]
        then. Cinematic.Play()

    StartVerif()<suspends>:void=
        RandomParkour()
        loop:
            Sleep(1.0)
            set AllPlayers = GetPlayspace().GetPlayers()
            if(AllPlayers.Length >= PlayerForStart):
                Start()
                set Count = 0
                return
            else:
                set Count += 1
                HudWaitPlayers.SetText(S2M("{Count}"))
                HudWaitPlayers.Show()

    InventoryCube(Player : player):void=
        if(ClassInstance := Inventory[Player]):
            ClassInstance.SetInventoryCube(Player)
        
    Start():void=
        spawn{AddVoteUI()}

    OnPlayerJoined(Player : player):void=
        AddUiStart(Player)
        if(PlayingGame = true):
            if(ActualGame := GameManagers[Game]):
                TeamsNumber := ActualGame.TeamNumber
                PlayerTeam := GetRandomInt(0,TeamsNumber - 1)
                Teams.AssignPlayerToTeam(Player, PlayerTeam)
                for(GameTeleporter : ActualGame.Teleporters):
                    GameTeleporter.Teleport(Player)

    AddVoteUI()<suspends>:void=
        Print("Add vote ui")
        for(Player : GetPlayspace().GetPlayers()):
            if(ClassInstance := Vote[Player]):
                ClassInstance.AddUi(Player)
                spawn{ClassInstance.Timer(Player, VoteTimer)}
        Sleep(VoteTimer)
        set Game = VoteClass.VoteResult()
        set PlayingGame = true
        SetTeams()
        InitBridges()
        VoteClass.ResetVote()
        Print("Game index : {Game}")

    InitBridges():void=
        if(GameIndex := GameManagers[Game]):
            for(GameTeleporter : GameIndex.Bridges):
                spawn{GameTeleporter.Init()}

    SetTeams()<suspends>:void=
        Print("set teams")
        if(GameIndex := GameManagers[Game]):
            set TeamsArrays = Teams.SortPlayerToTeams(GameIndex.TeamNumber)
            for(Idx -> Row : TeamsArrays):
                for(Player : Row):
                    Teams.AssignPlayerToTeam(Player, Idx)
                    GameIndex.LoadTp.Teleport(Player)
                    Print("GameIndex {Game}")
                    Sleep(0.1)
                        for(GameTeleporter : GameIndex.Teleporters):
                            GameTeleporter.Teleport(Player)
                            Print("GameIndex {Game}")

        if. Print("WinNumber : {GameManagers[Game].WinNumber}")

        if(GameManagers[Game].WinNumber > 1):
            if(GameA := GameManagers[Game]):
                set WinCount = GameA.WinNumber
                if(Game0 := GameManagers[Game]):
                    for(Volume : Game0.WinZonesArrays):
                        spawn{Volume.MultipleWins()}
        else:
            spawn{SingleWin()}

    (Volume : volume_device).MultipleWins()<suspends>:void=
        HudRvbCount.SetText(S2M("{WinRed} : {WinBlue}"))
        HudRvbCount.Show()
        Print("Multiple wins ")
        Agent := Volume.AgentEntersEvent.Await()
        Print("Agent enters event")
        if(Game0 := GameManagers[Game]):
            PlayerTeam := Teams.GetAgentTeamIndex(Agent) + 1
            if(PlayerTeam = 1):
                set WinRed += 1
                HudGood.SetText(S2M("RED + 1"))
                for(Player : AllPlayers):
                    HudGood.Show(Player)
            else if(PlayerTeam = 2):
                set WinBlue += 1
                HudGood.SetText(S2M("BLUE + 1"))
                for(Player : AllPlayers):
                    HudGood.Show(Player)
            set WinCount -= 1
            Print("Red : {WinRed}, Blue : {WinBlue}")
            Print("WinNumber = {WinCount}")
            HudRvbCount.SetText(S2M("{WinRed} : {WinBlue}"))
            HudRvbCount.Show()
            if(WinCount <= 0):
                Print("Win")
                if(WinRed > WinBlue):
                    TeamWinIndex(1)
                else:
                    TeamWinIndex(2)
            return

    SingleWin()<suspends>:void=
        Print("Single wins ")
        if(Game0 := GameManagers[Game]):
            Agent := Game0.WinZone.AgentEntersEvent.Await()
            WinnerTeam := Teams.GetAgentTeamIndex(Agent) + 1
                TeamWinIndex(WinnerTeam)

    TeamWinIndex(WinnerTeam : int)<suspends>:void=
        Print("TeamWinIndex")
        WinAudio.Play()
        for(Player : AllPlayers):
            HudRvbCount.Hide(Player)
            PlayerTeam := Teams.GetAgentTeamIndex(Player) + 1
            if(PlayerTeam <> WinnerTeam):
                HudLoosers.Show(Player)
                AddMoney(Player, 50)
                BadAudio.Play(Player)
            else if(PlayerTeam = WinnerTeam):
                Winners(Player)
        Sleep(5.0)
        Reset()

    Winners(Player : player):void=
        WinExp.Award(Player)
        Print("Winners")
        HudWinners.Show(Player)
        AddMoney(Player, 150)
        AddWin(Player, 1)
        UpdateUI(Player)

    Reset():void=
        Print("reset")
        set WinCount = 0
        set TeamsArrays = array{}
        set PlayingGame = false
        for(Player : AllPlayers):
            TeleporterLobby.Teleport(Player)
        for(ResetGame : GameManagers):
            for(Bridge : ResetGame.Bridges):
                Bridge.Reset()
        spawn{StartVerif()}

    Teleport():void=
        {}
  
    ShootCooldown(Agent : agent)<suspends>:void=
        Sleep(GunCoolDown)
        if(set CanShoot[Agent] = true):
        
    OnShoot(Agent : agent)<suspends>:void=
        if(CanShoot[Agent] = true):
            if(Player := player[Agent], Range := PlayerData[Player].RpgRange):
                if(GameIndex := GameManagers[Game]):
                    for(Bridge : GameIndex.Bridges):
                        spawn{Bridge.RemoveProps(Range, 0.9975, Agent)}
                                    if(set CanShoot[Agent] = false):
            Print("Shoot = true")
            spawn{ShootCooldown(Agent)}
            Sleep(1.0)
            RemoveRocketItem.Remove(Agent)
        else:
            Print("Shoot = false")
            RemoveRocketItem.Remove(Agent)
            return

    OnInputLeft(Agent : agent):void=
        if(Player := player[Agent], ClassInstance := Inventory[Player]):
            ClassInstance.ChangeItemInventoryLeft(Player)

    OnInputRight(Agent : agent):void=
        if(Player := player[Agent], ClassInstance := Inventory[Player]):
            ClassInstance.ChangeItemInventoryRight(Player)

    InitializePlayer(Player : player):void=
        if (Player.IsActive[]):
            if (not PlayerData[Player]):
                if (set PlayerData[Player] = Save_stats_table{}):
            if (not Inventory[Player]):
                if (set Inventory[Player] = InventoryUI{}):
            if (not Vote[Player]):
                if (set Vote[Player] = Vote_systems{}):
            if (not VoteArray[Player]):
                if (set VoteArray[Player] = array{0,0,0}):
            if(not RpgShop[Player]):
                if(set RpgShop[Player] = Rpg_shop_ui{}):
            if(not CanShoot[Player]):
                if(set CanShoot[Player] = true):
            if(GamePlaying := GameManagers[Game]):
                for(Bridge : GamePlaying.Bridges):
                    Bridge.Initialize(Player)
            set AllPlayers += array{Player}
            VerifTutorial(Player)
            UpdateUI(Player)
            spawn{HoldRocket(Player)}
            MusicManager.Init(Player)
 
    AddUiStart(Player : player):void=
        if(ClassInstance := Inventory[Player]):
            ClassInstance.AddUI(Player)

    EquipRpg(Player : player):void=
        EquipedAudio.Play(Player)

    HoldRocket(Agent : agent)<suspends>:void=
        if(Player := player[Agent]):
            if(ClassInstance := Inventory[Player]):
                ClassInstance.HoldRocketEvent.Await()
                InputShoot.Register(Agent)
                spawn{HoldCube(Agent)}
                if(CanShoot[Agent] = true):
                    GrantRocketItem.GrantItem(Agent)
                else:
                    RemoveRocketItem.Remove(Agent)
                if. RocketVfx := RocketVfxs[RocketProgression]
                then. RocketVfx.Pickup(Agent)

    HoldCube(Agent : agent)<suspends>:void=
        if(Player := player[Agent]):
            if(ClassInstance := Inventory[Player]):
                ClassInstance.HoldCubeEvent.Await()
                InputShoot.Unregister(Agent)
                spawn{HoldRocket(Agent)}
                RemoveRocketItem.Remove(Agent)
                TriggerRemoveVFXRocket.Trigger(Agent)
                CubeVfx.Pickup(Agent)

    PlaceCubeAudio(Agent : agent):void=
        PlaceCubeSong.Play(Agent)


