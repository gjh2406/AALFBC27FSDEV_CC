
pageextension 50123 AALFSalesOrderLine extends "Sales Order Subform"
{
    layout
    {

        // modify("Line No.")
        // {
        //     Visible = true;
        // }
        // moveafter(Type; "Line No.")

        // addbefore(Type)
        // {
        //     field("AALFLinePos"; Rec.AALFLinePos)
        //     {
        //         ApplicationArea = All;
        //         Editable = false;
        //     }
        // }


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
                ALFCalcZWSumme(false);
            end;
        }
        modify("Line Discount %")
        {
            trigger OnAfterValidate()
            begin
                ALFCalcZWSumme(false);
            end;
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
        }
       
    }
     var
        GetPrNr: Codeunit SetGetPrNr;
        GPNR : code [20];
        ALStyleSalesLine : Text;
        ALMandatoryStyle : Boolean;
    
    // trigger OnOpenPage()
    // begin

    //     Rec.SetCurrentKey(AALFLinePos);
    //     Rec.Ascending(true); 

    // end;

    // Local procedure MoveSalesLine(MoveBy: Integer)
    // var
    //     SalesLine: Record "Sales Line";
    // begin
    //     SalesLine.Reset();
    //     SalesLine.SetRange("Document Type", Rec."Document Type");
    //     SalesLine.SetRange("Document No.", Rec."Document No.");
    //     SalesLine.SetRange("AALFLinePos", Rec.AALFLinePos + MoveBy);
    //     if SalesLine.FindFirst then begin
    //         SalesLine.AALFLinePos -= MoveBy;
    //         SalesLine.Modify();
    //         Rec.AALFLinePos += MoveBy;
    //         Rec.Modify();
    //     end;
    // end;

//     local procedure CopyProjectPrices()
//     var
// #pragma warning disable AL0432
//         ProjectPrice: Record "Job Item Price";
// #pragma warning restore AL0432
// #pragma warning disable AL0432
//         ProjectPrices: Page "Job Item Prices";
// #pragma warning restore AL0432
//     begin
//         ProjectPrice.Reset();
//         //ProjectPrice.SetFilter(ProjectPrice."Job No.", rec."Job No.");
//         ProjectPrice.SetFilter(ProjectPrice."Job No.", GetPrNr.RPN());
// #pragma warning disable AL0432
//         if Page.RunModal(Page:: "Job Item Prices", ProjectPrice) = ACTION::LookupOK then begin
// #pragma warning restore AL0432
//             //message('Ausgewählt %1', ProjectPrice."Item No.");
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
            _AALFProjektNR:= ASH.AALFProjektNr;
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
        // ASL.Validate("Unit Price", ALFUnitPrice);  
        ASL."Unit Price" := ALFUnitPrice;
        ASL.Validate(Quantity, 1);   
        ASL.Modify(true);
        CurrPage.Update(false);

    end;


    /// <summary>
    /// AALFSetStyleLine.
    /// </summary>
    local procedure AALFSetStyleLine()
    var
      
    begin
      
        case rec.Type of 
            rec.Type::Item : 
                ALFSetStypeStandard();
                // ALStyleSalesLine := 'Standard'
                // ALMandatoryStyle := true;

            rec.Type::Titel : 
                ALFSetStyleStrong();
                // ALStyleSalesLine := 'Strong';

            rec.Type::ZWSumme : 
                ALFSetStyleAttention();
                //ALFCalcZWSumme();
                // ALStyleSalesLine := 'Attention';

            rec.Type::SItem : 
                ALFSetStyleSItem();
                // ALStyleSalesLine := 'Attention';

        end;

    end;

    /// <summary>
    /// ALFCalcZWSumme.
    /// </summary>
    procedure ALFCalcZWSumme_old() 
     var
        ZWSUM : Decimal;
        SL : Record "Sales Line";
    begin
        ZWSUM := 0;
        SL.Init();
        SL.SetCurrentKey(AALFLinePos);
        SL.Ascending(True);
        SL.SetRange("Document No.", rec."Document No.");
        SL.setRange("Document Type", rec."Document Type");

        if SL.FindFirst() then
        repeat
            if SL.Type = rec.Type::ZWSumme then begin
                SL."Unit Price" := ZWSUM;
                SL.Modify(true);
                //rec.Modify();
                //CurrPage.Update(false);
                ZWSUM := 0;
            end              
            else begin
                ZWSUM += SL."Line Amount";
                //SL.Modify();
                //rec.Modify();
            end;

        until SL.next() = 0;
        CurrPage.Update(false);
    end;

    procedure ALFCalcZWSumme(RefreshPage: Boolean)
    var
        ZWSUM: Decimal;
        SL: Record "Sales Line";
        LineAmount: Decimal;
    begin
        ZWSUM := 0;

        SL.SetCurrentKey("Document Type", "Document No.", AALFLinePos);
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
        //Rec."Job No." := GetPrNr.RPN();
    end;
    trigger OnNewRecord(BelowxRec: Boolean) 
    begin
        //Rec."Job No." := GetPrNr.RPN();
        AALFSetFields_xrec();
    end;
    trigger OnModifyRecord(): Boolean
    begin
        // Wir setzten die Projektnummer
        AALFUpdProjektNrJobTaskModifiedDate();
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
            rec.Type::Titel : 
                begin               
                    ALFUpdLineNoRec('UEB');
                end;

            rec.Type::ZWSumme : 
                begin
                    ALFUpdLineNoRec('ZWS');               
                end;

            rec.Type::SItem : 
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
        var SLF : record "Sales Line";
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
            rec.Type::Titel : 
            begin
                SLF.validate(Type, rec.type::Titel);
            end;
            rec.Type::ZWSumme : 
            begin
                SLF.validate(Type, rec.type::ZWSumme); 
            end;
            rec.Type::SItem : 
            begin
                SLF.validate(Type, rec.type::SItem);  
            end;
        end;       

        SLF.validate("No.", vNO);
        SLF.Modify(true);
        //Release.Run(rec);
    end;

 
    procedure ALFUpdLineNoRec(vNO: Text)
    begin
        case rec.Type of 
            rec.Type::Titel : 
            begin
                rec.validate(Type, rec.type::Titel);
            end;
            rec.Type::ZWSumme : 
            begin
                rec.validate(Type, rec.type::ZWSumme); 
            end;
            rec.Type::SItem : 
            begin
                rec.validate(Type, rec.type::SItem); 
            end;
        end;       
            rec.validate("No.",vNO);
            CurrPage.update(false);
    end;
}

/// <summary>
/// Codeunit AALFSalesLineEventSubscriber (ID 50124).
/// Lauscht auf Feldänderungen in Sales Line und aktualisiert
/// alle Zwischensummen (ZWSumme) im betroffenen Dokument neu.
/// </summary>
// codeunit 50124 AALFSalesLineEventSubscriber
// {
//     [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
//     local procedure OnAfterValidateQuantity(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
//     begin
//         if rec."Document Type" = rec."Document Type"::Order then
//             AALFCalcZWSumme(Rec);
//     end;

//     [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Unit Price', false, false)]
//     local procedure OnAfterValidateUnitPrice(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
//     begin
//         if rec."Document Type" = rec."Document Type"::Order then
//             AALFCalcZWSumme(Rec);
//     end;

//     [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'Line Discount %', false, false)]
//     local procedure OnAfterValidateLineDiscount(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
//     begin
//         if rec."Document Type" = rec."Document Type"::Order then
//             AALFCalcZWSumme(Rec);
//     end;

//     /// <summary>
//     /// Berechnet alle Zwischensummen im Dokument neu.
//     /// Jede ZWSumme-Zeile erhält die kumulierte Summe aller Item- und SItem-Positionen
//     /// vom Anfang des Dokuments bis zur jeweiligen ZWSumme-Zeile.
//     /// Titel- und ZWSumme-Zeilen selbst werden nicht summiert.
//     /// </summary>
//     local procedure AALFCalcZWSumme(CurrentLine: Record "Sales Line")
//     var
//         SL: Record "Sales Line";
//         ZWSUM: Decimal;
//     begin
//         ZWSUM := 0;

//         SL.SetCurrentKey("Document Type", "Document No.", AALFLinePos);
//         SL.Ascending(true);
//         SL.SetRange("Document Type", CurrentLine."Document Type");
//         SL.SetRange("Document No.", CurrentLine."Document No.");

//         if SL.FindSet() then
//             repeat
//                 if SL.Type = SL.Type::ZWSumme then begin
//                     // Kumulative Summe in Unit Price schreiben
//                     if SL."Unit Price" <> ZWSUM then begin
//                         SL."Unit Price" := ZWSUM;
//                         SL.Modify(true);
//                     end;
//                     // ZWSUM läuft weiter → nächste ZWSumme = kumulativ ab Anfang
//                     ZWSUM := 0;
//                 end else begin
//                     // Item und SItem summieren, Titel ignorieren
//                     if (SL.Type = SL.Type::Item) or (SL.Type = SL.Type::SItem) then
//                         ZWSUM += SL."Line Amount";
//                 end;
//             until SL.Next() = 0;
//     end;
// }