table 60402 "Expense-Claim-Header"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Claim No."; Code[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employees."No.";
            trigger OnValidate()
            var
                Employees: Record Employees;
            begin
                if Employees.Get("Employee No.") then
                    "Employee Name" := Employees.Name;
            end;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Claim Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Posted;
        }
        field(6; "Total Amount"; Decimal)
        {
            Editable = false;
        }
        field(7; "Rejection Reason"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Rejection Reason';
        }
    }

    keys
    {
        key(PK; "Claim No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if "Claim No." = '' then
            "Claim No." := NoSeries.GetNextNo('CLAIM');
    end;
}