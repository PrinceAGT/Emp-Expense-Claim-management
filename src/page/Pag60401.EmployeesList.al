page 60401 EmployeesList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Employees;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Caption = 'Employee Name';
                }
                field("Max Claim Amount"; Rec."Max Claim Amount")
                {
                    ApplicationArea = All;
                }
                field("Total Claimed Amount"; Rec."Total Claimed Amount")
                {
                    ApplicationArea = All;

                }
                field("Total Approved Amount"; Rec."Total Approved Amount")
                {
                    ApplicationArea = All;

                }
                field("Total Posted Amount"; Rec."Total Posted Amount")
                {
                    ApplicationArea = All;

                }
            }
        }
    }
}