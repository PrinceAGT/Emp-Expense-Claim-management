table 60604 "Expense ledger entry"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = customerContent;
            AutoIncrement = true;
        }
        field(2; "Employee No."; code[20])
        {
            DataClassification = customerContent;
        }
        field(3; "Claim No."; code[20])
        {
            DataClassification = customerContent;
        }
        field(4; "Posting date"; date)
        {
            DataClassification = customerContent;
        }
        field(5; "Amount"; Decimal)
        {
            DataClassification = customerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}