
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /Verse.org/Random }

Team_Manager := class():

    SortPlayerToTeams(TeamsNumber : int):[][]player=
        var ArrayTeams : [][]player = array{}
        for(Index := 0..TeamsNumber - 1):
            set ArrayTeams += array{array{}}
    
        AllPlayers := creative_prop{}.GetPlayspace().GetPlayers()
        RandomPlayers := Shuffle(AllPlayers)

        for(PlayerIndex -> Player : RandomPlayers):
            if(TeamIndex := Mod[PlayerIndex, TeamsNumber]):
                if (CurrentTeam := ArrayTeams[TeamIndex]):
                    if. set ArrayTeams[TeamIndex] = CurrentTeam + array{Player}
        
        return ArrayTeams

    AssignPlayerToTeam(Player : player, TeamIndex : int):void=
        var GoodTeamIndex : int = TeamIndex 
        TeamCollection := creative_prop{}.GetPlayspace().GetTeamCollection()
        Teams := TeamCollection.GetTeams()
        if (Team := Teams[GoodTeamIndex]):
            if (TeamCollection.AddToTeam[Player, Team]):
            else:
                Print("Échec de l'assignation à l'équipe {GoodTeamIndex}")
        else:
            Print("Équipe {GoodTeamIndex} non trouvée")

    GetTeamIndex(Team:team):int=
        Teams := creative_prop{}.GetPlayspace().GetTeamCollection().GetTeams()
        for (Index -> T : Teams, T = Team):
            return Index
        -1

    GetAgentTeamIndex(Agent:agent):int=
        if (Team := creative_prop{}.GetPlayspace().GetTeamCollection().GetTeam[Agent]):
            TeamIndex := GetTeamIndex(Team)
            return TeamIndex
        else:
            -1