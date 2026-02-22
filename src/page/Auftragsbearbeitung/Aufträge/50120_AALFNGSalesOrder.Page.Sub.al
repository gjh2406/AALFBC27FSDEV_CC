
page 50120 AALFNGSalesOrderSub
{
    ApplicationArea = All;
    Caption = 'AALF-AUFTRAG';
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    //SourceTableView = where (AALFProjektNr = Filter (<> ''), "Document Type" = const(Order));
    SourceTableView = where("Document Type" = const(Order));
    Editable = false;
    //AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater("Sales Header")
            {
               caption = 'Projekt-Nr.';
                field("Projekt"; Rec.AALFProjektNr)
                {
                    Visible = false;
                }
                field("Projektname"; Rec.JobDescription)
                {
                    Caption = 'Projekt';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                    Visible = false;
                }
                field("CustNr"; rec."Sell-to Customer No.")
                {
                }
                field("Customer Name"; Rec."Sell-to Customer Name")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Editable = false;
                }
            }
        }
    }
    actions
    {

        area(Processing)
        {

            action("OpenCard")
            {
                Caption = 'AALF: Auftrag Anzeigen';
                ApplicationArea = All;
                Image = NewToDo;
                //Promoted = true;
                //PromotedOnly = true;
                //PromotedCategory = Process;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "Sales Order";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Order);
                RunPageMode = View;
            }

            //Defines action that display under the 'Actions' menu.
            action("AALF: Auftrag Bearbeiten")
            {
                Caption = 'AALF: Auftrag Bearbeiten';
                ApplicationArea = All;
                Image = NewSalesQuote;
                RunObject = page "Sales Order";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Order);
                RunPageMode = Edit;
                //Promoted = true;
                //PromotedCategory = New;

            }
        }
    }

}