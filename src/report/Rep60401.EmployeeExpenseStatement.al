report 60401 "Employee Expense Statement"
{
    Caption = 'Employee Expense Statement';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Employee_Expense_Statement.rdl';

    dataset
    {
        dataitem(ExpenseClaimHeader; "Expense-Claim-Header")
        {
            RequestFilterFields = "Employee No.", "Claim Date";

            column(ClaimNo; "Claim No.") { }
            column(EmployeeNo; "Employee No.") { }
            column(EmployeeName; "Employee Name") { }
            column(TotalAmount; "Total Amount") { }
            column(Status; Status) { }
            column(ClaimDate; "Claim Date") { }
            column(ComapanyName; COMPANYNAME) { }
            column(Report_Heading; Report_Heading) { }
            column(Total; Total) { }
        }
    }
    var
        Report_Heading: Label 'Employee Expense Statement';
        Total: Label 'Total';

}