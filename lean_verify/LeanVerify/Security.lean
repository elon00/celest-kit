import LeanVerify.Invariants
namespace LeanVerify
theorem celest_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : celest_kitMint st amt val = none := by
  simp [celest_kitMint, hLock]

theorem celest_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * celest_kitUnitCostWei) : celest_kitMint st amt val = none := by
  unfold celest_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem celest_kit_zero_owner_rejected (st : ContractState) :
    celest_kitAcceptOwner st 0 = none := by
  simp [celest_kitAcceptOwner]
end LeanVerify
