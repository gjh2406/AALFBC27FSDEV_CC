
page 50115 AALFArtikleCard
{
    ApplicationArea = All;
    Caption = 'AALFArtikleCard';
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = Item;
    
    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Search Description"; Rec."Search Description")
                {
                    ToolTip = 'Specifies a search description that you use to find the item in lists.';
                }
            }
            group(Beschreibung)
            {
                Caption = ' Beschreibung';
                
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies what you are selling.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies information in addition to the description.';
                }
            }
            group(Kosten)
            {
                Caption = ' Kosten';
                
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                    ToolTip = 'Specifies the unit in which the item is held in inventory. The base unit of measure also serves as the conversion basis for alternate units of measure.';
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ToolTip = 'Specifies the VAT specification of the involved item or resource to link transactions made for this record with the appropriate general ledger account according to the VAT posting setup.';
                }
                
               field("Sales Unit of Measure"; Rec."Sales Unit of Measure")
                {
                    ToolTip = 'Artikel Verkaufseinheit';
                }
               field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                {
                    ToolTip = 'Artikel Einkaufseinheit';
                }           


                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the price for one unit.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the price for one unit.';
                }
                field(CalcUnitPriceExclVAT; Rec.CalcUnitPriceExclVAT())
                {
                    //ApplicationArea = Basic, Suite;
                    CaptionClass = '2,0,' + Rec.FieldCaption("Unit Price");
                    Importance = Additional;
                    ToolTip = 'Specifies the unit price excluding VAT.';
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
                {
                    //ApplicationArea = VAT;
                    Importance = Additional;
                    ToolTip = 'Specifies if the Unit Price and Line Amount fields on sales document lines for this item should be shown with or without VAT.';

                    trigger OnValidate()
                    begin
                        if Rec."Price Includes VAT" = xRec."Price Includes VAT" then
                            exit;
                    end;
                }
                field("profit %"; Rec."Profit %")
                {
                    Caption = 'DB';
                    ToolTip = 'Specifies the price for one unit.';
                }
                field(AALFDBPROZ; CalcDB())
                {
                    ApplicationArea = All;
                    Caption = 'DB%';
                    Visible = true;
                    ToolTip = 'DB Prozent';
                }

                field("Price/Profit Calculation"; Rec."Price/Profit Calculation")
                {
                    //ApplicationArea = Basic, Suite;
                    Importance = Additional;
                    ToolTip = 'Specifies the relationship between the Unit Cost, Unit Price, and Profit Percentage fields associated with this item.';

                    trigger OnValidate()
                    begin
                       // EnableControls();
                    end;
                }
            }
            group(System)
            {
                Caption = ' System';
                
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies if the item card represents a physical inventory unit (Inventory), a labor time unit (Service), or a physical unit that is not tracked in inventory (Non-Inventory).';
                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ToolTip = 'Specifies links between business transactions made for the item and an inventory account in the general ledger, to group amounts for that item type.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the vendor code of who supplies this item by default.';
                    trigger OnValidate()
                    begin
                      HoleLieferantenName()
                    end;
                    
                }
                field("VendorName"; "_VendorName")
                {
                    Caption = 'Lieferant';
                    Editable = false;  
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ToolTip = 'Specifies the item''s product type to link transactions made for this item with the appropriate general ledger account according to the general posting setup.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the category that the item belongs to. Item categories also contain any assigned item attributes.';
                  trigger OnValidate()
                    begin
                      HoleItemCatGrpName()
                    end;
                }
                field("ItemCatGrpName"; "_ItemCatGrpName")
                {
                    Caption = 'Artikel-Gruppe';
                    Editable = false;  
                }
            }
            group (Systeminfo)
            {
                field("SystemCreatedAt"; rec.SystemCreatedAt)
                {
                    Caption = 'Datum-Angelegt am';
                    Editable = false;  
                }
                field("SystemCreatedBy"; rec.SystemCreatedBy)
                {
                    Caption = 'Angelegt-Von';
                    Editable = false;  
                }

                field("SystemModifiedAt"; rec.SystemModifiedAt)
                {
                    Caption = 'Datum-Geändert am';
                    Editable = false;  
                }
                
                field("SystemModifiedBy"; rec.SystemModifiedBy)
                {
                    Caption = 'Geändert-Von';
                    Editable = false;  
                }

            }
        }
    }

    local Procedure CalcDB(): Decimal;
    begin
        if rec."Unit Price" <> 0 then
            exit(((rec."Unit Price" - rec."Unit Cost") / rec."Unit Price") * 100)
        else
            exit(0);
    end;

   procedure HoleLieferantenName()
       var ASH: record Vendor;
    begin
      // Wir setzten die Lieferatennummer
        ASH."No." := rec."Vendor No.";
        if ASH.find('=') then begin 
            _VendorName := ASH.Name;
        end else begin
            _VendorName := '';
        end;    
    end;
   procedure HoleItemCatGrpName()
       var ASH: record "Item Category";
    begin
      // Wir setzten die Lieferatennummer
        ASH.code := rec."Item Category Code";
        if ASH.find('=') then begin 
            _ItemCatGrpName := ASH.Description;
        end else begin
            _ItemCatGrpName := '';
        end;    
    end;


trigger OnAfterGetCurrRecord()
begin
     // Wir holen den LieferatenNamen
     HoleLieferantenName();
     // Wir holen den IntemCatGrpNamen
     HoleItemCatGrpName();
end;

    var
    _VendorName: Text;
    _ItemCatGrpName: Text;
}
