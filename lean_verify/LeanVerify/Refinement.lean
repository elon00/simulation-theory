import LeanVerify.Correctness
namespace LeanVerify
def simulation_theoryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (simulation_theoryMint simulation_theoryInit 2 (2 * simulation_theoryUnitCostWei)).isSome = true := by decide
example : simulation_theoryMint { simulation_theoryInit with locked := 2 } 1 simulation_theoryUnitCostWei = none := by decide
example : simulation_theoryAcceptOwner simulation_theoryInit 0 = none := by decide
end LeanVerify
