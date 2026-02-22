
page 50113 AALFNGSalesQuotePageList
{
    ApplicationArea = All;
    Caption = 'Liste AALF-ANGEBOTE';
    PageType = List;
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

                //caption = 'Anbot-Nr.';
                //caption = 'Projekt-Nr.';
                // field("Projekt"; Rec.AALFProjektNr)
                // {
                //     Visible = false;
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
            action("AALF: Neues Angebot")
            {

                ApplicationArea = All;
                Caption = 'AALF: Neues Angebot';
                Image = NewSalesQuote;

                
                RunObject = Page "Sales Quote";
                
                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Neues Angebot for the Projekt/Kunden erstellen.';
                
            }

            //Defines action that display under the 'Actions' menu.
            action("AALF: Angebot Bearbeiten")
            {
                Caption = 'Angebot Bearbeiten';
                ApplicationArea = All;
                Image = NewSalesQuote;

                RunObject = page "Sales Quote";
                RunPageLink = "No." = FIELD("No."), "Document Type" = const(Quote);
                ShortcutKey = 'Return';
                RunPageMode = View;
            }

        }
    }

}
