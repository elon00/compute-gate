import LeanVerify.Correctness
namespace LeanVerify
def compute_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compute_gateMint compute_gateInit 2 (2 * compute_gateUnitCostWei)).isSome = true := by decide
example : compute_gateMint { compute_gateInit with locked := 2 } 1 compute_gateUnitCostWei = none := by decide
example : compute_gateAcceptOwner compute_gateInit 0 = none := by decide
end LeanVerify
