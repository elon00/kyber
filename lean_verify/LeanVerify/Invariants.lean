import LeanVerify.Transitions
namespace LeanVerify
def kyberSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kyberMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
