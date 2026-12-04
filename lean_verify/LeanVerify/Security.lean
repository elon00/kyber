import LeanVerify.Invariants
namespace LeanVerify
theorem kyber_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kyberMint st amt val = none := by
  simp [kyberMint, hLock]

theorem kyber_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kyberUnitCostWei) : kyberMint st amt val = none := by
  unfold kyberMint
  simp [Nat.not_le_of_lt hUnder]

theorem kyber_zero_owner_rejected (st : ContractState) :
    kyberAcceptOwner st 0 = none := by
  simp [kyberAcceptOwner]
end LeanVerify
