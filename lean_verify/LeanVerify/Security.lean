import LeanVerify.Invariants
namespace LeanVerify
theorem carcharodon_mev_hunter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carcharodon_mev_hunterMint st amt val = none := by
  simp [carcharodon_mev_hunterMint, hLock]

theorem carcharodon_mev_hunter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carcharodon_mev_hunterUnitCostWei) : carcharodon_mev_hunterMint st amt val = none := by
  unfold carcharodon_mev_hunterMint
  simp [Nat.not_le_of_lt hUnder]

theorem carcharodon_mev_hunter_zero_owner_rejected (st : ContractState) :
    carcharodon_mev_hunterAcceptOwner st 0 = none := by
  simp [carcharodon_mev_hunterAcceptOwner]
end LeanVerify
