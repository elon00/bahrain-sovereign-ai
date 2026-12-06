import LeanVerify.Transitions
namespace LeanVerify
def bahrain_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bahrain_sovereign_aiQuotaCap
end LeanVerify
