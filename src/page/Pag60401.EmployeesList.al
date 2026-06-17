page 60401 EmployeesList
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = employees;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; Rec."No.")
                {
                    caption = 'No.';
                }
                field("Name"; Rec."Name")
                {
                    caption = 'Employee Name';
                }
            }
        }
    }
}