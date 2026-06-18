codeunit 60401 "Expense Claim Management1"
{
    procedure UpdateTotalAmount(ClaimNo: Code[20])
    var
        ExpenseClaimHeader: Record "Expense-claim-Header";
        ExpenseClaimLine: Record "Expense Claim Line";
        TotalAmount: Decimal;
    begin
        if ClaimNo = '' then
            exit;

        TotalAmount := 0;
        ExpenseClaimLine.SetRange("Claim No.", ClaimNo);
        if ExpenseClaimLine.FindSet() then
            repeat
                TotalAmount += ExpenseClaimLine.Amount;
            until ExpenseClaimLine.Next() = 0;

        if ExpenseClaimHeader.Get(ClaimNo) then begin
            ExpenseClaimHeader."Total Amount" := TotalAmount;
            ExpenseClaimHeader.Modify();
        end;
    end;


    procedure SubmitForApproval(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    var
        ExpenseClaimLine: Record "Expense Claim Line";
        Employees: Record Employees;
    begin
        if ExpenseClaimHeader.Status <> ExpenseClaimHeader.Status::Open then
            Error('Only Open claims can be submitted');

        ExpenseClaimLine.SetRange("Claim No.", ExpenseClaimHeader."Claim No.");
        if not ExpenseClaimLine.FindFirst() then
            Error('one expense line must be added before submitting');

        if ExpenseClaimHeader."Total Amount" <= 0 then
            Error('Total Amount must be greater than zero');

        if Employees.Get(ExpenseClaimHeader."Employee No.") then begin
            Employees.CalcFields("Total Posted Amount");
            if Employees."Max Claim Amount" > 0 then
                if (ExpenseClaimHeader."Total Amount" + Employees."Total Posted Amount") > Employees."Max Claim Amount" then
                    Error('The claim amount exceeds the maximum allowed claim amount configured in Expense Management Setup.');
        end;

        ExpenseClaimHeader.Status := ExpenseClaimHeader.Status::"Pending Approval";
        ExpenseClaimHeader.Modify();
        Message('Claim submitted for approval successfully');
    end;

    procedure approve(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    begin
        if ExpenseClaimHeader.Status <> ExpenseClaimHeader.Status::"Pending Approval" then
            Error('Only claims in Pending Approval status can be approved');

        ExpenseClaimHeader.Status := ExpenseClaimHeader.Status::Approved;
        ExpenseClaimHeader.Modify();
        Message('Claim approved successfully');
    end;

    procedure reject(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    begin
        if ExpenseClaimHeader.Status <> ExpenseClaimHeader.Status::"Pending Approval" then
            Error('Only claims in Pending Approval status can be rejected');

        if ExpenseClaimHeader."Rejection Reason" <> '' then begin
            ExpenseClaimHeader.Status := ExpenseClaimHeader.Status::Rejected;
            ExpenseClaimHeader.Modify();
            Message('Claim rejected successfully');
        end
        else
            Error('Rejection reason must be provided');
    end;

    procedure PostClaim(var ExpenseClaimHeader: Record "Expense-Claim-Header")
    var
        ExpenseClaimLine: Record "Expense Claim Line";
        ExpenseLedgerEntry: Record "Expense Ledger Entry";
        ExpenseEvents: Codeunit "Expense Events";
        TotalAmount: Decimal;
    begin
        ExpenseEvents.OnBeforePostClaim(ExpenseClaimHeader);
        if ExpenseClaimHeader.Status <> ExpenseClaimHeader.Status::Approved then
            Error('Only Approved claims can be posted');

        ExpenseLedgerEntry.Init();
        ExpenseLedgerEntry.Validate("Employee No.", ExpenseClaimHeader."Employee No.");
        ExpenseLedgerEntry.Validate("Claim No.", ExpenseClaimHeader."Claim No.");
        ExpenseLedgerEntry.Validate("Posting date", Today);
        ExpenseLedgerEntry.Validate(Amount, ExpenseClaimHeader."Total Amount");
        ExpenseLedgerEntry.Insert();

        ExpenseClaimHeader.Status := ExpenseClaimHeader.Status::Posted;
        ExpenseClaimHeader.Modify();

        ExpenseEvents.OnAfterPostClaim(ExpenseClaimHeader);

        Message('Claim posted successfully.');
    end;
}