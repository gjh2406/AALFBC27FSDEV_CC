
page 50116 KundenFactBox
{
    caption = 'Kunden Angebot/Aufträge/Leistungen/Rechnungen';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";

    layout
    {
        area(Content)
        {
            field("Kunde"; rec."Sell-to Customer No.")
            {
                ApplicationArea = All;
                Caption = 'No.';
            }

            cuegroup("Anzahl Angebote/Aufräge/Leistungen/Rechnungen")
            {
                // Caption = 'Anzahl LF FA';
                ShowCaption = false;
                field("Anzahl Angebote"; rec."Anzahl KundenAngebote")
                {
                    caption = 'Angebote';
                    ApplicationArea = All;
                    // DrillDownPageID = "AALFNGSalesQuoteSub";
                    DrillDownPageID = "AALFNGSalesQuotePageList";
                    // trigger OnDrillDown()
                    // var SH : Record "Sales Header";
                    // SQ: Page "Sales Quote";
                    // begin
                    //     SH.Reset();
                    //     SH.SetRange("Sell-to Customer No.", rec."Sell-to Customer No.");
                    //     SH.SetRange("Document Type", SH."Document Type"::Quote);
                    //     if rec."Anzahl KundenAngebote" > 0 then

                    //         page.run(page::"AALFNGSalesQuotePageList", SH)
                    //     else 
                    //         page.run(page::"Sales Quote", SH);

                    // end;
                }
                field("Anzahl Aufträge"; rec."Anzahl KundenAufträge")
                {
                    caption = 'Aufträge';
                    ApplicationArea = All;
                    //DrillDownPageID = "AALFNGSalesOrderSub";
                    DrillDownPageID = "AALFNGSalesOrderPageList";
                }
                field("Anzahl Leistungen"; rec."Anzahl KundenLFLeistung")
                {
                    caption = 'Leistungen';
                    ApplicationArea = All;
                    //DrillDownPageID = "AALFNGSalesLFLeistungSub";
                    DrillDownPageID = "AALFSaleLFLeistungPageList";
                }
                field("Anzahl Rechnunen"; rec."Anzahl KundenRechnung")
                {
                    caption = 'Rechnungen';
                    ApplicationArea = All;
                    //DrillDownPageID = "AALFNGSalesInvoiceSub";
                    DrillDownPageID = "AALFSalesInvoicePageList";
                }
            }

        }
    }

}
