
page 50110 AALFNGSalesQuoteSub
{
    ApplicationArea = All;
    Caption = 'AALF-ANGEBOTE';
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    //CardPageId = "Sales Quote";
    //SourceTableView = where(AALFProjektNr = Filter(<> ''), "Document Type" = const(Quote));
    SourceTableView = where("Document Type" = const(Quote));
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
                Caption = 'AALF: Angebot Anzeigen';
                ApplicationArea = All;
                Image = NewToDo;
                //Promoted = true;
                //PromotedOnly = true;
                //PromotedCategory = Process;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "Sales Quote";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Quote);
                RunPageMode = View;
            }

            //Defines action that display under the 'Actions' menu.
            action("AALF: Angebot Bearbeiten")
            {
                Caption = 'Angebot Bearbeiten';
                ApplicationArea = All;
                Image = NewSalesQuote;

                RunObject = page "Sales Quote";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Quote);
                RunPageMode = Edit;
                //Promoted = true;
                //PromotedCategory = New;
                //Image = NewSalesQuote;

            }
            //Defines action that display under the 'Actions' menu.
            // action("AALF: Neues Angebot")
            // {

            //     //AccessByPermission = TableData "Sales Header" = RIM;
            //     ApplicationArea = All;
            //     Caption = 'Neues Angebot';
            //     Image = NewSalesQuote;
            //     //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
            //     //PromotedCategory = Category4;
            //     //RunObject = Page "Sales Quote";
            //     //p_AALFProjektNr :=  FIELD("No.");

            //     RunObject = Page "Sales Quote";

            //     RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
            //     RunPageMode = Create;
            //     ToolTip = 'Create a sales Angebot for the customer.';
            //     //RunObject = Page "Sales Quote";

            // }
        }
    }

}
