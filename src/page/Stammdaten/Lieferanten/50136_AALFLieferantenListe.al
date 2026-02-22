page 50136 AALFLieferantenListe
{
    ApplicationArea = All;
    Caption = 'AALF-Lieferaten-Liste';
    PageType = List;

    QueryCategory = 'AALF Liefernaten List';
    RefreshOnActivate = true;
    SourceTable = Vendor;
    UsageCategory = Lists;
    // CardPageId = "AALFKundenCard";
    InsertAllowed = false;
    Editable = false;
    DeleteAllowed = false;
    AnalysisModeEnabled = false;
    ModifyAllowed = false;



    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Search Name"; Rec."Search Name")
                {

                }
                field(Name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(Address; Rec.Address)
                {
                }
                field(PLZ; Rec.City)
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
            }

        }
    }

    actions
    {
        
        area(Navigation)
        {
            action("Neuer Lieferant")
            {
                Caption = 'Neuer Lieferant';
                ApplicationArea = All;
                Image = Vendor;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                scope = Repeater;
                RunObject = page "AALFLieferantenCard";
                RunPageMode = create;
            }

            action("OpenCard")
            {
                Caption = 'Anzeigen Lieferant';
                ApplicationArea = All;
                Image = Vendor;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "AALFLieferantenCard";
                RunPageLink = "No." = FIELD("No.");
                RunPageMode = View;
            }

        }

    }

}
