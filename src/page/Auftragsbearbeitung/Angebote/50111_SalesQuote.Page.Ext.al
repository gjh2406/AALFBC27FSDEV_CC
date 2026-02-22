
pageextension 50111 "SalesQuota.Page.Ext" extends "Sales Quote"
{
    // DataCaptionExpression = ' | ';

    layout
    {
        addafter("Your Reference")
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
                // trigger OnDrillDown()
                // begin
                //     // RunObject = page "AALFNGProjekteCard";
                //     // RunPageLink = "No." = FIELD("No.");
                //     // RunPageMode = View;

                // end;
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
            part(ProjektKosten; "AngebotKostenFactBox")
            {
                ApplicationArea = Suite;
                SubPageLink = "No." = field("AALFProjektNr");
                Visible = true;
            }

            part(AngebotKosten; "OnlyAngebotKostenFactBox")
            {
                ApplicationArea = Suite;
                SubPageLink = "No." = field("No."),
                "Document Type" = field("Document Type");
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
        addafter(Category_Category10)
        {
            actionref(AALFBemerkung_Promoted; AALFBemerkung)
                {
                }
        }

    }

    trigger OnModifyRecord(): Boolean
    var
    begin
        AALFUpdPModifiedDate();
    end;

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

pageextension 50113 SalesPriceExt extends "Sales Prices"
{
   procedure SelectActiveItems(var SalesItem: Record "Sales Price"): Text
    var
        JobItemPrice: Record "job item price";
    begin
        exit(SelectInItemList(SalesItem));
    end;

    procedure SelectInItemList(var SalesItem: Record "Sales Price"): Text
    var
        CusItemListPage: Page "Sales Prices";
    begin
        //JobItem.SetRange(Blocked, false);
        CusItemListPage.SetTableView(SalesItem);
        CusItemListPage.LookupMode(true);
        if CusItemListPage.RunModal() = ACTION::LookupOK then
            exit(CusItemListPage.GetSelectionFilter());
    end;

    procedure GetSelectionFilter(): Text
    var
        JobItem: Record "Sales Price";
        //SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SetSelectionFilter(JobItem);
        exit(GetSelectionFilterForItem(JobItem));
    end;

 procedure GetSelectionFilterForItem(var JobItem: Record "Sales Price"): Text
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(JobItem);
        exit(GetSelectionFilterJI(RecRef, JobItem.FieldNo("Item No.")));
    end;

    procedure GetSelectionFilterJI(var TempRecRef: RecordRef; SelectionFieldID: Integer): Text
        var
            RecRef: RecordRef;
            FieldRef: FieldRef;
            FirstRecRef: Text;
            LastRecRef: Text;
            SelectionFilter: Text;
            SavePos: Text;
            TempRecRefCount: Integer;
            More: Boolean;
        begin
            if TempRecRef.IsTemporary then begin
                RecRef := TempRecRef.Duplicate();
                RecRef.Reset();
            end else
                RecRef.Open(TempRecRef.Number, false, TempRecRef.CurrentCompany);

            TempRecRefCount := TempRecRef.Count();
            if TempRecRefCount > 0 then begin
                TempRecRef.Ascending(true);
                TempRecRef.Find('-');
                while TempRecRefCount > 0 do begin
                    TempRecRefCount := TempRecRefCount - 1;
                    RecRef.SetPosition(TempRecRef.GetPosition());
                    RecRef.Find();
                    FieldRef := RecRef.Field(SelectionFieldID);
                    FirstRecRef := Format(FieldRef.Value);
                    LastRecRef := FirstRecRef;
                    More := TempRecRefCount > 0;
                    while More do
                        if RecRef.Next() = 0 then
                            More := false
                        else begin
                            SavePos := TempRecRef.GetPosition();
                            TempRecRef.SetPosition(RecRef.GetPosition());
                            if not TempRecRef.Find() then begin
                                More := false;
                                TempRecRef.SetPosition(SavePos);
                            end else begin
                                FieldRef := RecRef.Field(SelectionFieldID);
                                LastRecRef := Format(FieldRef.Value);
                                TempRecRefCount := TempRecRefCount - 1;
                                if TempRecRefCount = 0 then
                                    More := false;
                            end;
                        end;
                    if SelectionFilter <> '' then
                        SelectionFilter := SelectionFilter + '|';
                    if FirstRecRef = LastRecRef then
                        SelectionFilter := SelectionFilter + AddQuotes(FirstRecRef)
                    else
                        SelectionFilter := SelectionFilter + AddQuotes(FirstRecRef) + '..' + AddQuotes(LastRecRef);
                    if TempRecRefCount > 0 then
                        TempRecRef.Next();
                end;
                exit(SelectionFilter);
            end;
        end;

    procedure AddQuotes(inString: Text): Text
        begin
            inString := ReplaceString(inString, '''', '''''');
            if DelChr(inString, '=', ' &|()*@<>=.!?') = inString then
                exit(inString);
            exit('''' + inString + '''');
        end;
    procedure ReplaceString(String: Text; FindWhat: Text; ReplaceWith: Text) NewString: Text
    begin
        while STRPOS(String, FindWhat) > 0 do begin
            NewString := NewString + DELSTR(String, STRPOS(String, FindWhat)) + ReplaceWith;
            String := COPYSTR(String, STRPOS(String, FindWhat) + STRLEN(FindWhat));
        end;
        NewString := NewString + String;
    end;

}

page 50101 "AngebotKostenFactBox"
{
    Caption = 'Kalkulation Projekt/Angebot';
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

            field(DBAbsolLFEKProz;  CalcDBAbsol())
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
            // field(AALFFakturiert; AALFFakturiert)
            // {
            //     ApplicationArea = Jobs;
            //     Caption = 'Fakturierte Kosten';
            //     Visible = true;
            //     ToolTip = 'Fakturierte Kosten';

            //     trigger OnDrillDown()
            //     var
            //     begin

            //     end;
            // }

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
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcBudgetCosts(Salesheader."No.",  SalesHeader."Document Type"::Order)
            until SalesHeader.Next() = 0;

        //Budgetkosten - Aufrag + Angebot zusammen!!!
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Quote);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcBudgetCosts(Salesheader."No.", SalesHeader."Document Type"::Quote)
            until SalesHeader.Next() = 0;

        //Verbrauch IST-Kosten
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Quote);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcVerbrauchCosts(Salesheader."No.", SalesHeader."Document Type"::Quote)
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


page 50151 "OnlyAngebotKostenFactBox"
{
    Caption = 'Kalkulation Angebot';
    PageType = CardPart;
    SourceTable = "Sales Header";

    layout
    {
        area(content)
        {
            field("No."; Rec."No.")
            {
                ApplicationArea = All;
                Caption = 'No.';
                ToolTip = 'Angebotsnummer';

                trigger OnDrillDown()
                begin
                  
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
                StyleExpr = AmpelStyle;
                ToolTip = 'DB%';

                trigger OnDrillDown()
                var
                begin

                end;
            }

            field(AmpelDB; AmpelIndikator)
            {
                ApplicationArea = All;
                Caption = 'Ampel DB%';
                StyleExpr = AmpelStyle;
                ToolTip = 'Ampelindikator: Rot = DB% unter AALF_PNOK, Gelb = DB% zwischen AALF_PNOK und AALF_POK, Grün = DB% >= AALF_POK.';
            }

        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CalcCosts();
        GetDimensionValues();
        SetAmpelStyle();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin

        AALFBudget := 0;
        AALFVerbrauch := 0;
        AALFFakturiert := 0;
        AALFLFEK := 0;
        DimPNOK := 0;
        DimPOK := 0;
        AmpelStyle := '';
        AmpelIndikator := '';

        exit(Rec.Find(Which));
    end;

    trigger OnOpenPage()
    begin

        CalcCosts();
        GetDimensionValues();
        SetAmpelStyle();
    end;

    var

        AALFBudget: decimal;
        AALFVerbrauch: Decimal;
        AALFFakturiert: Decimal;
        AALFLFEK: Decimal;
        DimPNOK: Decimal;
        DimPOK: Decimal;
        AmpelStyle: Text;
        AmpelIndikator: Text;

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

    local procedure GetDimensionValues()
    var
        DimSetEntry: Record "Dimension Set Entry";
        TempDec: Decimal;
    begin
        DimPNOK := 0;
        DimPOK := 0;

        if DimSetEntry.Get(Rec."Dimension Set ID", 'AALF_PNOK') then
            if Evaluate(TempDec, DimSetEntry."Dimension Value Code") then
                DimPNOK := TempDec;

        if DimSetEntry.Get(Rec."Dimension Set ID", 'AALF_POK') then
            if Evaluate(TempDec, DimSetEntry."Dimension Value Code") then
                DimPOK := TempDec;
    end;

    local procedure SetAmpelStyle()
    var
        DBProz: Decimal;
    begin
        DBProz := CalcDB();
        if DBProz < DimPNOK then begin
            AmpelStyle := 'Unfavorable';
            AmpelIndikator := '🔴👎';
        end else if DBProz < DimPOK then begin
            AmpelStyle := 'Ambiguous';
            AmpelIndikator := '🟡⚠️';
        end else begin
            AmpelStyle := 'Favorable';
            AmpelIndikator := '🟢👍';
        end;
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
        SalesHeader.SetRange("No.", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Quote);

        if SalesHeader.FindSet() then
            repeat
                CalcBudgetCosts(Salesheader."No.", SalesHeader."Document Type"::Quote)
            until SalesHeader.Next() = 0;

        //Verbrauch IST-Kosten
        SalesHeader.Reset();
        SalesHeader.SetRange("No.", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Quote);

        if SalesHeader.FindSet() then
            repeat
                CalcVerbrauchCosts(Salesheader."No.", SalesHeader."Document Type"::Quote)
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
      
}


//Hier die Events

codeunit 50104 AALFSalesQuotaToOrder 
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", 'OnBeforeDeleteSalesQuote', '', false, false)]
    local procedure OnBeforeDeleteSalesQuote(var IsHandled: Boolean);
     var SalesSetup: Record "Sales & Receivables Setup";
    begin
         if SalesSetup.Get() then
            if SalesSetup."Disable Delete Quote Convert" then
                //Result := false;
                IsHandled := true;
    end;
}

codeunit 50105 AALFSalesQuotaToInvioce
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Invoice", 'OnBeforeDeletionOfQuote', '', false, false)]
    local procedure OnBeforeDeletionOfQuote(var IsHandled: Boolean);
     var SalesSetup: Record "Sales & Receivables Setup";
    begin
       if SalesSetup.Get() then
            if SalesSetup."Disable Delete Quote Convert" then
                //Result := false;
                IsHandled := true;
    end;
}

Page 50106 TexteFactBox
{

    Caption = 'Kopf/Fusstext/Bemerkung 1-3';
    DeleteAllowed = true;
    InsertAllowed = true;
    LinksAllowed = true;
    PageType = CardPart;
    SourceTable = "Sales Header";

    layout
    {
        area(content)
        {
            field(Kopftext; rec.AALFKopftext)
            {
                ApplicationArea = All;
                Importance = Additional;
                MultiLine = true;
                //Caption = 'Kopftext';
                ShowCaption = false;
            }
           field(Fusstext; rec.AALFFusstext)
            {
                ApplicationArea = All;
                Importance = Additional;
                MultiLine = true;
                ShowCaption = false;
            }
           field(Bemerkung; rec.AALFBemerkung)
            {
                ApplicationArea = All;
                Importance = Additional;
                MultiLine = true;
                ShowCaption = false;
            }
           field(TFeld1; rec.AALFTfeld1)
            {
                ApplicationArea = All;
                Importance = Additional;
                MultiLine = true;
                ShowCaption = false;
            }
           field(Tfeld2; rec.AALFTfeld2)
            {
                ApplicationArea = All;
                Importance = Additional;
                MultiLine = true;
                ShowCaption = false;
            }
        }
    }



}