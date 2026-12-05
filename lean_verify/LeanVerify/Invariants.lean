import LeanVerify.Transitions
namespace LeanVerify
def omnigate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omnigate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
