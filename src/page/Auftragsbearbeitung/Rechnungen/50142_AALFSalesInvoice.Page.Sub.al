page 50142 AALFNGSalesInvoiceSub
{
    ApplicationArea = All;
    Caption = 'AALF-RECHNUNGEN';
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    //CardPageId = "Sales Invoice";
    //SourceTableView = where(AALFProjektNr = Filter(<> ''), "Document Type" = const(Invoice));
    SourceTableView = where("Document Type" = const(Invoice));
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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Visible = false;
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
            action("OpenCard")
            {
                Caption = 'AALF: Rechnung Anzeigen';
                ApplicationArea = All;
                Image = NewToDo;
                //Promoted = true;
                //PromotedOnly = true;
                //PromotedCategory = Process;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "Sales Invoice";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Invoice);
                RunPageMode = View;
            }

            //Defines action that display under the 'Actions' menu.
            action("AALF: Rechnung Bearbeiten")
            {
                Caption = 'Rechnung Bearbeiten';
                ApplicationArea = All;
                Image = NewSalesInvoice;

                RunObject = page "Sales Invoice";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Invoice);
                RunPageMode = Edit;
                //Promoted = true;
                //PromotedCategory = New;
                //Image = NewSalesQuote;

            }
            //Defines action that display under the 'Actions' menu.
            // action("AALF: Neue Rechnung")
            // {

            //     //AccessByPermission = TableData "Sales Header" = RIM;
            //     ApplicationArea = All;
            //     Caption = 'Neue Rechnung';
            //     Image = NewSalesInvoice;
            //     //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
            //     //PromotedCategory = Category4;
            //     //RunObject = Page "Sales Quote";
            //     //p_AALFProjektNr :=  FIELD("No.");

            //     RunObject = Page "Sales Invoice";

            //     RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
            //     RunPageMode = Create;
            //     ToolTip = 'Create a sales Invoice for the customer.';
            //     //RunObject = Page "Sales Quote";

            // }
        }
    }

}