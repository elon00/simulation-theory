import LeanVerify.Transitions
namespace LeanVerify
def simulation_theorySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= simulation_theoryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
