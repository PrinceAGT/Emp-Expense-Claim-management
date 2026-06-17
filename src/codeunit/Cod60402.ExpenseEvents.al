codeunit 60402 "Expense Events"
{
    [IntegrationEvent(false, false)]
    procedure OnBeforePostClaim(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterPostClaim(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    begin
    end;
}