-- PATH: CorePackages.Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.MusicSearchRetrieved
-- CLASS: ModuleScript

-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.MusicSearchRetrieved
-- Decompile time: 0.19 ms

return require((script:FindFirstAncestor("MomentsCreationFlow")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10
        return {musics = a1}
    end
)