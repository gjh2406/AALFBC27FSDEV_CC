page 50141 AALFSalesInvoicePageList
{
    ApplicationArea = All;
    Caption = 'AALF-RECHNUNGEN';
    PageType = List;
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
           action("AALF: Neue Rechnung")
            {

                ApplicationArea = All;
                Caption = 'AALF: Neue Rechnung';
                Image = Invoice;

                RunObject = Page "Sales Invoice";

                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Neue Rechnung für Projekt/Kunde erstellen.';

            }
            action("OpenCard")
            {
                Caption = 'AALF: Rechnung Anzeigen';
                ApplicationArea = All;
                Image = NewToDo;

                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "Sales Invoice";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Invoice);
                RunPageMode = View;
            }
        }
    }
}
