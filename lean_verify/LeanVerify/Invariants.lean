import LeanVerify.Transitions
namespace LeanVerify
def william_sanders_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= william_sanders_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
