import LeanVerify.Transitions
namespace LeanVerify
def omniver_quantum_decoderSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omniver_quantum_decoderMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
