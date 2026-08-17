
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /Verse.org/Simulation/Tags }
using { /Fortnite.com/Characters }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Assets }

Bridge_Manager := class():
    
    @editable
    TookCubesZone : volume_device = volume_device{} 

    @editable
    PlaceCubesVolume : volume_device = volume_device{}
    
    @editable
    var BridgeProps : []creative_prop = array{}

    @editable
    ButtonBuyCubes : []button_device = array{}

    @editable
    ButtonBuySpeeds : []button_device = array{}

    @editable
    TrackerRanked : tracker_device = tracker_device{}

    @editable
    Barrier : barrier_device = barrier_device{}

    @editable
    BridgeTeam : int = 0

    @editable
    MapIndicatorTook : map_indicator_device = map_indicator_device{}

    @editable
    MapIndicatorPlace : map_indicator_device = map_indicator_device{}

    @editable
    CustomColor : logic = false

    @editable
    BridgeColor : []material = array{}

    var MapManage : ?Game_Manager = false
    var TutorialManager : ?Tutorial = false
    var BridgeFinish : logic = false
    var PropsShow : int = 0
    var WinNumber : int = 0
    var CubesNumber : [agent]int = map{}
    var CubeToAdd : [agent]int = map{}
    var PropsHides : []logic = array{}
    var TeamManager : Team_Manager = Team_Manager{}
    var SpeedValueTranslated : [agent]int = map{}
    var SpeedValueTranslate : [agent]int = map{}
    var CubeValueTranslate : [agent]int = map{}

    SetBridgeProps(PropsArray : []creative_prop):void=
        set BridgeProps = PropsArray

    SetOtherClass(MapManagee : Game_Manager):void=
        set MapManage = option{ MapManagee }

    SetOtherClass2(Tuto : Tutorial):void=
        set TutorialManager = option{Tuto}

    AwaitFctCube(Player : player, Key : int)<suspends>:void=
        if:
            ButtonAdd := ButtonBuyCubes[Key]
        then:
            spawn{ButtonAdd.WaitForBuyCube(Player, Key)}

    AwaitFctSpeed(Player : player, Key : int)<suspends>:void=
        if:
            ButtonAdd := ButtonBuySpeeds[Key]
        then:
            spawn{ButtonAdd.WaitForBuySpeed(Player, Key)}

    SendCubeValueTranslate(Player : player):void=
        if(MapManager := MapManage?):
            if(Speed := SpeedValueTranslate[Player]
            Cube := CubesNumber[Player]):
                Print("{Cube}")
                MapManager.UpdateSpeedCube(Speed, Cube, Player)

    (Button : button_device).WaitForBuySpeed(A : player,Idx : int)<suspends>:void=
        if(MapManager := MapManage?):
            Agent := Button.InteractedWithEvent.Await()
            if(Player := player[Agent]):
                if(PlayerGold := PlayerData[Agent].Money, PlayerSpeed := PlayerData[Agent].SpeedValue, Price := MapManager.SpeedPrices[Idx], ValueSpeed := MapManager.SpeedTheoricValues[Idx]):
                    if(PlayerSpeed >= MapManager.SpeedNewValues[Idx]):
                        if(SpeedValue := MapManager.SpeedNewValues[Idx]):
                            if. Speed := MapManager.Speeds[Idx]
                            then. Speed.Activate(Agent)
                            MapManager.EquipedAudio.Play(Agent)
                            MapManager.HudGood.SetText(S2M("EQUIPED {ValueSpeed} SPEED"))
                            if(set SpeedValueTranslate[Agent] = ValueSpeed):
                            MapManager.HudGood.Show(Agent)
                    else:
                        if(PlayerGold >= MapManager.SpeedPrices[Idx]):
                            if:
                                Player.IsActive[]
                                SpeedValue := MapManager.SpeedNewValues[Idx]
                                Data := PlayerData[Agent]
                                Print("{SpeedValue}")
                                set PlayerData[Player] = Save_stats_table:
                                    MakeInstance<constructor>(Data)
                                    Money := PlayerGold - Price
                                    SpeedValue := SpeedValue
                            then:
                                MapManager.BuyExp.Award(Agent)
                                if. Speed := MapManager.Speeds[Idx]
                                then. Speed.Activate(Agent)
                                MapManager.BuyAudio.Play(Agent)
                                MapManager.HudGood.SetText(S2M("BUY {ValueSpeed} SPEED"))
                                if(set SpeedValueTranslate[Agent] = ValueSpeed):
                                MapManager.HudGood.Show(Agent)
                        else:
                            MapManager.BadAudio.Play(Agent)
                            MapManager.HudBad.SetText(S2M("YOU NEED {Price - PlayerGold} MORE $"))
                            MapManager.HudBad.Show(Agent)

                    MapManager.UpdateUI(Player)
                    SendCubeValueTranslate(Player)
                    AwaitFctSpeed(Player, Idx)

    (Button : button_device).WaitForBuyCube(A : player, Idx : int)<suspends>:void=
        if(MapManager := MapManage?):
            Agent := Button.InteractedWithEvent.Await()
            if(Player := player[Agent]):
                if(PlayerGold := PlayerData[Agent].Money, PlayerCube := PlayerData[Agent].CubeValue, Price := MapManager.CubePrices[Idx]):
                    if(PlayerCube >= MapManager.CubeNewValues[Idx]):
                        if(CubeValue := MapManager.CubeNewValues[Idx]):
                            if. set CubesNumber[Agent] = CubeValue
                            Print("Already have : {CubeValue}")
                            if. set CubeToAdd[Agent] = CubeValue
                            MapManager.EquipedAudio.Play(Agent)
                            MapManager.HudGood.SetText(S2M("EQUIPE {CubeValue} CUBES"))
                            if(set CubeValueTranslate[Agent] = CubeValue):
                            MapManager.HudGood.Show(Agent)
                    else:
                        if(PlayerGold >= MapManager.CubePrices[Idx]):
                            if:
                                Player.IsActive[]
                                CubeValue := MapManager.CubeNewValues[Idx]
                                Data := PlayerData[Agent]
                                Print("{CubeValue}")
                                set CubesNumber[Agent] = CubeValue
                                if. set CubeToAdd[Agent] = CubeValue
                                set PlayerData[Player] = Save_stats_table:
                                    MakeInstance<constructor>(Data)
                                    Money := PlayerGold - Price
                                    CubeValue := CubeValue
                            then:
                                MapManager.BuyExp.Award(Agent)
                                MapManager.BuyAudio.Play(Agent)
                                MapManager.HudGood.SetText(S2M("BUY {CubeValue} CUBES"))
                                if(set CubeValueTranslate[Agent] = CubeValue):
                                MapManager.HudGood.Show(Agent)
                        else:
                            MapManager.BadAudio.Play(Agent)
                            MapManager.HudBad.SetText(S2M("YOU NEED {Price - PlayerGold} MORE $"))
                            MapManager.HudBad.Show(Agent)
                MapManager.UpdateUI(Player)
                AwaitFctCube(Player, Idx)

    AwaitAdd(Player : player):void=
        for(Idx -> ButtonBuy : ButtonBuyCubes):
            spawn{ButtonBuy.WaitForBuyCube(Player, Idx)}
        for(Idx -> ButtonBuy : ButtonBuySpeeds):
            spawn{ButtonBuy.WaitForBuySpeed(Player, Idx)}

    Init()<suspends>:void=
        MapIndicatorTook.Enable()
        MapIndicatorPlace.Enable()
        for(Player : creative_prop{}.GetPlayspace().GetPlayers()):
            if(MapManager := MapManage?):
                if(MapManager.PlayingTutorial[Player] = false):
                Initialize(Player)
                MapIndicatorTook.ActivateObjectivePulse(Player)
                if(CubeValue := PlayerData[Player].CubeValue):
                    if. set CubeToAdd[Player] = CubeValue
                for(Idx -> ButtonBuy : ButtonBuyCubes):
                    spawn{ButtonBuy.WaitForBuyCube(Player, Idx)}
                for(Idx -> ButtonBuy : ButtonBuySpeeds):
                    spawn{ButtonBuy.WaitForBuySpeed(Player, Idx)}
        TookCubesZone.AgentEntersEvent.Subscribe(TakeCubes)
        PlaceCubesVolume.AgentEntersEvent.Subscribe(PlayerEnteredZone)
        for(PropArray : BridgeProps):
            set PropsHides += array{true}
        HideProps()

    Initialize(Player : player):void=
        TookCubesZone.AgentEntersEvent.Subscribe(TakeCubes)
        PlaceCubesVolume.AgentEntersEvent.Subscribe(PlayerEnteredZone)
        if(Player.IsActive[]):
            AwaitAdd(Player)
            if(CubeValue := PlayerData[Player].CubeValue):
                if. set CubeToAdd[Player] = CubeValue
            if(Data := PlayerData[Player]):
                if(MapManager := MapManage?):
                    if(not SpeedValueTranslate[Player]):
                        if(Speed := MapManager.SpeedTheoricValues[Data.SpeedValue]):
                            if(set SpeedValueTranslate[Player] = Speed):
                    if(not CubeValueTranslate[Player]):
                        if(Cube := MapManager.CubeNewValues[Data.SpeedValue]):
                            if(set CubeValueTranslate[Player] = Cube):
        SendCubeValueTranslate(Player)

    RemoveProps(MaxRemoveProp : int, DotProductValue : float, Agent : agent)<suspends>:void=
        var RemoveCount : int = 0
        if (BridgeFinish = true):
            return
        else:
            if (FortCharacter := Agent.GetFortCharacter[]):
                PlayerPos := FortCharacter.GetTransform().Translation
                PlayerForward := FortCharacter.GetViewRotation().GetLocalForward()
                for (Idx -> BridgeProp : BridgeProps):
                    if (Index <> 0, Mod[Index, 50] = 0). Sleep(0.0)
                        if (RemoveCount < MaxRemoveProp and PropsHides[Idx] = false):
                            CubePos := BridgeProp.GetTransform().Translation
                            DirectionalVector := CubePos - PlayerPos
                            if (NormalizedDirectionToCube := DirectionalVector.MakeUnitVector[]):
                                DotProductResult := DotProduct(PlayerForward, NormalizedDirectionToCube)
                                if (DotProductResult >= DotProductValue):
                                    BridgeProp.Hide()
                                    set PropsShow -= 1
                                    if (set PropsHides[Idx] = true):
                                        set RemoveCount += 1

    HideProps():void=  
        for(BridgeProp : BridgeProps):
            BridgeProp.Hide()
        if(CustomColor = true):
                if(Color := BridgeColor[0]):
                    for(BridgeProp : BridgeProps):
                        BridgeProp.SetMaterial(Color)    

    TakeCubes(Agent : agent):void=
        MapIndicatorTook.DeactivateObjectivePulse(Agent)
        MapIndicatorPlace.ActivateObjectivePulse(Agent)
        Print("Take cubes")
        if(Player := player[Agent], MapManager := MapManage?):
            MapManager.TookCubeAudio.Play(Agent)
            MapManager.InventoryCube(Player)
        if:
            Player := player[Agent]
            CubeNumbers := CubeToAdd[Player]
            Print("{CubeNumbers}")
            set CubesNumber[Agent] = CubeNumbers
        then:
            SendCubeValueTranslate(Player)

    PlayerEnteredZone(Agent : agent):void=
        if(CubesValue := CubesNumber[Agent], Player := player[Agent]):
            AddProps(Agent, CubesValue)
            if. set CubesNumber[Agent] = 0
            SendCubeValueTranslate(Player)

    AddProps(Agent : agent, PropToAdd : int):void=
        if (MapManager := MapManage?):
            if (Player := player[Agent]):
                MapManager.AddPropsExp.Award(Agent)
                var PropsAdded : int = 0
                for (Idx -> IsHidden : PropsHides):
                    if (PropsAdded < PropToAdd and IsHidden = true):
                        if (BridgeProps[Idx].Show()):
                            if (set PropsHides[Idx] = false):
                                MapManager.PlaceCubeAudio(Agent)
                                AddMoney(Player, 1)
                                set PropsAdded += 1
                                set PropsShow += 1
                                if (MapManager2 := MapManage?):
                                    MapManager2.UpdateUI(Player)
                                AddRanked(Agent)
                Print("{PropsShow}/{BridgeProps.Length}")
                if (PropsShow >= BridgeProps.Length):
                    Barrier.Disable()
                    if(TutorialManage := TutorialManager?):
                        TutorialManage.BridgeFinish.Signal()
                    Print("Barrier disable")
                else if(PropsShow <= BridgeProps.Length - 11):
                    Barrier.Enable()
                    Print("Barrier Enable")

    Reset():void=
        for(Player : creative_prop{}.GetPlayspace().GetPlayers()):
            MapIndicatorTook.DeactivateObjectivePulse(Player)
            MapIndicatorPlace.DeactivateObjectivePulse(Player)
        MapIndicatorTook.Disable()
        MapIndicatorPlace.Disable()
        Barrier.Enable()
        for(BridgeProp : BridgeProps):
            BridgeProp.Hide()
        for(Idx -> PropsHide : PropsHides):
            if. set PropsHides[Idx] = true
        set PropsShow = 0
        set BridgeFinish = false
        if(GameManager := MapManage?):
            set GameManager.WinRed = 0
            set GameManager.WinBlue = 0
            
        
