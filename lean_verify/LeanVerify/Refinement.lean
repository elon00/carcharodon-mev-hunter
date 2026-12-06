import LeanVerify.Correctness
namespace LeanVerify
def carcharodon_mev_hunterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carcharodon_mev_hunterMint carcharodon_mev_hunterInit 2 (2 * carcharodon_mev_hunterUnitCostWei)).isSome = true := by decide
example : carcharodon_mev_hunterMint { carcharodon_mev_hunterInit with locked := 2 } 1 carcharodon_mev_hunterUnitCostWei = none := by decide
example : carcharodon_mev_hunterAcceptOwner carcharodon_mev_hunterInit 0 = none := by decide
end LeanVerify
