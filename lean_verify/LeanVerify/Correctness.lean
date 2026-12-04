import LeanVerify.Security
namespace LeanVerify
theorem automai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : automaiMint st amt val = some st') :
    st'.totalSupply <= automaiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold automaiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem automai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : automaiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold automaiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
