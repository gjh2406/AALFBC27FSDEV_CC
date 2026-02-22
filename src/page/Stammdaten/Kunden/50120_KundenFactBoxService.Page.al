page 50100 KundenFactBoxService
{
    caption = 'Kunden Service';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Service Item";

    layout
    {
        area(Content)
        {
            field("Kunde"; rec."Customer No.")
            {
                ApplicationArea = Service;
                Caption = 'No.';
            }

            cuegroup("Anzahl Service-Arikel Kunde")
            {
                // Caption = 'Anzahl LF FA';
                ShowCaption = false;
                field("Anzahl Service Artikel"; rec."Anzahl KundenServiceItems")
                {
                    caption = 'Service Artikel';
                    ApplicationArea = Service;
                    DrillDownPageID = "Service Item List";
                }

            }

        }
    }

}
