table 60605 "Expense claim audit log"
{
    DataClassification = ToBeClassified;

    fields
    {

        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }

        field(2; "Claim No."; Code[20])
        {
        }

        field(3; "User ID"; Code[50])
        {
        }

        field(4; "Posting Date"; Date)
        {
        }

        field(5; "Posting Time"; Time)
        {
        }

        field(6; "Status"; Option)
        {
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Posted;
        }

        field(7; "Event"; Option)
        {
            OptionMembers = "Before Post","After Post";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

}