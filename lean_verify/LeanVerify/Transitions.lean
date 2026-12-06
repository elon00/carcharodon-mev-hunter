import LeanVerify.State
namespace LeanVerify
def carcharodon_mev_hunterMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * carcharodon_mev_hunterUnitCostWei then none
  else if st.totalSupply + amount > carcharodon_mev_hunterMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def carcharodon_mev_hunterAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
