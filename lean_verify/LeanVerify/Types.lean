-- Grounded in aurum-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aurum_lensUnitCostWei : Nat := 100000
def aurum_lensMaxCap : Nat := 10000
def aurum_lensDecimals : Nat := 18
inductive AurumLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
