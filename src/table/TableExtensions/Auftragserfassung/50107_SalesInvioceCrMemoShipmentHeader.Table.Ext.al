
tableextension 50107 "SalesInvHeaderExt" extends "Sales Invoice Header"
{
 
    fields
    {

        field(50501; AALFProjektNr; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Job."No.";

            trigger OnValidate()
            begin
                // Message('Foo');
            end;

        }

       field(50503; JobDescription; Text[100])
        {
           CalcFormula = lookup(Job.Description where ("No." = FIELD("AALFProjektNr")));
          FieldClass = FlowField;

        }

    }

    keys
    {
        key("AALFJobKey"; AALFProjektNr)
        {

        }
    }

}

tableextension 50108 "SalesCrMemoHeaderExt" extends "Sales Cr.Memo Header"
{
 
    fields
    {

        field(50501; AALFProjektNr; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Job."No.";

            trigger OnValidate()
            begin
                // Message('Foo');
            end;

        }

       field(50503; JobDescription; Text[100])
        {
           CalcFormula = lookup(Job.Description where ("No." = FIELD("AALFProjektNr")));
          FieldClass = FlowField;

        }

    }

    keys
    {
        key("AALFJobKey"; AALFProjektNr)
        {

        }
    }

}

tableextension 50109 "SalesShipmentHeaderExt" extends "Sales Shipment Header"
{
 
    fields
    {

        field(50501; AALFProjektNr; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Job."No.";

            trigger OnValidate()
            begin
                // Message('Foo');
            end;

        }

       field(50503; JobDescription; Text[100])
        {
           CalcFormula = lookup(Job.Description where ("No." = FIELD("AALFProjektNr")));
          FieldClass = FlowField;

        }

    }

    keys
    {
        key("AALFJobKey"; AALFProjektNr)
        {

        }
    }

}
// tableextension 50110 "CustLedgerEntryExt" extends "Cust. Ledger Entry"
// {
 
//     fields
//     {

//         field(50501; AALFProjektNr; Code[20])
//         {
//             DataClassification = ToBeClassified;
//             TableRelation = Job."No.";

//             trigger OnValidate()
//             begin
//                 // Message('Foo');
//             end;

//         }

//        field(50503; JobDescription; Text[100])
//         {
//            CalcFormula = lookup(Job.Description where ("No." = FIELD("AALFProjektNr")));
//           FieldClass = FlowField;

//         }

//     }

//     keys
//     {
//         key("AALFJobKey"; AALFProjektNr)
//         {

//         }
//     }

// }

