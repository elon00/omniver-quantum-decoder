import LeanVerify.State
namespace LeanVerify
def omniver_quantum_decoderMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * omniver_quantum_decoderUnitCostWei then none
  else if st.totalSupply + amount > omniver_quantum_decoderMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def omniver_quantum_decoderAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
