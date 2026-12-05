import LeanVerify.Correctness
namespace LeanVerify
def validatrxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validatrxMint validatrxInit 2 (2 * validatrxUnitCostWei)).isSome = true := by decide
example : validatrxMint { validatrxInit with locked := 2 } 1 validatrxUnitCostWei = none := by decide
example : validatrxAcceptOwner validatrxInit 0 = none := by decide
end LeanVerify
