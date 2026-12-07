import LeanVerify.Transitions
namespace LeanVerify
def marmoset_light_clientSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= marmoset_light_clientMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
