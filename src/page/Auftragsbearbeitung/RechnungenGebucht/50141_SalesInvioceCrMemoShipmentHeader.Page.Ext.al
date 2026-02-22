
pageextension 50141 SalesInvioceHeaderPageExt extends "Posted Sales Invoice"
{

    layout
    {
        addafter("Pre-Assigned No.")
        {
            field(AALFProjektNr; Rec.AALFProjektNr)
            {
                ApplicationArea = All;
                Editable = true;
            }

            field(AALFProjektDesc; Rec.JobDescription)
            {
                caption = 'AALFProjektBez';
                ApplicationArea = All;
                Editable = true;
            }
        }

    }
}


pageextension 50145 SalesInviocesHeaderPageExt extends "Posted Sales Invoices"
{

    layout
    {
        addafter("Sell-to Customer Name")
        {
            field(AALFProjektNr; Rec.AALFProjektNr)
            {
                ApplicationArea = All;
                Editable = true;
            }

            field(AALFProjektDesc; Rec.JobDescription)
            {
                caption = 'AALFProjektBez';
                ApplicationArea = All;
                Editable = true;
            }
        }

    }
}

pageextension 50142 PostedCreditMemoHeaderPageExt extends "Posted Sales Credit Memo"
{

    layout
    {
        addafter("Pre-Assigned No.")
        {
            field(AALFProjektNr; Rec.AALFProjektNr)
            {
                ApplicationArea = All;
                Editable = true;
            }

            field(AALFProjektDesc; Rec.JobDescription)
            {
                caption = 'AALFProjektBez';
                ApplicationArea = All;
                Editable = true;
            }
        }

    }
}

pageextension 50144 PostedShipmentHeaderPageExt extends "Posted Sales Shipment"
{

    layout
    {
        addafter("Order No.")
        {
            field(AALFProjektNr; Rec.AALFProjektNr)
            {
                ApplicationArea = All;
                Editable = true;
            }

            field(AALFProjektDesc; Rec.JobDescription)
            {
                caption = 'AALFProjektBez';
                ApplicationArea = All;
                Editable = true;
            }
        }

    }
}

// pageextension 50146 CustomerLedgerEntriesExt extends "Customer Ledger Entries"
// {

//     layout
//     {
//         addafter("Description")
//         {
//             field(AALFProjektNr; Rec.AALFProjektNr)
//             {
//                 ApplicationArea = All;
//                 Editable = true;
//             }

//             field(AALFProjektDesc; Rec.JobDescription)
//             {
//                 caption = 'AALFProjektBez';
//                 ApplicationArea = All;
//                 Editable = true;
//             }
//         }

//     }
// }