
tableextension 50100 extCustomer extends Customer
{

     DrillDownPageId = AALFKundenListe;

    fields
    {
        field(50100; Anrede; Text[100])
        {
            Caption = 'Anrede';
            DataClassification = ToBeClassified;
        }
        field(50101; Name3; Text[100])
        {
            Caption = 'Name3';
            DataClassification = ToBeClassified;
        }
        field(50102; Name4; Text[100])
        {
            Caption = 'Name4';
            DataClassification = ToBeClassified;
        }
        field(50103; AALFKNr; Text[100])
        {
            Caption = 'AALFKNr';
            DataClassification = ToBeClassified;
        }
    }
}
