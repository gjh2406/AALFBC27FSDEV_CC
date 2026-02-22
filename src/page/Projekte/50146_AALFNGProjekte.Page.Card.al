/// <summary>
/// Page AALFNGProjekteCard (ID 50146).
/// </summary>
page 50146 AALFNGProjekteCard
{
    ApplicationArea = All;
    Caption = 'AALF-Projekt Details';
    PageType = Card;
    SourceTable = Job;
    RefreshOnActivate = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    trigger OnValidate()

                    begin
                        SetPrNr.SPN(Rec."No.");
                    end;

                }
                field(Description; Rec.Description)
                {
                    ShowMandatory = true;
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Sell-to Name"; Rec."Sell-to Customer Name")
                {
                }
                field("Sell-to Address"; Rec."Sell-to Address")
                {
                }
                field("Sell-to Post Code"; Rec."Sell-to Post Code")
                {
                }
                field("Sell-to City"; Rec."Sell-to City")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Bill-to Name"; Rec."Bill-to Name")
                {
                }
                field("Bill-to Address"; Rec."Bill-to Address")
                {
                }
                field("Bill-to Post Code"; Rec."Bill-to Post Code")
                {
                }
                field("Bill-to City"; Rec."Bill-to City")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Comment; Rec.Comment)
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                }
                field("AALFLast Date Modified"; Rec.AALFLastDateModified)
                {
                    editable = false;
                }
                field("AALFProjektNr"; Rec."AALFProjektNr")
                {
                    Editable = false;
                }
            }
            part(JobTaskLines; "Job Task Lines Subform")
            {
                ApplicationArea = Jobs;
                Caption = 'Tasks';
                SubPageLink = "Job No." = field("No.");
                SubPageView = sorting("Job Task No.")
                              order(ascending);
                UpdatePropagation = Both;
                Editable = JobTaskLinesEditable;
                Enabled = JobTaskLinesEditable;
            }

            part("Sales Quote"; AALFNGSalesQuoteSub)
            {
                SubPageLink = "AALFProjektNr" = field("No."), "Document Type" = const(Quote);
                ApplicationArea = All;

            }
            part("Sales Order"; AALFNGSalesOrderSub)
            {
                SubPageLink = "AALFProjektNr" = field("No."), "Document Type" = const(Order);
                ApplicationArea = All;

            }
// TODO - Implement Sales LF-Leistung
            part("Sales Leistung"; AALFNGSalesLFLeistungSub)
            {
                SubPageLink = "AALFProjektNr" = field("No."), "Document Type" = const(LFLeistung);
                ApplicationArea = All;

            }
            part("Sales Invoice"; AALFNGSalesInvoiceSub)
            {
                SubPageLink = "AALFProjektNr" = field("No."), "Document Type" = const(Invoice);
                ApplicationArea = All;

            }
           
        }

        area(FactBoxes)
        {
            part("ProjekteFactBox"; "ProjekteFactBox")
            {
                ApplicationArea = All;
                //provider = SalesLines;
                SubPageLink = "Sell-to Customer No." = field("Sell-to Customer No."), "AALFProjektNr" = field("No.");

            }
           part(ProjektPreise; "ProjektePreiseFactBox")
            {
                ApplicationArea = Suite;
                SubPageLink = "No." = field("No."),
                              "Resource Filter" = field("Resource Filter"),
                              "Posting Date Filter" = field("Posting Date Filter"),
                              "Resource Gr. Filter" = field("Resource Gr. Filter"),
                              "Planning Date Filter" = field("Planning Date Filter");
                Visible = true;
            }
          part(ProjektKosten; "ProjekteKostenFactBox")
            {
                ApplicationArea = Suite;
                SubPageLink = "No." = field("No."),
                              "Resource Filter" = field("Resource Filter"),
                              "Posting Date Filter" = field("Posting Date Filter"),
                              "Resource Gr. Filter" = field("Resource Gr. Filter"),
                              "Planning Date Filter" = field("Planning Date Filter");
                Visible = true;
            }
            // part(DimensionSetEntriesFactBox; "Default Dimensions Factbox")
            // {
            //     ApplicationArea = Basic, Suite;
            //     SubPageLink = "Dimension Set ID" = FIELD("Dimension Set ID");
            // }
            part(DimensionSetEntriesFactBox; "Dimensions Factbox")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Table ID" = const(167),
                            "No." = field("No.");
            }


            part("Attached Documents List"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Documents';
                UpdatePropagation = Both;
                SubPageLink = "Table ID" = const(Database::"Job"),
                              "No." = field("No."),
                              "Document Type" = const(Quote);
            }

        }

    }

    actions
    {
        area(Navigation)
        {
            action(Customer)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Debitor';
                Image = Customer;
                RunObject = Page "AALFKundenCard";
                RunPageLink = "No." = field("Sell-to Customer No.");
                RunPageMode = View;
                ShortCutKey = 'Shift+F7';
                ToolTip = 'Zeigt Informationen zum Kunden';
            }

            group("&Prices") //TODO - Preisabruf 
            {
                Caption = 'Projekt Preise';
                Image = Price;
                // Visible = not ExtendedPriceEnabled;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                ObsoleteTag = '17.0';

                // action("&Resource")
                // {
                //     ApplicationArea = Suite;
                //     Caption = '&Resource';
                //     Image = Resource;
                //     // Visible = not ExtendedPriceEnabled;
                //     RunObject = Page "Job Resource Prices";
                //     RunPageLink = "Job No." = FIELD("No.");
                //     ToolTip = 'View this job''s resource prices.';
                //     ObsoleteState = Pending;
                //     ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                //     ObsoleteTag = '17.0';
                // }
                action("&Item")
                {
                    ApplicationArea = Suite;
                    Caption = 'Artikel Preise';
                    Image = Item;
                    //Visible = not ExtendedPriceEnabled;
                    RunObject = Page "Job Item Prices";
                    RunPageLink = "Job No." = FIELD("No.");
                    ToolTip = 'View this job''s item prices.';
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                    ObsoleteTag = '17.0';
                }

            }
        }

        area(Processing)
        {

            //Defines action that display under the 'Actions' menu.
            action("AALF: Neues Angebot")
            {

                //AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = All;
                Caption = 'Neues Angebot';
                Image = NewSalesQuote;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category4;
                //RunObject = Page "Sales Quote";
                //p_AALFProjektNr :=  FIELD("No.");
                
                RunObject = Page "Sales Quote";
                
                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Angebot for the customer.';
                //RunObject = Page "Sales Quote";
                
            }

            //Defines action that display under the 'Actions' menu.
            action("AALF: Neuer Auftrag")
            {
                //AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = All;
                Caption = 'Neuer Auftrag';
                Image = Sales;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category4;
                RunObject = Page "Sales Order";
                //RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No."), "AALFProjektNr" = FIELD("No.");
                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Order for the customer.';
                //RunObject = Page "Sales Order";
            }
            action("AALF: Neue Leistung")
            {
                //AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = All;
                Caption = 'Neue Leistung';
                Image = SalesShipment;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category4;
                RunObject = Page "Sales LFLeistungen";
                //RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No."), "AALFProjektNr" = FIELD("No.");
                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Work-Order for the customer.';
                //RunObject = Page "Sales Order";
            }
            action("AALF: Neue Rechnung")
            {
                //AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = All;
                Caption = 'Neue Rechnung';
                Image = Invoice;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Category4;
                RunObject = Page "Sales Invoice";
                //RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No."), "AALFProjektNr" = FIELD("No.");
                RunPageLink = "Sell-to Customer No." = FIELD("Sell-to Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales Invoice for the customer.';
                //RunObject = Page "Sales Order";
            }
        }

    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if (not DocNoVisible) and (Rec."No." = '') then begin
            Rec.SetCustomerFromFilter();
            //if Rec."Sell-to Customer No." <> '' then
                //Rec.SetReminderNo();
        end;
        rec.AALFLastDateModified := Today();
    end;

    trigger OnAfterGetRecord()
        begin            
            //rec.AALFProjektNr :=  rec."No.";
            SetPrNr.SPN(Rec."No.");
            JobTaskLinesEditable := Rec.CalcJobTaskLinesEditable();
        end;
    trigger OnOpenPage()
        begin
            SetPrNr.SPN(Rec."No.");
        end;
    trigger OnModifyRecord(): Boolean
    begin
         rec.AALFLastDateModified := Today();
    end;
          

    var
        SetPrNr: Codeunit SetGetPrNr;
        JobTaskLinesEditable: Boolean;
        DocNoVisible: Boolean;

 local procedure SetDocNoVisible()
    var
        DocumentNoVisibility: Codeunit DocumentNoVisibility;
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Reminder,FinChMemo,Job;
    begin
        DocNoVisible := DocumentNoVisibility.SalesDocumentNoIsVisible(DocType::Job, Rec."No.");
    end;


}
