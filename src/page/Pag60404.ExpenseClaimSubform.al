page 60404 "Expense Claim Subform"
{
    PageType = ListPart;
    SourceTable = "Expense Claim Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Expense Date"; Rec."Expense Date")
                {
                    ApplicationArea = All;
                }
                field("Expense Type"; Rec."Expense Type")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    var
                        ExpenseClaimMgt: Codeunit "Expense Claim Management1";
                    begin
                        CurrPage.SaveRecord();
                        ExpenseClaimMgt.UpdateTotalAmount(Rec."Claim No.");
                        CurrPage.Update();
                    end;
                }
            }
        }
    }
}