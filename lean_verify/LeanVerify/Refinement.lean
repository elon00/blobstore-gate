import LeanVerify.Correctness
namespace LeanVerify
def blobstore_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blobstore_gateMint blobstore_gateInit 2 (2 * blobstore_gateUnitCostWei)).isSome = true := by decide
example : blobstore_gateMint { blobstore_gateInit with locked := 2 } 1 blobstore_gateUnitCostWei = none := by decide
example : blobstore_gateAcceptOwner blobstore_gateInit 0 = none := by decide
end LeanVerify
