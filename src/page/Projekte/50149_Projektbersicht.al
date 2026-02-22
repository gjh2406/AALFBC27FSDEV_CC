/// <summary>
/// Page Projektübersicht (ID 50140).
/// </summary>
page 50149 "Projektübersicht"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Projektübersicht';
    PageType = Card;
    SourceTable = Customer;
    Editable = true;
    RefreshOnActivate = true;

    layout
    {

        area(content)
        {
            group(General)
            {
                field(KNr; rec."No.")
                {
                    Caption = 'KundeNr';
                    ApplicationArea = All;
                    Editable = false;
                    TableRelation = customer."No." where (Name = field(Name));
                }

                field(Name; Rec.Name)
                {
                    Caption = 'Kunde';
                    ApplicationArea = All;
                    TableRelation = customer.Name;
                    Editable = true;

                    trigger OnValidate() begin
                        KNr:= rec."No.";
                    end;
                }

                field (Projekt; PNr)
                {
                    Caption = 'Projekt';
                    ApplicationArea = All;
                    TableRelation = Job."No." where ("Bill-to Customer No." = field("No."));
                }
                
            }
        }
    }
    // Definition der Variablen ...
    var PNr: Code[20];
    var KNr: Code[20];
}
