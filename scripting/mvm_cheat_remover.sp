
#include <sourcemod>

public void OnPluginStart()
{
    int flags = GetCommandFlags("tf_mvm_jump_to_wave")
    flags &= ~FCVAR_CHEAT;
    SetCommandFlags("tf_mvm_jump_to_wave", flags);

    ConVar cv = FindConVar("nb_blind");
    cv.Flags &= ~FCVAR_CHEAT;
    delete cv;
}