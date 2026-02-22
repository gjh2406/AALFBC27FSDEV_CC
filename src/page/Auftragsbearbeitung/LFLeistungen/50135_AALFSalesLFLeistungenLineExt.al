pageextension 50135 AALFSalesLFLeistungLineExt extends "Sales LFLeistungen Subform"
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
        }
       
    }
     var
        GetPrNr: Codeunit SetGetPrNr;
        GPNR : code [20];
        ALStyleSalesLine : Text;
        ALMandatoryStyle : Boolean;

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
//         ProjectPrice.SetFilter(ProjectPrice."Job No.", GetPrNr.RPN());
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
        ASL."Unit Price" := ALFUnitPrice;
        ASL.Validate(Quantity, 1);   
        ASL.Modify(true);
        CurrPage.Update(false);

    end;

       local procedure AALFSetStyleLine()
    var
      
    begin
      
        case rec.Type of 
            rec.Type::Item : 
                ALFSetStypeStandard();

            rec.Type::Titel : 
                ALFSetStyleStrong();

            rec.Type::ZWSumme : 
                ALFSetStyleAttention();

            rec.Type::SItem : 
                ALFSetStyleSItem();

        end;

    end;

        procedure ALFCalcZWSumme() 
     var
        ZWSUM : Decimal;
        SL : Record "Sales Line";
    begin
        ZWSUM := 0;
        SL.Init();
        SL.SetRange("Document No.", rec."Document No.");
        SL.setRange("Document Type", rec."Document Type");

        if SL.FindFirst() then
        repeat
            if SL.Type = rec.Type::ZWSumme then begin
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
        AALFSetFields_xrec();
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
          rec."Job Task No." := '200'; // ist fix immer die Nummer 100 für Budget (AN, AB), 200 für Verbrauch (LF), 300 für Faktura (FA) 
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