
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /Verse.org/Simulation/Tags }

TutorialBridgeTags := class(tag) {}

Tutorial := class():

    BridgeFinish<public>:event() = event(){}

    var Steps : int = 0
    @editable
    HudInstructions : []hud_message_device = array{}

    @editable
    Bridge : Bridge_Manager = Bridge_Manager{}

    @editable
    TookCubeZone : volume_device = volume_device{}

    @editable
    PlaceCubeZone : volume_device = volume_device{}

    Start(Player : player)<suspends>:void=
        Bridge.SetOtherClass2(Self)
        var ArrayToSend : []creative_prop = array{}
        TagList := creative_device{}.FindCreativeObjectsWithTag(TutorialBridgeTags{})
        for(Tag : TagList):
            if(Prop := creative_prop[Tag]):
                set ArrayToSend += array{Prop}
        Bridge.SetBridgeProps(ArrayToSend)
        if(Hud := HudInstructions[Steps]):
            Hud.Show(Player)
        TookCubeZone.AgentEntersEvent.Await()
        set Steps += 1
        if(Hud := HudInstructions[Steps]):
            Hud.Show(Player)
        TookCubeZone.AgentEntersEvent.Await()
        set Steps += 1
        if(Hud := HudInstructions[Steps]):
            Hud.Show(Player)
        BridgeFinish.Await()
        set Steps += 1
        if(Hud := HudInstructions[Steps]):
            Hud.Show(Player)