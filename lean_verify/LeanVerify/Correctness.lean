import LeanVerify.Security
namespace LeanVerify
theorem simulation_theory_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : simulation_theoryMint st amt val = some st') :
    st'.totalSupply <= simulation_theoryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold simulation_theoryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem simulation_theory_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : simulation_theoryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold simulation_theoryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
