
tableextension 50103 AALFSales extends "Sales Line"
{
    fields
    {
        field(50501; AALFArtLangText; Text[2000])
        {
            Caption = 'AALF Artikel Langtext';
        }

        field(50511; AALFArtLangTextRT; Blob)
        {
            Caption = 'Text zur Artikel-Zeile';
        }
        field(50502; AALFLinePos; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'ZeilenPos';
        }

       field(50503; AALFIsAlternativPos; Boolean)
        {
            Caption = 'Alternativposition';
            DataClassification = CustomerContent;

        }

      // Sicherung der Original-Beträge bevor sie auf 0 gesetzt werden
        field(50504; AALFOrigLineAmount; Decimal)
        {
            Caption = 'Orig. Zeilenbetrag';
            DataClassification = CustomerContent;
        }
        field(50505; AALFOrigAmount; Decimal)
        {
            Caption = 'Orig. Betrag (netto)';
            DataClassification = CustomerContent;
        }
        field(50506; AALFOrigAmountInclVAT; Decimal)
        {
            Caption = 'Orig. Betrag inkl. MwSt';
            DataClassification = CustomerContent;
        }
        field(50507; AALFOrigInvDiscAmt; Decimal)
        {
            Caption = 'Orig. Rechnungsrabatt';
            DataClassification = CustomerContent;
        }
    
        modify(Type)
        {
            trigger OnAfterValidate()
            begin
                if Type = Type::ZWSumme then begin
                    //rec."No." := 'ZWS';
                    //validate(rec."No.", 'ZWS');
                    //_UpdateLineV2('ZWS','Zwischensumme');
                end;
                if Type = Type::Titel then begin
                    //rec."No." := 'UEB';
                    //validate(rec."No.", 'UEB');
                    // _UpdateLineV2('UEB','Überschrift');
                end;
                if Type = Type::SItem then begin
                    //"No." := 'ART';
                    //validate(rec."No.", 'ART');
                    //_UpdateLineV1();
                end;

            end;
        }

        modify("No.")
        {
            TableRelation = IF (Type = const(ZWSumme)) "Standard Text"
            ELSE
            IF (Type = const(Titel)) "Standard Text"
            ELSE
            IF (Type = const(SItem)) "Standard Text";

            trigger OnAfterValidate()
            var
                standtxt: record "Standard Text";
            begin
                if Type = Type::ZWSumme then begin
                    //_UpdateLineV1();
                    // standtxt.get(rec."No.");
                    // Rec.Validate(Description, standtxt.Description);
                    // //validate(rec."No.", 'ZWS');
                    // rec.Quantity := 0;
                    // rec."Unit of Measure Code" := 'STK';
                    // rec."Unit Price" := 0;
                    // rec."Line Amount" := 0;
                    // rec."Gen. Prod. Posting Group" := 'HANDEL';
                    // rec."VAT Prod. Posting Group" := 'MWST.20';
                    // rec."Posting Group" := 'WEITERVERK';
                    // rec."Gen. Bus. Posting Group" := 'INLAND';
                    // rec."VAT Bus. Posting Group" := 'INLAND';
                    // rec."VAT Identifier" := 'MWST.20';
                    // //rec."VAT Calculation Type" := "Tax Calculation Type"::"Reverse Charge VAT";
                    // rec."VAT Calculation Type" := "Tax Calculation Type"::"Normal VAT";
                end;
                if Type = Type::Titel then begin
                    //_UpdateLineV1();
                    // //validate(rec."No.", 'UEB');
                    // standtxt.get(rec."No.");
                    // rec.Validate(Description, standtxt.Description);
                    // //validate(rec."No.", 'UEB');
                    // rec.Quantity := 0;
                    // rec."Unit of Measure Code" := 'STK';
                    // rec."Unit Price" := 0;
                    // rec."Line Amount" := 0;
                    // rec."Gen. Prod. Posting Group" := 'HANDEL';
                    // rec."VAT Prod. Posting Group" := 'MWST.20';
                    // rec."Posting Group" := 'WEITERVERK';
                    // rec."Gen. Bus. Posting Group" := 'INLAND';
                    // rec."VAT Bus. Posting Group" := 'INLAND';
                    // rec."VAT Identifier" := 'MWST.20';
                    // //rec."VAT Calculation Type" := "Tax Calculation Type"::"Reverse Charge VAT";
                    // rec."VAT Calculation Type" := "Tax Calculation Type"::"Normal VAT";
                end;
                if Type = Type::SItem then begin
                    //_UpdateLineV1();
                    // standtxt.get(rec."No.");
                    // rec.Validate(Description, standtxt.Description);
                    // //validate(rec."No.", 'ART');
                    // rec.Quantity := 0;
                    // rec."Unit of Measure" := 'STK';
                    // rec."Unit of Measure Code" := 'STK';
                    // rec."Unit Price" := 1;
                    // rec."Line Amount" := 0;
                    // rec."VAT %" := 20;
                    // rec."Gen. Prod. Posting Group" := 'HANDEL';
                    // rec."VAT Prod. Posting Group" := 'MWST.20';
                    // rec."Posting Group" := 'WEITERVERK';
                    // rec."Gen. Bus. Posting Group" := 'INLAND';
                    // rec."VAT Bus. Posting Group" := 'INLAND';
                    // rec."VAT Identifier" := 'MWST.20';
                    // //rec."VAT Calculation Type" := "Tax Calculation Type"::"Reverse Charge VAT";
                    // rec."VAT Calculation Type" := "Tax Calculation Type"::"Normal VAT";

                end;

                if "No." = 'ZWS' then begin
                    _UpdateLineV0();
                end;

                if "No." = 'UEB' then begin
                    _UpdateLineV0();
                end;

                if "No." = 'ART' then begin
                    _UpdateLineV1();
                end;

            end;

        }
    }

    trigger OnAfterInsert()
    begin

        //rec.AALFLinePos := FindLastLinePosition() +1;
        rec.AALFLinePos := "Line No.";
        rec.modify();
        
    end;

    procedure FindLastLinePosition(): Integer
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", "Document Type");
        SalesLine.SetRange("Document No.", "Document No.");
        //SalesLine.SetCurrentKey(AALFLinePos);
        SalesLine.SetCurrentKey("Line No.");
        SalesLine.Ascending(true);
        if SalesLine.FindLast() then
            exit(SalesLine.AALFLinePos)
        else
            exit(0);
    end;

    procedure _UpdateLineV0()
    var
        standtxt: record "Standard Text";
    // Wir setzten die Werte auf der zeileart
    begin
        standtxt.get(rec."No.");
        rec.Validate(Description, standtxt.Description);

    end;
    procedure _UpdateLineV1()
    var
        standtxt: record "Standard Text";
        SH: record "Sales Header";
        VP: record "VAT Posting Setup";
    // Wir setzten die Werte auf der zeileart
    begin
        SH.get(rec."Document Type",rec."Document No.");

        standtxt.get("No.");
        rec.Validate(Description, standtxt.Description);

        rec.Quantity := 0;
        rec."Unit of Measure" := 'STK';
        rec."Unit of Measure Code" := 'STK';
        rec."Unit Price" := 1;
        rec."Line Amount" := 0;
        //rec."VAT %" := 20;

        // Diese Werte simulieren einen Artikel
        rec."Gen. Bus. Posting Group":= 'INLAND';
        rec."Gen. Prod. Posting Group" := 'HANDEL';
        rec."VAT Prod. Posting Group" := 'MWST.20';
        rec."Posting Group" := 'WEITERVERK';
        //rec."VAT Identifier" := 'MWST.20';

        // Hier holen wir die Einstellng vom Kopf der MWST - Geschäftsbuchungsgruppe
        rec."VAT Bus. Posting Group":= SH."VAT Bus. Posting Group";

        // Wir holen die MWST Setup Matrix und die Werte für die Prozente, der Klausel (wegen Formular) und das MWST Kennzeichen
        VP.get(rec."VAT Bus. Posting Group",rec."VAT Prod. Posting Group");
        rec."VAT %" := VP."VAT %";
        rec."VAT Clause Code" := VP."VAT Clause Code";
        rec."VAT Identifier" := VP."VAT Identifier";

        rec.validate(rec."VAT Calculation Type","Tax Calculation Type"::"Normal VAT");
        
    end;

    procedure _UpdateLineV2(NoStdTxt: Code[20]; StdText: Text)
    var
        standtxt: record "Standard Text";
        _StdText: text;
    // Wir setzten die Werte auf der zeileart
    begin
        rec.Description := StdText;
        rec.Quantity := 0;
        rec."Unit of Measure" := 'STK';
        rec."Unit of Measure Code" := 'STK';
        rec."Unit Price" := 1;
        rec."Line Amount" := 0;
        rec."VAT %" := 20;
        rec."Gen. Prod. Posting Group" := 'HANDEL';
        rec."VAT Prod. Posting Group" := 'MWST.20';
        rec."Posting Group" := 'WEITERVERK';
        rec."Gen. Bus. Posting Group" := 'INLAND';
        rec."VAT Bus. Posting Group" := 'INLAND';
        rec."VAT Identifier" := 'MWST.20';
        rec."VAT Calculation Type" := "Tax Calculation Type"::"Normal VAT";
    end;

    // <summary>
    // Opens a page to show comments for the sales line.
    // </summary>
    procedure AALFEKCorrect()
    var
        SL: Record "Sales Line";
        EKCorr: Page "AALFEKCorrectur";
    begin
        SL.Init();
        TestField("Document No.");
        TestField("Line No.");
        SL.SetRange("Document Type", "Document Type");
        SL.SetRange("Document No.", "Document No.");
        SL.SetRange("Line No.", "Line No.");
        //OnShowLineCommentsOnAfterSetFilters(SalesCommentLine);
        EKCorr.SetTableView(SL);
        EKCorr.RunModal();
    end;

    procedure AALFShowTextFeldZeile()
    var
        SL: Record "Sales Line";
        STF: Page "AALFTextFeldZeile";
    begin
        SL.Init();
        //TestField("No.");
        //TestField("Document Type");
        SL.SetRange("Document Type", "Document Type");
        SL.SetRange("Document No.", "Document No.");
        SL.SetRange("Line No.", "Line No.");
        //OnShowLineCommentsOnAfterSetFilters(SalesCommentLine);
        STF.SetTableView(SL);
        STF.RunModal();
    end;

     procedure AALFGetRichText(RT: Text): Text
    var
        InStream: Instream;
        TextValue: Text;
    begin

            case RT of
            'A':
                begin
                    Rec.CalcFields(Rec.AALFArtLangTextRT);
                    Rec.AALFArtLangTextRT.CreateInStream(InStream);
                    InStream.Read(TextValue);
                    exit(TextValue);
                end;

            else
            //ALFSetStypeStandard();
        end;

    end;

    // 
    /// <summary>
    /// Saves the text parameter in the RichTextBlob field.
    /// </summary>
    /// <param name="MyRichText">The value to save in blob field.</param>
    procedure AALFSaveRichText(RT: Text; RichText: Text)
    var
        OutStream: OutStream;
    begin
        
        case RT of
            'A':
                Rec.AALFArtLangTextRT.CreateOutStream(OutStream);

            else
            //ALFSetStypeStandard();
        end;

        // Rec.AALFKopftextRT.CreateOutStream(OutStream);
        OutStream.Write(RichText);
        Rec.Modify();
    end;

    


}

page 50123 "AALFTextFeldZeile"
{
    //AutoSplitKey = true;
    Caption = 'AALF Text/Bemerkungen';
    DataCaptionFields = "Document Type", "Document No.", "Line No.";
    //DelayedInsert = true;
    //LinksAllowed = false;
    //MultipleNewLines = true;
    PageType = Card;
    SourceTable = "Sales Line";

    layout
    {
        area(content)
        {
            group(KopfRT)
            {
                // Rich Text Editor is required to be alone in a FastTab group, which is a group that is at the root-level of the page
                field("AALFKopfRT"; AALFArtLangTextRT)
                {
                    Caption = 'Text zur Artikel-Zeile';

                    // Both ExtendedDataType and Multiline are required to render a Rich Text Editor
                    ExtendedDataType = RichContent;
                    MultiLine = true;
                    ApplicationArea = All;

                    // Ensures that the value from the RichText variable is persisted in the record
                    trigger OnValidate()
                    begin
                        Rec.AALFSaveRichText('A', AALFArtLangTextRT);
                    end;
                }
            }

            group(Kopf)
            {
                Caption = 'Text zur Artikel-Zeile';

                field(Kopftext; Rec.AALFArtLangText)
                {
                    Editable = true;
                    MultiLine = true;
                    ApplicationArea = Comments;
                    ToolTip = 'Artikel-Zeilen Text';
                }
  
            }

        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
         AALFArtLangTextRT:= Rec.AALFGetRichText('A');
    end;

    var
        AALFArtLangTextRT: Text;
}


page 50102 "AALFEKCorrectur"
{
    //AutoSplitKey = true;
    Caption = 'AALF Korrektur Einstandspreis';
    DataCaptionFields = "Document Type", "No.";
    //DelayedInsert = true;
    //LinksAllowed = false;
    //MultipleNewLines = true;
    PageType = Card;
    SourceTable = "Sales Line";

    layout
    {
        area(content)
        {
            group(ArtikelInfo)
            {
                Caption = 'Artikel-Info';

                field("No."; Rec."No.")
                {
                    Editable = false;
                    ApplicationArea = Comments;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                
                field(Description; Rec.Description)
                {
                    Editable = false;
                    ApplicationArea = Comments;
                    ToolTip = 'Specifies what you are selling.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    Editable = false;
                    ApplicationArea = Comments;
                    ToolTip = 'Specifies information in addition to the description.';
                }
          
                field("Unit Cost"; Rec."Unit Cost")
                {
                    Editable = true;
                    ApplicationArea = Comments;
                    ToolTip = 'Specifies the price for one unit.';
                }

               field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    caption = 'Einstandspreis EKNN';
                    Editable = false;
                    ApplicationArea = Comments;
                    ToolTip = 'Specifies the price (LCY) for one unit.';
                }

                field("Profit"; Rec."Profit %")
                {
                    Editable = false;
                    ApplicationArea = Comments;
                    ToolTip = 'Specifies the profit for one unit.';
                }
            }
            group(VATInfo)
            {
                Caption = 'MWST';

                field("VAT Prod. Posting Group"; rec."VAT Prod. Posting Group")
                {
                    Editable = true;
                    ApplicationArea = Comments;
                    ToolTip = 'MWST Gruppe ändern auf Artikel-Positionszeile.';
                }
            }
        }
    }

    actions
    {
    }
}

tableextension 50111 AALFSalesLineComment extends "Sales Comment Line"
{

    fields
    {
        // field(50501; AALFBemerkung; BLOB)
        // {
        //     Caption = 'AALF Beschreibung BLOB';
        // }

        field(50501; AALFBemerkungTxt; Text[2000])
        {
            Caption = 'AALF Beschreibung Text';
        }

    }
    // /// <summary>
    // /// Updates current sales header work description with the provided description.
    // /// </summary>
    // /// <param name="NewWorkDescription">New work description.</param>
    // procedure SetWorkDescription(NewWorkDescription: Text)
    // var
    //     OutStream: OutStream;
    // begin
    //     OnBeforeSetWorkDescription(Rec, NewWorkDescription);
    //     Clear("AALFBemerkung");
    //     "AALFBemerkung".CreateOutStream(OutStream, TEXTENCODING::UTF8);
    //     OutStream.WriteText(NewWorkDescription);
    //     Modify();
    // end;
	
	//  /// <summary>
    // /// Retrieves work description from the sales header.
    // /// </summary>
    // /// <returns>Work description.</returns>
    // procedure GetWorkDescription() WorkDescription: Text
    // var
    //     TypeHelper: Codeunit "Type Helper";
    //    InStream: InStream;
    // begin
    //     CalcFields("AALFBemerkung");
    //     "AALFBemerkung".CreateInStream(InStream, TEXTENCODING::UTF8);
    //     exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName("AALFBemerkung")));
    // end;

    // [IntegrationEvent(false, false)]
    // local procedure OnBeforeSetWorkDescription(var SalesCommentLine: Record "Sales Comment Line"; var NewWorkDescription: Text)
    // begin
    // end;

}