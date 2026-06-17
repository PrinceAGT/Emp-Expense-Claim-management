codeunit 60403 "Expense Event Publishier"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Expense Events", 'OnBeforePostClaim', '', false, false)]
    local procedure OnBeforePostClaimSubscriber(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    var
        AuditLog: Record "Expense Claim Audit Log";
    begin
        AuditLog.Init();
        AuditLog.Validate("Claim No.", ExpenseClaimHeader."Claim No.");
        AuditLog.Validate("User ID", UserId);
        AuditLog.Validate("Posting Date", Today);
        AuditLog.Validate("Posting Time", Time);
        AuditLog.Validate(Status, ExpenseClaimHeader."Status"::Approved);
        AuditLog.Validate("Event", AuditLog."Event"::"Before Post");
        AuditLog.Insert();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Expense Events", 'OnAfterPostClaim', '', false, false)]
    local procedure OnAfterPostClaimSubscriber(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    var
        AuditLog: Record "Expense Claim Audit Log";
    begin
        AuditLog.Init();
        AuditLog.Validate("Claim No.", ExpenseClaimHeader."Claim No.");
        AuditLog.Validate("User ID", UserId);
        AuditLog.Validate("Posting Date", Today);
        AuditLog.Validate("Posting Time", Time);
        AuditLog.Validate(Status, ExpenseClaimHeader."Status"::Posted);
        AuditLog.Validate("Event", AuditLog."Event"::"After Post");
        AuditLog.Insert();
    end;
}