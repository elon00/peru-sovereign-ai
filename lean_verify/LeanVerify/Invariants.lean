import LeanVerify.Transitions
namespace LeanVerify
def peru_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= peru_sovereign_aiQuotaCap
end LeanVerify
