import LeanVerify.Transitions
namespace LeanVerify
def validatrxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validatrxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
