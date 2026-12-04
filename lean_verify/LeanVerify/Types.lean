-- Grounded in kyber (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kyberUnitCostWei : Nat := 100000
def kyberMaxCap : Nat := 10000
def kyberDecimals : Nat := 18
inductive KyberErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
