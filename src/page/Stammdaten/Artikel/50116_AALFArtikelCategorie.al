tableextension 50116 extArtikelCategorie extends "Item Category"
{
       //LookupPageID = "AALFArtikleCard";

 fields
    {

        field(50501; AALFKatOK; Decimal)
        {
            Caption = 'Kategorie erfoglreich';
            //DataClassification = ToBeClassified;
        }
        field(50502; AALFKatNOK; Decimal)
        {
            Caption = 'Kategorie nicht erfoglreich';
            //DataClassification = ToBeClassified;
        }
        field(50503; AALFAufschlag; Decimal)
        {
            Caption = 'Kategorie Aufschlag';
            //DataClassification = ToBeClassified;
        }

    }

}

pageextension 50101 ItemCategorie extends "Item Category Card"
{
  layout
    {
   
        addafter("Parent Category")
        {
            field(AALKatOK; Rec.AALFKatOK)
            {
                Caption = 'Kategorie erfolgreich (%)';
                ApplicationArea = All;
                //Editable = false;
            }
         field(AALFKatNOK; Rec.AALFKatNOK)
            {
                Caption = 'Kategorie nicht erfolgreich (%)';
                ApplicationArea = All;
               //Editable = false;
            }
         field(AALFAufschlag; Rec.AALFAufschlag)
            {
                Caption = 'Artikel Gruppe Aufschlag (%)';
                ApplicationArea = All;
                //Editable = false;
            }

        }

    }

}

pageextension 50102 ItemCategorieList extends "Item Categories"
{
  layout
    {
   
        addafter(Description)
        {
            field(AALKatOK; Rec.AALFKatOK)
            {
                Caption = 'Kategorie erfolgreich (%)';
                ApplicationArea = All;
                //Editable = false;
            }
         field(AALFKatNOK; Rec.AALFKatNOK)
            {
                Caption = 'Kategorie nicht erfolgreich (%)';
                ApplicationArea = All;
               //Editable = false;
            }
         field(AALFAufschlag; Rec.AALFAufschlag)
            {
                Caption = 'Artikel Gruppe Aufschlag (%)';
                ApplicationArea = All;
                //Editable = false;
            }

        }

    }

}

