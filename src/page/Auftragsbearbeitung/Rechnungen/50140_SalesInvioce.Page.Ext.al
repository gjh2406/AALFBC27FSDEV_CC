
pageextension 50140 SalesInvioce_Page_Ext extends "Sales Invoice"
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
            // field(AALFProjektBez; Rec.AALFProjektBez)
            // {
            //     ApplicationArea = All;
            //     Editable = true;
            // }
            field(AALFProjektDesc; Rec.JobDescription)
            {
                caption = 'AALFProjektBez';
                ApplicationArea = All;
                Editable = true;
            }
        }

               // Add changes to page layout here
        addfirst(factboxes)
        {
        
          part("TexteFactBox"; "TexteFactBox")
            {
                ApplicationArea = All;
                //provider = SalesLines;
               SubPageLink = "No." = field("No."),
                              "Document Type" = field("Document Type");

            }

           part("ProjekteFactBox"; "ProjekteFactBox")
            {
                ApplicationArea = All;
                //provider = SalesLines;
                SubPageLink = "Sell-to Customer No." = field("Sell-to Customer No."), "AALFProjektNr" = field("AALFProjektNr");

            }
            part(ProjektKosten; "RechnungKostenFactBox")
            {
                ApplicationArea = Suite;
                SubPageLink = "No." = field("AALFProjektNr");
                Visible = true;
            }
            part(DimensionSetEntriesFactBox; "Dimension Set Entries FactBox")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Dimension Set ID" = FIELD("Dimension Set ID");
            }
        }

    }

    actions
    {
        addafter("F&unctions")
         {
   
                action("AALFBemerkung")
                {
                    ApplicationArea = All;
                    Caption = 'AALF-Texte u. Bemerkungen';
                    Image = ViewComments;
                    ToolTip = 'Zeigt Bemerkungen und textfelder des ausgewählten Dokuments an.';

                    trigger OnAction()
                    begin
                        Rec.ShowTextFelder();
                    end;
                }

         
         }
         // Das sind die Promotionzeilen unter den Aktionen
        addafter(Category_Category8)
        {
            actionref(AALFBemerkung_Promoted; AALFBemerkung)
                {
                }
        }

    }


    trigger OnOpenPage()
    var
    // GPNR : code [20];
    begin
        // GPNR := GetPrNr.RPN();
        //Rec.AALFProjektNr := GetPrNr.RPN();
        // message('PrNr: ' + '%1', GPNR);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.AALFProjektNr := GetPrNr.RPN();
    end;


    trigger OnModifyRecord(): Boolean
    var
    begin
        AALFUpdPModifiedDate();
    end;

    procedure AALFUpdPModifiedDate()
    var
        APH: record Job;
    begin
        APH."No." := rec.AALFProjektNr;
        if APH.find('=') then begin
            APH.AALFLastDateModified := Today();
            APH.Modify(true);
        end else begin
            // kein Projekt gefunden.
        end;
    end;

    var
        GetPrNr: Codeunit SetGetPrNr;
}

codeunit 50110 AALFDialogRechnungBuchenAus
{
    // [EventSubscriber(ObjectType::Page, Page::"Sales Invoice", 'OnPostDocumentBeforeNavigateAfterPosting', '', false, false)]
    // local procedure OnPostDocumentBeforeNavigateAfterPosting(var IsHandled: Boolean);
    // var
    //     SalesSetup: Record "Sales & Receivables Setup";
    // begin
    //     if SalesSetup.Get() then
    //         if SalesSetup."Disable Dialog after posting" then
    //             IsHandled := true;
    // end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Instruction Mgt.", 'OnAfterIsEnabled', '', false, false)]
    local procedure OnAfterIsEnabled(InstructionType: Code[50]; var Result: Boolean);
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        if SalesSetup.Get() then
            if SalesSetup."Disable Dialog after posting" then
                Result := false;
    end;
}

tableextension 50112 AALFSalesSetupExt extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Disable Dialog after posting"; Boolean)
        {
            Caption = 'AALF-Disable Dialog Box after posting';
            DataClassification = CustomerContent;
        }
        field(50001; "Disable Delete Quote Convert"; Boolean)
        {
            Caption = 'AALF-Disable Dialog Box delete Quote by Convert';
            DataClassification = CustomerContent;
        }
    }
}

pageextension 50100 AALFSalesSetupExt extends "Sales & Receivables Setup"
{
    layout
    {
        addfirst(General)
        {
            field("Disable Dialog after posting"; Rec."Disable Dialog after posting")
            {
                caption = 'AALF-Dialogbox ausblenden';
                ApplicationArea = All;
            }
            field("Disable Delete Quote Convert"; Rec."Disable Delete Quote Convert")
            {
                caption = 'AALF-Dialogbox Angebot nicht löschern bei Konvertierung';
                ApplicationArea = All;
            }
        }
    }
}


page 50105 "RechnungKostenFactBox"
{
    Caption = 'Kalkulation Rechnung';
    PageType = CardPart;
    SourceTable = Job;

    layout
    {
        area(content)
        {
            field("No."; Rec."No.")
            {
                ApplicationArea = Jobs;
                Caption = 'No.';
                ToolTip = 'Projektnummer.';

                trigger OnDrillDown()
                begin
                    ShowDetails();
                end;
            }

            field(AALFBudget; AALFBudget)
            {
                ApplicationArea = Jobs;
                Caption = 'VK-Kosten';
                Visible = true;
                ToolTip = 'VK-Kosten';

                trigger OnDrillDown()
                var
                begin

                end;
            }
            field(AALFVerbrauch; AALFVerbrauch)
            {
                ApplicationArea = Jobs;
                Caption = 'EK-Kosten';
                Visible = true;
                ToolTip = 'EK-Kosten';

                trigger OnDrillDown()
                var
                begin

                end;
            }

            field(LFEK; AALFLFEK)
            {
                ApplicationArea = Jobs;
                Caption = 'EK-Kosten LF';
                Visible = true;
                ToolTip = 'EK-Kosten LF';

                trigger OnDrillDown()
                var
                begin

                end;
            }

            field(DBAbsolLFEK; (AALFBudget - AALFLFEK))
            {
                ApplicationArea = Jobs;
                Caption = 'DB Absolut zu LF';
                Visible = true;
                ToolTip = 'DB Absolut zu LF';

                trigger OnDrillDown()
                var
                begin

                end;
            }

            field(DBAbsolLFEKProz; CalcDBAbsol())
            {
                ApplicationArea = Jobs;
                Caption = 'DB% Absolut zu LF';
                Visible = true;
                ToolTip = 'DB% Absolut zu LF';

                trigger OnDrillDown()
                var
                begin

                end;
            }

            field(AALFAufProz; CalcDBAbsolProz())
            {
                ApplicationArea = Jobs;
                Caption = 'Auf%';
                Visible = true;
                ToolTip = 'Auf%';

                trigger OnDrillDown()
                var
                begin

                end;
            }
            field(AALFDB; AALFBudget - AALFVerbrauch)
            {
                ApplicationArea = Jobs;
                Caption = 'DB Absolut';
                Visible = true;
                ToolTip = 'DB Absolut';

                trigger OnDrillDown()
                var
                begin

                end;
            }
            field(AALFDBPROZ; CalcDB())
            {
                ApplicationArea = Jobs;
                Caption = 'DB%';
                Visible = true;
                ToolTip = 'DB%';

                trigger OnDrillDown()
                var
                begin

                end;
            }

        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CalcCosts();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin

        AALFBudget := 0;
        AALFVerbrauch := 0;
        AALFFakturiert := 0;
        AALFLFEK := 0;

        exit(Rec.Find(Which));
    end;

    trigger OnOpenPage()
    begin
 
        CalcCosts();
    end;

    var

        AALFBudget: decimal;
        AALFVerbrauch: Decimal;
        AALFFakturiert: Decimal;
        AALFLFEK: Decimal;

    local Procedure CalcDB(): Decimal;
    begin
        if AALFBudget <> 0 then
            exit(((AALFBudget - AALFVerbrauch) / AALFBudget) * 100)
        else
            exit(0);
    end;

    local Procedure CalcDBAbsol(): Decimal;
    begin
        if AALFBudget <> 0 then
            exit(((AALFBudget - AALFLFEK) / AALFBudget) * 100)
        else
            exit(0);
    end;

    local Procedure CalcDBAbsolProz(): Decimal;
    begin
        if AALFVerbrauch <> 0 then
            exit(((AALFBudget - AALFVerbrauch) / AALFVerbrauch) * 100)
        else
            exit(0);
    end;

    local procedure ShowDetails()
    begin
        // PAGE.Run(PAGE::"Job Card", Rec);
    end;

    local procedure CalcCosts()
    var
        SalesHeader: record "Sales Header";
    begin
        //Budgetkosten - Aufrag + Angebot zusammen!!!
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcBudgetCosts(Salesheader."No.",  SalesHeader."Document Type"::Invoice)
            until SalesHeader.Next() = 0;

        //Verbrauch IST-Kosten
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcVerbrauchCosts(Salesheader."No.", SalesHeader."Document Type"::Invoice)
            until SalesHeader.Next() = 0;

        //Verbrauch LF IST-Kosten
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::LFLeistung);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcVerbrauchCostsLF(Salesheader."No.", SalesHeader."Document Type"::LFLeistung)
            until SalesHeader.Next() = 0;


        //Fakturierte Kosten
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcFakturiertCosts(Salesheader."No.", SalesHeader."Document Type"::Invoice)
            until SalesHeader.Next() = 0;

    end;

    local procedure CalcBudgetCosts(DOCNR: Code[20]; DOCTYPE: enum "Sales Document Type")
    var
        SalesLine: Record "Sales Line";
    begin
        // Buget
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", DOCNR);
        //SalesLine.SetRange("Job No.", Rec."No.");
        //SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document Type", DOCTYPE);
        //SalesLine.SetAutoCalcFields("Amount");

        if SalesLine.FindSet() then
            repeat
                AALFBudget += SalesLine."Amount";
            until SalesLine.Next() = 0;
    end;

    local procedure CalcVerbrauchCosts(DOCNR: Code[20]; DOCTYPE: enum "Sales Document Type")
    var
        SalesLine: Record "Sales Line";
    begin
        // Buget
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", DOCNR);
        //SalesLine.SetRange("Job No.", Rec."No.");
        SalesLine.SetRange("Document Type", DOCTYPE);
        //SalesLine.SetAutoCalcFields("Amount");

        if SalesLine.FindSet() then
            repeat
                AALFVerbrauch += (SalesLine."Unit Cost" * SalesLine.Quantity);
            until SalesLine.Next() = 0;
    end;

   local procedure CalcVerbrauchCostsLF(DOCNR: Code[20]; DOCTYPE: enum "Sales Document Type")
    var
        SalesLine: Record "Sales Line";
    begin
        // Buget
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", DOCNR);
        //SalesLine.SetRange("Job No.", Rec."No.");
        SalesLine.SetRange("Document Type", DOCTYPE);
        //SalesLine.SetAutoCalcFields("Amount");

        if SalesLine.FindSet() then
            repeat
                AALFLFEK += (SalesLine."Unit Cost" * SalesLine.Quantity);
            until SalesLine.Next() = 0;
    end;

    local procedure CalcFakturiertCosts(DOCNR: Code[20]; DOCTYPE: enum "Sales Document Type")
    var
        SalesLine: Record "Sales Line";
    begin
        // Buget
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", DOCNR);
        //SalesLine.SetRange("Job No.", Rec."No.");
        SalesLine.SetRange("Document Type", DOCTYPE);
        //SalesLine.SetAutoCalcFields("Amount");

        if SalesLine.FindSet() then
            repeat
                AALFFakturiert += SalesLine."Amount";
            until SalesLine.Next() = 0;
    end;

}
