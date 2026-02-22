
tableextension 50102 "AnzahlLFFAExt" extends "Sales Header"
{
    // Caption = 'Anzahl LF / FA';

    fields
    {
        // modify("No. Printed")
        // {
        //     trigger OnAfterValidate()
        //     var
                
        //     begin
        //         //_job.get("No.");
        //         if rec."No. Printed" >= 1 then begin
        //             rec."Your Reference" := 'PRINT';
        //         end;
        //     end;
        // }

        field(50501; AALFProjektNr; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Job."No." where ("Sell-to Customer No." = Field("Sell-to Customer No."));

            trigger OnValidate()
            begin
                // Message('Foo');
            end;

        }

        field(50502; AALFProjektBez; Text[100])
        {
            trigger OnValidate()
            begin
                // Message('Foo');
            end;

        }
       field(50503; JobDescription; Text[100])
        {
           CalcFormula = lookup(Job.Description where ("No." = FIELD("AALFProjektNr")));
          FieldClass = FlowField;

        }

        field(50504; AALFKopftext; Text[500])
        {
            Caption = 'AALF Kopftext';
        }
        field(50505; AALFFusstext; Text[500])
        {
            Caption = 'AALF Fussftext';
        }
        field(50506; AALFBemerkung; Text[500])
        {
            Caption = 'AALF Bemerkung';
        }
        field(50507; AALFTfeld1; Text[1000])
        {
            Caption = 'AALF Tfeld1';
        }
        field(50508; AALFTfeld2; Text[1000])
        {
            Caption = 'AALF Tfeld2';
        }

        field(50509; AALFKopftextRT; Blob)
        {
            Caption = 'AALF Kopftext';
        }
        field(50510; AALFFusstextRT; Blob)
        {
            Caption = 'AALF Fusstext';
        }
        field(50511; AALFBemerkungRT; Blob)
        {
            Caption = 'AALF Bemerkung/Info';
        }
        // Hier die Definietion zur Anzeige bei Kunden
        field(50211; "Anzahl KundenAngebote"; Integer)
        {
            CalcFormula = Count("Sales Header"
                            where("Sell-to Customer No." = field("Sell-to Customer No."), "Document Type" = const(Quote)));
            FieldClass = FlowField;
        }
        field(50221; "Anzahl KundenAufträge"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Sell-to Customer No." = field("Sell-to Customer No."), "Document Type" = const(Order)));
            FieldClass = FlowField;
        }
        field(50213; "Anzahl KundenLFLeistung"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Sell-to Customer No." = field("Sell-to Customer No."), "Document Type" = const(LFLeistung)));
            FieldClass = FlowField;
        }
        field(50214; "Anzahl KundenRechnung"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Sell-to Customer No." = field("Sell-to Customer No."), "Document Type" = const(Invoice)));
            FieldClass = FlowField;
        }

        // Hier die Defintion zur Anzeige im Projekt
        field(50212; "Anzahl ProjektAngebote"; Integer)
        {
            CalcFormula = Count("Sales Header"
                            where("AALFProjektNr" = field("AALFProjektNr"), "Document Type" = const(Quote)));
            FieldClass = FlowField;
        }
        field(50222; "Anzahl ProjektAufträge"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("AALFProjektNr" = field("AALFProjektNr"), "Document Type" = const(Order)));
            FieldClass = FlowField;
        }
       field(50223; "Anzahl ProjekeLFLeistung"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("AALFProjektNr" = field("AALFProjektNr"), "Document Type" = const(LFLeistung)));
            FieldClass = FlowField;
        }    
        field(50224; "Anzahl ProjekeRechnungen"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("AALFProjektNr" = field("AALFProjektNr"), "Document Type" = const(Invoice)));
            FieldClass = FlowField;
        }    

        // Hier die Defintion zur Anzeige 
        field(50210; "Anzahl LF"; Integer)
        {
            CalcFormula = Count("Sales Shipment Header"
                            where("Order No." = field("No.")));
            FieldClass = FlowField;
        }
        field(50220; "Anzahl FA"; Integer)
        {
            CalcFormula = Count("Sales Invoice Header"
                          where("Order No." = field("No.")));
            FieldClass = FlowField;
        }

        // Hier die Defintion zur Anzeige am Hauptschirm
        field(50230; "ALLE Angebote Offen"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Quote), Status = CONST(Open)));
            FieldClass = FlowField;
        }
        field(50231; "ALLE Angebote freigegeben"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Quote), Status = CONST(Released)));
            FieldClass = FlowField;
        }
        field(50233; "ALLE Angebote gedruckt"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Quote), "No. Printed" = filter(1..100)));
            FieldClass = FlowField;
        }

      field(50235; "ALLE Aufträge Offen"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Order), Status = CONST(Open)));
            FieldClass = FlowField;
        }
        field(50236; "ALLE Aufträge freigegeben"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Order), Status = CONST(Released)));
            FieldClass = FlowField;
        }
        field(50237; "ALLE Aufträge gedruckt"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Order), "No. Printed" = filter(1..100)));
            FieldClass = FlowField;
        }

      field(50245; "ALLE Leistungen Offen"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(LFLeistung), Status = CONST(Open)));
            FieldClass = FlowField;
        }
        field(50246; "ALLE Leistungen freigegeben"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(LFLeistung), Status = CONST(Released)));
            FieldClass = FlowField;
        }
        field(50247; "ALLE Leistungen gedruckt"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(LFLeistung), "No. Printed" = filter(1..100)));
            FieldClass = FlowField;
        }

     field(50255; "ALLE Rechnungen Offen"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Invoice), Status = CONST(Open)));
            FieldClass = FlowField;
        }
        field(50256; "ALLE Rechnungen freigegeben"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Invoice), Status = CONST(Released)));
            FieldClass = FlowField;
        }
        field(50257; "ALLE Rechnungen gedruckt"; Integer)
        {
            CalcFormula = Count("Sales Header"
                          where("Document Type" = const(Invoice), "No. Printed" = filter(1..100)));
            FieldClass = FlowField;
        }

    }

    keys
    {
        key("AALFJobKey"; AALFProjektNr)
        {

        }
    }

    procedure AALFKoptGetRichText(RT: Text): Text
    var
        InStream: Instream;
        TextValue: Text;
    begin

            case RT of
            'K':
                begin
                    Rec.CalcFields(Rec.AALFKopftextRT);
                    Rec.AALFKopftextRT.CreateInStream(InStream);
                    InStream.Read(TextValue);
                    exit(TextValue);
                end;

            'F':
                begin
                    Rec.CalcFields(Rec.AALFFussTextRT);
                    Rec.AALFFusstextRT.CreateInStream(InStream);
                    InStream.Read(TextValue);
                    exit(TextValue);
                end;
 
            'B':
                begin
                    Rec.CalcFields(Rec.AALFBemerkungRT);
                    Rec.AALFBemerkungRT.CreateInStream(InStream);
                    InStream.Read(TextValue);
                    exit(TextValue);
                end;

            else
            //ALFSetStypeStandard();
        end;

        // Rec.CalcFields(Rec.AALFKopftextRT);
        // Rec.AALFKopftextRT.CreateInStream(InStream);
        // InStream.Read(TextValue);
        // exit(TextValue);

    end;

    // 
    /// <summary>
    /// Saves the text parameter in the RichTextBlob field.
    /// </summary>
    /// <param name="MyRichText">The value to save in blob field.</param>
    procedure AALFKopfSaveRichText(RT: Text; RichText: Text)
    var
        OutStream: OutStream;
    begin
        
        case RT of
            'K':
                Rec.AALFKopftextRT.CreateOutStream(OutStream);


            'F':
                Rec.AALFFusstextRT.CreateOutStream(OutStream);
 

            'B':
                Rec.AALFBemerkungRT.CreateOutStream(OutStream);

            else
            //ALFSetStypeStandard();
        end;

        // Rec.AALFKopftextRT.CreateOutStream(OutStream);
        OutStream.Write(RichText);
        Rec.Modify();
    end;

    

    procedure ShowTextFelder()
    var
        SL: Record "Sales Header";
        STF: Page "AALFTextFelder";
    begin
        SL.Init();
        //TestField("No.");
        //TestField("Document Type");
        SL.SetRange("Document Type", "Document Type");
        SL.SetRange("No.", "No.");
        //OnShowLineCommentsOnAfterSetFilters(SalesCommentLine);
        STF.SetTableView(SL);
        STF.RunModal();
    end;

}

page 50122 "AALFTextFelder"
{
    //AutoSplitKey = true;
    Caption = 'AALF Text/Bemerkungen';
    DataCaptionFields = "Document Type", "No.";
    //DelayedInsert = true;
    //LinksAllowed = false;
    //MultipleNewLines = true;
    PageType = Card;
    SourceTable = "Sales Header";

    layout
    {
        area(content)
        {
            group(KopfRT)
            {
                // Rich Text Editor is required to be alone in a FastTab group, which is a group that is at the root-level of the page
                field("AALFKopfRT"; AALFKopfTextRT)
                {
                    Caption = 'Kopf RT Format';

                    // Both ExtendedDataType and Multiline are required to render a Rich Text Editor
                    ExtendedDataType = RichContent;
                    MultiLine = true;
                    ApplicationArea = All;

                    // Ensures that the value from the RichText variable is persisted in the record
                    trigger OnValidate()
                    begin
                        Rec.AALFKopfSaveRichText('K', AALFKopfTextRT);
                    end;
                }
            }

            group(Kopf)
            {
                Caption = 'Kopf';

                field(Kopftext; Rec.AALFKopftext)
                {
                    Editable = true;
                    MultiLine = true;
                    ApplicationArea = Comments;
                    ToolTip = 'Kopftext';
                }
  
            }

            group(FussRT)
            {
                // Rich Text Editor is required to be alone in a FastTab group, which is a group that is at the root-level of the page
                field("AALFFussRT"; AALFFussTextRT)
                {
                    Caption = 'Fuss RT Format';

                    // Both ExtendedDataType and Multiline are required to render a Rich Text Editor
                    ExtendedDataType = RichContent;
                    MultiLine = true;
                    ApplicationArea = All;

                    // Ensures that the value from the RichText variable is persisted in the record
                    trigger OnValidate()
                    begin
                        Rec.AALFKopfSaveRichText('F', AALFFussTextRT);
                    end;
                }
            }

            group(Fuss)
            {
                Caption = 'Fusstext';
               
                field(Fusstext; Rec."AALFFusstext")
                {
                    Editable = true;
                    MultiLine = true;
                    ApplicationArea = Comments;
                    ToolTip = 'Fusstext';
                }
          
            }


            group(BemerkungRT)
            {
                // Rich Text Editor is required to be alone in a FastTab group, which is a group that is at the root-level of the page
                field("AALFBemerkungRT"; AALFBemerkungRT)
                {
                    Caption = 'Bemerkung/Info RT Format';

                    // Both ExtendedDataType and Multiline are required to render a Rich Text Editor
                    ExtendedDataType = RichContent;
                    MultiLine = true;
                    ApplicationArea = All;

                    // Ensures that the value from the RichText variable is persisted in the record
                    trigger OnValidate()
                    begin
                        Rec.AALFKopfSaveRichText('B', AALFBemerkungRT);
                    end;
                }
            }

            group(BemerkungInfo)
            {
                Caption = 'Bemerkung/Info';

          
                field(Bemerkung; Rec.AALFBemerkung)
                {
                    Editable = true;
                    MultiLine = true;
                    ApplicationArea = Comments;
                    ToolTip = 'Bemerkung';
                }
            }


            group(TFeld_1)
            {
                Caption = 'LZ';

                field(Tfeld1; Rec.AALFTfeld1)
                {
                    Editable = true;
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Leistungszeitraum';
                }

            }

            group(TFeld_2)
            {
                Caption = 'Summentext';

                field(Tfeld2; Rec.AALFTfeld2)
                {
                    Editable = true;
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Summentext';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        AALFKopfTextRT:= Rec.AALFKoptGetRichText('K');
        AALFFussTextRT:= Rec.AALFKoptGetRichText('F');
        AALFBemerkungRT:= Rec.AALFKoptGetRichText('B');
    end;

    var
        AALFKopfTextRT: Text;
        AALFFussTextRT: Text;
        AALFBemerkungRT: Text;
}


codeunit 50112 AALFDSalesPersCheck
{
   
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Enum Assignment Management", 'OnGetSalesApprovalDocumentType', '', false, false)]
    local procedure OnGetSalesApprovalDocumentType(SalesDocumentType: Enum "Sales Document Type"; var ApprovalDocumentType: Enum "Approval Document Type"; var IsHandled: Boolean);
    var
        //SalesSetup: Record "Sales & Receivables Setup";
    begin
        if SalesDocumentType = SalesDocumentType::LFLeistung then
            IsHandled := true;
        // if SalesSetup.Get() then
        //     if SalesSetup."Disable Dialog after posting" then
        //         IsHandled := true;
    end;
}