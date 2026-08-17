using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/UI }
using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Colors/NamedColors }
using { /Verse.org/Random }

var VoteArray : weak_map(player, []int) = map{}

UpdateScore(Value1 : int, Value2 : int, Value3 : int, Player : player):void=
    var H : Vote_systems = Vote_systems{}
        var NewArrays : []int = array{
            Value1
            Value2
            Value3
        }
        if. set VoteArray[Player] = NewArrays
    
Update():[]int=
    var NewArray : []int = array{0,0,0}
    for(Player : creative_prop{}.GetPlayspace().GetPlayers()):

        if(PlayerVote := VoteArray[Player]):
            set NewArray = AddArrays(NewArray, PlayerVote)
        else:
            Print("Failed")

    return NewArray


AddArrays(Array1:[]int, Array2:[]int)<transacts>:[]int =
    var Result:[]int = array{}
    for (Index := 0..Array1.Length - 1):
        if (Element1 := Array1[Index], Element2 := Array2[Index]):
            set Result += array{Element1 + Element2}
    Result

Vote_systems := class():
    var Subscriptions : []cancelable = array{}
    var MainCanvas : canvas = canvas{}
    var Background : texture_block = texture_block{DefaultImage := UserInterface.VoteImage}
    var TextVote1Value : text_block = text_block{DefaultTextSize := 46.0, DefaultJustification := text_justification.Center, DefaultShadowOffset := option{vector2{X := 3.0, Y := 3.0}}, DefaultShadowColor := Black, DefaultShadowOpacity := 1.0}
    var TextVote2Value : text_block = text_block{DefaultTextSize := 46.0, DefaultJustification := text_justification.Center, DefaultShadowOffset := option{vector2{X := 3.0, Y := 3.0}}, DefaultShadowColor := Black, DefaultShadowOpacity := 1.0}
    var TextVote3Value : text_block = text_block{DefaultTextSize := 46.0, DefaultJustification := text_justification.Center, DefaultShadowOffset := option{vector2{X := 3.0, Y := 3.0}}, DefaultShadowColor := Black, DefaultShadowOpacity := 1.0}
    var TimerText : text_block = text_block{DefaultTextSize := 96.0, DefaultJustification := text_justification.Center}
    var Vote1 : button_regular = button_regular{}
    var Vote2 : button_regular = button_regular{}
    var Vote3 : button_regular = button_regular{}
    var ExitButton : button_quiet = button_quiet{}
    var FirstValue : int = 0
    var SecondValue : int = 0
    var ThirdValue : int = 0

    AddUi(Agent : agent):void=
        if(Player := player[Agent], PlayerUI := GetPlayerUI[Player]):
            set MainCanvas = CreateUI()
            PlayerUI.AddWidget(MainCanvas, player_ui_slot{InputMode := ui_input_mode.All})
            spawn{UpdateScoreText()}

    Timer(Player : player, TotalSeconds : float)<suspends>:void=
        if(TimeInt := Floor[TotalSeconds] ):
            var Time : int = TimeInt
            loop:
                Sleep(1.0)
                if(Time > 0):
                    set Time -= 1
                    TimerText.SetText(S2M("{Time}"))
                else:
                    RemoveUi(Player)
                    return

    RemoveUI(Message : widget_message):void=
        if(PlayerUI := GetPlayerUI[Message.Player]):
            PlayerUI.RemoveWidget(MainCanvas)
            CleanupSubscriptions()

    RemoveUi(Player : player):void=
        if(PlayerUI := GetPlayerUI[Player]):
            PlayerUI.RemoveWidget(MainCanvas)
            CleanupSubscriptions()
            
    AddValues(Message : widget_message):void=
        if(Message.Source = Vote1):
            set FirstValue = 1
            set SecondValue = 0
            set ThirdValue = 0

        if(Message.Source = Vote2):
            set FirstValue = 0
            set SecondValue = 1
            set ThirdValue = 0

        if(Message.Source = Vote3):
            set FirstValue = 0
            set SecondValue = 0
            set ThirdValue = 1
        UpdateScore(FirstValue, SecondValue, ThirdValue, Message.Player)

    UpdateScoreText()<suspends>:void=
        loop:
            Sleep(0.1)
            VoteScore := Update()
            if(VoteScore1 := VoteScore[0], VoteScore2 := VoteScore[1], VoteScore3 := VoteScore[2]):
                TextVote1Value.SetText(S2M("{VoteScore1} Votes"))
                TextVote2Value.SetText(S2M("{VoteScore2} Votes"))
                TextVote3Value.SetText(S2M("{VoteScore3} Votes"))

    CreateUI():canvas=
        TextVote1Value.SetText(S2M("0"))
        TextVote2Value.SetText(S2M("0"))
        TextVote3Value.SetText(S2M("0"))
        TextVote1Value.SetTextColor(White)
        TextVote2Value.SetTextColor(White)
        TextVote3Value.SetTextColor(White)
        Vote1.SetText(S2M("VOTE"))
        Vote2.SetText(S2M("VOTE"))
        Vote3.SetText(S2M("VOTE"))
        NewUI : canvas = canvas:
            Slots := array:
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 15.0 , Top := -11.0, Right := 1212.0 , Bottom := 739.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := Background
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := -380.0 , Top := -168.0, Right := 165.0 , Bottom := 41.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := TextVote1Value
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 16.0 , Top := -168.0, Right := 165.0 , Bottom := 41.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := TextVote2Value
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 402.0 , Top := -168.0, Right := 165.0 , Bottom := 41.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := TextVote3Value
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := -524.0 , Top := -329.0, Right := 165.0 , Bottom := 96.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := TimerText
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := -370.0 , Top := 277.0, Right := 346.0 , Bottom := 58.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := Vote1
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 16.0 , Top := 277.0, Right := 346.0 , Bottom := 58.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := Vote2
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 402.0 , Top := 277.0, Right := 346.0 , Bottom := 58.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := Vote3
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 0.5}, Maximum:= vector2{X := 0.5, Y := 0.5} }
                    Offsets := margin{Left := 543.5 , Top := -319.7, Right := 94.6 , Bottom := 99.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := ExitButton

        a := Vote1.OnClick().Subscribe(AddValues)
        d := Vote2.OnClick().Subscribe(AddValues)
        e := Vote3.OnClick().Subscribe(AddValues)
        g := ExitButton.OnClick().Subscribe(RemoveUI)
        var NewSubscriptions : []cancelable = array{}
        set NewSubscriptions += array{a}
        set NewSubscriptions += array{d}
        set NewSubscriptions += array{e}
        set NewSubscriptions += array{g}
        set Self.Subscriptions = NewSubscriptions
        
        return NewUI

    CleanupSubscriptions():void=
        for (Sub : Self.Subscriptions):
            Sub.Cancel()
        set Self.Subscriptions = array{}

    VoteResult():int=
            VoteScore := Update()
        if (VoteScore1 := VoteScore[0], VoteScore2 := VoteScore[1], VoteScore3 := VoteScore[2]):
            var HighestScore : int = VoteScore1
            if (VoteScore2 > HighestScore):
                set HighestScore = VoteScore2
            if (VoteScore3 > HighestScore):
                set HighestScore = VoteScore3
    
            var HighestIndices : []int = array{}
            if (VoteScore1 = HighestScore):
                set HighestIndices = HighestIndices + array{0}
            if (VoteScore2 = HighestScore):
                set HighestIndices = HighestIndices + array{1}
            if (VoteScore3 = HighestScore):
                set HighestIndices = HighestIndices + array{2}

            if (HighestIndices.Length = 1):
                if (Result := HighestIndices[0]):
                    Result
                else:
                    0
            else:
                # Pick randomly among tied highest scores
                RandomIndex := GetRandomInt(0, HighestIndices.Length - 1)
                if (Result := HighestIndices[RandomIndex]):
                    Result
                else:
                    0 # Fallback, should never happen
        else:
            0 # Fallback if any array access fails

    ResetVote():void=
        ResetedArray : []int = array{0,0,0}
        for(Player : creative_prop{}.GetPlayspace().GetPlayers()):
            if. set VoteArray[Player] = ResetedArray