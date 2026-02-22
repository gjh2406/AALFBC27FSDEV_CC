
page 50121 SalesLFFAFactBox
{
    caption = 'Anzahl LF/FA';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";

    layout
    {
        area(Content)
        {
            field("No."; rec."No.")
            {
                ApplicationArea = All;
                Caption = 'No.';

                //ToolTip = 'Specifies the number of Order. The field is either filled automatically from a defined number series, or you enter the number manually because you have enabled manual number entry in the number-series setup.';
                //Visible = ShowCustomerNo;

                //trigger OnDrillDown()
                //begin
                //ShowDetails;
                //end;
            }
            cuegroup("Anzahl LF/FA")
            {
                // Caption = 'Anzahl LF FA';
                ShowCaption = false;
                field("Anzahl LF"; rec."Anzahl LF")
                {
                    caption = 'Lieferungen';
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Shipments";
                }
                field("Anzahl FA"; rec."Anzahl FA")
                {

                    caption = 'Rechnungen';
                    ApplicationArea = All;
                    DrillDownPageID = "Posted Sales Invoices";
                }
            }

        }
    }

    //trigger OnOpenPage()
    //begin
    //    FilterGroup(2);
    //    SetFilter("No.","No.");
    //    filtergroup(0);
    //end;

    //rigger OnFindRecord(Which: Text): Boolean
    //begin
    //    if Find(Which) then begin
    //        FilterGroup(4);
    //        SetFilter("No.", "No.");
    //        FilterGroup(0);
    //    end;

    //    exit(Find(Which));
    //end;

    //trigger OnOpenPage()
    //begin
    // Implementing the Singleton Design Pattern
    //    if not Get() then begin
    //        Init();
    //        Insert();

    //    end;
    //end;

}
