import LeanVerify.Security
namespace LeanVerify
theorem carcharodon_mev_hunter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : carcharodon_mev_hunterMint st amt val = some st') :
    st'.totalSupply <= carcharodon_mev_hunterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold carcharodon_mev_hunterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem carcharodon_mev_hunter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : carcharodon_mev_hunterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold carcharodon_mev_hunterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
