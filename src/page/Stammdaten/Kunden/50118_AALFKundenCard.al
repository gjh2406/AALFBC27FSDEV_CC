
page 50118 AALFKundenCard
{
    ApplicationArea = All;
    Caption = 'AALF-Kunden-Card';
    PageType = Card;
    RefreshOnActivate = true;
    //DeleteAllowed = false;
    SourceTable = Customer;
    UsageCategory = Administration;

    layout
    {

        area(content)
        {

            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    caption = 'Nummer';
                    Editable = false;
                }
                field("Search Name"; Rec."Search Name")
                {
                    Caption = 'Such-Name';
                    Importance = promoted; //standard=zeigt feld auf der seite (default); promoted = zeigt feld auf seite und im Kopf der Gruppe; advanced=versteckt das feld
                }
            }
            group(Statistik)
            {
                // Neue Felder 
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Gesamt-SALDO';
                    trigger OnDrillDown()
                    begin
                        Rec.OpenCustomerLedgerEntries(false);
                    end;
                }

                field("Balance Due (LCY)"; Rec."Balance Due (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Gesamt-SALDO per Heute';
                    trigger OnDrillDown()
                    begin
                        Rec.OpenCustomerLedgerEntries(true);
                    end;
                }
                field("Credit Limit (LCY)"; Rec."Credit Limit (LCY)")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Kreditlimit';
                    StyleExpr = StyleTxt;
                    trigger OnValidate()
                    begin
                        SetCreditLimitStyle();
                    end;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Gesperrt';
                }

                field(TotalSales2; CustSalesLCY)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Gesamtumsatz - Geschäftsjahr';
                    Style = Strong;
                    StyleExpr = true;
                    Editable = false;
                    ToolTip = 'Specifies your total sales turnover with the customer in the current fiscal year. It is calculated from amounts excluding VAT on all completed and open invoices and credit memos.';

                    trigger OnDrillDown()
                    begin
                        OpenCurrFiscalYearCustLedgerEntries();
                    end;
                }
                field("CustSalesLCY - CustProfit - AdjmtCostLCY"; CustSalesLCY - CustProfit - AdjmtCostLCY)
                {
                    ApplicationArea = Basic, Suite;
                    AutoFormatType = 1;
                    Caption = 'Kosten';
                    ToolTip = 'Specifies how much cost you have incurred from the customer in the current fiscal year.';
                }
                field(AdjCustProfit; AdjCustProfit)
                {
                    ApplicationArea = Basic, Suite;
                    AutoFormatType = 1;
                    Caption = 'DB';
                    Editable = false;
                    //Importance = Additional;
                    ToolTip = 'Specifies how much profit you have made from the customer in the current fiscal year.';
                }
                field(AdjProfitPct; AdjProfitPct)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'DB %';
                    DecimalPlaces = 1 : 1;
                    Editable = false;
                    //Importance = Additional;
                    ToolTip = 'Specifies how much profit you have made from the customer in the current fiscal year, expressed as a percentage of the customer''s total sales.';
                }

            }



            group(Adresse)
            {
                Caption = 'Adresse';

                // Felder: Anrede, Name3+4
                field(Anrede; Rec.Anrede)
                {
                }
                field(Name; Rec.Name)
                {
                    Importance = promoted;
                }
                field("Name 2"; Rec."Name 2")
                {
                }
                field("Name 3"; Rec.Name3)
                {
                }
                field("Name 4"; Rec.Name4)
                {
                }
                field(Address; Rec.Address)
                {
                    Importance = promoted;
                }
                field("Address 2"; Rec."Address 2")
                {
                }
                field(PLZ; Rec."Post Code")
                {
                    Importance = promoted;
                }
                field(City; Rec.City)
                {
                    Importance = promoted;
                }
                field(country; Rec."Country/Region Code")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Phone No."; Rec."Phone No.")
                {
                }
            }

            group(Parameter)
            {
                Caption = 'Parameter';

                field("UID-Nr"; Rec."VAT Registration No.")
                {
                }
                field("EU-Kunde"; Rec."VAT Bus. Posting Group")
                {
                }
                field("Kunden-Buchungsgrp."; Rec."Customer Posting Group")
                {
                }
                field("Geschäfts-Buchungsgrp."; Rec."Gen. Bus. Posting Group")
                {
                }
                field("Kondition"; Rec."Invoice Disc. Code")
                {
                }
                field("Payment-Term"; Rec."Payment Terms Code")
                {
                    Importance = promoted;
                }
                field("Preis-Anzeige-mit-MWST"; Rec."Prices Including VAT")
                {
                }
                field("AALFKNr"; Rec.AALFKNr)
                {
                    Editable = false;
                }
            }

            group(Systeminfo)
            {
                Caption = 'Systeminfo';

                field("Last SysModified User"; Rec.SystemModifiedBy)
                {
                }
                field("Last SysModified Date"; Rec.SystemModifiedAt)
                {
                }
                field("Last Modified"; Rec."Last Date Modified")
                {
                }

            }
        }

        area(FactBoxes)
        {
            part("KundenFactBox"; "KundenFactBox")
            {
                ApplicationArea = All;
                //provider = SalesLines;
                SubPageLink = "Sell-to Customer No." = FIELD("No.");

            }
            part("KundenFactBoxProj"; "KundenFactBoxProj")
            {
                ApplicationArea = All;
                //provider = SalesLines;
                SubPageLink = "Bill-to Customer No." = FIELD("No.");

            }
            part("KundenFactBoxServiceItem"; KundenFactBoxService)
            {
                ApplicationArea = Service;
                //provider = SalesLines;
                SubPageLink = "Customer No." = FIELD("No.");

            }
            
            part(SalesHistSelltoFactBox; "Sales Hist. Sell-to FactBox")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "No." = field("No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
            }           

            part(CustomerStatisticsFactBox; "Customer Statistics FactBox")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "No." = field("No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
            }

        }

    }

    actions
    {
        area(Navigation)
        {
            action("&New")
            {
                ApplicationArea = All;
                Caption = 'Kunden-Vorlage anwenden';
                Image = NewCustomer;
                ToolTip = 'Verwenden einer Kunden-Vorlage';

                trigger OnAction()
                var
                begin
                    AALFKundeNeuAusVorlage();
                end;
            }

            group("&Prices") //TODO - Preisabruf 
            {
                Caption = 'Kundenpreise';
                Image = Price;

                action("&Item")
                {
                    ApplicationArea = Suite;
                    Caption = 'Artikelpreise';
                    Image = Item;
                    //Visible = not ExtendedPriceEnabled;
                    //RunObject = Page "Sales Prices";
                    //RunPageLink = "Job No." = FIELD("No.");
                    ToolTip = 'Verwaltet/Zeigt die Kundenpreise';
                    //ObsoleteState = Pending;
                    //ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    //ObsoleteTag = '17.0';
                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        SalesPrice: Record "Sales Price";
                    begin
                        SalesPrice.SetCurrentKey("Sales Type", "Sales Code");
                        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::Customer);
                        SalesPrice.SetRange("Sales Code", Rec."No.");
                        Page.Run(Page::"Sales Prices", SalesPrice);
                    end;
                }

            }
            group(History)
            {
                Caption = 'Posten';
                Image = History;

                action("Ledger E&ntries")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posten';
                    Image = CustomerLedger;
                    RunObject = Page "Customer Ledger Entries";
                    RunPageLink = "Customer No." = field("No.");
                    RunPageView = sorting("Customer No.")
                                  order(descending);
                    RunPageMode = View;
                    ShortCutKey = 'Ctrl+F7';
                    ToolTip = 'Zeige die Posten';
                }

            }

        }
        area(Processing)
        {

            //Defines action that display under the 'Actions' menu.

            action("AALF: Neues Projekt")
            {
                ApplicationArea = All;
                Caption = 'Neues Projekt';
                Image = Job;
                RunObject = Page "AALFNGProjekteCard";
                RunPageLink = "Sell-to Customer No." = FIELD("No.");
                RunPageMode = Create;
                ToolTip = 'Erzeuge neues Projekt für den Kunden.';
            }
            action("AALF: Neues Angebot")
            {

                ApplicationArea = All;
                Caption = 'Neues Angebot';
                Image = NewSalesQuote;
                RunObject = Page "Sales Quote";
                RunPageLink = "Sell-to Customer No." = FIELD("No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Angebot for the customer.';
            }
            action("AALF: Neuer Auftrag")
            {
                ApplicationArea = All;
                Caption = 'Neuer Auftrag';
                Image = Sales;
                RunObject = Page "Sales Order";
                RunPageLink = "Sell-to Customer No." = FIELD("No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Order for the customer.';
            }
            action("AALF: Neue Leistung")
            {
                ApplicationArea = All;
                Caption = 'Neue Leistung';
                Image = SalesShipment;
                RunObject = Page "Sales LFLeistungen";
                RunPageLink = "Sell-to Customer No." = FIELD("No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Invoice for the customer.';
            }
            action("AALF: Neue Rechnung")
            {
                ApplicationArea = All;
                Caption = 'Neue Rechnung';
                Image = Invoice;
                RunObject = Page "Sales Invoice";
                RunPageLink = "Sell-to Customer No." = FIELD("No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Invoice for the customer.';
            }
        }
    }

    // actions
    // {
    //    area(Navigation)
    //    {

    //     action("Edit")
    //     {
    //         Caption = 'Edit';
    //         ApplicationArea = All;
    //         Promoted = true;
    //         PromotedCategory = Process;
    //         PromotedIsBig = true;
    //         trigger OnAction()
    //         var
    //             CustomerCard: Page "AALFKundenCard";
    //         begin
    //             APES.APE(NC);
    //             CustomerCard.SetRecord(Rec);
    //             CurrPage.Close();
    //             CustomerCard.Editable := true;
    //             CustomerCard.Run();

    //         end;
    //     }

    //     action("Save")
    //     {
    //         Caption = 'Save';
    //         ApplicationArea = All;
    //         Promoted = true;
    //         PromotedCategory = Process;
    //         PromotedIsBig = true;
    //         trigger OnAction()            
    //         var
    //         CustomerCard: Page "AALFKundenCard";
    //         begin
    //             APES.APS(NC);
    //             CustomerCard.SetRecord(Rec);
    //             CurrPage.Close();
    //             CustomerCard.Editable := false;
    //             CustomerCard.Run();
    //         end;
    //     }

    //   }

    // }

    trigger OnInit()
    begin
        // wird setzen für das Kennzeichen auf KundenCard für die CodeUnit
        NC := 'KC';
    end;

    trigger OnOpenPage();
    var
    begin
        // wir prüfen ob false gesetzt ist = ViewMode bzw. nicht Editable
        //if apes.RPES(NC) = false then
        //    CurrPage.Editable(false);
        _ProjektnummerAufNull();
    end;

    trigger OnClosePage()
    var
    begin
        // wir setzen immer bei schließen den Wert auf False zurück
        APES.APS(NC);
    end;

    trigger OnAfterGetCurrRecord()
    var
        ClientTypeManagement: Codeunit "Client Type Management";
    begin
        // if GuiAllowed() then
        //     OnAfterGetCurrRecordFunc()
        // else
        // if ClientTypeManagement.GetCurrentClientType() in [ClientType::ODataV4, ClientType::Api] then
        //     OnAfterGetCurrRecordFuncOData()
        // else
        StartBackgroundCalculations();
    end;

    procedure AALFKundeNeuAusVorlage()
    var
        ACT: record "Customer Templ.";
        ACTL: page "Select Customer Templ. List";
    begin
        if page.RunModal(Page::"Select Customer Templ. List", ACT) = ACTION::LookupOK then begin
            ACT.SetFilter(Code, ACT.Code);
            if ACT.find() then
                //message('Ausgwwähltes Template %1 ', ACT.Code);
                AALFCustomerInsert(ACT);
        end;
        // if ACTL.RunModal() = ACTION::LookupOK then begin
        //     //message('Ausgwwählte LF-Leistungen %1 ', ASP.GetSelectionFilter());
        //     ASL.Setfilter("Document No.", ACTL.GetSelectionFilter());
        //     if ASL.FindSet() then
        //     repeat
        //         AALFLFLeistungItemInsert(ASL);
        //     until ASL.Next() = 0;
        // end;
    end;

    local procedure AALFCustomerInsert(CustomerTemplate: record "Customer Templ.")
    var
        ACNeu: record Customer;
        LineNo: integer;

    begin

        rec."Territory Code" := CustomerTemplate."Territory Code";
        rec."Global Dimension 1 Code" := CustomerTemplate."Global Dimension 1 Code";
        rec."Global Dimension 2 Code" := CustomerTemplate."Global Dimension 2 Code";
        rec."Customer Posting Group" := CustomerTemplate."Customer Posting Group";
        rec."Currency Code" := CustomerTemplate."Currency Code";
        rec."Invoice Disc. Code" := CustomerTemplate."Invoice Disc. Code";
        rec."Customer Price Group" := CustomerTemplate."Customer Price Group";
        rec."Customer Disc. Group" := CustomerTemplate."Customer Disc. Group";
        rec."Country/Region Code" := CustomerTemplate."Country/Region Code";
        rec."Allow Line Disc." := CustomerTemplate."Allow Line Disc.";
        rec."Gen. Bus. Posting Group" := CustomerTemplate."Gen. Bus. Posting Group";
        rec."VAT Bus. Posting Group" := CustomerTemplate."VAT Bus. Posting Group";
        rec.Validate("Payment Terms Code", CustomerTemplate."Payment Terms Code");
        rec.Validate("Payment Method Code", CustomerTemplate."Payment Method Code");
        rec."Prices Including VAT" := CustomerTemplate."Prices Including VAT";
        rec."Shipment Method Code" := CustomerTemplate."Shipment Method Code";



        // ASL.setrange("Document Type", rec."Document Type");
        // ASL.Setrange("Document No.", rec."Document No.");
        // if ASL.FindLast() then begin
        //     LineNo := ASL."Line No." + 10000
        // end else begin
        //         LineNo := 10000;                
        // end;
        // ASL.Reset();
        // ASL.Init();
        // ASL."Document Type" := Rec."Document Type";
        // ASL."Document No." := Rec."Document No.";
        // ASL."Line No." := LineNo;
        // ASL.Insert(true);   
        // ASL.Validate(Type, ASL.Type::Item);
        // ASL.Validate("No.", ALFItemNo);
        // ASL."Unit Price" := ALFUnitPrice;
        // ASL.Validate(Quantity, 1);   
        // ASL.Modify(true);
        // CurrPage.Update(false);

    end;

    procedure _ProjektnummerAufNull()
    var
        _PNR: Code[20];
    // Wir setzten die Projektnummer auf Null
    begin
        SetPrNr.SPN(_PNR);
    end;

    var
        APES: Codeunit AALFPagesEditSave;
        NC: text;
        SetPrNr: Codeunit SetGetPrNr;

    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        CalendarMgmt: Codeunit "Calendar Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        CustomerMgt: Codeunit "Customer Mgt.";
        FormatAddress: Codeunit "Format Address";
        PrivacyNotice: Codeunit "Privacy Notice";
        PrivacyNoticeRegistrations: Codeunit "Privacy Notice Registrations";
        LinkedVendorNo: Code[20];
        BalanceAsVendor: Decimal;
        StyleTxt: Text;
        CRMIntegrationEnabled: Boolean;
        CDSIntegrationEnabled: Boolean;
        BlockedFilterApplied: Boolean;
        ExtendedPriceEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        OpenApprovalEntriesExistCurrUser: Boolean;
        IsPowerAutomatePrivacyNoticeApproved: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        NoFieldVisible: Boolean;
        BalanceExhausted: Boolean;
        Totals: Decimal;
        AmountOnPostedInvoices: Decimal;
        AmountOnPostedCrMemos: Decimal;
        AmountOnOutstandingInvoices: Decimal;
        AmountOnOutstandingCrMemos: Decimal;
        AdjmtCostLCY: Decimal;
        AdjCustProfit: Decimal;
        CustProfit: Decimal;
        AdjProfitPct: Decimal;
        CustInvDiscAmountLCY: Decimal;
        CustPaymentsLCY: Decimal;
        CustSalesLCY: Decimal;
        OverdueBalance: Decimal;
        OverduePaymentsMsg: Label 'Overdue Payments';
#pragma warning disable AA0470
        PostedInvoicesMsg: Label 'Posted Invoices (%1)', Comment = 'Invoices (5)';
        CreditMemosMsg: Label 'Posted Credit Memos (%1)', Comment = 'Credit Memos (3)';
        OutstandingInvoicesMsg: Label 'Ongoing Invoices (%1)', Comment = 'Ongoing Invoices (4)';
        OutstandingCrMemosMsg: Label 'Ongoing Credit Memos (%1)', Comment = 'Ongoing Credit Memos (4)';
#pragma warning restore AA0470
        ShowMapLbl: Label 'Show on Map';
        CustomerCardServiceCategoryTxt: Label 'Customer Card', Locked = true;
        PageBckGrndTaskStartedTxt: Label 'Page Background Task to calculate customer statistics for customer %1 started.', Locked = true, Comment = '%1 = Customer No.';
        PageBckGrndTaskCompletedTxt: Label 'Page Background Task to calculate customer statistics completed successfully.', Locked = true;
        ExpectedMoneyOwed: Decimal;
        TotalMoneyOwed: Decimal;
        AvgDaysToPay: Decimal;
        FoundationOnly: Boolean;
        CanCancelApprovalForRecord: Boolean;
        EnabledApprovalWorkflowsExist: Boolean;
        AnyWorkflowExists: Boolean;
        NewMode: Boolean;
        WorkFlowEventFilter: Text;
        CaptionTxt: Text;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        IsSaaS: Boolean;
        IsCountyVisible: Boolean;
        IsAllowMultiplePostingGroupsVisible: Boolean;
        StatementFileNameTxt: Label 'Statement', Comment = 'Shortened form of ''Customer Statement''';
        LoadOnDemand: Boolean;
        PrevCustNo: Code[20];
        PrevCountryCode: Code[10];
        BackgroundTaskId: Integer;
        BalanceAsVendorEnabled: Boolean;
        PaymentsThisYearTxt: Label 'Payments This Year as of %1', Comment = '%1 = Current Fiscal Year Filter';

    protected var
        ContactEditable: Boolean;
        IsOfficeAddin: Boolean;
        NoPostedInvoices: Integer;
        NoPostedCrMemos: Integer;
        NoOutstandingInvoices: Integer;
        NoOutstandingCrMemos: Integer;
        AttentionToPaidDay: Boolean;
        DaysPastDueDate: Decimal;

    [TryFunction]
    local procedure TryGetDictionaryValueFromKey(var DictionaryToLookIn: Dictionary of [Text, Text]; KeyToSearchFor: Text; var ReturnValue: Text)
    begin
        ReturnValue := DictionaryToLookIn.Get(KeyToSearchFor);
    end;

    local procedure OpenCurrFiscalYearCustLedgerEntries()
    var
        CustLedgerEntries: Record "Cust. Ledger Entry";
    begin
        CustLedgerEntries.SetCurrentKey("Customer No.", "Posting Date", "Currency Code");
        CustLedgerEntries.SetRange("Customer No.", Rec."No.");
        CustLedgerEntries.SetFilter("Posting Date", CustomerMgt.GetCurrentYearFilter());
        Page.Run(0, CustLedgerEntries);
    end;

    local procedure SetCreditLimitStyle()
    begin
        StyleTxt := '';
        BalanceExhausted := false;
        if Rec."Credit Limit (LCY)" > 0 then
            BalanceExhausted := Rec."Balance (LCY)" >= Rec."Credit Limit (LCY)";
        if BalanceExhausted then
            StyleTxt := 'Unfavorable';
    end;

    local procedure OnAfterGetCurrRecordFuncOData()
    begin
        CustomerMgt.CalculateStatistic(Rec, AdjmtCostLCY, AdjCustProfit, AdjProfitPct, CustInvDiscAmountLCY, CustPaymentsLCY, CustSalesLCY, CustProfit);
    end;

    local procedure StartBackgroundCalculations()
    var
        CustomerCardCalculations: Codeunit "AALF Customer Card Calc";
        Args: Dictionary of [Text, Text];
        IsHandled: Boolean;
    begin
        OnBeforeStartBackgroundCalculations(Rec, IsHandled);
        if IsHandled then
            exit;

        if Rec."No." = PrevCustNo then
            exit;
        PrevCustNo := Rec."No.";
        if (BackgroundTaskId <> 0) then
            CurrPage.CancelBackgroundTask(BackgroundTaskId);

        DaysPastDueDate := 0;
        ExpectedMoneyOwed := 0;
        AvgDaysToPay := 0;
        TotalMoneyOwed := 0;
        AttentionToPaidDay := false;
        AmountOnPostedInvoices := 0;
        AmountOnPostedCrMemos := 0;
        AmountOnOutstandingInvoices := 0;
        AmountOnOutstandingCrMemos := 0;
        Totals := 0;
        AdjmtCostLCY := 0;
        AdjCustProfit := 0;
        AdjProfitPct := 0;
        CustInvDiscAmountLCY := 0;
        CustPaymentsLCY := 0;
        CustSalesLCY := 0;
        CustProfit := 0;
        NoPostedInvoices := 0;
        NoPostedCrMemos := 0;
        NoOutstandingInvoices := 0;
        NoOutstandingCrMemos := 0;
        OverdueBalance := 0;
        LinkedVendorNo := '';
        BalanceAsVendor := 0;
        BalanceAsVendorEnabled := false;

        Args.Add(CustomerCardCalculations.GetCustomerNoLabel(), Rec."No.");
        Args.Add(CustomerCardCalculations.GetFiltersLabel(), Rec.GetView());
        Args.Add(CustomerCardCalculations.GetWorkDateLabel(), Format(WorkDate()));

        CurrPage.EnqueueBackgroundTask(BackgroundTaskId, Codeunit::"AALF Customer Card Calc", Args);

        Session.LogMessage('0000D4Q', StrSubstNo(PageBckGrndTaskStartedTxt, Rec.SystemId), Verbosity::Normal, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, 'Category', CustomerCardServiceCategoryTxt);
    end;

    trigger OnPageBackgroundTaskCompleted(TaskId: Integer; Results: Dictionary of [Text, Text])
    var
        CustomerCardCalculations: Codeunit "AALF Customer Card Calc";
        DictionaryValue: Text;
    begin
        if (TaskId = BackgroundTaskId) then begin
            if Results.Count() = 0 then
                exit;

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAvgDaysPastDueDateLabel(), DictionaryValue) then
                Evaluate(DaysPastDueDate, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetExpectedMoneyOwedLabel(), DictionaryValue) then
                Evaluate(ExpectedMoneyOwed, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAvgDaysToPayLabel(), DictionaryValue) then
                Evaluate(AvgDaysToPay, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAmountOnPostedInvoicesLabel(), DictionaryValue) then
                Evaluate(AmountOnPostedInvoices, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAmountOnPostedCrMemosLabel(), DictionaryValue) then
                Evaluate(AmountOnPostedCrMemos, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAmountOnOutstandingInvoicesLabel(), DictionaryValue) then
                Evaluate(AmountOnOutstandingInvoices, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAmountOnOutstandingCrMemosLabel(), DictionaryValue) then
                Evaluate(AmountOnOutstandingCrMemos, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetTotalsLabel(), DictionaryValue) then
                Evaluate(Totals, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAdjmtCostLCYLabel(), DictionaryValue) then
                Evaluate(AdjmtCostLCY, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAdjCustProfitLabel(), DictionaryValue) then
                Evaluate(AdjCustProfit, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetAdjProfitPctLabel(), DictionaryValue) then
                Evaluate(AdjProfitPct, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetCustInvDiscAmountLCYLabel(), DictionaryValue) then
                Evaluate(CustInvDiscAmountLCY, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetCustPaymentsLCYLabel(), DictionaryValue) then
                Evaluate(CustPaymentsLCY, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetCustSalesLCYLabel(), DictionaryValue) then
                Evaluate(CustSalesLCY, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetCustProfitLabel(), DictionaryValue) then
                Evaluate(CustProfit, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetNoPostedInvoicesLabel(), DictionaryValue) then
                Evaluate(NoPostedInvoices, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetNoPostedCrMemosLabel(), DictionaryValue) then
                Evaluate(NoPostedCrMemos, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetNoOutstandingInvoicesLabel(), DictionaryValue) then
                Evaluate(NoOutstandingInvoices, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetNoOutstandingCrMemosLabel(), DictionaryValue) then
                Evaluate(NoOutstandingCrMemos, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetOverdueBalanceLabel(), DictionaryValue) then
                Evaluate(OverdueBalance, DictionaryValue);

            if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetLinkedVendorNoLabel(), DictionaryValue) then
                LinkedVendorNo := CopyStr(DictionaryValue, 1, MaxStrLen(LinkedVendorNo));
            BalanceAsVendorEnabled := LinkedVendorNo <> '';
            if BalanceAsVendorEnabled then
                if TryGetDictionaryValueFromKey(Results, CustomerCardCalculations.GetBalanceAsVendorLabel(), DictionaryValue) then
                    Evaluate(BalanceAsVendor, DictionaryValue);

            AttentionToPaidDay := DaysPastDueDate > 0;
            TotalMoneyOwed := Rec."Balance (LCY)" + ExpectedMoneyOwed;

            Session.LogMessage('0000D4R', PageBckGrndTaskCompletedTxt, Verbosity::Normal, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, 'Category', CustomerCardServiceCategoryTxt);
        end;
    end;


    [IntegrationEvent(true, false)]
    local procedure OnBeforeStartBackgroundCalculations(var Customer: Record Customer; var IsHandled: Boolean)
    begin
    end;
}

pageextension 50119 AALFCustomerLookupExt extends "Customer Lookup"
{
    CardPageId = AALFKundenCard;
}

codeunit 50111 "AALF Customer Card Calc"
{
    trigger OnRun()
    var
        Customer: record Customer;
        AgedAccReceivable: Codeunit "Aged Acc. Receivable";
        CustomerMgt: Codeunit "Customer Mgt.";
        Params: Dictionary of [Text, Text];
        Results: Dictionary of [Text, Text];
        CustomerNo: Code[20];
        CustomerFilters: Text;
        AmountOnPostedInvoices: Decimal;
        AmountOnPostedCrMemos: Decimal;
        AmountOnOutstandingInvoices: Decimal;
        AmountOnOutstandingCrMemos: Decimal;
        Totals: Decimal;
        AdjmtCostLCY: Decimal;
        AdjCustProfit: Decimal;
        AdjProfitPct: Decimal;
        CustInvDiscAmountLCY: Decimal;
        CustPaymentsLCY: Decimal;
        CustSalesLCY: Decimal;
        CustProfit: Decimal;
        NoPostedInvoices: Integer;
        NoPostedCrMemos: Integer;
        NoOutstandingInvoices: Integer;
        NoOutstandingCrMemos: Integer;
        NewWorkDate: Date;
        BalanceAsVendor: Decimal;
        LinkedVendorNo: Code[20];
    begin
        Params := Page.GetBackgroundParameters();
        CustomerNo := CopyStr(Params.Get(GetCustomerNoLabel()), 1, MaxStrLen(CustomerNo));
        if not Customer.Get(CustomerNo) then
            exit;
        CustomerFilters := Params.Get(GetFiltersLabel());
        if CustomerFilters <> '' then
            Customer.SetView(CustomerFilters);
        if Evaluate(NewWorkDate, Params.Get(GetWorkDateLabel())) then
            WorkDate := NewWorkDate;
        AmountOnPostedInvoices := CustomerMgt.CalcAmountsOnPostedInvoices(Customer."No.", NoPostedInvoices);
        AmountOnPostedCrMemos := CustomerMgt.CalcAmountsOnPostedCrMemos(Customer."No.", NoPostedCrMemos);
        AmountOnOutstandingInvoices := CustomerMgt.CalculateAmountsOnUnpostedInvoices(Customer."No.", NoOutstandingInvoices);
        AmountOnOutstandingCrMemos := CustomerMgt.CalculateAmountsOnUnpostedCrMemos(Customer."No.", NoOutstandingCrMemos);
        Totals := AmountOnPostedInvoices + AmountOnPostedCrMemos + AmountOnOutstandingInvoices + AmountOnOutstandingCrMemos;

        CustomerMgt.CalculateStatistic(
          Customer,
          AdjmtCostLCY, AdjCustProfit, AdjProfitPct,
          CustInvDiscAmountLCY, CustPaymentsLCY, CustSalesLCY,
          CustProfit);

        BalanceAsVendor := Customer.GetBalanceAsVendor(LinkedVendorNo);

        Results.Add(GetAvgDaysPastDueDateLabel(), Format(AgedAccReceivable.InvoicePaymentDaysAverage(Customer."No.")));
        Results.Add(GetExpectedMoneyOwedLabel(), Format(CustomerMgt.CalculateAmountsWithVATOnUnpostedDocuments(Customer."No.")));
        Results.Add(GetAvgDaysToPayLabel(), Format(CustomerMgt.AvgDaysToPay(Customer."No.")));
        Results.Add(GetAmountOnPostedInvoicesLabel(), Format(AmountOnPostedInvoices));
        Results.Add(GetAmountOnPostedCrMemosLabel(), Format(AmountOnPostedCrMemos));
        Results.Add(GetAmountOnOutstandingInvoicesLabel(), Format(AmountOnOutstandingInvoices));
        Results.Add(GetAmountOnOutstandingCrMemosLabel(), Format(AmountOnOutstandingCrMemos));
        Results.Add(GetTotalsLabel(), Format(Totals));
        Results.Add(GetAdjmtCostLCYLabel(), Format(AdjmtCostLCY));
        Results.Add(GetAdjCustProfitLabel(), Format(AdjCustProfit));
        Results.Add(GetAdjProfitPctLabel(), Format(AdjProfitPct));
        Results.Add(GetCustInvDiscAmountLCYLabel(), Format(CustInvDiscAmountLCY));
        Results.Add(GetCustPaymentsLCYLabel(), Format(CustPaymentsLCY));
        Results.Add(GetCustSalesLCYLabel(), Format(CustSalesLCY));
        Results.Add(GetCustProfitLabel(), Format(CustProfit));
        Results.Add(GetNoPostedInvoicesLabel(), Format(NoPostedInvoices));
        Results.Add(GetNoPostedCrMemosLabel(), Format(NoPostedCrMemos));
        Results.Add(GetNoOutstandingInvoicesLabel(), Format(NoOutstandingInvoices));
        Results.Add(GetNoOutstandingCrMemosLabel(), Format(NoOutstandingCrMemos));
        Results.Add(GetOverdueBalanceLabel(), Format(Customer.CalcOverdueBalance()));
        Results.Add(GetBalanceAsVendorLabel(), Format(BalanceAsVendor));
        Results.Add(GetLinkedVendorNoLabel(), Format(LinkedVendorNo));

        Page.SetBackgroundTaskResult(Results);
    end;

    var
        ExpectedMoneyOwedLbl: label 'Expected Money Owed', Locked = true;
        AvgDaysPastDueDateLbl: label 'Avg. Days Past Due', Locked = true;
        AvgDaysToPayLbl: label 'Avg. Days to pay', Locked = true;
        AmountOnPostedInvoicesLbl: label 'Amount on Posted Invoices', Locked = true;
        AmountOnPostedCrMemosLbl: label 'Amount On Posted Cr. Memos', Locked = true;
        AmountOnOutstandingInvoicesLbl: label 'Amount On Outstanding Invoices', Locked = true;
        AmountOnOutstandingCrMemosLbl: label 'Amount On Outstanding Cr. Memos', Locked = true;
        TotalsLbl: label 'Totals', Locked = true;
        AdjmtCostLCYLbl: label 'Adjmt. Cost LCY', Locked = true;
        AdjCustProfitLbl: label 'Adj. Cust Profit', Locked = true;
        AdjProfitPctLbl: label 'Adj. Profit Pct.', Locked = true;
        CustInvDiscAmountLCYLbl: label 'Cust. Inv. Disc. Amount LCY', Locked = true;
        CustPaymentsLCYLbl: label 'Cust. Payments LCY', Locked = true;
        CustSalesLCYLbl: label 'Cust. Sales LCY', Locked = true;
        CustProfitLbl: label 'Cust. Profit', Locked = true;
        NoPostedInvoicesLbl: label 'No. Posted Invoices', Locked = true;
        NoPostedCrMemosLbl: label 'No. Posted Cr. Memos', Locked = true;
        NoOutstandingInvoicesLbl: label 'No. Outstanding Invoices', Locked = true;
        NoOutstandingCrMemosLbl: label 'No. Outstanding Cr. Memos', Locked = true;
        OverdueBalanceLbl: label 'Overdue Balance', Locked = true;
        CustomerNoLbl: label 'Customer No.', Locked = true;
        FiltersLbl: label 'Filters', Locked = true;
        BalanceAsVendorLbl: Label 'BalanceAsVendor', Locked = true;
        LinkedVendorNoLbl: Label 'LinkedVendorNo', Locked = true;
        WorkDateLbl: label 'Work Date', Locked = true;

    internal procedure GetWorkDateLabel(): Text
    begin
        exit(WorkDateLbl);
    end;

    internal procedure GetExpectedMoneyOwedLabel(): Text
    begin
        exit(ExpectedMoneyOwedLbl);
    end;

    internal procedure GetAvgDaysPastDueDateLabel(): Text
    begin
        exit(AvgDaysPastDueDateLbl);
    end;

    internal procedure GetAvgDaysToPayLabel(): Text
    begin
        exit(AvgDaysToPayLbl);
    end;

    internal procedure GetCustomerNoLabel(): Text
    begin
        exit(CustomerNoLbl);
    end;

    internal procedure GetAmountOnPostedInvoicesLabel(): Text
    begin
        exit(AmountOnPostedInvoicesLbl);
    end;

    internal procedure GetAmountOnPostedCrMemosLabel(): Text
    begin
        exit(AmountOnPostedCrMemosLbl);
    end;

    internal procedure GetAmountOnOutstandingInvoicesLabel(): Text
    begin
        exit(AmountOnOutstandingInvoicesLbl);
    end;

    internal procedure GetAmountOnOutstandingCrMemosLabel(): Text
    begin
        exit(AmountOnOutstandingCrMemosLbl);
    end;

    internal procedure GetTotalsLabel(): Text
    begin
        exit(TotalsLbl);
    end;

    internal procedure GetAdjmtCostLCYLabel(): Text
    begin
        exit(AdjmtCostLCYLbl);
    end;

    internal procedure GetAdjCustProfitLabel(): Text
    begin
        exit(AdjCustProfitLbl);
    end;

    internal procedure GetAdjProfitPctLabel(): Text
    begin
        exit(AdjProfitPctLbl);
    end;

    internal procedure GetCustInvDiscAmountLCYLabel(): Text
    begin
        exit(CustInvDiscAmountLCYLbl);
    end;

    internal procedure GetCustPaymentsLCYLabel(): Text
    begin
        exit(CustPaymentsLCYLbl);
    end;

    internal procedure GetCustSalesLCYLabel(): Text
    begin
        exit(CustSalesLCYLbl);
    end;

    internal procedure GetCustProfitLabel(): Text
    begin
        exit(CustProfitLbl);
    end;

    internal procedure GetNoPostedInvoicesLabel(): Text
    begin
        exit(NoPostedInvoicesLbl);
    end;

    internal procedure GetNoPostedCrMemosLabel(): Text
    begin
        exit(NoPostedCrMemosLbl);
    end;

    internal procedure GetNoOutstandingInvoicesLabel(): Text
    begin
        exit(NoOutstandingInvoicesLbl);
    end;

    internal procedure GetNoOutstandingCrMemosLabel(): Text
    begin
        exit(NoOutstandingCrMemosLbl);
    end;

    internal procedure GetOverdueBalanceLabel(): Text
    begin
        exit(OverdueBalanceLbl);
    end;

    internal procedure GetFiltersLabel(): Text
    begin
        exit(FiltersLbl);
    end;

    internal procedure GetBalanceAsVendorLabel(): Text
    begin
        exit(BalanceAsVendorLbl);
    end;

    internal procedure GetLinkedVendorNoLabel(): Text
    begin
        exit(LinkedVendorNoLbl);
    end;
}

