import LeanVerify.Security
namespace LeanVerify
theorem grind_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : grindMint st amt val = some st') :
    st'.totalSupply <= grindMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold grindMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem grind_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : grindMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold grindMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
