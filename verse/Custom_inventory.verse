
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/UI }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Assets }



InventoryUI := class():
    
    HoldRocketEvent<public>:event() = event(){}
    HoldCubeEvent<public>:event() = event(){}

    var MainCanvas : canvas = canvas{}
    var InventoryIndex : int = 0
    var InventoryImage : texture_block = texture_block{DefaultImage := UserInterface.InventoryRocket}
    var ImagesArray : []texture = array:
        UserInterface.InventoryRocket
        UserInterface.InventoryCube
        
    AddUI(Player : player):void=
        if(PlayerUI := GetPlayerUI[Player]):
            set MainCanvas = CreateUI()
            PlayerUI.AddWidget(MainCanvas)

    ChangeItemInventoryRight(Player : player):void=
        set InventoryIndex += 1
        if(InventoryIndex >= 2):
            set InventoryIndex = 0
        if(InventoryIndex = 0):
            HoldRocketEvent.Signal()
        if(InventoryIndex = 1):
            HoldCubeEvent.Signal()
        if. Image := ImagesArray[InventoryIndex]
        then. InventoryImage.SetImage(Image)

    SetInventoryCube(Player : player):void=
        set InventoryIndex = 1
        HoldCubeEvent.Signal()
        if. Image := ImagesArray[InventoryIndex]
        then. InventoryImage.SetImage(Image)
        
    ChangeItemInventoryLeft(Player : player):void=
        set InventoryIndex -= 1
        if(InventoryIndex <= -1):
            set InventoryIndex = 1
        if(InventoryIndex = 0):
            HoldRocketEvent.Signal()
        if(InventoryIndex = 1):
            HoldCubeEvent.Signal()
        if. Image := ImagesArray[InventoryIndex]
        then. InventoryImage.SetImage(Image)

    CreateUI():canvas=
        NewUI : canvas = canvas:
            Slots := array:
                canvas_slot:
                    Anchors := anchors{ Minimum:= vector2{X := 0.5, Y := 1.0}, Maximum:= vector2{X := 0.5, Y := 1.0} }
                    Offsets := margin{Left := 15.0 , Top := -89.0, Right := 213.0 , Bottom := 91.0}
                    Alignment := vector2{X := 0.5, Y := 0.5}
                    ZOrder := 0
                    SizeToContent := false
                    Widget := InventoryImage
        return NewUI
