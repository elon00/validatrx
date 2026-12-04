-- Grounded in validatrx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validatrxUnitCostWei : Nat := 100000
def validatrxMaxCap : Nat := 10000
def validatrxDecimals : Nat := 18
inductive ValidatrxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
