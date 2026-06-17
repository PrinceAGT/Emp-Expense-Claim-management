page 60406 "Expense claim audit log Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Expense claim audit log";
    editable = false;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Entry No."; Rec."Entry No.")
                {

                }
                field("Claim No."; Rec."Claim No.")
                {

                }
                field("User ID"; Rec."User ID")
                {

                }
                field("Posting Date"; Rec."Posting Date")
                {

                }
                field("Posting Time"; Rec."Posting Time")
                {

                }
                field("Status"; Rec."Status")
                {

                }
                field("Event"; Rec."Event")
                {

                }
            }
        }

    }
}