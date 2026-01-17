@wrapMethod(CExplorationStateManager) function SuperStateChanged(stateExiting : name, stateEntering : name)
{
    wrappedMethod(stateExiting, stateEntering);

    if (stateExiting == 'Meditation' && stateEntering == 'Exploration')
    {
        theGame.SaveGame(SGT_QuickSave, -1);
    }
}