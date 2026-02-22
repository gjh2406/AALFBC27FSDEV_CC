
page 50114 "AALFArtikelListe"
{
    ApplicationArea = All;
    Caption = 'AALF-Artikel-Liste';
    PageType = List;
    SourceTable = Item;
    UsageCategory = Lists;
    QueryCategory = 'AALF Artikel List';
    RefreshOnActivate = true;
    //CardPageId = "AALFArtikleCard";
    InsertAllowed = false;
    Editable = false;
    DeleteAllowed = false;
    AnalysisModeEnabled = true;
    ModifyAllowed = false;
    
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Search Description"; Rec."Search Description")
                {
                    ToolTip = 'Specifies a search description that you use to find the item in lists.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies what you are selling.';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the unit in which the item is held in inventory. The base unit of measure also serves as the conversion basis for alternate units of measure.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the price for one unit.';
                }
            }
        }
    }
    actions
    {
        // area(Processing)
        // {
        //    action("OpenCard")
        //     {
        //         Caption = 'OpenCard';
        //         ApplicationArea = All;
        //         Image = NewItem;
        //         Promoted = true;
        //         PromotedOnly = true;
        //         PromotedCategory = Process;
        //         scope = Repeater;
        //         ShortcutKey = 'Return';
        //         RunObject = page "AALFArtikleCard";
        //         RunPageLink = "No." = FIELD("No.");
        //         RunPageMode = View;
        //     }
        // }
        
        area(Navigation)
        {
          action("NeuerArtikel")
            {
                Caption = 'Neuer Artikel';
                ApplicationArea = All;
                Image = NewItem;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                scope = Repeater;
                RunObject = page "AALFArtikleCard";
                RunPageMode = create;
            }
            action("OpenCardArt")
            {
                Caption = 'OpenCard';
                ApplicationArea = All;
                Image = NewItem;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                scope = Repeater;
                ShortcutKey = 'Return';
                RunObject = page "AALFArtikleCard";
                RunPageLink = "No." = FIELD("No.");
                RunPageMode = View;
            }

        }

    }    
}
