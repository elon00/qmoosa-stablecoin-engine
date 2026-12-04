import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_stablecoin_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_stablecoin_engineMint qmoosa_stablecoin_engineInit 2 (2 * qmoosa_stablecoin_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_stablecoin_engineMint { qmoosa_stablecoin_engineInit with locked := 2 } 1 qmoosa_stablecoin_engineUnitCostWei = none := by decide
example : qmoosa_stablecoin_engineAcceptOwner qmoosa_stablecoin_engineInit 0 = none := by decide
end LeanVerify
