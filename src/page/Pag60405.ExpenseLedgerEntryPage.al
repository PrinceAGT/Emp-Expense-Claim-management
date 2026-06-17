page 60405 "Expense Ledger Entry Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = administration;
    SourceTable = "Expense ledger entry";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater("Expense Ledger Entries")
            {
                field("Entry No."; Rec."Entry No.")
                {
                    applicationArea = All;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    applicationArea = All;
                }
                field("Claim No."; Rec."Claim No.")
                {
                    applicationArea = All;
                }
                field("Posting date"; Rec."Posting date")
                {
                    applicationArea = All;
                }
                field("Amount"; Rec."Amount")
                {
                    applicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(PrintReport)
            {
                Caption = 'Print Expense Statement';
                ApplicationArea = All;
                Image = Print;
                trigger OnAction()
                begin
                    Report.RunModal(Report::"Employee Expense Statement");
                end;
            }
        }
    }
}