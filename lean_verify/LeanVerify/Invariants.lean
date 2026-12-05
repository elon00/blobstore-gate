import LeanVerify.Transitions
namespace LeanVerify
def blobstore_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blobstore_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
