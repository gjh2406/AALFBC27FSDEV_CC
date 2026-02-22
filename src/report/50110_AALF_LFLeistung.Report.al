
report 50140 "AALF LF-Leistung"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    Caption = 'LF-Leistung';
    DefaultRenderingLayout = "AALFLFLeistung.rdlc";
    PreviewMode = PrintLayout;
    WordMergeDataItem = Header;

    
    dataset
    {
        dataitem(Header; "Sales Header")
        {
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(LFLeistung));
            RequestFilterFields = "No.", "Sell-to Customer No.", "No. Printed";
            RequestFilterHeading = 'LFLeistung';

            column(Kunde; "Bill-to Name")
            {
                
            }

            dataitem(Line; "Sales Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = Header;
                DataItemTableView = sorting("Document No.", "Line No.");
                UseTemporary = true;
                column(LineNo_Line; "Line No.")
                {
                }
                column(AmountExcludingVAT_Line; Amount)
                {
                    AutoFormatExpression = "Currency Code";
                    AutoFormatType = 1;
                }
                column(AmountExcludingVAT_Line_Lbl; FieldCaption(Amount))
                {
                }
                column(AmountIncludingVAT_Line; "Amount Including VAT")
                {
                    AutoFormatExpression = Header."Currency Code";
                    AutoFormatType = 1;
                }
                column(AmountIncludingVAT_Line_Lbl; FieldCaption("Amount Including VAT"))
                {
                    AutoFormatExpression = Header."Currency Code";
                    AutoFormatType = 1;
                }
                column(Description_Line; Description)
                {
                }
                column(Description_Line_Lbl; FieldCaption(Description))
                {
                }
                column(LineDiscountPercent_Line; "Line Discount %")
                {
                }

                column(LineAmount_Line_Lbl; FieldCaption("Line Amount"))
                {
                }
                column(ItemNo_Line; "No.")
                {
                }
                column(ItemNo_Line_Lbl; FieldCaption("No."))
                {
                }
                column(ItemReferenceNo_Line; "Item Reference No.")
                {
                }
                column(ItemReferenceNo_Line_Lbl; FieldCaption("Item Reference No."))
                {
                }
                column(ShipmentDate_Line; Format("Shipment Date"))
                {
                }
            }
  
        }

    }
    
    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {
                        
                    // }
                }
            }
        }
    
        actions
        {
            area(processing)
            {
                action(LayoutName)
                {
                    
                }
            }
        }
    }

    // requestpage
    // {
    //     SaveValues = true;

    //     layout
    //     {
    //         area(content)
    //         {
    //             group(Options)
    //             {
    //                 Caption = 'Options';
    //                 field(LogInteraction; LogInteraction)
    //                 {
    //                     ApplicationArea = Basic, Suite;
    //                     Caption = 'Log Interaction';
    //                     Enabled = LogInteractionEnable;
    //                     ToolTip = 'Specifies that interactions with the contact are logged.';
    //                 }
    //                 field(ArchiveDocument; ArchiveDocument)
    //                 {
    //                     ApplicationArea = Basic, Suite;
    //                     Caption = 'Archive Document';
    //                     ToolTip = 'Specifies if the document is archived after you preview or print it.';

    //                     trigger OnValidate()
    //                     begin
    //                         if not ArchiveDocument then
    //                             LogInteraction := false;
    //                     end;
    //                 }
    //             }
    //         }
    //     }
    // }
    
    rendering
    {
         layout("AALFLFLeistung.rdlc")
        {
            Type = RDLC;
            LayoutFile = './src/report/AALFLFLeistung.rdlc';
            Caption = 'Standard AALF LF-Leistung (RDLC)';
            Summary = 'Standard LF-Leistung.';
        }
    }

    trigger OnInitReport()
    var
        SalesHeader: Record "Sales Header";
        IsHandled: Boolean;
    begin
        //GLSetup.Get();
        CompanyInfo.SetAutoCalcFields(Picture);
        CompanyInfo.Get();
        //SalesSetup.Get();
        CompanyInfo.VerifyAndSetPaymentInfo();

        // if SalesHeader.GetLegalStatement() <> '' then
        //     LegalStatementLbl := SalesHeader.GetLegalStatement();

        //IsHandled := false;
        //OnInitReportForGlobalVariable(IsHandled, LegalOfficeTxt, LegalOfficeLbl, CustomGiroTxt, CustomGiroLbl, LegalStatementLbl);
    end;
    
    var
        CompanyInfo: Record "Company Information";

        myInt: Integer;
        CustAddr: array[8] of Text[100];
        ShipToAddr: array[8] of Text[100];
        CompanyAddr: array[8] of Text[100];
}