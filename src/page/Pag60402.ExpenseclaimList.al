page 60402 "Expense Claim List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Expense-Claim-Header";
    CardPageId = "Expense Claim Card";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Claim No."; Rec."Claim No.")
                {
                    ApplicationArea = All;
                    Caption = 'Claim No.';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    Caption = 'Employee No.';
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Name';
                }
                field("Claim Date"; Rec."Claim Date")
                {
                    ApplicationArea = All;
                    Caption = 'Claim Date';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Status';
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Total Amount';
                }
            }
        }
    }
}