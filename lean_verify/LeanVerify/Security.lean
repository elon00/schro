import LeanVerify.Invariants
namespace LeanVerify
theorem schro_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : schroMint st amt val = none := by
  simp [schroMint, hLock]

theorem schro_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * schroUnitCostWei) : schroMint st amt val = none := by
  unfold schroMint
  simp [Nat.not_le_of_lt hUnder]

theorem schro_zero_owner_rejected (st : ContractState) :
    schroAcceptOwner st 0 = none := by
  simp [schroAcceptOwner]
end LeanVerify
