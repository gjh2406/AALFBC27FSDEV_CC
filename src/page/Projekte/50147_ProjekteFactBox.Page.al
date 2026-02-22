/// <summary>
/// Page SalesLFFAFactBox (ID 50120).
/// </summary>
page 50147 ProjekteFactBox
{
    caption = 'Projekte Angebot/Aufträge/Rechnungen';
    PageType = CardPart;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";

    layout
    {
        area(Content)
        {
            field("Kunde"; rec."Sell-to Customer No.")
            {
                ApplicationArea = All;
                Caption = 'K-Nr.';
            }
            field("Projekt"; rec.AALFProjektNr)
            {
                ApplicationArea = All;
                Caption = 'No.';
            }

            cuegroup("Anzahl Angebote/Aufräge")
            {
                // Caption = 'Anzahl LF FA';
                ShowCaption = false;
                field("Anzahl AN"; rec."Anzahl ProjektAngebote")
                {
                    caption = 'Angebote';
                    ApplicationArea = All;
                    //DrillDownPageID = "AALFNGSalesQuoteSub";
                    DrillDownPageID = "AALFNGSalesQuotePageList";
                }
                field("Anzahl AF"; rec."Anzahl ProjektAufträge")
                {

                    caption = 'Aufträge';
                    ApplicationArea = All;
                    //DrillDownPageID = "AALFNGSalesOrderSub";
                    DrillDownPageID = "AALFNGSalesOrderPageList";
                }
                field("Anzahl LFL"; rec."Anzahl ProjekeLFLeistung")
                {

                    caption = 'LF-Leistungen';
                    ApplicationArea = All;
                    //DrillDownPageID = "AALFNGSalesLFLeistungSub";
                    DrillDownPageID = "AALFSaleLFLeistungPageList";
                }
                field("Anzahl FA"; rec."Anzahl ProjekeRechnungen")
                {
                    caption = 'Rechnungen';
                    ApplicationArea = All;
                    //DrillDownPageID = "AALFNGSalesInvoiceSub";
                    DrillDownPageID = "AALFSalesInvoicePageList";
                }
            }

        }
    }

}

page 50140 "ProjektePreiseFactBox"
{
    Caption = 'Projekt Preise';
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
#if not CLEAN25
            // field(NoOfResourcePrices; NoOfResourcePrices)
            // {
            //     ApplicationArea = Jobs;
            //     Caption = 'Resource';
            //     Visible = not ExtendedPriceEnabled;
            //     ToolTip = 'Specifies prices for the resource.';
            //     ObsoleteState = Pending;
            //     ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
            //     ObsoleteTag = '16.0';

            //     trigger OnDrillDown()
            //     var
            //         JobResPrice: Record "Job Resource Price";
            //     begin
            //         JobResPrice.SetRange("Job No.", Rec."No.");

            //         PAGE.Run(PAGE::"Job Resource Prices", JobResPrice);
            //     end;
            // }
            field(NoOfItemPrices; NoOfItemPrices)
            {
                ApplicationArea = Jobs;
                Caption = 'Artikel';
                Visible = not ExtendedPriceEnabled;
                ToolTip = 'Projekt-Artikelpreise (V16)';
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                ObsoleteTag = '16.0';

                trigger OnDrillDown()
                var
                    JobItPrice: Record "Job Item Price";
                begin
                    JobItPrice.SetRange("Job No.", Rec."No.");

                    PAGE.Run(PAGE::"Job Item Prices", JobItPrice);
                end;
            }
            // field(NoOfAccountPrices; NoOfAccountPrices)
            // {
            //     ApplicationArea = Jobs;
            //     Caption = 'G/L Account';
            //     Visible = not ExtendedPriceEnabled;
            //     ToolTip = 'Specifies the sum of values in the Project G/L Account Prices window.';
            //     ObsoleteState = Pending;
            //     ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
            //     ObsoleteTag = '16.0';

            //     trigger OnDrillDown()
            //     var
            //         JobAccPrice: Record "Job G/L Account Price";
            //     begin
            //         JobAccPrice.SetRange("Job No.", Rec."No.");

            //         PAGE.Run(PAGE::"Job G/L Account Prices", JobAccPrice);
            //     end;
            // }
#endif
            // field(NoOfResPrices; NoOfResourcePrices)
            // {
            //     ApplicationArea = Jobs;
            //     Caption = 'Resource';
            //     Visible = ExtendedPriceEnabled;
            //     ToolTip = 'Specifies prices for the resource.';

            //     trigger OnDrillDown()
            //     begin
            //         Rec.ShowPriceListLines("Price Type"::Sale, "Price Asset Type"::Resource, "Price Amount Type"::Any);
            //     end;
            // }
            field(NoOfItemsPrices; NoOfItemPrices)
            {
                ApplicationArea = Jobs;
                Caption = 'Artikel';
                Visible = ExtendedPriceEnabled;
                ToolTip = 'Projekt-Artikelpreise';

                trigger OnDrillDown()
                begin
                    Rec.ShowPriceListLines("Price Type"::Sale, "Price Asset Type"::Item, "Price Amount Type"::Any);
                end;
            }
            // field(NoOfAccPrices; NoOfAccountPrices)
            // {
            //     ApplicationArea = Jobs;
            //     Caption = 'G/L Account';
            //     Visible = ExtendedPriceEnabled;
            //     ToolTip = 'Specifies the sum of values in the Project G/L Account Prices window.';

            //     trigger OnDrillDown()
            //     begin
            //         Rec.ShowPriceListLines("Price Type"::Sale, "Price Asset Type"::"G/L Account", "Price Amount Type"::Any);
            //     end;
            // }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CalcNoOfRecords();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        NoOfResourcePrices := 0;
        NoOfItemPrices := 0;
        NoOfAccountPrices := 0;

        exit(Rec.Find(Which));
    end;

    trigger OnOpenPage()
    begin
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
        CalcNoOfRecords();
    end;

    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        NoOfResourcePrices: Integer;
        NoOfItemPrices: Integer;
        NoOfAccountPrices: Integer;
        ExtendedPriceEnabled: Boolean;

    local procedure ShowDetails()
    begin
        PAGE.Run(PAGE::"Job Card", Rec);
    end;

    local procedure CalcNoOfRecords(): Boolean;
    var
        PriceListLine: Record "Price List Line";
    begin
#if not CLEAN25
        if CalcOldNoOfRecords() then
            exit;
#endif
        PriceListLine.SetRange(Status, "Price Status"::Active);
        PriceListLine.SetRange("Source Type", "Price Source Type"::Job);
        PriceListLine.SetRange("Source No.", Rec."No.");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Resource);
        NoOfResourcePrices := PriceListLine.Count();

        PriceListLine.SetRange("Asset Type", "Price Asset Type"::Item);
        NoOfItemPrices := PriceListLine.Count();

        PriceListLine.SetRange("Asset Type", "Price Asset Type"::"G/L Account");
        NoOfAccountPrices := PriceListLine.Count();
    end;

#if not CLEAN25
    local procedure CalcOldNoOfRecords(): Boolean;
    var
        JobResourcePrice: Record "Job Resource Price";
        JobItemPrice: Record "Job Item Price";
        JobAccountPrice: Record "Job G/L Account Price";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            exit(false);

        JobResourcePrice.Reset();
        JobResourcePrice.SetRange("Job No.", Rec."No.");
        NoOfResourcePrices := JobResourcePrice.Count();

        JobItemPrice.Reset();
        JobItemPrice.SetRange("Job No.", Rec."No.");
        NoOfItemPrices := JobItemPrice.Count();

        JobAccountPrice.Reset();
        JobAccountPrice.SetRange("Job No.", Rec."No.");
        NoOfAccountPrices := JobAccountPrice.Count();
        exit(true);
    end;
#endif
}

page 50143 "ProjekteKostenFactBox"
{
    Caption = 'Projekt Kalkulation';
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
                ToolTip = 'SUMME der freigebenen Angebots und Auftragskosten VK-Preise';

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
                ToolTip = 'SUMME der freigebenen Angebots und Auftragskosten EK-Preise';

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
                ToolTip = 'SUMME der freigegebenen LF-Leistungs EK-Preise';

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
                ToolTip = 'Absolutwert von Summe VK-Kosten minus EK-Kosten LF';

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
                ToolTip = '%-Wert des Absolutwert von Summe VK-Kosten minus EK-Kosten LF durch VK-Kosten';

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
                ToolTip = '%-Wert des Absolutwert von Summe VK-Kosten minus EK-Kosten LF durch EK-Kosten';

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
                ToolTip = 'Absolutwert von Summe VK-Kosten minus EK-Kosten VK';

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

            field(AALFDBPROZ; CalcDB())
            {
                ApplicationArea = Jobs;
                Caption = 'DB%';
                Visible = true;
                ToolTip = '%-Wert Absolutwert von Summe VK-Kosten minus EK-Kosten VK durch VK-Kosten';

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
        //CalcNoOfCosts();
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
        //ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
        //CalcNoOfCosts();
        CalcCosts();
    end;

    var

        AALFBudget: decimal;
        AALFVerbrauch: Decimal;
        AALFFakturiert: Decimal;
        AALFLFEK: Decimal;
    //ExtendedPriceEnabled: Boolean;


    local Procedure CalcDBFakt(): Decimal;
    begin
        if AALFFakturiert <> 0 then
            exit(((AALFFakturiert - AALFVerbrauch) / AALFFakturiert) * 100)
        else
            exit(0);
    end;

    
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
        PAGE.Run(PAGE::"Job Card", Rec);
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

        //Verbrauch IST-Kosten Angebot + Auftrag zusammen!!!
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcVerbrauchCosts(Salesheader."No.", SalesHeader."Document Type"::Order)
            until SalesHeader.Next() = 0;

        //Verbrauch IST-Kosten Angebot + Auftrag zusammen!!!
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
        //SalesLine.SetRange("Document Type", SalesLine."Document Type"::LFLeistung);
        SalesLine.SetRange("Document Type", DOCTYPE);
        //SalesLine.SetAutoCalcFields("Amount");

        if SalesLine.FindSet() then
            repeat
                AALFVerbrauch += (SalesLine."Unit Cost" * SalesLine.Quantity);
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
        //SalesLine.SetRange("Document Type", SalesLine."Document Type"::Invoice);
        SalesLine.SetRange("Document Type", DOCTYPE);
        //SalesLine.SetAutoCalcFields("Amount");

        if SalesLine.FindSet() then
            repeat
                AALFFakturiert += SalesLine."Amount";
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
    
}



