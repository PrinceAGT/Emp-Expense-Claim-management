page 60407 "Employee Expense FactBox"
{
    PageType = CardPart;
    SourceTable = Employees;
    Caption = 'Employee Expense Statistics';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field(TotalSubmittedClaims; TotalSubmittedClaims)
            {
                ApplicationArea = All;
                Caption = 'Total Submitted Claims';
                Editable = false;
            }
            field(TotalApprovedClaims; TotalApprovedClaims)
            {
                ApplicationArea = All;
                Caption = 'Total Approved Claims';
                Editable = false;
            }
            field(TotalPostedClaims; TotalPostedClaims)
            {
                ApplicationArea = All;
                Caption = 'Total Posted Claims';
                Editable = false;
            }
            field(TotalExpenseAmount; TotalExpenseAmount)
            {
                ApplicationArea = All;
                Caption = 'Total Expense Amount';
                Editable = false;
            }
        }
    }

    var
        TotalSubmittedClaims: Integer;
        TotalApprovedClaims: Integer;
        TotalPostedClaims: Integer;
        TotalExpenseAmount: Decimal;

    trigger OnAfterGetRecord()
    begin
        CalcStatistics();
    end;

    local procedure CalcStatistics()
    var
        ExpenseClaimHeader: Record "Expense-Claim-Header";
    begin
        ExpenseClaimHeader.SetRange("Employee No.", Rec."No.");
        ExpenseClaimHeader.SetFilter(Status, '%1|%2|%3|%4',
            ExpenseClaimHeader.Status::"Pending Approval",
            ExpenseClaimHeader.Status::Approved,
            ExpenseClaimHeader.Status::Rejected,
            ExpenseClaimHeader.Status::Posted);
        TotalSubmittedClaims := ExpenseClaimHeader.Count();

        ExpenseClaimHeader.SetRange("Employee No.", Rec."No.");
        ExpenseClaimHeader.SetRange(Status, ExpenseClaimHeader.Status::Approved);
        TotalApprovedClaims := ExpenseClaimHeader.Count();

        ExpenseClaimHeader.SetRange("Employee No.", Rec."No.");
        ExpenseClaimHeader.SetRange(Status, ExpenseClaimHeader.Status::Posted);
        TotalPostedClaims := ExpenseClaimHeader.Count();

        ExpenseClaimHeader.SetRange("Employee No.", Rec."No.");
        ExpenseClaimHeader.SetRange(Status);
        ExpenseClaimHeader.CalcSums("Total Amount");
        TotalExpenseAmount := ExpenseClaimHeader."Total Amount";
    end;
}