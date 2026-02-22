page 50125 AALFNGSalesOrderPageList
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "Sales Header";
    Caption = 'Liste AALF-AUFTRÄGE';
    RefreshOnActivate = true;
    //CardPageId = "Sales Order";
    //SourceTableView = where(AALFProjektNr = Filter(<> ''), "Document Type" = const(Order));
    SourceTableView = where("Document Type" = const(Order));
    Editable = false;

    layout
    {
        area(content)
        {
            repeater("Sales Header")
            {

                //caption = 'Anbot-Nr.';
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
                field("Refrenz Status"; Rec."Your Reference")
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

             action("AALF: Neuer Auftrag")
            {
 
                //AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = All;
                Caption = 'AALF: Neuer Auftrag';
                Image = Sales;
  
                RunObject = Page "Sales Order";
 
                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Neuen Aufrag für Kunde/Projekt erstellen.';
 
            }

            //Defines action that display under the 'Actions' menu.
            action("AALF: Aufrag Bearbeiten")
            {
                Caption = 'Auftrag Bearbeiten';
                ApplicationArea = All;
                Image = NewSalesQuote;

                RunObject = page "Sales Order";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Order);
                ShortcutKey = 'Return';
                RunPageMode = View;
            }

        }
    }
}
