table 60403 "Expense Claim Line"
{
    Caption = 'Expense Claim Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Claim No."; Code[20])
        {
            Caption = 'Claim No.';
            TableRelation = "Expense-Claim-Header"."Claim No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Expense Date"; Date)
        {
            Caption = 'Expense Date';
            trigger OnValidate()
            begin
                if "Expense Date" > Today then
                    Error('Expense Date cannot be in the future');
            end;
        }
        field(4; "Expense Type"; enum "Expense Type")
        {
            Caption = 'Expense Type';
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(6; Amount; Decimal)
        {
            Caption = 'Amount';
            trigger OnValidate()
            begin
                if Amount <= 0 then
                    Error('Amount must be greater than zero');
            end;
        }
    }

    keys
    {
        key(PK; "Claim No.", "Line No.")
        {
            Clustered = true;
        }
    }


    trigger OnInsert()
    var
        ExpenseClaimLine: Record "Expense Claim Line";
        ExpenseClaimMgt: Codeunit "Expense Claim Management1";
    begin
        if "Line No." = 0 then begin
            ExpenseClaimLine.SetRange("Claim No.", "Claim No.");
            if ExpenseClaimLine.FindLast() then
                "Line No." := ExpenseClaimLine."Line No." + 10000
            else
                "Line No." := 10000;
        end;
        ExpenseClaimMgt.UpdateTotalAmount("Claim No.");
    end;

    trigger OnModify()
    var
        ExpenseClaimMgt: Codeunit "Expense Claim Management1";
    begin
        ExpenseClaimMgt.UpdateTotalAmount("Claim No.");
    end;

    trigger OnDelete()
    var
        ExpenseClaimMgt: Codeunit "Expense Claim Management1";
    begin
        ExpenseClaimMgt.UpdateTotalAmount("Claim No.");
    end;
}