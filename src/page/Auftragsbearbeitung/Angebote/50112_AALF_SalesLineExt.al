// =============================================================================
// ALTERNATIVPOSITIONEN FÜR VERKAUFSANGEBOT
// =============================================================================
// Konzept:
//   - Neue "No." = 'ALT' markiert den Beginn eines Alternativblocks
//   - Neue "No." = 'ALTEND' markiert das Ende eines Alternativblocks (optional)
//   - Alle Sales Lines zwischen 'ALT' und 'ALTEND' (oder nächster Hauptposition)
//     die AALFIsAlternativeLine() = true zurückgeben, werden von der
//     Gesamtsumme ausgeschlossen (Line Amount = 0 gesetzt beim Modify)
//   - Visueller Style: 'AttentionAccent' (Blau + Kursiv)
//   - Im Report: Eigene RDLC-Sektion (siehe Hinweise unten)
// =============================================================================
// Autor: GJH - 21.02.2026
//
pageextension 50112 AALFSalesQuotaLine extends "Sales Quote Subform"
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
            trigger OnAfterValidate()
            begin
                // Quantity ist fertig berechnet -> Seite sofort refreshen
                ALFCalcZWSumme(true);
            end;
            
        }

        modify("Unit of Measure Code")
        {
            ShowMandatory = ALMandatoryStyle;
        }
        modify("Unit Price")
        {
            StyleExpr = ALStyleSalesLine;
            ShowMandatory = ALMandatoryStyle;
            trigger OnAfterValidate()
            begin
                // Kein CurrPage.Update hier - würde laufende Eingabe zurücksetzen
                ALFCalcZWSumme(false);
            end;
        }
        modify("Line Discount %")
        {
            trigger OnAfterValidate()
            begin
                // Kein CurrPage.Update hier - würde laufende Eingabe zurücksetzen
                ALFCalcZWSumme(false);
            end;
        }
        modify("Line Amount")
        {
            StyleExpr = ALStyleSalesLine;
            ShowMandatory = ALMandatoryStyle;
        }
    // Zusätzliche Spalte: Kennzeichnung ob Alternativposition
        addafter("Line Amount")
        {
            field("AALF IsAlternativ"; Rec.AALFIsAlternativPos)
            {
                ApplicationArea = All;
                Caption = 'Alternativ';
                ToolTip = 'Kennzeichnet diese Zeile als Alternativposition (wird nicht in Gesamtsumme gerechnet).';
                Editable = true;
                trigger OnValidate()
                begin
                    AALFApplyAlternativChange();
                    //AALFSetStyleLine();
                    //CurrPage.Update(false);
                end;
            }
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

        }
    
        addbefore("Co&mments")
        {

            action("AALF-ZeileRauf")
            {
                ApplicationArea = All;
                Caption = 'Zeile rauf';
                Image = MoveUp;
                trigger OnAction()
                begin
                    AALFMoveLineUp();
                end;
            }
            action("AALF-ZeileRunter")
            {
                ApplicationArea = All;
                Caption = 'Zeile runter';
                Image = MoveDown;
                trigger OnAction()
                begin
                    AALFMoveLineDown();
                end;
            }

            // ---------------------------------------------------------------
            // NEU: Alternativposition einfügen
            // ---------------------------------------------------------------
            // action("AALF-AlternativPos")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Alternativposition einfügen';
            //     ToolTip = 'Fügt einen Artikel als Alternativposition ein. Diese Position wird nicht in der Gesamtsumme berücksichtigt.';
            //     Image = ItemSubstitution;
            //     trigger OnAction()
            //     begin
            //         AALFInsertAlternativPosition();
            //     end;
            // }

            action("AALF-AlternativToggle")
            {
                ApplicationArea = All;
                Caption = 'Als Alternativposition markieren/entfernen';
                ToolTip = 'Markiert die aktuelle Zeile als Alternativposition oder hebt die Markierung auf.';
                Image = ToggleBreakpoint;
                trigger OnAction()
                begin
                    Rec.AALFIsAlternativPos := not Rec.AALFIsAlternativPos;
                    AALFApplyAlternativChange();
                    //AALFToggleAlternativPosition();
                end;
            }

            action("AALF-Bemerkung")
            {
                ApplicationArea = All;
                Caption = 'Be&merkung-Zeile';
                Image = ViewComments;
                ToolTip = 'Zeigt Bemerkungen der ausgewählten Zeile.';

                trigger OnAction()
                begin
                    Rec.AALFShowTextFeldZeile();
                end;
            }

            
        }

    }
    var
        GetPrNr: Codeunit SetGetPrNr;
        GPNR: code[20];
        ALStyleSalesLine: Text;
        ALMandatoryStyle: Boolean;

    trigger OnOpenPage()
    begin

    end;

    // =========================================================================
    // NEU: Alternativposition einfügen
    // Fügt nach der aktuellen Zeile eine neue Zeile ein und markiert sie als
    // Alternativposition. Der Benutzer kann dann den Artikel ausfüllen.
    // =========================================================================
    // local procedure AALFInsertAlternativPosition()
    // var
    //     NewSL: Record "Sales Line";
    //     LineNo: Integer;
    // begin
    //     // Neue Zeile nach aktueller Zeile einfügen
    //     LineNo := AALFGetNewLineNoAfterCurrent();

    //     NewSL.Init();
    //     NewSL."Document Type" := Rec."Document Type";
    //     NewSL."Document No." := Rec."Document No.";
    //     NewSL."Line No." := LineNo;
    //     NewSL.AALFIsAlternativPos := true;
    //     NewSL.Insert(true);
    //     NewSL.Validate(Type, NewSL.Type::Item);
    //     NewSL.Modify(true);

    //     CurrPage.Update(false);
    //     Message('Alternativposition eingefügt. Bitte Artikel auswählen.');
    // end;

    // =========================================================================
    // NEU: Aktuelle Zeile als Alternativposition markieren/entfernen
    // =========================================================================
    // local procedure AALFToggleAlternativPosition()
    // begin
    //     Rec.AALFIsAlternativPos := not Rec.AALFIsAlternativPos;
    //     Rec.Modify(true);
        
    //     // Wenn als Alternativposition markiert: Line Amount auf 0 setzen
    //     if Rec.AALFIsAlternativPos then begin
    //         Rec."Line Amount" := 0;
    //         Rec."Inv. Discount Amount" := 0;
    //         Rec.Modify(true);
    //     end;
        
    //     AALFSetStyleLine();
    //     CurrPage.Update(false);
    // end;

    // =========================================================================
    // NEU: Hilfsfunktion - Neue Line No. nach aktueller Zeile berechnen
    // Schiebt ggf. nachfolgende Zeilen auseinander (vereinfacht via +1 Lücke)
    // =========================================================================
    // local procedure AALFGetNewLineNoAfterCurrent(): Integer
    // var
    //     SLNext: Record "Sales Line";
    //     NewLineNo: Integer;
    // begin
    //     SLNext.SetRange("Document Type", Rec."Document Type");
    //     SLNext.SetRange("Document No.", Rec."Document No.");
    //     SLNext.SetFilter("Line No.", '>%1', Rec."Line No.");
    //     if SLNext.FindFirst() then begin
    //         // Lücke zwischen aktueller und nächster Zeile nutzen
    //         NewLineNo := Rec."Line No." + Round((SLNext."Line No." - Rec."Line No.") / 2, 1);
    //         if NewLineNo = Rec."Line No." then
    //             NewLineNo := Rec."Line No." + 1; // Notfall-Fallback
    //     end else begin
    //         // Aktuelle ist letzte Zeile
    //         NewLineNo := Rec."Line No." + 10000;
    //     end;
    //     exit(NewLineNo);
    // end;

    // =========================================================================
    // KERNPROZEDUR: Alternativ-Kennzeichnung setzen oder entfernen
    //
    // Setzen:   Line Amount muss aus der Summe raus → wir setzen ihn auf 0
    //           und speichern den echten Betrag in AALFOrigLineAmount
    //           (dafür bräuchte man ein zweites Feld – alternativ: wir
    //            steuern die Summe selbst, s. AALFCalcAndUpdateHeader)
    //
    // Entfernen: BC muss den Line Amount neu berechnen → wir triggern das
    //            über Validate(Quantity, Rec.Quantity), was BC intern
    //            "Line Amount := Quantity * Unit Price - Discount" rechnet.
    // =========================================================================
    // local procedure AALFApplyAlternativChange()
    // begin

    //     // if Rec.AALFIsAlternativPos then begin
    //     //     // Als Alternativposition markiert:
    //     //     // Line Amount auf 0 setzen damit BC-Gesamtsumme stimmt,
    //     //     // solange wir den Header nicht selbst überschreiben.
    //     //     Rec."Line Amount" := 0;
    //     //     Rec."Inv. Discount Amount" := 0;
    //     //     Rec.Modify(true);
    //     // end else begin
    //     //     // Kennzeichnung entfernt:
    //     //     // BC soll Line Amount neu berechnen → Quantity nochmals validaten.
    //     //     // Das löst BC's interne Preisfindung korrekt aus.
    //     //     Rec.Validate(Quantity, Rec.Quantity);
    //     //     Rec.Modify(true);
    //     // end;

    //     // Nur das Flag persistieren — keine Änderung an Line Amount!
    //     Rec.Modify(false);


    //     // Summen neu berechnen
    //     // Diese Prozeduren filtern Alternativpositionen selbst heraus.
    //     ALFCalcZWSumme(false);
    //     AALFCalcAndUpdateHeader();

    //     AALFSetStyleLine();
    //     CurrPage.Update(false);
    // end;

    // =========================================================================
    // HEADER-SUMME KORRIGIEREN
    // Summiert alle Zeilen exklusive Alternativpositionen und Sonderzeilen
    // und schreibt das Ergebnis direkt in den Sales Header.
    // =========================================================================
    // procedure AALFCalcAndUpdateHeader()
    // var
    //     SalesHeader: Record "Sales Header";
    //     SalesLine: Record "Sales Line";
    //     TotalLineAmount: Decimal;      // Zeilenbetrag vor Rechnungsrabatt (netto)
    //     TotalAmount: Decimal;          // Nettobetrag nach Rechnungsrabatt
    //     TotalAmountInclVAT: Decimal;   // Bruttobetrag inkl. MwSt
    //     TotalInvDiscAmt: Decimal;      // Rechnungsrabatt gesamt

    // begin
    //     TotalLineAmount    := 0;
    //     TotalAmount        := 0;
    //     TotalAmountInclVAT := 0;
    //     TotalInvDiscAmt    := 0;

    //     SalesLine.SetRange("Document Type", Rec."Document Type");
    //     SalesLine.SetRange("Document No.", Rec."Document No.");
    //     if SalesLine.FindSet() then
    //         repeat
    //             // Alternativpositionen und Sonderzeilen überspringen
    //             if (not SalesLine.AALFIsAlternativPos) and
    //                (SalesLine."No." <> 'UEB') and
    //                (SalesLine."No." <> 'ZWS') and
    //                //(SalesLine."No." <> 'ART') and
    //                (SalesLine.Type <> SalesLine.Type::" ") then begin
    //                 TotalLineAmount    += SalesLine."Line Amount";
    //                 TotalAmount        += SalesLine.Amount;               // Netto nach Rabatt
    //                 TotalAmountInclVAT += SalesLine."Amount Including VAT";
    //                 TotalInvDiscAmt    += SalesLine."Inv. Discount Amount";
    //             end;
    //         until SalesLine.Next() = 0;

    //         // Alle Summenfelder im Header aktualisieren
    //         SalesHeader.Get(        Rec."Document Type", Rec."Document No.");
    //         SalesHeader.Amount                   := TotalAmount;
    //         SalesHeader."Amount Including VAT"   := TotalAmountInclVAT;
    //         SalesHeader."Invoice Discount Amount":= TotalInvDiscAmt;
    //         // Modify(false) = kein Trigger, verhindert Endlos-Kette
    //         SalesHeader.Modify(false);
    // end;

   // =========================================================================
    // KERNPROZEDUR: Alternativ-Kennzeichnung setzen oder entfernen
    //
    // SETZEN:
    //   BC speichert Amount, "Amount Including VAT" etc. als echte Felder
    //   in der Sales Line (keine Flowfields). Wir sichern die aktuellen
    //   Werte in unseren AALF-Orig-Feldern und setzen dann alle Betrags-
    //   felder auf 0. Damit aggregiert BC im Header automatisch korrekt.
    //
    // ENTFERNEN:
    //   Originalwerte aus AALF-Orig-Felder zurückschreiben.
    //   KEIN Validate(Quantity,...) nötig — Werte kommen direkt aus der DB.
    // =========================================================================
    local procedure AALFApplyAlternativChange()
    begin
        if Rec.AALFIsAlternativPos then begin
            // --- SETZEN: Originalwerte sichern, Beträge auf 0 ---
            // Originalwerte sichern (BC hat sie schon korrekt berechnet)
            Rec.AALFOrigLineAmount    := Rec."Line Amount";
            Rec.AALFOrigAmount        := Rec.Amount;
            Rec.AALFOrigAmountInclVAT := Rec."Amount Including VAT";
            Rec.AALFOrigInvDiscAmt    := Rec."Inv. Discount Amount";
            // Alle Betragsfelder auf 0 → Header-Summe stimmt automatisch
            Rec."Line Amount"              := 0;
            Rec.Amount                     := 0;
            Rec."Amount Including VAT"     := 0;
            Rec."Inv. Discount Amount"     := 0;
            Rec.Modify(false); // false = kein BC-Trigger der Werte überschreibt
        end else begin
            // --- ENTFERNEN: Originalwerte wiederherstellen ---
            Rec."Line Amount"              := Rec.AALFOrigLineAmount;
            Rec.Amount                     := Rec.AALFOrigAmount;
            Rec."Amount Including VAT"     := Rec.AALFOrigAmountInclVAT;
            Rec."Inv. Discount Amount"     := Rec.AALFOrigInvDiscAmt;
            // Orig-Felder zurücksetzen
            Rec.AALFOrigLineAmount    := 0;
            Rec.AALFOrigAmount        := 0;
            Rec.AALFOrigAmountInclVAT := 0;
            Rec.AALFOrigInvDiscAmt    := 0;
            Rec.Modify(false);
        end;

        ALFCalcZWSumme(true);
        AALFSetStyleLine();
        CurrPage.Update(false);
    end;

    // =========================================================================
    // Wenn eine bereits als Alternativ markierte Zeile bearbeitet wird
    // (Menge oder Preis geändert): BC hat intern neu gerechnet (durch Validate),
    // wir müssen die Orig-Werte aktualisieren und Beträge wieder auf 0 setzen.
    // =========================================================================
    local procedure AALFSyncOrigAndZero()
    begin
        // BC hat durch den Modify-Trigger intern neu gerechnet.
        // Die aktuellen Werte sind jetzt die neuen "Originale".
        Rec.AALFOrigLineAmount    := Rec."Line Amount";
        Rec.AALFOrigAmount        := Rec.Amount;
        Rec.AALFOrigAmountInclVAT := Rec."Amount Including VAT";
        Rec.AALFOrigInvDiscAmt    := Rec."Inv. Discount Amount";
        // Und wieder auf 0 setzen
        Rec."Line Amount"              := 0;
        Rec.Amount                     := 0;
        Rec."Amount Including VAT"     := 0;
        Rec."Inv. Discount Amount"     := 0;
        // Kein erneutes Modify hier — wir sind schon im OnModifyRecord
    end;

    // =========================================================================
    // BESTEHEND: CopyProjectPrices
    // ========================================================================    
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
            _AALFProjektNR:= ASH.AALFProjektNr;
        end else begin
            message('Keine Projekt gefunden');
           exit;
        end;

        ProjectPrice.Reset();
        ProjectPrice.SetFilter(ProjectPrice."Job No.", _AALFProjektNR);
        selectionfilter := AALFProjectPrices.SelectActiveItems(ProjectPrice);

        //  message('Ausgewählt %1', selectionfilter);
        if SelectionFilter <> '' then
            //message('Ausgewählt %1', selectionfilter);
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
        ASL.Validate("Unit Price", ALFUnitPrice);
        ASL.Validate(Quantity, 1);
        ASL.Modify(true);
        CurrPage.Update(false);

        // Pitem.LookupMode := true;
        // if Pitem.RunModal() = Action::LookupOK then begin
        //     //message('You selected %1', ItemList.GetSelectionFilter());
        //     ASL.Setrange("Document No.", Rec."Document No.");
        //     ASL.SetRange("Document Type", REc."Document Type");
        //     if ASL.FindLast() then
        //         LineNo := ASL."Line No.";

        //     //AItem.Setfilter("No.", PItem.GetSelectionFilter());
        //     if AItem.FindSet() then
        //         repeat
        //             LineNo += 10000;
        //             ASL.Init();
        //             ASL."Document Type" := Rec."Document Type";
        //             ASL."Document No." := Rec."Document No.";
        //             ASL."Line No." := LineNo;
        //             ASL.Insert(true);
        //             ASL.Validate(Type, ASL.Type::Item);
        //             ASL.Validate("No.", AItem."No.");
        //             ASL.Validate(Quantity, 1);
        //             ASL.Modify(true);
        //         until AItem.Next() = 0;
        //     CurrPage.Update(false);
        // end;
    end;


    /// <summary>
    /// AALFSetStyleLine.
    /// </summary>
    // =========================================================================
    // Style-Logik (erweitert um Alternativposition)
    // =========================================================================
    local procedure AALFSetStyleLine()
    var

    begin

         // Alternativposition hat höchste Priorität beim Style
        if Rec.AALFIsAlternativPos then begin
            ALFSetStyleAlternativ();
            exit;
        end;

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

    // NEU: Style für Alternativposition (Blau + Kursiv = AttentionAccent)
    procedure ALFSetStyleAlternativ()
    begin
        ALStyleSalesLine := 'AttentionAccent';
        ALMandatoryStyle := false;
    end;

    /// <summary>
    /// ALFCalcZWSumme.
    /// </summary>
    procedure ALFCalcZWSumme_old()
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
                    // NEU: Alternativpositionen nicht summieren
                    if not SL.AALFIsAlternativPos then
                        ZWSUM += SL."Line Amount";
                end;

            until SL.next() = 0;
        // CurrPage.Update(false);
    end;

    procedure ALFCalcZWSumme(RefreshPage: Boolean)
    var
        ZWSUM: Decimal;
        SL: Record "Sales Line";
        LineAmount: Decimal;
    begin
        ZWSUM := 0;

        SL.SetCurrentKey("Document Type", "Document No.", "Line No.");
        SL.Ascending(true);
        SL.SetRange("Document Type", rec."Document Type");
        SL.SetRange("Document No.", rec."Document No.");

        // FindSet statt FindFirst: liest alle Datensätze korrekt in die Schleife
        if SL.FindSet() then
            repeat
                if SL.Type = SL.Type::ZWSumme then begin
                    // Nur ZWSumme-Zeilen werden geschrieben - niemals die aktuelle Zeile
                    if SL."Line No." <> rec."Line No." then begin
                        if SL."Unit Price" <> ZWSUM then begin
                            SL."Unit Price" := ZWSUM;
                            SL.Modify(true);
                        end;
                    end;
                    // ZWSUM läuft NICHT weiter -> nächste ZWSumme = fängt bei 0 wieder an
                    ZWSUM := 0;
                end else begin
                    // Item und SItem summieren, Titel ignorieren
                    // Nur echte Artikel-Zeilen ohne Alternativ-Flag summieren
                    if (not SL.AALFIsAlternativPos) then begin 
                        if (SL.Type = SL.Type::Item) or (SL.Type = SL.Type::SItem) then begin
                            // Für die aktuelle Zeile: nicht gespeicherten rec-Wert verwenden,
                            // damit z.B. ein neu eingetippter Preis schon einfließt
                            if SL."Line No." = rec."Line No." then
                                LineAmount := rec."Line Amount"
                            else
                                LineAmount := SL."Line Amount";
                            ZWSUM += LineAmount;
                        end;
                    end;
                end;
            until SL.Next() = 0;

        //Wenn nicht S-Artikel dann wird Seite Refresht
        if rec.Type <> rec.Type::SItem then
            // CurrPage.Update einmalig am Ende, nicht innerhalb der Schleife
            if RefreshPage then
                CurrPage.Update(false);
    end;


    /// <summary>
    /// ALFSetStypeStandard.
    /// </summary>
    procedure ALFSetStypeStandard()
    begin
        ALStyleSalesLine := 'Standard';
        ALMandatoryStyle := true;
    end;

    /// <summary>
    /// ALFSetStyleStrong.
    /// </summary>
    procedure ALFSetStyleStrong()
    begin
        ALStyleSalesLine := 'Strong';
        ALMandatoryStyle := false;
    end;

    /// <summary>
    /// ALFSetStyleAttention.
    /// </summary>
    procedure ALFSetStyleAttention()
    begin
        ALStyleSalesLine := 'Attention';
        ALMandatoryStyle := false;
        ALFCalcZWSumme(true);
    end;

    /// <summary>
    /// ALFSetStyleSItem.
    /// </summary>
    procedure ALFSetStyleSItem()
    begin
        ALStyleSalesLine := 'Favorable';
        ALMandatoryStyle := false;
        //rec.Validate(rec."No.",'ART');
        //rec.Modify(true);
    end;

       /// <summary>
    /// AALFMoveLineUp - Verschiebt die aktuelle Zeile eine Position nach oben.
    /// Da Rename auf Sales Line gesperrt ist, werden die Feldinhalte getauscht.
    /// </summary>
    local procedure AALFMoveLineUp()
    var
        SLPrev: Record "Sales Line";
        TargetLineNo: Integer;
    begin
        SLPrev.SetRange("Document Type", Rec."Document Type");
        SLPrev.SetRange("Document No.", Rec."Document No.");
        SLPrev.SetFilter("Line No.", '<%1', Rec."Line No.");
        if not SLPrev.FindLast() then
            exit; // Bereits erste Zeile - nichts tun

        TargetLineNo := SLPrev."Line No.";
        AALFSwapLineContent(Rec, SLPrev);
        // Rec direkt auf die Zielzeile positionieren.
        // BC verwendet Rec als Cursorposition beim nächsten Update.
        Rec."Line No." := TargetLineNo;
        CurrPage.Update(false);
    end;

    /// <summary>
    /// AALFMoveLineDown - Verschiebt die aktuelle Zeile eine Position nach unten.
    /// Da Rename auf Sales Line gesperrt ist, werden die Feldinhalte getauscht.
    /// </summary>
    local procedure AALFMoveLineDown()
    var
        SLNext: Record "Sales Line";
        TargetLineNo: Integer;
    begin
        SLNext.SetRange("Document Type", Rec."Document Type");
        SLNext.SetRange("Document No.", Rec."Document No.");
        SLNext.SetFilter("Line No.", '>%1', Rec."Line No.");
        if not SLNext.FindFirst() then
            exit; // Bereits letzte Zeile - nichts tun

        // Ziel-Line No. VOR dem Swap merken
        TargetLineNo := SLNext."Line No.";
        AALFSwapLineContent(Rec, SLNext);
        // Rec direkt auf die Zielzeile positionieren.
        Rec."Line No." := TargetLineNo;
        CurrPage.Update(false);
    end;

    /// <summary>
    /// AALFSwapLineContent - Tauscht die Feldinhalte zweier Sales Lines.
    /// Die Line No. bleibt unverändert; Type, No., Description, Quantity,
    /// Unit Price, Unit of Measure Code und Job No. werden getauscht.
    /// </summary>
    // local procedure AALFSwapLineContent(var SLA: Record "Sales Line"; var SLB: Record "Sales Line")
    // var
    //     TempType: Enum "Sales Line Type";
    //     TempNo: Code[20];
    //     TempDescription: Text[100];
    //     TempDescription2: Text[50];
    //     TempQuantity: Decimal;
    //     TempUnitPrice: Decimal;
    //     TempUOM: Code[10];
    //     TempJobNo: Code[20];
    //     TempJobTaskNo: Code[20];
    //     TempIsAlternativ: Boolean; // NEU
    // begin
    //     // Felder von SLA in Temp-Variablen sichern
    //     TempType        := SLA.Type;
    //     TempNo          := SLA."No.";
    //     TempDescription := SLA.Description;
    //     TempDescription2 := SLA."Description 2";
    //     TempQuantity    := SLA.Quantity;
    //     TempUnitPrice   := SLA."Unit Price";
    //     TempUOM         := SLA."Unit of Measure Code";
    //     TempJobNo       := SLA."Job No.";
    //     TempJobTaskNo   := SLA."Job Task No.";
    //     TempIsAlternativ := SLA.AALFIsAlternativPos; // NEU

    //     // SLB-Werte nach SLA schreiben
    //     SLA.Validate(Type, SLB.Type);
    //     SLA.Validate("No.", SLB."No.");
    //     SLA.Validate(Description, SLB.Description);
    //     SLA."Description 2" := SLB."Description 2";
    //     SLA.Validate(Quantity, SLB.Quantity);
    //     SLA.Validate("Unit Price", SLB."Unit Price");
    //     SLA.Validate("Unit of Measure Code", SLB."Unit of Measure Code");
    //     SLA."Job No." := SLB."Job No.";
    //     SLA."Job Task No." := SLB."Job Task No.";
    //     SLA.AALFIsAlternativPos := SLB.AALFIsAlternativPos; // NEU
    //     SLA.Modify(true);

    //     // Temp-Werte (ursprüngliche SLA) nach SLB schreiben
    //     SLB.Validate(Type, TempType);
    //     SLB.Validate("No.", TempNo);
    //     SLB.Validate(Description, TempDescription);
    //     SLB."Description 2" := TempDescription2;
    //     SLB.Validate(Quantity, TempQuantity);
    //     SLB.Validate("Unit Price", TempUnitPrice);
    //     SLB.Validate("Unit of Measure Code", TempUOM);
    //     SLB."Job No." := TempJobNo;
    //     SLB."Job Task No." := TempJobTaskNo;
    //     SLB.AALFIsAlternativPos := TempIsAlternativ; // NEU
    //     SLB.Modify(true);

    //     CurrPage.Update(false);
    // end;

    // todo: wir müssen noch das Zeiletextfeld definieren!!!!

    local procedure AALFSwapLineContent(var SLA: Record "Sales Line"; var SLB: Record "Sales Line")
    var
        TempType: Enum "Sales Line Type";
        TempNo: Code[20];
        TempDescription: Text[100];
        TempDescription2: Text[50];
        TempQuantity: Decimal;
        TempUnitPrice: Decimal;
        TempLineDiscPct: Decimal;
        TempLineDiscAmt: Decimal;
        TempInvDiscAmt: Decimal;
        TempInvDiscPct: Decimal;
        TempLineAmount: Decimal;
        TempAmount: Decimal;
        TempAmountInclVAT: Decimal;
        TempUOM: Code[10];
        TempJobNo: Code[20];
        TempJobTaskNo: Code[20];
        TempIsAlternativ: Boolean;
        TempOrigLineAmount: Decimal;
        TempOrigAmount: Decimal;
        TempOrigAmountInclVAT: Decimal;
        TempOrigInvDiscAmt: Decimal;

        TempAALFArtLangText: Text[2000];
        TempAALFArtLangTextRT: Text;
        KopierenAALFArtLangTextRT: Text;
        InStream: Instream;
        OutStream: OutStream;

    begin
        // --- Alle relevanten Werte von SLA sichern ---
        TempType              := SLA.Type;
        TempNo                := SLA."No.";
        TempDescription       := SLA.Description;
        TempDescription2      := SLA."Description 2";
        TempQuantity          := SLA.Quantity;
        TempUnitPrice         := SLA."Unit Price";
        TempLineDiscPct       := SLA."Line Discount %";
        TempLineDiscAmt       := SLA."Line Discount Amount";
        TempInvDiscAmt        := SLA."Inv. Discount Amount";
        //TempInvDiscPct        := SLA."Invoice Discount Calculation";
        TempLineAmount        := SLA."Line Amount";
        TempAmount            := SLA.Amount;
        TempAmountInclVAT     := SLA."Amount Including VAT";
        TempUOM               := SLA."Unit of Measure Code";
        TempJobNo             := SLA."Job No.";
        TempJobTaskNo         := SLA."Job Task No.";
        TempIsAlternativ      := SLA.AALFIsAlternativPos;
        TempOrigLineAmount    := SLA.AALFOrigLineAmount;
        TempOrigAmount        := SLA.AALFOrigAmount;
        TempOrigAmountInclVAT := SLA.AALFOrigAmountInclVAT;
        TempOrigInvDiscAmt    := SLA.AALFOrigInvDiscAmt;

        
        TempAALFArtLangText := SLA.AALFArtLangText;

        SLA.CalcFields(SLA.AALFArtLangTextRT);
        SLA.AALFArtLangTextRT.CreateInStream(InStream);
        InStream.Read(TempAALFArtLangTextRT);

        // --- SLB → SLA (OHNE Validate, damit keine Preisfindung läuft) ---
        SLA.Type                        := SLB.Type;
        SLA."No."                       := SLB."No.";
        SLA.Description                 := SLB.Description;
        SLA."Description 2"             := SLB."Description 2";
        SLA."Unit of Measure Code"      := SLB."Unit of Measure Code";
        SLA.Quantity                    := SLB.Quantity;
        SLA."Unit Price"                := SLB."Unit Price";
        SLA."Line Discount %"           := SLB."Line Discount %";
        SLA."Line Discount Amount"      := SLB."Line Discount Amount";
        SLA."Inv. Discount Amount"      := SLB."Inv. Discount Amount";
        //SLA."Invoice Discount Calculation" := SLB."Invoice Discount Calculation";
        SLA."Line Amount"               := SLB."Line Amount";
        SLA.Amount                      := SLB.Amount;
        SLA."Amount Including VAT"      := SLB."Amount Including VAT";
        SLA."Job No."                   := SLB."Job No.";
        SLA."Job Task No."              := SLB."Job Task No.";
        SLA.AALFIsAlternativPos         := SLB.AALFIsAlternativPos;
        SLA.AALFOrigLineAmount          := SLB.AALFOrigLineAmount;
        SLA.AALFOrigAmount              := SLB.AALFOrigAmount;
        SLA.AALFOrigAmountInclVAT       := SLB.AALFOrigAmountInclVAT;
        SLA.AALFOrigInvDiscAmt          := SLB.AALFOrigInvDiscAmt;
        
        SLA.AALFArtLangText := SLB.AALFArtLangText;

        // lese, konvertiere und kopiere den SLB Langrichtext!!
        SLB.CalcFields(SLB.AALFArtLangTextRT);
        SLB.AALFArtLangTextRT.CreateInStream(InStream);
        InStream.Read(KopierenAALFArtLangTextRT);
        // schreibe dann den SLA Langrichtext zurück!!
        SLA.AALFArtLangTextRT.CreateOutStream(OutStream);
        OutStream.Write(KopierenAALFArtLangTextRT);
        //SLA.AALFArtLangTextRT := SLB.AALFArtLangTextRT;

        SLA.Modify(false); // false = kein BC-Trigger, keine Preisfindung

        // --- Temp (ursprüngliche SLA) → SLB ---
        SLB.Type                        := TempType;
        SLB."No."                       := TempNo;
        SLB.Description                 := TempDescription;
        SLB."Description 2"             := TempDescription2;
        SLB."Unit of Measure Code"      := TempUOM;
        SLB.Quantity                    := TempQuantity;
        SLB."Unit Price"                := TempUnitPrice;
        SLB."Line Discount %"           := TempLineDiscPct;
        SLB."Line Discount Amount"      := TempLineDiscAmt;
        SLB."Inv. Discount Amount"      := TempInvDiscAmt;
        //SLB."Invoice Discount Calculation" := TempInvDiscPct;
        SLB."Line Amount"               := TempLineAmount;
        SLB.Amount                      := TempAmount;
        SLB."Amount Including VAT"      := TempAmountInclVAT;
        SLB."Job No."                   := TempJobNo;
        SLB."Job Task No."              := TempJobTaskNo;
        SLB.AALFIsAlternativPos         := TempIsAlternativ;
        SLB.AALFOrigLineAmount          := TempOrigLineAmount;
        SLB.AALFOrigAmount              := TempOrigAmount;
        SLB.AALFOrigAmountInclVAT       := TempOrigAmountInclVAT;
        SLB.AALFOrigInvDiscAmt          := TempOrigInvDiscAmt;

        SLB.AALFArtLangText := TempAALFArtLangText;

        SLB.AALFArtLangTextRT.CreateOutStream(OutStream);
        OutStream.Write(TempAALFArtLangTextRT);

        SLB.Modify(false); // false = kein BC-Trigger, keine Preisfindung

        ALFCalcZWSumme(false);

        // CurrPage.Update(false) wird vom Aufrufer (MoveUp/MoveDown) erledigt
    end;

    trigger OnAfterGetRecord()
    begin
        AALFSetStyleLine();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        AALFSetStyleLine();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Job No." := GetPrNr.RPN();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Job No." := GetPrNr.RPN();
        //AALFSetFields_xrec();
    end;

    trigger OnModifyRecord(): Boolean
    
    begin
       // =====================================================================
        // NEU: Wenn Alternativposition → Line Amount auf 0 setzen
        // WICHTIG: Quantity und Unit Price bleiben sichtbar, nur der
        //          "Line Amount" wird für die Summierung auf 0 gesetzt.
        // =====================================================================
        // if Rec.AALFIsAlternativPos then begin
        //     Rec."Line Amount" := 0;
        //     Rec."Inv. Discount Amount" := 0;
        // end;
        // Wir setzten die Projektnummer   
        AALFUpdProjektNrJobTaskModifiedDate();
        // Wenn die Zeile bereits als Alternativposition markiert ist und
        // der User Menge/Preis ändert: Originalwerte aktualisieren,
        // BC-Beträge wieder auf 0 setzen.
        if Rec.AALFIsAlternativPos then
            AALFSyncOrigAndZero();     
        ALFCalcZWSumme(true);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        ALFCalcZWSumme(true);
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
          rec."Job Task No." := '100'; // ist fix immer die Nummer 100 für Budget (AN, AB), 200 für Verbrauch (LF), 300 für Faktura (FA) 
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

    /// <summary>
    /// AALFSetFields_xrec.
    /// </summary>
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

    /// <summary>
    /// ALFUpdLineNo.
    /// </summary>
    /// <param name="vNO">Text.</param>
    procedure ALFUpdLineNo(vNO: Text)
    //Release: Codeunit "Release Sales Document";
    var
        SLF: record "Sales Line";
        NextNo: Integer;
    begin
        //Release.Reopen(rec);
        SLF.setrange("Document Type", rec."Document Type");
        SLF.Setrange("Document No.", rec."Document No.");
        //SLF.Setrange("No.");
        //SLF.Setrange(Type);
        if SLF.FindLast() then begin
            NextNo := SLF."Line No." + 10000
        end else begin
            NextNo := 10000;
        end;
        SLF.Reset();
        SLF.Init();
        SLF."Document Type" := rec."Document Type";
        SLF."Document No." := rec."Document No.";
        SLF."Line No." := NextNo;
        SLF.Insert(true);

        case rec.Type of
            rec.Type::Titel:
                begin
                    SLF.validate(Type, rec.type::Titel);
                end;
            rec.Type::ZWSumme:
                begin
                    SLF.validate(Type, rec.type::ZWSumme);
                end;
            rec.Type::SItem:
                begin
                    SLF.validate(Type, rec.type::SItem);
                end;
        end;

        SLF.validate("No.", vNO);
        SLF.Modify(true);
        //Release.Run(rec);
    end;

    /// <summary>
    /// ALFUpdLineNoxRec.
    /// </summary>
    /// <param name="vNO">Text.</param>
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

// =============================================================================
// CODEUNIT EXTENSION: Sales-Post / Shipping Logic
// Alternativpositionen beim Buchen/Liefern überspringen
// =============================================================================
// HINWEIS: Wenn ihr auch verhindert wollt, dass Alternativpositionen
// aus dem Angebot in einen Auftrag übernommen werden, könnt ihr
// im "Sales-Quote to Order" Codeunit eine entsprechende Prüfung einbauen.
// Beispiel-Pseudocode (muss an eure Version angepasst werden):
//
// codeunit 86 "Sales-Quote to Order"
// {
//     // In der Schleife über Sales Lines:
//     if SalesLine.AALFIsAlternativPos then
//         SalesLine.Delete()   // oder einfach überspringen
// }
// =============================================================================


// =============================================================================
// REPORT EXTENSION: Angebotsdruck
// =============================================================================
// Im RDLC-Layout des Angebots-Reports (Standard: Report 1305 "Sales - Quote")
// könnt ihr die Alternativpositionen wie folgt abbilden:
//
// 1. Dataset erweitern:
//    Im Report-Extension das Feld AALFIsAlternativPos zum DataItem
//    "Sales Line" hinzufügen:
//
//    reportextension 50112 AALFSalesQuoteReport extends "Sales - Quote"
//    {
//        dataset
//        {
//            add(SalesLine)
//            {
//                column(AALFIsAlternativPos; "AALFIsAlternativPos")
//                { }
//            }
//        }
//    }
//
// 2. Im RDLC-Layout:
//    a) Normale Zeilen: Bedingung  =IIF(Fields!AALFIsAlternativPos.Value = False, ...)
//    b) Alternativzeilen: Eigene Zeile mit grauem Hintergrund oder "(ALT)"-Prefix
//       und dem Hinweis "Alternativposition – nicht in Gesamtsumme enthalten"
//    c) Die Summenzeile filtert mit:
//       =SUM(IIF(Fields!AALFIsAlternativPos.Value = False, Fields!LineAmount.Value, 0))
//
// 3. Alternativ: Trennlinie/Überschrift vor dem Alternativblock einfügen,
//    z.B. eine eigene Textzeile "--- Alternativangebote ---"
// =============================================================================

