page 50137 AALFLieferantenCard
{
    ApplicationArea = All;
    Caption = 'AALF-Lieferaten-Card';
    PageType = Card;
    RefreshOnActivate = true;
    //DeleteAllowed = false;
    SourceTable = Vendor;
    UsageCategory = Administration;

    layout
    {

        area(content)
        {

            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    caption = 'Nummer';
                    Editable = false;
                }
                field("Search Name"; Rec."Search Name")
                {
                    Caption = 'Such-Name';
                }

            }

            group(Adresse)
            {
                Caption = 'Adresse';

                field(Name; Rec.Name)
                {
                }
                field("Name 2"; Rec."Name 2")
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                field(PLZ; Rec."Post Code")
                {
                }
                field(City; Rec.City)
                {
                }
                field(country; Rec."Country/Region Code")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
            }

            group(Parameter)
            {
                Caption = 'Parameter';

                field("UID-Nr"; Rec."VAT Registration No.")
                {
                }
                field("EU-Kunde"; Rec."VAT Bus. Posting Group")
                {
                }
                field("Lieferanten-Buchungsgrp."; Rec."Vendor Posting Group")
                {
                }
                field("Geschäfts-Buchungsgrp."; Rec."Gen. Bus. Posting Group")
                {
                }
                field("Kondition"; Rec."Invoice Disc. Code")
                {
                }
                field("Payment-Term"; Rec."Payment Terms Code")
                {
                }
                field("Preis-Anzeige-mit-MWST"; Rec."Prices Including VAT")
                {
                }

            }

            group(Systeminfo)
            {
                Caption = 'Systeminfo';

                field("Last SysModified User"; Rec.SystemModifiedBy)
                {
                }
                field("Last SysModified Date"; Rec.SystemModifiedAt)
                {
                }
                field("Last Modified"; Rec."Last Date Modified")
                {
                }

            }
        }

        // area(FactBoxes)
        // {
        //     part("KundenFactBox"; "KundenFactBox")
        //     {
        //         ApplicationArea = All;
        //         provider = SalesLines;
        //         SubPageLink = "Sell-to Customer No." = FIELD("No.");

        //     }
        //     part("KundenFactBoxProj"; "KundenFactBoxProj")
        //     {
        //         ApplicationArea = All;
        //         provider = SalesLines;
        //         SubPageLink = "Bill-to Customer No." = FIELD("No.");

        //     }

        // }

    }

}
