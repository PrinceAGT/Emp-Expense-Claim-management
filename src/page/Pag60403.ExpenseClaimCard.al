page 60403 "Expense Claim Card"
{
    PageType = Document;
    SourceTable = "Expense-Claim-Header";
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Claim No."; Rec."Claim No.")
                {
                    ApplicationArea = All;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = Rec.Status::Open;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Claim Date"; Rec."Claim Date")
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = Rec.Status::Open;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Max Amount"; Rec."Max Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Rejection Reason"; Rec."Rejection Reason")
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = Rec.Status::"Pending Approval";
                }
            }

            part(Lines; "Expense Claim Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Claim No." = field("Claim No.");
                Editable = Rec.Status = Rec.Status::Open;
            }
        }

        area(FactBoxes)
        {
            part(EmployeeExpenseFactBox; "Employee Expense FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Employee No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SubmitForApproval)
            {
                Caption = 'Submit for Approval';
                ApplicationArea = All;
                Enabled = Rec.Status = Rec.Status::Open;

                trigger OnAction()
                var
                    ExpenseClaim: Codeunit "Expense Claim Management1";
                begin
                    ExpenseClaim.SubmitForApproval(Rec);
                    CurrPage.Update();
                end;
            }

            action(Approve)
            {
                Caption = 'Approve';
                ApplicationArea = All;
                Enabled = Rec.Status = Rec.Status::"Pending Approval";

                trigger OnAction()
                var
                    ExpenseClaim: Codeunit "Expense Claim Management1";
                begin
                    ExpenseClaim.approve(Rec);
                    CurrPage.Update();
                end;
            }

            action(Reject)
            {
                Caption = 'Reject';
                ApplicationArea = All;
                Enabled = Rec.Status = Rec.Status::"Pending Approval";

                trigger OnAction()
                var
                    ExpenseClaim: Codeunit "Expense Claim Management1";
                begin
                    ExpenseClaim.reject(Rec);
                    CurrPage.Update();
                end;
            }

            action(Post)
            {
                Caption = 'Post';
                ApplicationArea = All;
                Enabled = Rec.Status = Rec.Status::Approved;

                trigger OnAction()
                var
                    ExpenseClaim: Codeunit "Expense Claim Management1";
                begin
                    ExpenseClaim.PostClaim(Rec);
                    CurrPage.Update();
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        Employees: Record Employees;
    begin
        if Employees.Get(Rec."Employee No.") then
            Rec."Max Amount" := Employees."Max Claim Amount";
    end;
}