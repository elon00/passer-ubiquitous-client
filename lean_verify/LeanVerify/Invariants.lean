import LeanVerify.Transitions
namespace LeanVerify
def passer_ubiquitous_clientSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= passer_ubiquitous_clientMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
