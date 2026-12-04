-- Grounded in qmoosa-stablecoin-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_stablecoin_engineUnitCostWei : Nat := 100000
def qmoosa_stablecoin_engineMaxCap : Nat := 10000
def qmoosa_stablecoin_engineDecimals : Nat := 18
inductive QmoosaStablecoinEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
