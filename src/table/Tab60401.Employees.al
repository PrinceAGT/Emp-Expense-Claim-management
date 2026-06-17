table 60401 Employees
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[50])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; Name; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Max Claim Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Total Claimed Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Expense-Claim-Header"."Total Amount" where("Employee No." = field("No.")));
            Editable = false;
        }
        field(5; "Total Approved Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Expense-Claim-Header"."Total Amount" where(
                "Employee No." = field("No."),
                Status = const(Approved)));
            Editable = false;
        }
        field(6; "Total Posted Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Expense-Claim-Header"."Total Amount" where(
                "Employee No." = field("No."),
                Status = const(Posted)));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then
            "No." := NoSeries.GetNextNo('EMP');
    end;
}