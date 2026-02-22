pageextension 50143 AALFSalesInvioceLineExt extends "Sales Invoice Subform"
{

    layout
    {
        modify(Description)
        {
            StyleExpr = ALStyleSalesLine;
            // Style = StandardAccent; //Blue
            // Style = Ambiguous; //Yellow
            // Style = Attention; //Red + Italic
            // Style = AttentionAccent; //Blue + Italic
            // Style = StrongAccent; //Blue + Bold
        }

        modify(Quantity)
        {
            ShowMandatory = ALMandatoryStyle;
        }

        modify("Unit of Measure Code")
        {
            ShowMandatory = ALMandatoryStyle;
        }
        modify("Unit Price")
        {
            StyleExpr = ALStyleSalesLine;
            ShowMandatory = ALMandatoryStyle;
        }
        modify("Line Amount")
        {
            ShowMandatory = ALMandatoryStyle;
        }
    }

    actions
    {
        addafter(SelectMultiItems)
        {
            action("AALF-Projektpreise")
            {

                ApplicationArea = All;
                Image = NewSalesQuote;
                trigger OnAction()
                begin
                    CopyProjectPrices();
                end;
            }
            action("AALF-Kundenpreise")
            {

                ApplicationArea = All;
                Image = NewSalesQuote;
                trigger OnAction()
                begin
                    CopyCustomerPrices();
                end;
            }
            action("AALF-Leistungen")
            {

                ApplicationArea = All;
                Image = ItemInvoice;
                caption = 'AALF-Leistungen (Chrono)';
                trigger OnAction()
                begin
                    CopyItemLFLeistung();
                end;
            }
            action("AALF-Leistungen komprimiert")
            {

                ApplicationArea = All;
                Image = ItemInvoice;
                caption = 'AALF-Leistungen (Komprimiert)';
                trigger OnAction()
                begin
                    CopyItemLFLeistungKomprimiert();
                end;
            }
        }

    }
    var
        GetPrNr: Codeunit SetGetPrNr;
        GPNR: code[20];
        ALStyleSalesLine: Text;
        ALMandatoryStyle: Boolean;

    //     local procedure CopyProjectPrices()
    //     var
    //         ASH: record "Sales Header";
    //         _AALFProjektNR: Code[20];
    // #pragma warning disable AL0432
    //         ProjectPrice: Record "Job Item Price";
    // #pragma warning restore AL0432
    // #pragma warning disable AL0432
    //         ProjectPrices: Page "Job Item Prices";
    // #pragma warning restore AL0432
    //     begin

    //        // Wir holen uns die Projektnummer ...
    //         ASH."No." := rec."Document No.";
    //         ASH."Document Type" := rec."Document Type";
    //         if ASH.find('=') then begin 
    //             _AALFProjektNR:= ASH.AALFProjektNr;
    //         end else begin
    //             message('Keine Projekt gefunden');
    //            exit;
    //         end;

    //         ProjectPrice.Reset();
    //         ProjectPrice.SetFilter(ProjectPrice."Job No.", _AALFProjektNR);
    // #pragma warning disable AL0432
    //         if Page.RunModal(Page:: "Job Item Prices", ProjectPrice) = ACTION::LookupOK then begin
    // #pragma warning restore AL0432
    //             AALFProjektItemInsert(ProjectPrice."Item No.", ProjectPrice."Unit Price");
    //         end;
    //     end;

    local procedure CopyProjectPrices()
    var
        ASH: record "Sales Header";
        _AALFProjektNR: Code[20];
#pragma warning disable AL0432
        ProjectPrice: Record "Job Item Price";
#pragma warning restore AL0432
#pragma warning disable AL0432
        ProjectPrices: Page "Job Item Prices";
        AALFProjectPrices: Page "AALF Job Item Prices";
#pragma warning restore AL0432
        SelectionFilter: Text;
    begin

        // Wir holen uns die Projektnummer ...
        ASH."No." := rec."Document No.";
        ASH."Document Type" := rec."Document Type";
        if ASH.find('=') then begin
            _AALFProjektNR := ASH.AALFProjektNr;
        end else begin
            message('Keine Projekt gefunden');
            exit;
        end;

        ProjectPrice.Reset();
        ProjectPrice.SetFilter(ProjectPrice."Job No.", _AALFProjektNR);
        selectionfilter := AALFProjectPrices.SelectActiveItems(ProjectPrice);
        //message('Ausgewählt %1', selectionfilter);
        if SelectionFilter <> '' then
            AddJobItems(SelectionFilter, _AALFProjektNR);
        exit;

#pragma warning disable AL0432
        //if Page.RunModal(Page::"Job Item Prices", ProjectPrice) = ACTION::LookupOK then begin
#pragma warning restore AL0432
        //message('Ausgewählt %1', ProjectPrice."Item No.");
        //    AALFProjektItemInsert(ProjectPrice."Item No.", ProjectPrice."Unit Price");
        //end;

    end;

    procedure AddJobItems(SelectionFilter: Text; _AALFProjektNR: Code[20])
    var
#pragma warning disable AL0432
        JobItem: Record "Job Item Price";
    begin
        JobItem.SetRange("Job No.", _AALFProjektNR);
        JobItem.SetFilter("Item No.", SelectionFilter);
        if JobItem.FindSet() then
            repeat
                AALFProjektItemInsert(JobItem."Item No.", JobItem."Unit Price");
            until JobItem.Next() = 0;
    end;


    local procedure CopyCustomerPrices()
    var
        ASH: record "Sales Header";
#pragma warning disable AL0432
        SalesPrice: Record "Sales Price";
        SelectedSalesPrice: record "Sales Price";
#pragma warning disable AL0432
        SalesPrices: Page "Sales Prices";
#pragma warning restore AL0432
        SalesTypeFilter: Option Customer,"Customer Price Group","All Customers",Campaign,"None";
        CopyToCustomerNo: Code[20];
        SelectionFilter: Text;
    begin
        //ASH.setrange("Document Type", rec."Document Type");
        //ASH.Setrange("No.", rec."Document No.");
        ASH."No." := rec."Document No.";
        ASH."Document Type" := rec."Document Type";
        if ASH.find('=') then begin
            CopyToCustomerNo := ASH."Bill-to Customer No.";
        end else begin
            message('Keine Preise gefunden');
            exit;
        end;
        SalesPrice.Reset();
        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::Customer);
        SalesPrice.SetFilter("Sales Code", CopyToCustomerNo);
        selectionfilter := SalesPrices.SelectActiveItems(SalesPrice);

        if SelectionFilter <> '' then
            //message('Ausgewählt %1', selectionfilter);
            AddSalesItems(SelectionFilter, CopyToCustomerNo);
        exit;

        //SalesPrices.LookupMode(true);
        //SalesPrices.SetTableView(SalesPrice);
        //if SalesPrices.RunModal() = ACTION::LookupOK then begin
        //    SalesPrices.GetSelectionFilter(SelectedSalesPrice);
        //    message('Ausgewählt %1', SalesPrice);
        //    AALFProjektItemInsert(SelectedSalesPrice."Item No.", SelectedSalesPrice."Unit Price");
        //end;
#pragma warning disable AL0432
        //if page.RunModal(Page::"Sales Prices", SalesPrice) = ACTION::LookupOK then begin
#pragma warning restore AL0432
        // if SalesPrice.FindSet() then
        // repeat 
        //     message('Ausgewählt %1', SalesPrice."Item No.");
        // until SalesPrice.next = 0;
        //message('Ausgewählt %1', SalesPrice."Item No.");
        //AALFProjektItemInsert(SalesPrice."Item No.", SalesPrice."Unit Price");
        //end;
    end;

    procedure AddSalesItems(SelectionFilter: Text; CopyToCustomerNo: Code[20])
    var
#pragma warning disable AL0432
        SalesItem: Record "Sales Price";
    begin
        SalesItem.SetRange("Sales Code", CopyToCustomerNo);
        SalesItem.SetFilter("Item No.", SelectionFilter);
        if SalesItem.FindSet() then
            repeat
                AALFProjektItemInsert(SalesItem."Item No.", SalesItem."Unit Price");
            until SalesItem.Next() = 0;
    end;

    local procedure CopyItemLFLeistung()
    var
        ASH: record "Sales Header";
        ASL: record "Sales Line";
        ASP: page AALFSaleLFLeistungPageList;
        ASHLF: record "Sales Header";

        // SalesTypeFilter: Option Customer,"Customer Price Group","All Customers",Campaign,"None";
        _AALFProjektNR: Code[20];
    begin
        // Wir holen uns die Projektnummer ...
        ASH."No." := rec."Document No.";
        ASH."Document Type" := rec."Document Type";
        if ASH.find('=') then begin
            _AALFProjektNR := ASH.AALFProjektNr;
        end else begin
            message('Keine Projekt gefunden');
            exit;
        end;
        // Wir setzten den Filter für die Seitenanzeige
        ASH.Reset();
        ASH.SetRange("Document Type", ASH."Document Type"::LFLeistung);
        ASH.SetFilter(AALFProjektNr, '%1', _AALFProjektNR);

        ASP.LookupMode := true;
        ASP.SetTableView(ASH);
        ASP.SetRecord(ASH);

        if ASP.RunModal() = ACTION::LookupOK then begin
            //message('Ausgewählte LF-Leistungen %1 ', ASP.GetSelectionFilter());
            //Bei Chronologischer Überführung -> Zuerst Textzeile mit von LF = Nr von Datum
            //LF-Leistung von offen auf erledigt setzen.
            // Wir holen uns den Kopfsatz des LF, damit wir die Textzeile schreiben können (LFNR und Datum)
            // Wir können auch den Status dann auf "freigegeben" setzen.
            ASHLF.Reset();
            ASHLF.SetRange("Document Type", ASH."Document Type"::LFLeistung);
            ASHLF.Setfilter("No.", ASP.GetSelectionFilter());
            if ASHLF.FindSet() then
                repeat
                    //Wir legen eine Textzeile an mit der LFNR und dem Datum (chrono) 
                    AALFLFLeistungChronoInsert(ASHLF);
                    //Hier holen wir die Positionszeilen des LF
                    ASL.Reset();
                    ASL.SetRange("Document Type", ASH."Document Type"::LFLeistung);
                    ASL.Setfilter("Document No.", ASHLF."No.");
                    if ASL.FindSet() then
                        repeat
                            AALFLFLeistungItemInsert(ASL);
                        until ASL.Next() = 0;

                    // Wir setzen den Status auf freigegeben
                    ASHLF.Status := "Sales Document Status"::Released;
                    ASHLF.Modify(true);
                    CurrPage.Update(false);

                until ASHLF.next() = 0;

            // alter Teil
            //ASL.Setfilter("Document No.", ASP.GetSelectionFilter());
            //if ASL.FindSet() then
            //repeat
            //    AALFLFLeistungItemInsert(ASL);
            //until ASL.Next() = 0;

        end;

    end;

    local Procedure AALFLFLeistungChronoInsert(ASHLFVon: Record "Sales Header")
    var
        ASLNach: record "Sales Line";
        LineNo: integer;
    begin
        // Wir suchen nach den Zeilen im Dokument an denen wir hinzufügen wollen
        ASLNach.setrange("Document Type", rec."Document Type");
        ASLNach.Setrange("Document No.", rec."Document No.");
        if ASLNach.FindLast() then begin
            LineNo := ASLNach."Line No." + 10000
        end else begin
            LineNo := 10000;
        end;
        ASLNach.Reset();
        ASLNach.Init();
        ASLNach."Document Type" := Rec."Document Type";
        ASLNach."Document No." := Rec."Document No.";
        ASLNach."Line No." := LineNo;
        //ASLNach.Type := rec.type::Titel;
        ASLNach."No." := 'UEB';
        ASLNach.Description := 'LF-NR: ' + ASHLFVon."No." + ' von : ' + Format(ASHLFVon."Document Date", 0, '<Day>.<Month>.<Year>');
        ASLNach.Quantity := 0;
        //ASLNach."Unit of Measure Code" := 'STK';
        ASLNach."Unit Price" := 0;
        ASLNach."Line Amount" := 0;
        ASLNach."Gen. Prod. Posting Group" := 'HANDEL';
        ASLNach."VAT Prod. Posting Group" := 'MWST.20';
        ASLNach."Posting Group" := 'WEITERVERK';
        ASLNach."Gen. Bus. Posting Group" := 'INLAND';
        ASLNach."VAT Bus. Posting Group" := 'INLAND';
        ASLNach."VAT Identifier" := 'MWST.20';
        ASLNach."VAT Calculation Type" := "Tax Calculation Type"::"Normal VAT";

        ASLNach.Insert(true);
        ASLNach.Modify(true);
        CurrPage.Update(false);

    end;

    local Procedure AALFLFLeistungItemInsert(ASLVon: Record "Sales Line")
    var
        ASLNach: record "Sales Line";
        LineNo: integer;
    begin
        // Wir suchen nach den Zeilen im Dokument an denen wir hinzufügen wollen
        ASLNach.setrange("Document Type", rec."Document Type");
        ASLNach.Setrange("Document No.", rec."Document No.");
        if ASLNach.FindLast() then begin
            LineNo := ASLNach."Line No." + 10000
        end else begin
            LineNo := 10000;
        end;
        ASLNach.Reset();
        ASLNach.Init();
        ASLNach."Document Type" := Rec."Document Type";
        ASLNach."Document No." := Rec."Document No.";
        ASLNach."Line No." := LineNo;
        ASLNach.Type := ASLVon.Type;
        ASLNach."No." := ASLVon."No.";
        ASLNach.Type := ASLVon.Type;
        ASLNach.Description := ASLVon.Description;
        ASLNach."Unit of Measure" := ASLVon."Unit of Measure";
        //ASLNach.Quantity := ASLVon.Quantity;
        ASLNach.validate(Quantity, ASLVon.Quantity);
        ASLNach."Unit Price" := ASLVon."Unit Price";
        ASLNach."Unit Cost" := ASLVon."Unit Cost";
        ASLNach."VAT %" := ASLVon."VAT %";
        ASLNach."Line Discount %" := ASLVon."Line Discount %";
        ASLNach."Line Discount Amount" := ASLVon."Line Discount Amount";
        ASLNach.Amount := ASLVon.Amount;
        ASLNach."Amount Including VAT" := ASLVon."Amount Including VAT";
        ASLNach.Amount := ASLVon.Amount;
        ASLNach."Job No." := ASLVon."Job No.";
        ASLNach.Amount := ASLVon.Amount;
        ASLNach."Bill-to Customer No." := ASLVon."Bill-to Customer No.";
        ASLNach."Gen. Bus. Posting Group" := ASLVon."Gen. Bus. Posting Group";
        ASLNach."Gen. Prod. Posting Group" := ASLVon."Gen. Prod. Posting Group";
        ASLNach."VAT Calculation Type" := ASLVon."VAT Calculation Type";
        ASLNach."VAT Bus. Posting Group" := ASLVon."VAT Bus. Posting Group";
        ASLNach."VAT Prod. Posting Group" := ASLVon."VAT Prod. Posting Group";
        ASLNach."VAT Base Amount" := ASLVon."VAT Base Amount";
        ASLNach."Line Amount" := ASLVon."Line Amount";
        ASLNach."VAT Identifier" := ASLVon."VAT Identifier";
        ASLNach."Job Task No." := '300';  // Bei Rechnung 
        ASLNach."Unit of Measure Code" := ASLVon."Unit of Measure Code";
        ASLNach."Item Category Code" := ASLVon."Item Category Code";
        ASLNach."Price Calculation Method" := ASLVon."Price Calculation Method";
        ASLNach."Sell-to Customer No." := ASLVon."Sell-to Customer No.";
        ASLNach."Posting Group" := ASLVon."Posting Group";
        ASLNach."Shipment Date" := ASLVon."Shipment Date";
        ASLNach."Quantity Invoiced" := ASLVon."Quantity Invoiced";
        ASLNach."Quantity Shipped" := ASLVon."Quantity Shipped";
        ASLNach."Outstanding Quantity" := ASLVon."Outstanding Quantity";

        ASLNach."Outstanding Qty. (Base)" := ASLVon."Outstanding Qty. (Base)";
        ASLNach."Qty. Invoiced (Base)" := ASLVon."Qty. to Invoice (Base)";
        ASLNach."Qty. Shipped (Base)" := ASLVon."Qty. Shipped (Base)";


        ASLNach.Insert(true);
        //ASL.Validate(Type, ASL.Type::Item);
        //ASL.Validate("No.", ALFItemNo);
        //ASL."Unit Price" := ALFUnitPrice;
        //ASL.Validate(Quantity, 1);  

        ASLNach.Modify(true);
        CurrPage.Update(false);

    end;

    local procedure CopyItemLFLeistungKomprimiert()
    var
        ASH: record "Sales Header";
        ASL: record "Sales Line";
        ASP: page AALFSaleLFLeistungPageList;

        // SalesTypeFilter: Option Customer,"Customer Price Group","All Customers",Campaign,"None";
        _AALFProjektNR: Code[20];
    begin
        // Wir holen uns die Projektnummer ...
        ASH."No." := rec."Document No.";
        ASH."Document Type" := rec."Document Type";
        if ASH.find('=') then begin
            _AALFProjektNR := ASH.AALFProjektNr;
        end else begin
            message('Keine Projekt gefunden');
            exit;
        end;
        // Wir setzten den Filter für die Seitenanzeige
        ASH.Reset();
        ASH.SetRange("Document Type", ASH."Document Type"::LFLeistung);
        ASH.SetFilter(AALFProjektNr, '%1', _AALFProjektNR);

        ASP.LookupMode := true;
        ASP.SetTableView(ASH);
        ASP.SetRecord(ASH);

        if ASP.RunModal() = ACTION::LookupOK then begin
            //message('Ausgewählte LF-Leistungen %1 ', ASP.GetSelectionFilter());
            ASL.Reset();
            ASL.SetRange("Document Type", ASH."Document Type"::LFLeistung);
            ASL.Setfilter("Document No.", ASP.GetSelectionFilter());
            if ASL.FindSet() then
                repeat
                    AALFLFLeistungItemInsertKomprimiert(ASL);
                until ASL.Next() = 0;

        end;

    end;

    local Procedure AALFLFLeistungItemInsertKomprimiert(ASLVon: Record "Sales Line")
    var
        ASLNach: record "Sales Line";
        LineNo: integer;
    begin
        // Wir suchen nach den Zeilen im Dokument an denen wir hinzufügen wollen
        ASLNach.Reset();
        //ASLNach.Init();
        ASLNach.setrange("Document Type", rec."Document Type");
        ASLNach.Setrange("Document No.", rec."Document No.");
        ASLNach.SetFilter("No.", ASLVon."No.");
        //ASLNach."Document Type" := rec."Document Type";
        //ASLNach."Document No." := rec."Document No.";
        //ASLNach.Type := ASLVon.Type;
        //ASLNach."No." := ASLVon."No.";
        if ASLNach.FindSet() then begin
            repeat
                // Zeile gefunden - wir addieren nur die Mengen und Beträge
                //ASLNach.Quantity += ASLVon.Quantity;
                ASLNach.validate(Quantity, ASLNach.Quantity + ASLVon.Quantity);
                //ASLNach."Line Amount" += ASLVon."Line Amount";
                ASLNach.Modify(true);
                CurrPage.Update(false);
            until ASLNach.Next() = 0;
            //CurrPage.Update(false);
            // Zeile gefunden - wir addieren nur die Mengen und Beträge
            //ASLNach.Quantity += ASLVon.Quantity;
            //ASLNach."Line Amount" += ASLVon."Line Amount";
            //ASLNach.Modify(true);
            //CurrPage.Update(false);
        end else begin
            // Neue Zeile anlegen
            ASLNach.Reset();
            ASLNach.setrange("Document Type", rec."Document Type");
            ASLNach.Setrange("Document No.", rec."Document No.");
            if ASLNach.FindLast() then begin
                LineNo := ASLNach."Line No." + 10000
            end else begin
                LineNo := 10000;
            end;
            ASLNach.Reset();
            ASLNach.Init();
            ASLNach."Document Type" := Rec."Document Type";
            ASLNach."Document No." := Rec."Document No.";
            ASLNach."Line No." := LineNo;
            ASLNach.Type := ASLVon.Type;
            ASLNach."No." := ASLVon."No.";
            ASLNach.Type := ASLVon.Type;
            ASLNach.Description := ASLVon.Description;
            ASLNach."Unit of Measure" := ASLVon."Unit of Measure";
            //ASLNach.Quantity := ASLVon.Quantity;
            ASLNach.validate(Quantity, ASLVon.Quantity);
            ASLNach."Unit Price" := ASLVon."Unit Price";
            ASLNach."Unit Cost" := ASLVon."Unit Cost";
            ASLNach."VAT %" := ASLVon."VAT %";
            ASLNach."Line Discount %" := ASLVon."Line Discount %";
            ASLNach."Line Discount Amount" := ASLVon."Line Discount Amount";
            ASLNach.Amount := ASLVon.Amount;
            ASLNach."Amount Including VAT" := ASLVon."Amount Including VAT";
            ASLNach.Amount := ASLVon.Amount;
            ASLNach."Job No." := ASLVon."Job No.";
            ASLNach.Amount := ASLVon.Amount;
            ASLNach."Bill-to Customer No." := ASLVon."Bill-to Customer No.";
            ASLNach."Gen. Bus. Posting Group" := ASLVon."Gen. Bus. Posting Group";
            ASLNach."Gen. Prod. Posting Group" := ASLVon."Gen. Prod. Posting Group";
            ASLNach."VAT Calculation Type" := ASLVon."VAT Calculation Type";
            ASLNach."VAT Bus. Posting Group" := ASLVon."VAT Bus. Posting Group";
            ASLNach."VAT Prod. Posting Group" := ASLVon."VAT Prod. Posting Group";
            ASLNach."VAT Base Amount" := ASLVon."VAT Base Amount";
            ASLNach."Line Amount" := ASLVon."Line Amount";
            ASLNach."VAT Identifier" := ASLVon."VAT Identifier";
            ASLNach."Job Task No." := '300';  // Bei Rechnung 
            ASLNach."Unit of Measure Code" := ASLVon."Unit of Measure Code";
            ASLNach."Item Category Code" := ASLVon."Item Category Code";
            ASLNach."Price Calculation Method" := ASLVon."Price Calculation Method";
            ASLNach."Sell-to Customer No." := ASLVon."Sell-to Customer No.";
            ASLNach."Posting Group" := ASLVon."Posting Group";
            ASLNach."Shipment Date" := ASLVon."Shipment Date";
            ASLNach."Quantity Invoiced" := ASLVon."Quantity Invoiced";
            ASLNach."Quantity Shipped" := ASLVon."Quantity Shipped";
            ASLNach."Outstanding Quantity" := ASLVon."Outstanding Quantity";
            ASLNach."Outstanding Qty. (Base)" := ASLVon."Outstanding Qty. (Base)";
            ASLNach."Qty. Invoiced (Base)" := ASLVon."Qty. to Invoice (Base)";
            ASLNach."Qty. Shipped (Base)" := ASLVon."Qty. Shipped (Base)";
            ASLNach.Insert(true);
            ASLNach.Modify(true);
            CurrPage.Update(false);
        end;

    end;


    local procedure AALFProjektItemInsert(ALFItemNo: code[20]; ALFUnitPrice: Decimal)
    var
        ASL: record "Sales Line";
        LineNo: integer;
    begin
        ASL.setrange("Document Type", rec."Document Type");
        ASL.Setrange("Document No.", rec."Document No.");
        if ASL.FindLast() then begin
            LineNo := ASL."Line No." + 10000
        end else begin
            LineNo := 10000;
        end;
        ASL.Reset();
        ASL.Init();
        ASL."Document Type" := Rec."Document Type";
        ASL."Document No." := Rec."Document No.";
        ASL."Line No." := LineNo;
        ASL.Insert(true);
        ASL.Validate(Type, ASL.Type::Item);
        ASL.Validate("No.", ALFItemNo);
        ASL."Unit Price" := ALFUnitPrice;
        ASL.Validate(Quantity, 1);
        ASL.Modify(true);
        CurrPage.Update(false);

    end;

    local procedure AALFSetStyleLine()
    var

    begin

        // case rec.Type of
        //     rec.Type::Item:
        //         ALFSetStypeStandard();
        //     // ALStyleSalesLine := 'Standard'
        //     // ALMandatoryStyle := true;

        //     rec.Type::Titel:
        //         ALFSetStyleStrong();
        //     // ALStyleSalesLine := 'Strong';

        //     rec.Type::ZWSumme:
        //         ALFSetStyleAttention();
        //     //ALFCalcZWSumme();
        //     // ALStyleSalesLine := 'Attention';

        //     rec.Type::SItem:
        //         ALFSetStyleSItem();
        // // ALStyleSalesLine := 'Attention';
        //     else
        //     ALFSetStypeStandard();

        // end;

        case rec."No." of
            'UEB':
                ALFSetStyleStrong();
            // ALStyleSalesLine := 'Strong';

            'ZWS':
                ALFSetStyleAttention();
            //ALFCalcZWSumme();
            // ALStyleSalesLine := 'Attention';

            'ART':
                ALFSetStyleSItem();
            // ALStyleSalesLine := 'Attention';
            else
            ALFSetStypeStandard();
        end;

    end;

    procedure ALFCalcZWSumme()
    var
        ZWSUM: Decimal;
        SL: Record "Sales Line";
    begin
        ZWSUM := 0;
        SL.Init();
        SL.SetRange("Document No.", rec."Document No.");
        SL.setRange("Document Type", rec."Document Type");

        if SL.FindFirst() then
            repeat
                //if SL.Type = rec.Type::ZWSumme then begin
                if SL."No." = 'ZWS' then begin
                    SL."Unit Price" := ZWSUM;
                    SL.Modify(true);
                    ZWSUM := 0;
                end
                else begin
                    ZWSUM += SL."Line Amount";
                end;

            until SL.next() = 0;

    end;

    procedure ALFSetStypeStandard()
    begin
        ALStyleSalesLine := 'Standard';
        ALMandatoryStyle := true;
    end;

    procedure ALFSetStyleStrong()
    begin
        ALStyleSalesLine := 'Strong';
        ALMandatoryStyle := false;
    end;

    procedure ALFSetStyleAttention()
    begin
        ALStyleSalesLine := 'Attention';
        ALMandatoryStyle := false;
        ALFCalcZWSumme();
    end;

    procedure ALFSetStyleSItem()
    begin
        ALStyleSalesLine := 'Favorable';
        ALMandatoryStyle := false;
    end;

    trigger OnAfterGetRecord()
    begin
        AALFSetStyleLine();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        AALFSetStyleLine();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //AALFSetFields_xrec();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // Wir setzten die Projektnummer
        AALFUpdProjektNrJobTaskModifiedDate();
        ALFCalcZWSumme();
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        ALFCalcZWSumme();
    end;

    procedure AALFUpdProjektNrJobTaskModifiedDate()
    var
        ASH: record "Sales Header";
        APH: record Job;
    begin
        // Wir setzten die Projektnummer
        ASH."No." := rec."Document No.";
        ASH."Document Type" := rec."Document Type";
        if ASH.find('=') then begin
            rec."Job No." := ASH.AALFProjektNr;
            rec."Job Task No." := '300'; // ist fix immer die Nummer 100 für Budget (AN, AB), 200 für Verbrauch (LF), 300 für Faktura (FA) 
                                         // Bei Änderung setzten wir auch das Änderungsdatum im Projekt  
            APH."No." := ASH.AALFProjektNr;
            if APH.find('=') then begin
                APH.AALFLastDateModified := Today();
                APH.Modify(true);
            end else begin
                // kein Projekt gefunden.
            end;

        end else begin
            rec."Job No." := '';
            //message('Keinen Kopf gefunden');
            //exit;
        end;
        // und hier noch wenn wenn es ein Freitext artikel ist ...
        if rec.type = rec.type::SItem then begin
            ASH."No." := rec."Document No.";
            ASH."Document Type" := rec."Document Type";
            if ASH.find('=') then begin
                rec."Bill-to Customer No." := ASH."Bill-to Customer No.";
                rec."Sell-to Customer No." := ASH."Bill-to Customer No.";
            end else begin
                //message('Keine Preise gefunden');
                //exit;
            end;
        end;
    end;

    procedure AALFSetFields_xrec()
    begin
        case rec.Type of
            rec.Type::Titel:
                begin
                    ALFUpdLineNoRec('UEB');
                end;

            rec.Type::ZWSumme:
                begin
                    ALFUpdLineNoRec('ZWS');
                end;

            rec.Type::SItem:
                begin
                    ALFUpdLineNoRec('ART');
                end;

        end;
    end;


    procedure ALFUpdLineNoRec(vNO: Text)
    begin
        case rec.Type of
            rec.Type::Titel:
                begin
                    rec.validate(Type, rec.type::Titel);
                end;
            rec.Type::ZWSumme:
                begin
                    rec.validate(Type, rec.type::ZWSumme);
                end;
            rec.Type::SItem:
                begin
                    rec.validate(Type, rec.type::SItem);
                end;
        end;
        rec.validate("No.", vNO);
        CurrPage.update(false);
    end;

}