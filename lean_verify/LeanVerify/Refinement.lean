import LeanVerify.Correctness
namespace LeanVerify
def passer_ubiquitous_clientInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (passer_ubiquitous_clientMint passer_ubiquitous_clientInit 2 (2 * passer_ubiquitous_clientUnitCostWei)).isSome = true := by decide
example : passer_ubiquitous_clientMint { passer_ubiquitous_clientInit with locked := 2 } 1 passer_ubiquitous_clientUnitCostWei = none := by decide
example : passer_ubiquitous_clientAcceptOwner passer_ubiquitous_clientInit 0 = none := by decide
end LeanVerify
