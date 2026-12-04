import LeanVerify.Invariants
namespace LeanVerify
theorem validatrx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validatrxMint st amt val = none := by
  simp [validatrxMint, hLock]

theorem validatrx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validatrxUnitCostWei) : validatrxMint st amt val = none := by
  unfold validatrxMint
  simp [Nat.not_le_of_lt hUnder]

theorem validatrx_zero_owner_rejected (st : ContractState) :
    validatrxAcceptOwner st 0 = none := by
  simp [validatrxAcceptOwner]
end LeanVerify
