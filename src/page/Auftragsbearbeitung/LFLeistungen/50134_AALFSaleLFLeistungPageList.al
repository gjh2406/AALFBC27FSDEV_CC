page 50134 "AALFSaleLFLeistungPageList"
{
    ApplicationArea = All;
    Caption = 'AALF-LEISTUNGEN';
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    //CardPageId = "Sales LFLeistungen";
    //SourceTableView = sorting("Document Date") order(ascending) where(AALFProjektNr = Filter(<> ''), "Document Type" = const(LFLeistung));
    SourceTableView = sorting("Document Date") order(ascending) where("Document Type" = const(LFLeistung));
    Editable = false;

    //AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater("Sales Header")
            {

              //caption = 'Projekt-Nr.';
                // field("Projekt"; Rec.AALFProjektNr)
                // {
                //     Visible = false;
                // }
                // field("Projektname"; Rec.JobDescription)
                // {
                //     Caption = 'Projekt';
                //     ApplicationArea = All;
                // }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
               field("Projektname"; Rec.JobDescription)
                {
                    Caption = 'Projekt';
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("CustNr"; rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    
    actions
    {

        area(Processing)
        {

            action("AALF: Neue Leistung")
            {

                ApplicationArea = All;
                Caption = 'AALF: Neue Leistung';
                Image = SalesShipment;

                RunObject = Page "Sales LFLeistungen";

                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Neue Leistung für Projekt/Kunde erstellen.';

            }
            action("OpenCard")
            {
                Caption = 'AALF: Leistung Anzeigen';
                ApplicationArea = All;
                Image = NewToDo;

                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "Sales LFLeistungen";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(LFLeistung);
                RunPageMode = View;
            }

        }
    }

    procedure GetSelectionFilter(): Text
    var
        ASH: Record "Sales Header";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SetSelectionFilter(ASH);
        exit(SelectionFilterManagement.GetSelectionFilterForSalesHeader(ASH));
    end;
}
