
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/UI }
using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/SpatialMath }

Rpg_shop_ui := class():
    var UIshow : logic = false
    var Equiped : int = 0
    var GameManager : ?Game_Manager = false
    var Background : texture_block = texture_block{DefaultImage := UserInterface.ShopRpg}
    var Subscriptions : []cancelable = array{}
    var ButtonArrays : []button_loud = array{}
    var MainCanvas : canvas = canvas{}
    var Button1 : button_loud = button_loud{}
    var Button2 : button_loud = button_loud{}
    var Button3 : button_loud = button_loud{}
    var Button4 : button_loud = button_loud{}
    var Button5 : button_loud = button_loud{}
    var Button6 : button_loud = button_loud{}
    var ExitButton : button_quiet = button_quiet{}

    SetOtherClass(MapManagee : Game_Manager):void=
        set GameManager = option{ MapManagee }

    AddUI(Agent : agent):void=
        if(UIshow = false):
            Print("Add UI")
            if(Player := player[Agent]; PlayerUI := GetPlayerUI [Player]):
                set MainCanvas = CreateUI()
                set ButtonArrays = array{Button1, Button2, Button3, Button4, Button5, Button6}
                PlayerUI.AddWidget(MainCanvas, player_ui_slot{InputMode := ui_input_mode.All})
                set UIshow = true
                SetTextPrices(Player)
        else:
            return

    RemoveUI(Message : widget_message):void=
        if(PlayerUI := GetPlayerUI[Message.Player]):
            PlayerUI.RemoveWidget(MainCanvas)
            CleanupSubscriptions()
            set UIshow = false

    RemoveUI2(Player : player):void=
        if(PlayerUI := GetPlayerUI[Player]):
            PlayerUI.RemoveWidget(MainCanvas)
            CleanupSubscriptions()
            set UIshow = false
            
    ClickAction(Message : widget_message):void=
        if(MapManager := GameManager?):
            if(ShopValue := PlayerData[Message.Player].ShopBuyed):
                for(Idx -> ButtonArray : ButtonArrays):
                    if(ButtonArray = Message.Source):
                        if(Idx <= ShopValue):
                            MapManager.EquipRpg(Message.Player)
                            set Equiped = Idx
                            SetTextPrices(Message.Player)
                        else if(Idx >= ShopValue):
                            BuyRpg(Idx, Message.Player)
                            SetTextPrices(Message.Player)
                        else:
                            MapManager.BadAudio.Play(Message.Player)
                            
    BuyRpg(Index : int, Player : player):void=
        if(
            PlayerMoney := PlayerData[Player].Money
            ShopBuyed := PlayerData[Player].ShopBuyed
            MapManager := GameManager?
            Price := MapManager.RpgPrices[Index]
            RpgRange := MapManager.RpgRange[Index]
        ):
            if(PlayerMoney >= Price):
                AddRpg(RpgRange, Player)
                AddMoney(Player, - Price)
                AddShop(Index, Player)
                set Equiped = Index
            MapManager.UpdateUI(Player)
            MapManager.BuyAudio.Play(Player)

    SetTextPrices(Player : player):void=
        if(MapManager := GameManager?):
            if(ShopValue := PlayerData[Player].ShopBuyed):
                for(Idx -> ButtonArray : ButtonArrays):
                    if(Idx <= ShopValue):
                        ButtonArray.SetText(S2M("EQUIP"))
                    else:
                        if. Price := MapManager.RpgPrices[Idx]
                        then. ButtonArray.SetText(S2M("${Price}"))
                    if(Idx = Equiped):
                        ButtonArray.SetText(S2M("Equiped"))
                    
                    
    CreateUI():canvas=
        NewUI : canvas = canvas:
            Slots := array:
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 13.0 , Top := -4.0, Right := 940.0 , Bottom := 858.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := Background
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := -297.0 , Top := -4.0, Right := 276.0 , Bottom := 50.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 1
                    SizeToContent := false
                    Widget := Button1
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 15.0 , Top := -4.0, Right := 276.0 , Bottom := 50.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 1
                    SizeToContent := false
                    Widget := Button2
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 323.0 , Top := -4.0, Right := 276.0 , Bottom := 50.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 1
                    SizeToContent := false
                    Widget := Button3
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := -297.0 , Top := 355.0, Right := 276.0 , Bottom := 50.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 1
                    SizeToContent := false
                    Widget := Button4
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 19.0 , Top := 355.0, Right := 276.0 , Bottom := 50.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 1
                    SizeToContent := false
                    Widget := Button5
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 327.0 , Top := 355.0, Right := 276.0 , Bottom := 50.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 1
                    SizeToContent := false
                    Widget := Button6
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 428.0 , Top := -393.0, Right := 57.0 , Bottom := 56.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 1
                    SizeToContent := false
                    Widget := ExitButton
                    
        Exit := ExitButton.OnClick().Subscribe(RemoveUI)
        Button1Event := Button1.OnClick().Subscribe(ClickAction)
        Button2Event := Button2.OnClick().Subscribe(ClickAction)
        Button3Event := Button3.OnClick().Subscribe(ClickAction)
        Button4Event := Button4.OnClick().Subscribe(ClickAction)
        Button5Event := Button5.OnClick().Subscribe(ClickAction)
        Button6Event := Button6.OnClick().Subscribe(ClickAction)

        var NewSubscriptions : []cancelable = array{}
        set NewSubscriptions += array{Exit}
        set NewSubscriptions += array{Button1Event}
        set NewSubscriptions += array{Button2Event}
        set NewSubscriptions += array{Button3Event}
        set NewSubscriptions += array{Button4Event}
        set NewSubscriptions += array{Button5Event}
        set NewSubscriptions += array{Button6Event}
        set Self.Subscriptions = NewSubscriptions
        return NewUI          

    CleanupSubscriptions():void=
        for (Sub : Self.Subscriptions):
            Sub.Cancel()
        set Self.Subscriptions = array{}
