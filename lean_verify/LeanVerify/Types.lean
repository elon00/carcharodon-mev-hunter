-- Grounded in carcharodon-mev-hunter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carcharodon_mev_hunterUnitCostWei : Nat := 100000
def carcharodon_mev_hunterMaxCap : Nat := 10000
def carcharodon_mev_hunterDecimals : Nat := 18
inductive CarcharodonMevHunterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
