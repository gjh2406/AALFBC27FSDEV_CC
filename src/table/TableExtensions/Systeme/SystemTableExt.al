tableextension 50113 AALFMandantFirmenExt  extends "Company Information"
{
    fields
    {
        field(50101; PrOK; Decimal)
            {
                DataClassification = CustomerContent;
                caption = 'AALF Projekt erfolgreich >';
            }
        field(50102; PrNOK; Decimal)
            {
                DataClassification = CustomerContent;
                caption = 'AALF Projekt nicht erfolgreich <';               
            }
        // Add changes to table fields here
    }
    
}

