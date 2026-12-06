import LeanVerify.Correctness
namespace LeanVerify
def marmoset_light_clientInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (marmoset_light_clientMint marmoset_light_clientInit 2 (2 * marmoset_light_clientUnitCostWei)).isSome = true := by decide
example : marmoset_light_clientMint { marmoset_light_clientInit with locked := 2 } 1 marmoset_light_clientUnitCostWei = none := by decide
example : marmoset_light_clientAcceptOwner marmoset_light_clientInit 0 = none := by decide
end LeanVerify
