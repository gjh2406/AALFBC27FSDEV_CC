page 50117 KundenFactBoxProj
{
    caption = 'Kunden Projekte';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Job";

    layout
    {
        area(Content)
        {
            field("Kunde"; rec."Sell-to Customer No.")
            {
                ApplicationArea = All;
                Caption = 'No.';
            }

            cuegroup("Anzahl Projekte Kunde")
            {
                // Caption = 'Anzahl LF FA';
                ShowCaption = false;
                field("Anzahl Projekte"; rec."Anzahl KundenProjekte")
                {
                    caption = 'Projekte';
                    ApplicationArea = All;
                    DrillDownPageID = "AALFNGProjekte";
                }
  
            }

        }
    }
   
}
