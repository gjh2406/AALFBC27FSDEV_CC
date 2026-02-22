
pageextension 50124 BlanketSalesOrderPageExt extends "Blanket Sales Order"
{
        layout
    {
        addafter("External Document No.")
        {
            field(AALFProjektNr; Rec.AALFProjektNr)
            {
                ApplicationArea = All;
                Editable = true;
            }
        }

    }
}
