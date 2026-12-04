import LeanVerify.Correctness
namespace LeanVerify
def kyberInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kyberMint kyberInit 2 (2 * kyberUnitCostWei)).isSome = true := by decide
example : kyberMint { kyberInit with locked := 2 } 1 kyberUnitCostWei = none := by decide
example : kyberAcceptOwner kyberInit 0 = none := by decide
end LeanVerify
