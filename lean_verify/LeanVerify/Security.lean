import LeanVerify.Invariants
namespace LeanVerify
theorem fixedz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fixedzMint st amt val = none := by
  simp [fixedzMint, hLock]

theorem fixedz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fixedzUnitCostWei) : fixedzMint st amt val = none := by
  unfold fixedzMint
  simp [Nat.not_le_of_lt hUnder]

theorem fixedz_zero_owner_rejected (st : ContractState) :
    fixedzAcceptOwner st 0 = none := by
  simp [fixedzAcceptOwner]
end LeanVerify
