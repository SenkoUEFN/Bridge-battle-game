
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

Game_manager_device := class():
    @editable
    DataLayer : cinematic_sequence_device = cinematic_sequence_device{}

    @editable
    Teleporters : []teleporter_device = array{}

    @editable
    WinZone : volume_device = volume_device{}

    @editable
    WinZonesArrays : []volume_device = array{}
    
    @editable
    Bridges : []Bridge_Manager = array{}

    @editable
    WinNumber : int = 1

    @editable
    TeamNumber : int = 2

    @editable
    LoadTp : teleporter_device = teleporter_device{}
