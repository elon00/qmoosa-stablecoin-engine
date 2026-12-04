import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_stablecoin_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_stablecoin_engineMint st amt val = none := by
  simp [qmoosa_stablecoin_engineMint, hLock]

theorem qmoosa_stablecoin_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_stablecoin_engineUnitCostWei) : qmoosa_stablecoin_engineMint st amt val = none := by
  unfold qmoosa_stablecoin_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_stablecoin_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_stablecoin_engineAcceptOwner st 0 = none := by
  simp [qmoosa_stablecoin_engineAcceptOwner]
end LeanVerify
