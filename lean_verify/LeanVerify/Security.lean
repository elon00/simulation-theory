import LeanVerify.Invariants
namespace LeanVerify
theorem simulation_theory_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : simulation_theoryMint st amt val = none := by
  simp [simulation_theoryMint, hLock]

theorem simulation_theory_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * simulation_theoryUnitCostWei) : simulation_theoryMint st amt val = none := by
  unfold simulation_theoryMint
  simp [Nat.not_le_of_lt hUnder]

theorem simulation_theory_zero_owner_rejected (st : ContractState) :
    simulation_theoryAcceptOwner st 0 = none := by
  simp [simulation_theoryAcceptOwner]
end LeanVerify
