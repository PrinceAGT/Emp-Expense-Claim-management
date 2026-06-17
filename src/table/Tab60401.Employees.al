table 60401 Employees
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; code[50])
        {
            DataClassification = customerContent;
            editable = false;

        }
        field(2; "Name"; Text[50])
        {
            DataClassification = customerContent;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }



    var
        myInt: Integer;

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then
            "No." := NoSeries.GetNextNo('EMP');
    end;

}