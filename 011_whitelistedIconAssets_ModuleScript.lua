-- PATH: CorePackages.Packages._Index.FoundationImages.FoundationImages.whitelistedIconAssets
-- CLASS: ModuleScript

-- Script path: game:GetService("CorePackages").Packages._Index.FoundationImages.FoundationImages.whitelistedIconAssets
-- Decompile time: 0.24 ms

local v1 = {}

for i, j in (string.split((require(script.Parent.Flags)).FoundationImagesWhitelistedIconAssets, ",")) do
    v1[j] = true
end

return v1