tableextension 50106 ServiceItemExt extends "Service Item"
{
    //DrillDownPageId = "AALFNGProjekte";

    fields
    {

        // Hier die Definietion zur Anzeige bei Kunden
        field(50100; "Anzahl KundenServiceItems"; Integer)
        {
            CalcFormula = Count("Service Item"
                            where("Customer No." = field("Customer No.")));
            FieldClass = FlowField;
        }


    }
}