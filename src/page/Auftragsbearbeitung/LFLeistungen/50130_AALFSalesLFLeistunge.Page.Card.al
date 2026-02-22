page 50130 "Sales LFLeistungen"
{
    ApplicationArea = All;
    Caption = 'AALF-LEISTUNGEN';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = const(LFLeistung));
    //SourceTableView = where(AALFProjektNr = Filter(<> ''), "Document Type" = const(LFLeistung));
    //SourceTableView = where("Document Type" = filter(LFLeistung));

    layout
        {
            area(content)
            {
                group(General)
                {
                    Caption = 'General';
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        Importance = Additional;
                        ToolTip = 'Specifies the number of the record.';
                        visible = false;
                    }
                    field("Sell-to Customer No.";rec."Sell-to Customer No.") 
                    {
                        ApplicationArea = All;
                        Caption = 'Customer No.';
                        Importance = Additional;
                        NotBlank = true;
                        ToolTip = 'Specifies the number of the customer who will receive the products and be billed by default.';

                        AboutTitle = 'Who is the quote for?';
                        AboutText = 'You can choose existing customers, or add new customers when you create quotes. Quotes can automatically choose special prices and discounts that you have set for each customer.';

                        trigger OnValidate()
                        begin
                            //IsSalesLinesEditable := Rec.SalesLinesEditable();
                            Rec.SelltoCustomerNoOnAfterValidate(Rec, xRec);
                            CurrPage.Update();
                        end;
                    }
                    field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Customer';
                        //Editable = false;
                        ToolTip = 'Specifies the name of customer at the sell-to address.';
                        Importance = Standard;
                        NotBlank = true;
                        //ToolTip = 'Specifies the number of the customer who will receive the products and be billed by default.';

                        AboutTitle = 'Who is the quote for?';
                        AboutText = 'You can choose existing customers, or add new customers when you create quotes. Quotes can automatically choose special prices and discounts that you have set for each customer.';

                        trigger OnValidate()
                        begin
                            //IsSalesLinesEditable := Rec.SalesLinesEditable();
                            Rec.SelltoCustomerNoOnAfterValidate(Rec, xRec);
                            CurrPage.Update();
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            exit(Rec.LookupSellToCustomerName(Text));
                        end;

                    }
                    group("Sell-to")
                    {
                        Caption = 'Sell-to';
                        field("Sell-to Address"; Rec."Sell-to Address")
                        {
                            ApplicationArea = All;
                            Caption = 'Address';
                            //Editable = false;
                            Importance = Standard;
                            ToolTip = 'Specifies the customer''s sell-to address.';
                        }
                        field("Sell-to Address 2"; Rec."Sell-to Address 2")
                        {
                            ApplicationArea = All;
                            Caption = 'Address 2';
                            //Editable = false;
                            Importance = Standard;
                            ToolTip = 'Specifies the customer''s extended sell-to address.';
                        }
                        field("Sell-to City"; Rec."Sell-to City")
                        {
                            ApplicationArea = All;
                            Caption = 'City';
                            //Editable = false;
                            Importance = Standard;
                            ToolTip = 'Specifies the city of the customer on the sales document.';
                        }

                        field("Sell-to Post Code"; Rec."Sell-to Post Code")
                        {
                            ApplicationArea = All;
                            Caption = 'Post Code';
                            //Editable = false;
                            Importance = Standard;
                            ToolTip = 'Specifies the post code of the customer''s sell-to address.';
                        }
                        field("Sell-to Country/Region Code"; Rec."Sell-to Country/Region Code")
                        {
                            ApplicationArea = All;
                            Caption = 'Country/Region';
                            //Editable = false;
                            Importance = Additional;
                            ToolTip = 'Specifies the country/region of the customer on the sales document.';
                        }
                        field("Sell-to Contact No."; Rec."Sell-to Contact No.")
                        {
                            ApplicationArea = All;
                            Caption = 'Contact No.';
                            //Editable = false;
                            Importance = Additional;
                            ToolTip = 'Specifies the contact number.';
                        }
                    }
                    field("Sell-to Contact"; Rec."Sell-to Contact")
                    {
                        ApplicationArea = All;
                        Caption = 'Contact';
                        //Editable = false;
                        ToolTip = 'Specifies the name of the contact at the customer''s sell-to address.';
                    }
                    field("No. Printed"; Rec."No. Printed")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        Importance = Additional;
                        ToolTip = 'Specifies how many times the document has been printed.';
                    }
                    field("Posting Date"; Rec."Posting Date")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        Importance = Promoted;
                        ToolTip = 'Specifies the posting date for the entry.';
                    }
                    field("Document Date"; Rec."Document Date")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        Importance = Additional;
                        ToolTip = 'Specifies the posting date of the document.';
                    }
                    field("Requested Delivery Date"; Rec."Requested Delivery Date")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        ToolTip = 'Specifies the date that the customer has asked for the order to be delivered.';
                    }
                    field("Promised Delivery Date"; Rec."Promised Delivery Date")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        ToolTip = 'Specifies the date that you have promised to deliver the order, as a result of the Order Promising function.';
                    }
                    field("Quote No."; Rec."Quote No.")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        ToolTip = 'Specifies the number of the sales quote document if a quote was used to start the sales process.';
                    }
                    field("External Document No."; Rec."External Document No.")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        Importance = Additional;
                        ToolTip = 'Specifies the number that the customer uses in their own system to refer to this sales document.';
                    }
                    field("Salesperson Code"; Rec."Salesperson Code")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        Importance = Additional;
                        ToolTip = 'Specifies a code for the salesperson who normally handles this customer''s account.';
                    }
                    field("Responsibility Center"; Rec."Responsibility Center")
                    {
                        ApplicationArea = All;
                        //Editable = false;
                        Importance = Additional;
                        ToolTip = 'Specifies the code for the responsibility center that serves the customer on this sales document.';
                    }
                    group("Work Description")
                    {
                        Caption = 'Work Description';
                        field(GetWorkDescription; Rec.GetWorkDescription())
                        {
                            ApplicationArea = All;
                            //Editable = false;
                            Importance = Additional;
                            MultiLine = true;
                            ShowCaption = false;
                            ToolTip = 'Specifies the products or services being offered.';
                        }
                        field(AALFProjektNr; Rec.AALFProjektNr)
                        {
                            ApplicationArea = All;
                            Editable = true;
                        }
                        // field(AALFProjektBez; Rec.AALFProjektBez)
                        // {
                        //     ApplicationArea = All;
                        //     Editable = true;
                        // }
                        field(AALFProjektDesc; Rec.JobDescription)
                            {
                                caption = 'AALFProjektBez';
                                ApplicationArea = All;
                                Editable = true;
                            }
                        field(Status; Rec.Status)
                            {
                                ApplicationArea = Suite;
                                Importance = Promoted;
                                StyleExpr = StatusStyleTxt;
                                AboutTitle = 'Check the invoice status here';
                                AboutText = 'You can only edit an open invoice. When status is Released, it means the invoice is up for next stage in processing, such as reserving the products being sold. Use Reopen if you must edit a released invoice.';
                                ToolTip = 'Specifies whether the document is open, waiting to be approved, has been invoiced for prepayment, or has been released to the next stage of processing.';
                            }

                    }
                }
                // Hier ist Unterseite ...
                part(SalesLFLeistungLines; "Sales LFLeistungen Subform")
                {
                    ApplicationArea = All;
                    //Editable = IsSalesLinesEditable;
                    //Enabled = IsSalesLinesEditable;
                    SubPageLink = "Document No." = field("No.");
                    //SubPageLink = "Document No." = field("No."), "Document Type" = const(LFLeistung), "Bill-to Customer No." = field("Bill-to Customer No.");
                    //UpdatePropagation = Both;
                }

                group(Shipping)
                {
                    // Caption = 'Shipping';
                    // field("Ship-to Code"; Rec."Ship-to Code")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Address Code';
                    //     Editable = false;
                    //     Importance = Promoted;
                    //     ToolTip = 'Specifies the code for the customer''s additional shipment address.';
                    // }
                    // field("Ship-to Name"; Rec."Ship-to Name")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Name';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the name of the customer that you delivered the items to.';
                    // }
                    // field("Ship-to Address"; Rec."Ship-to Address")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Address';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the address that you delivered the items to.';
                    // }
                    // field("Ship-to Address 2"; Rec."Ship-to Address 2")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Address 2';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the extended address that you delivered the items to.';
                    // }
                    // field("Ship-to City"; Rec."Ship-to City")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'City';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the city of the customer on the sales document.';
                    // }

                    // field("Ship-to Post Code"; Rec."Ship-to Post Code")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Post Code';
                    //     Editable = false;
                    //     Importance = Promoted;
                    //     ToolTip = 'Specifies the post code of the customer''s ship-to address.';
                    // }
                    // field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Country/Region';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the customer''s country/region.';
                    // }
                    // field("Ship-to Phone No."; Rec."Ship-to Phone No.")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Phone No.';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the telephone number of the company''s shipping address.';
                    // }
                    // field("Ship-to Contact"; Rec."Ship-to Contact")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Contact';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the name of the person you regularly contact at the address that the items were shipped to.';
                    // }
                    // field("Location Code"; Rec."Location Code")
                    // {
                    //     ApplicationArea = Location;
                    //     Editable = false;
                    //     Importance = Promoted;
                    //     ToolTip = 'Specifies the location from where inventory items to the customer on the sales document are to be shipped by default.';
                    // }
                    // field("Outbound Whse. Handling Time"; Rec."Outbound Whse. Handling Time")
                    // {
                    //     ApplicationArea = Warehouse;
                    //     Editable = false;
                    //     ToolTip = 'Specifies a date formula for the time it takes to get items ready to ship from this location. The time element is used in the calculation of the delivery date as follows: Shipment Date + Outbound Warehouse Handling Time = Planned Shipment Date + Shipping Time = Planned Delivery Date.';
                    // }
                    // field("Shipping Time"; Rec."Shipping Time")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Editable = false;
                    //     ToolTip = 'Specifies how long it takes from when the items are shipped from the warehouse to when they are delivered.';
                    // }
                    // group("Shipment Method")
                    // {
                    //     Caption = 'Shipment Method';
                    //     field("Shipment Method Code"; Rec."Shipment Method Code")
                    //     {
                    //         ApplicationArea = Basic, Suite;
                    //         Caption = 'Code';
                    //         Editable = false;
                    //         ToolTip = 'Specifies the shipment method for the shipment.';
                    //     }
                    //     field("Shipping Agent Code"; Rec."Shipping Agent Code")
                    //     {
                    //         ApplicationArea = Suite;
                    //         Caption = 'Agent';
                    //         Editable = false;
                    //         Importance = Additional;
                    //         ToolTip = 'Specifies which shipping agent is used to transport the items on the sales document to the customer.';
                    //     }
                    //     field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                    //     {
                    //         ApplicationArea = Suite;
                    //         Caption = 'Agent Service';
                    //         Editable = false;
                    //         Importance = Additional;
                    //         ToolTip = 'Specifies which shipping agent service is used to transport the items on the sales document to the customer.';
                    //     }

                    // }
                    // field("Shipment Date"; Rec."Shipment Date")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Editable = false;
                    //     Importance = Promoted;
                    //     ToolTip = 'Specifies when items on the document are shipped or were shipped. A shipment date is usually calculated from a requested delivery date plus lead time.';
                    // }
                }
                group(Billing)
                {
                    // Caption = 'Billing';
                    // field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Customer No.';
                    //     Editable = false;
                    //     Importance = Additional;
                    //     ToolTip = 'Specifies the number of the customer at the billing address.';
                    // }
                    // field("Bill-to Name"; Rec."Bill-to Name")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Name';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the name of the customer that you sent the invoice to.';
                    // }
                    // field("Bill-to Address"; Rec."Bill-to Address")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Address';
                    //     Editable = false;
                    //     Importance = Additional;
                    //     ToolTip = 'Specifies the address that you sent the invoice to.';
                    // }
                    // field("Bill-to Address 2"; Rec."Bill-to Address 2")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Address 2';
                    //     Editable = false;
                    //     Importance = Additional;
                    //     ToolTip = 'Specifies the extended address that you sent the invoice to.';
                    // }
                    // field("Bill-to City"; Rec."Bill-to City")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'City';
                    //     Editable = false;
                    //     Importance = Additional;
                    //     ToolTip = 'Specifies the city of the customer on the sales document.';
                    // }

                    // field("Bill-to Post Code"; Rec."Bill-to Post Code")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Post Code';
                    //     Editable = false;
                    //     Importance = Additional;
                    //     ToolTip = 'Specifies the post code of the customer''s bill-to address.';
                    // }
                    // field("Bill-to Country/Region Code"; Rec."Bill-to Country/Region Code")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Country/Region Code';
                    //     Editable = false;
                    //     Importance = Additional;
                    //     ToolTip = 'Specifies the country or region of the address.';
                    // }
                    // field("Bill-to Contact No."; Rec."Bill-to Contact No.")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Contact No.';
                    //     Editable = false;
                    //     Importance = Additional;
                    //     ToolTip = 'Specifies the number of the contact person at the customer''s bill-to address.';
                    // }

                    // field("Bill-to Contact"; Rec."Bill-to Contact")
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Caption = 'Contact';
                    //     Editable = false;
                    //     ToolTip = 'Specifies the name of the person you regularly contact at the customer to whom you sent the invoice.';
                    // }
                    // field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                    // {
                    //     ApplicationArea = Dimensions;
                    //     Editable = false;
                    //     ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    // }
                    // field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                    // {
                    //     ApplicationArea = Dimensions;
                    //     Editable = false;
                    //     ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                    // }
                }
            }
            // Add changes to page layout here
            area(factboxes)
            {
            part("ProjekteFactBox"; "ProjekteFactBox")
                {
                    ApplicationArea = All;
                    //provider = SalesLines;
                    SubPageLink = "Sell-to Customer No." = field("Sell-to Customer No."), "AALFProjektNr" = field("AALFProjektNr");

                }
                part(ProjektKosten; "LFKostenFactBox")
                {
                    ApplicationArea = Suite;
                    SubPageLink = "No." = field("AALFProjektNr");
                    Visible = true;
                }
                part(DimensionSetEntriesFactBox; "Dimension Set Entries FactBox")
                {
                    ApplicationArea = Basic, Suite;
                    SubPageLink = "Dimension Set ID" = FIELD("Dimension Set ID");
                }

            }
            
        }



  actions
    {
        area(navigation)
        {
            // group("&Quote")
            // {
            //     Caption = '&Quote';
            //     Image = Quote;
            //     action(Approvals)
            //     {
            //         AccessByPermission = TableData "Approval Entry" = R;
            //         ApplicationArea = Suite;
            //         Caption = 'Approvals';
            //         Image = Approvals;
            //         ToolTip = 'View a list of the records that are waiting to be approved. For example, you can see who requested the record to be approved, when it was sent, and when it is due to be approved.';

            //         trigger OnAction()
            //         var
            //             ApprovalsMgmt: Codeunit "Approvals Mgmt.";
            //         begin
            //             ApprovalsMgmt.OpenApprovalsSales(Rec);
            //         end;
            //     }
            //     action(Dimensions)
            //     {
            //         AccessByPermission = TableData Dimension = R;
            //         ApplicationArea = Dimensions;
            //         Caption = 'Dimensions';
            //         Enabled = Rec."No." <> '';
            //         Image = Dimensions;
            //         ShortCutKey = 'Alt+D';
            //         ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';

            //         trigger OnAction()
            //         begin
            //             Rec.ShowDocDim();
            //             CurrPage.SaveRecord();
            //         end;
            //     }
            // }
            group("&View")
            {
                Caption = '&View';
                action(Customer)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Customer';
                    //Enabled = IsCustomerOrContactNotEmpty;
                    Image = Customer;
                    RunObject = Page "Customer Card";
                    RunPageLink = "No." = field("Sell-to Customer No."),
                                  "Date Filter" = field("Date Filter");
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'View or edit detailed information about the customer on the sales document.';
                }
                // action("C&ontact")
                // {
                //     ApplicationArea = Basic, Suite;
                //     Caption = 'C&ontact';
                //     Image = Card;
                //     RunObject = Page "Contact Card";
                //     RunPageLink = "No." = field("Sell-to Contact No.");
                //     ToolTip = 'View or edit detailed information about the contact person at the customer.';
                // }
            }
            // group(History)
            // {
            //     Caption = 'History';
            //     action(PageInteractionLogEntries)
            //     {
            //         ApplicationArea = Suite;
            //         Caption = 'Interaction Log E&ntries';
            //         Image = InteractionLog;
            //         //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
            //         //PromotedCategory = Category8;
            //         ShortCutKey = 'Ctrl+F7';
            //         ToolTip = 'View a list of interaction log entries related to this document.';

            //         trigger OnAction()
            //         begin
            //             Rec.ShowInteractionLogEntries();
            //         end;
            //     }
            // }
        }

        
        area(processing)
        {
        //     group(Action59)
        //     {
        //         Caption = '&Quote';
        //         Image = Quote;
        //         action(Statistics)
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Statistics';
        //             Enabled = Rec."No." <> '';
        //             Image = Statistics;
        //             ShortCutKey = 'F7';
        //             ToolTip = 'View statistical information, such as the value of posted entries, for the record.';

        //             trigger OnAction()
        //             var
        //                 Handled: Boolean;
        //             begin
        //                 Handled := false;
        //                 OnBeforeStatisticsAction(Rec, Handled);
        //                 if Handled then
        //                     exit;

        //                 Rec.OpenDocumentStatistics();
        //                 CurrPage.SalesLines.Page.ForceTotalsCalculation();
        //             end;
        //         }
        //         action("Co&mments")
        //         {
        //             ApplicationArea = Comments;
        //             Caption = 'Co&mments';
        //             Image = ViewComments;
        //             RunObject = Page "Sales Comment Sheet";
        //             RunPageLink = "Document Type" = field("Document Type"),
        //                           "No." = field("No."),
        //                           "Document Line No." = const(0);
        //             ToolTip = 'View or add comments for the record.';
        //         }

                action(Print)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Print';
                    Ellipsis = true;
                    //Enabled = IsCustomerOrContactNotEmpty;
                    Image = Print;
                    ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';
                    //Visible = not IsOfficeAddin;

                    trigger OnAction()
                    
                    begin
                        //CheckSalesCheckAllLinesHaveQuantityAssigned();
                        //PrintSalesHeader(Rec);
                        report.run(Report::"AALF LF-Leistung",true,false,Rec)

                    end;
                }

                // action(Email)
                // {
                //     ApplicationArea = Basic, Suite;
                //     Caption = 'Send by &Email';
                //     //Enabled = IsCustomerOrContactNotEmpty;
                //     Image = Email;
                //     ToolTip = 'Prepare to mail the document. The Send Email window opens prefilled with the customer''s email address so you can add or edit information.';

                //     trigger OnAction()
                //     begin
                //         //CheckSalesCheckAllLinesHaveQuantityAssigned();
                //         if not Rec.Find() then
                //             Rec.Insert(true);
                //         DocPrint.EmailSalesHeader(Rec);
                //     end;
                // }
        //         action(AttachAsPDF)
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Attach as PDF';
        //             Enabled = IsCustomerOrContactNotEmpty;
        //             Image = PrintAttachment;
        //             ToolTip = 'Create a PDF file and attach it to the document.';

        //             trigger OnAction()
        //             var
        //                 SalesHeader: Record "Sales Header";
        //             begin
        //                 SalesHeader := Rec;
        //                 SalesHeader.SetRecFilter();
        //                 DocPrint.PrintSalesHeaderToDocumentAttachment(SalesHeader);
        //             end;
        //         }
        //         action(GetRecurringSalesLines)
        //         {
        //             ApplicationArea = Suite;
        //             Caption = 'Get Recurring Sales Lines';
        //             Ellipsis = true;
        //             Enabled = IsSellToCustomerNotEmpty;
        //             Image = CustomerCode;
        //             ToolTip = 'Get standard sales lines that are available to assign to customers.';

        //             trigger OnAction()
        //             var
        //                 StdCustSalesCode: Record "Standard Customer Sales Code";
        //             begin
        //                 StdCustSalesCode.InsertSalesLines(Rec);
        //             end;
        //         }
        //         action(CopyDocument)
        //         {
        //             ApplicationArea = Suite;
        //             Caption = 'Copy Document';
        //             Ellipsis = true;
        //             Enabled = Rec."No." <> '';
        //             Image = CopyDocument;
        //             ToolTip = 'Copy document lines and header information from another sales document to this document. You can copy a posted sales invoice into a new sales invoice to quickly create a similar document.';

        //             trigger OnAction()
        //             begin
        //                 if not Rec.Find() then begin
        //                     Rec.Insert(true);
        //                     Commit();
        //                 end;
        //                 Rec.CopyDocument();
        //                 if Rec.Get(Rec."Document Type", Rec."No.") then;
        //                 CurrPage.SalesLines.Page.ForceTotalsCalculation();
        //                 CurrPage.Update();
        //             end;
        //         }
        //         action(DocAttach)
        //         {
        //             ApplicationArea = All;
        //             Caption = 'Attachments';
        //             Image = Attach;
        //             ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';

        //             trigger OnAction()
        //             var
        //                 DocumentAttachmentDetails: Page "Document Attachment Details";
        //                 RecRef: RecordRef;
        //             begin
        //                 RecRef.GetTable(Rec);
        //                 DocumentAttachmentDetails.OpenForRecRef(RecRef);
        //                 DocumentAttachmentDetails.RunModal();
        //             end;
        //         }
        //     }
        //     group(Approval)
        //     {
        //         Caption = 'Approval';
        //         action(Approve)
        //         {
        //             ApplicationArea = All;
        //             Caption = 'Approve';
        //             Image = Approve;
        //             ToolTip = 'Approve the requested changes.';
        //             Visible = OpenApprovalEntriesExistForCurrUser;

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //             begin
        //                 ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
        //             end;
        //         }
        //         action(Reject)
        //         {
        //             ApplicationArea = All;
        //             Caption = 'Reject';
        //             Image = Reject;
        //             ToolTip = 'Reject the approval request.';
        //             Visible = OpenApprovalEntriesExistForCurrUser;

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //             begin
        //                 ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
        //             end;
        //         }
        //         action(Delegate)
        //         {
        //             ApplicationArea = All;
        //             Caption = 'Delegate';
        //             Image = Delegate;
        //             ToolTip = 'Delegate the approval to a substitute approver.';
        //             Visible = OpenApprovalEntriesExistForCurrUser;

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //             begin
        //                 ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
        //             end;
        //         }
        //         action(Comment)
        //         {
        //             ApplicationArea = All;
        //             Caption = 'Comments';
        //             Image = ViewComments;
        //             ToolTip = 'View or add comments for the record.';
        //             Visible = OpenApprovalEntriesExistForCurrUser;

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //             begin
        //                 ApprovalsMgmt.GetApprovalComment(Rec);
        //             end;
        //         }
        //     }
        //     group(Create)
        //     {
        //         Caption = 'Create';
        //         Image = NewCustomer;
        //         action(MakeOrder)
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Make &Order';
        //             Enabled = IsCustomerOrContactNotEmpty;
        //             Image = MakeOrder;
        //             ToolTip = 'Convert the sales quote to a sales order.';

        //             AboutTitle = 'When a quote gets accepted';
        //             AboutText = 'When your customer is ready to buy, you can turn quotes into orders. Or, unless you need partial shipments, skip the order and create an invoice instead.';

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //             begin
        //                 if ApprovalsMgmt.PrePostApprovalCheckSales(Rec) then
        //                     CODEUNIT.Run(CODEUNIT::"Sales-Quote to Order (Yes/No)", Rec);
        //             end;
        //         }
        //         action(MakeInvoice)
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Make Invoice';
        //             Enabled = IsCustomerOrContactNotEmpty;
        //             Image = MakeOrder;
        //             ToolTip = 'Convert the sales quote to a sales invoice.';

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //             begin
        //                 if ApprovalsMgmt.PrePostApprovalCheckSales(Rec) then begin
        //                     CheckSalesCheckAllLinesHaveQuantityAssigned();
        //                     CODEUNIT.Run(CODEUNIT::"Sales-Quote to Invoice Yes/No", Rec);
        //                 end;
        //             end;
        //         }
        //         action("C&reate Customer")
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'C&reate Customer';
        //             Image = NewCustomer;
        //             ToolTip = 'Create a new customer card for the contact.';

        //             trigger OnAction()
        //             begin
        //                 if Rec.CheckCustomerCreated(false) then
        //                     CurrPage.Update(true);
        //             end;
        //         }
        //         action("Create &Task")
        //         {
        //             AccessByPermission = TableData Contact = R;
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Create &Task';
        //             Image = NewToDo;
        //             ToolTip = 'Create a new marketing task for the contact.';

        //             trigger OnAction()
        //             begin
        //                 Rec.CreateTask();
        //             end;
        //         }
        //     }
            group(Action3)
            {
                Caption = 'Freigeben';
                Image = ReleaseDoc;
                action(Release)
                {
                    ApplicationArea = Suite;
                    Caption = 'Freigeben';
                    Enabled = Rec.Status <> Rec.Status::Released;
                    Image = ReleaseDoc;
                    ShortCutKey = 'Ctrl+F9';
                    ToolTip = 'Release the document to the next stage of processing. You must reopen the document before you can make changes to it.';

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualRelease(Rec);
                        CurrPage.SalesLFLeistungLines.PAGE.ClearTotalSalesHeader();
                    end;
                }
                action(Reopen)
                {
                    ApplicationArea = Suite;
                    Caption = 'Status zurücksetzen';
                    Enabled = Rec.Status <> Rec.Status::Open;
                    Image = ReOpen;
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed.';

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualReopen(Rec);
                        CurrPage.SalesLFLeistungLines.PAGE.ClearTotalSalesHeader();
                    end;
                }
            }
        //     group("Request Approval")
        //     {
        //         Caption = 'Request Approval';
        //         Image = Approval;
        //         action(SendApprovalRequest)
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Send A&pproval Request';
        //             Enabled = not OpenApprovalEntriesExist and CanRequestApprovalForFlow;
        //             Image = SendApprovalRequest;
        //             ToolTip = 'Request approval of the document.';

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //             begin
        //                 if ApprovalsMgmt.CheckSalesApprovalPossible(Rec) then
        //                     ApprovalsMgmt.OnSendSalesDocForApproval(Rec);
        //             end;
        //         }
        //         action(CancelApprovalRequest)
        //         {
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Cancel Approval Re&quest';
        //             Enabled = CanCancelApprovalForRecord or CanCancelApprovalForFlow;
        //             Image = CancelApprovalRequest;
        //             ToolTip = 'Cancel the approval request.';

        //             trigger OnAction()
        //             var
        //                 ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        //                 WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
        //             begin
        //                 ApprovalsMgmt.OnCancelSalesApprovalRequest(Rec);
        //                 WorkflowWebhookMgt.FindAndCancel(Rec.RecordId);
        //             end;
        //         }
        //         group(Flow)
        //         {
        //             Caption = 'Power Automate';
        //             Image = Flow;

        //             customaction(CreateFlowFromTemplate)
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Create approval flow';
        //                 ToolTip = 'Create a new flow in Power Automate from a list of relevant flow templates.';
        //                 Visible = IsSaaS and IsPowerAutomatePrivacyNoticeApproved;
        //                 CustomActionType = FlowTemplateGallery;
        //                 FlowTemplateCategoryName = 'd365bc_approval_salesQuote';
        //             }
        //         }
        //     }
        //     group("F&unctions")
        //     {
        //         Caption = 'F&unctions';
        //         Image = "Action";
        //         action(CalculateInvoiceDiscount)
        //         {
        //             AccessByPermission = TableData "Cust. Invoice Disc." = R;
        //             ApplicationArea = Basic, Suite;
        //             Caption = 'Calculate &Invoice Discount';
        //             Enabled = IsCustomerOrContactNotEmpty;
        //             Image = CalculateInvoiceDiscount;
        //             ToolTip = 'Calculate the invoice discount that applies to the sales quote.';

        //             trigger OnAction()
        //             begin
        //                 ApproveCalcInvDisc();
        //                 SalesCalcDiscByType.ResetRecalculateInvoiceDisc(Rec);
        //             end;
        //         }
        //         separator(Action139)
        //         {
        //         }
        //         action("Archive Document")
        //         {
        //             ApplicationArea = Suite;
        //             Caption = 'Archi&ve Document';
        //             Image = Archive;
        //             ToolTip = 'Send the document to the archive, for example because it is too soon to delete it. Later, you delete or reprocess the archived document.';

        //             trigger OnAction()
        //             begin
        //                 ArchiveManagement.ArchiveSalesDocument(Rec);
        //                 CurrPage.Update(false);
        //             end;
        //         }
        //         group(IncomingDocument)
        //         {
        //             Caption = 'Incoming Document';
        //             Image = Documents;
        //             action(IncomingDocCard)
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'View Incoming Document';
        //                 Enabled = HasIncomingDocument;
        //                 Image = ViewOrder;
        //                 ToolTip = 'View any incoming document records and file attachments that exist for the entry or document.';

        //                 trigger OnAction()
        //                 var
        //                     IncomingDocument: Record "Incoming Document";
        //                 begin
        //                     IncomingDocument.ShowCardFromEntryNo(Rec."Incoming Document Entry No.");
        //                 end;
        //             }
        //             action(SelectIncomingDoc)
        //             {
        //                 AccessByPermission = TableData "Incoming Document" = R;
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Select Incoming Document';
        //                 Image = SelectLineToApply;
        //                 ToolTip = 'Select an incoming document record and file attachment that you want to link to the entry or document.';

        //                 trigger OnAction()
        //                 var
        //                     IncomingDocument: Record "Incoming Document";
        //                 begin
        //                     Rec.Validate("Incoming Document Entry No.", IncomingDocument.SelectIncomingDocument(Rec."Incoming Document Entry No.", Rec.RecordId));
        //                 end;
        //             }
        //             action(IncomingDocAttachFile)
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Create Incoming Document from File';
        //                 Ellipsis = true;
        //                 Enabled = not HasIncomingDocument;
        //                 Image = Attach;
        //                 ToolTip = 'Create an incoming document record by selecting a file to attach, and then link the incoming document record to the entry or document.';

        //                 trigger OnAction()
        //                 var
        //                     IncomingDocumentAttachment: Record "Incoming Document Attachment";
        //                 begin
        //                     IncomingDocumentAttachment.NewAttachmentFromSalesDocument(Rec);
        //                 end;
        //             }
        //             action(RemoveIncomingDoc)
        //             {
        //                 ApplicationArea = Basic, Suite;
        //                 Caption = 'Remove Incoming Document';
        //                 Enabled = HasIncomingDocument;
        //                 Image = RemoveLine;
        //                 ToolTip = 'Remove any incoming document records and file attachments.';

        //                 trigger OnAction()
        //                 var
        //                     IncomingDocument: Record "Incoming Document";
        //                 begin
        //                     if IncomingDocument.Get(Rec."Incoming Document Entry No.") then
        //                         IncomingDocument.RemoveLinkToRelatedRecord();
        //                     Rec."Incoming Document Entry No." := 0;
        //                     Rec.Modify(true);
        //                 end;
        //             }
        //         }
        //     }
        }

        area(Promoted)
        {
             group(Category_Process)
             {
        //         Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

        //         actionref(MakeOrder_Promoted; MakeOrder)
        //         {
        //         }
        //         actionref(MakeInvoice_Promoted; MakeInvoice)
        //         {
        //         }
                 group(Category_Category10)
                 {
                    Caption = 'Release', Comment = 'Generated from the PromotedActionCategories property index 9.';
                    ShowAs = SplitButton;

                    actionref(Release_Promoted; Release)
                    {
                    }
                    actionref(Reopen_Promoted; Reopen)
                    {
                    }
                 }
        //         actionref("Archive Document_Promoted"; "Archive Document")
        //         {
        //         }
        //     }
        //     group(Category_Prepare)
        //     {
        //         Caption = 'Prepare';

        //         actionref(CopyDocument_Promoted; CopyDocument)
        //         {
        //         }
        //         actionref(GetRecurringSalesLines_Promoted; GetRecurringSalesLines)
        //         {
        //         }
        //         actionref(CalculateInvoiceDiscount_Promoted; CalculateInvoiceDiscount)
        //         {
        //         }
        //         group("Category_Incoming Document")
        //         {
        //             Caption = 'Incoming Document';

        //             actionref(IncomingDocAttachFile_Promoted; IncomingDocAttachFile)
        //             {
        //             }
        //             actionref(IncomingDocCard_Promoted; IncomingDocCard)
        //             {
        //             }
        //             actionref(SelectIncomingDoc_Promoted; SelectIncomingDoc)
        //             {
        //             }
        //             actionref(RemoveIncomingDoc_Promoted; RemoveIncomingDoc)
        //             {
        //             }
        //         }
        //     }
        //     group(Category_Category6)
        //     {
        //         Caption = 'Approve', Comment = 'Generated from the PromotedActionCategories property index 5.';

        //         actionref(Approve_Promoted; Approve)
        //         {
        //         }
        //         actionref(Reject_Promoted; Reject)
        //         {
        //         }
        //         actionref(Comment_Promoted; Comment)
        //         {
        //         }
        //         actionref(Delegate_Promoted; Delegate)
        //         {
        //         }
        //     }
        //     group(Category_Category9)
        //     {
        //         Caption = 'Print/Send', Comment = 'Generated from the PromotedActionCategories property index 8.';

        //         actionref(Email_Promoted; Email)
        //         {
        //         }
        //         actionref(Print_Promoted; Print)
        //         {
        //         }
        //         actionref(AttachAsPDF_Promoted; AttachAsPDF)
        //         {
        //         }
        //     }
        //     group(Category_Category7)
        //     {
        //         Caption = 'Request Approval', Comment = 'Generated from the PromotedActionCategories property index 6.';

        //         actionref(SendApprovalRequest_Promoted; SendApprovalRequest)
        //         {
        //         }
        //         actionref(CancelApprovalRequest_Promoted; CancelApprovalRequest)
        //         {
        //         }
        //     }
        //     group(Category_Category4)
        //     {
        //         Caption = 'Quote', Comment = 'Generated from the PromotedActionCategories property index 3.';

        //         actionref(Dimensions_Promoted; Dimensions)
        //         {
        //         }
        //         actionref(Statistics_Promoted; Statistics)
        //         {
        //         }
        //         actionref("Co&mments_Promoted"; "Co&mments")
        //         {
        //         }
        //         actionref(DocAttach_Promoted; DocAttach)
        //         {
        //         }
        //         actionref(Approvals_Promoted; Approvals)
        //         {
        //         }
        //         separator(Navigate_Separator)
        //         {
        //         }
        //         actionref(Customer_Promoted; Customer)
        //         {
        //         }
        //         actionref("C&ontact_Promoted"; "C&ontact")
        //         {
        //         }
        //     }
        //     group(Category_Category5)
        //     {
        //         Caption = 'View', Comment = 'Generated from the PromotedActionCategories property index 4.';
        //     }
        //     group(Category_Category8)
        //     {
        //         Caption = 'History', Comment = 'Generated from the PromotedActionCategories property index 7.';
        //     }
        //     group(Category_Category11)
        //     {
        //         Caption = 'Navigate', Comment = 'Generated from the PromotedActionCategories property index 10.';
        //     }
        //     group(Category_Report)
        //     {
        //         Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
        }
    }


    trigger OnOpenPage()
    begin        
        IsSalesLinesEditable := Rec.SalesLinesEditable();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        NoSeriesMgt: Codeunit "No. Series";
        NoSeriesLine: Record "Sales & Receivables Setup";
        NewNo: Code[20];
        _TestField: Boolean;
    begin
        xRec.Init();
        Rec."Responsibility Center" := UserMgt.GetSalesFilter();
        if (not DocNoVisible) and (Rec."No." = '') then
            Rec.SetSellToCustomerFromFilter();

        // Rec.SetDefaultPaymentServices();
        // SetControlAppearance();
        // UpdateShipToBillToGroupVisibility();

        // ab Hier die AALF Lösung
        Rec.AALFProjektNr := GetPrNr.RPN();
            
        // Nummernserie für eine Leistung erstellen
        NoSeriesLine.Get();
        NoSeriesLine.TestField("Posted Shipment Nos.");

        NewNo := NoSeriesMgt.GetNextNo(NoSeriesLine."Posted Shipment Nos.", WorkDate);
        if NewNo <> '' then begin
            Rec."No." := NewNo;
            //rec."Document Type" := enum::"Sales Document Type".FromInteger(5138);
            rec."Document Type" := "Sales Document Type"::LFLeistung;
            //Rec.Modify();
            //CurrPage.Update();
        end else 
             Error('Nummernserie LFLEISTUNG für Leistung konnte nicht generiert werden.');

    end;

    trigger OnModifyRecord(): Boolean
    var
    begin
        AALFUpdPModifiedDate();
    end;

     procedure AALFUpdPModifiedDate()
     var
        APH: record Job;
    begin 
       APH."No." := rec.AALFProjektNr; 
          if APH.find('=') then begin
                APH.AALFLastDateModified := Today();
                APH.Modify(true);
          end else begin
                // kein Projekt gefunden.
          end;   
    end;

  trigger OnAfterGetCurrRecord()
    begin
        StatusStyleTxt := Rec.GetStatusStyleText();
    end;

    var
        GetPrNr: Codeunit SetGetPrNr;
        IsSalesLinesEditable: Boolean;

    // trigger OnOpenPage()
    // var
    //     PaymentServiceSetup: Record "Payment Service Setup";
    //     OfficeMgt: Codeunit "Office Management";
    //     EnvironmentInfo: Codeunit "Environment Information";
    // begin
    //     Rec.SetSecurityFilterOnRespCenter();
    //     OnOpenPageOnAfterSetSecurityFilterOnRespCenter(Rec);

    //     Rec.SetRange("Date Filter", 0D, WorkDate());

    //     ActivateFields();

    //     SetDocNoVisible();
    //     IsOfficeAddin := OfficeMgt.IsAvailable();
    //     SetControlAppearance();
    //     IsSaaS := EnvironmentInfo.IsSaaS();
    //     PaymentServiceVisible := PaymentServiceSetup.IsPaymentServiceVisible();

    //     SetEnableSellToCustomerTemplateCode();

    // end;

    // var
    //     SalesHeaderArchive: Record "Sales Header Archive";
    //     SellToContact: Record Contact;
    //     BillToContact: Record Contact;
    //     GLSetup: Record "General Ledger Setup";
        DocPrint: Codeunit "Document-Print";
        UserMgt: Codeunit "User Setup Management";
    //     ArchiveManagement: Codeunit ArchiveManagement;
    //     SalesCalcDiscByType: Codeunit "Sales - Calc Discount By Type";
    //     CustomerMgt: Codeunit "Customer Mgt.";
    //     FormatAddress: Codeunit "Format Address";
    //     PrivacyNotice: Codeunit "Privacy Notice";
    //     PrivacyNoticeRegistrations: Codeunit "Privacy Notice Registrations";
    //     ChangeExchangeRate: Page "Change Exchange Rate";
    //     EnableSellToCustomerTemplateCode: Boolean;
    //     HasIncomingDocument: Boolean;
        DocNoVisible: Boolean;
    //     OpenApprovalEntriesExistForCurrUser: Boolean;
    //     IsPowerAutomatePrivacyNoticeApproved: Boolean;
    //     OpenApprovalEntriesExist: Boolean;
    //     ShowWorkflowStatus: Boolean;
    //     IsOfficeAddin: Boolean;
    //     CanCancelApprovalForRecord: Boolean;
    //     PaymentServiceVisible: Boolean;
    //     PaymentServiceEnabled: Boolean;
    //     IsCustomerOrContactNotEmpty: Boolean;
    //     WorkDescription: Text;
    //     StatusStyleTxt: Text;
    //     EmptyShipToCodeErr: Label 'The Code field can only be empty if you select Custom Address in the Ship-to field.';
    //     CanRequestApprovalForFlow: Boolean;
    //     CanCancelApprovalForFlow: Boolean;
    //     IsSaaS: Boolean;
    //     IsBillToCountyVisible: Boolean;
    //     IsSellToCountyVisible: Boolean;
    //     IsShipToCountyVisible: Boolean;
    //     IsSellToCustomerNotEmpty: Boolean;
    //     EnableNewSellToCustomerTemplateCode: Boolean;
    //     IsJournalTemplNameVisible: Boolean;
    //     IsPaymentMethodCodeVisible: Boolean;
    //     IsSalesLinesEditable: Boolean;
    //     GetPrNr: Codeunit SetGetPrNr;

    // protected var
    //     ShipToOptions: Enum "Sales Ship-to Options";
    //     BillToOptions: Enum "Sales Bill-to Options";
    //     EnableBillToCustomerNo: Boolean;

    // local procedure ActivateFields()
    // begin
    //     EnableBillToCustomerNo := Rec."Bill-to Customer Templ. Code" = '';
    //     EnableSellToCustomerTemplateCode := Rec."Sell-to Customer No." = '';
    //     IsBillToCountyVisible := FormatAddress.UseCounty(Rec."Bill-to Country/Region Code");
    //     IsSellToCountyVisible := FormatAddress.UseCounty(Rec."Sell-to Country/Region Code");
    //     IsShipToCountyVisible := FormatAddress.UseCounty(Rec."Ship-to Country/Region Code");
    //     GLSetup.Get();
    //     IsJournalTemplNameVisible := GLSetup."Journal Templ. Name Mandatory";
    //     IsPaymentMethodCodeVisible := not GLSetup."Hide Payment Method Code";
    //     SetEnableSellToCustomerTemplateCode();

    //     IsSalesLinesEditable := Rec.SalesLinesEditable();
    // end;

    // local procedure ApproveCalcInvDisc()
    // begin
    //     CurrPage.SalesLines.PAGE.ApproveCalcInvDisc();
    // end;

    // local procedure SaveInvoiceDiscountAmount()
    // var
    //     DocumentTotals: Codeunit "Document Totals";
    // begin
    //     CurrPage.SaveRecord();
    //     DocumentTotals.SalesRedistributeInvoiceDiscountAmountsOnDocument(Rec);
    //     CurrPage.Update(false);
    // end;

    // local procedure ClearSellToFilter()
    // begin
    //     if Rec.GetFilter("Sell-to Customer No.") = xRec."Sell-to Customer No." then
    //         if Rec."Sell-to Customer No." <> xRec."Sell-to Customer No." then
    //             Rec.SetRange("Sell-to Customer No.");
    //     if Rec.GetFilter("Sell-to Contact No.") = xRec."Sell-to Contact No." then
    //         if Rec."Sell-to Contact No." <> xRec."Sell-to Contact No." then
    //             Rec.SetRange("Sell-to Contact No.");
    // end;

    // local procedure SetDocNoVisible()
    // var
    //     DocumentNoVisibility: Codeunit DocumentNoVisibility;
    //     DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Reminder,FinChMemo;
    // begin
    //     DocNoVisible := DocumentNoVisibility.SalesDocumentNoIsVisible(DocType::Quote, Rec."No.");
    // end;

    // local procedure SetControlAppearance()
    // var
    //     ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    //     WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    // begin
    //     HasIncomingDocument := Rec."Incoming Document Entry No." <> 0;

    //     OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
    //     OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    //     CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
    //     IsCustomerOrContactNotEmpty := (Rec."Sell-to Customer No." <> '') or (Rec."Sell-to Contact No." <> '');
    //     IsSellToCustomerNotEmpty := (Rec."Sell-to Customer No." <> '');

    //     WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
    // end;

    local procedure CheckSalesCheckAllLinesHaveQuantityAssigned()
    var
        LinesInstructionMgt: Codeunit "Lines Instruction Mgt.";
    begin
        LinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(Rec);
    end;

    // local procedure UpdatePaymentService()
    // var
    //     PaymentServiceSetup: Record "Payment Service Setup";
    // begin
    //     PaymentServiceEnabled := PaymentServiceSetup.CanChangePaymentService(Rec);
    // end;

    // local procedure UpdateShipToBillToGroupVisibility()
    // begin
    //     CustomerMgt.CalculateShipBillToOptions(ShipToOptions, BillToOptions, Rec);
    // end;

    // local procedure SetEnableSellToCustomerTemplateCode()
    // begin
    //     EnableNewSellToCustomerTemplateCode := Rec."Sell-to Customer No." = '';
    // end;

    // [IntegrationEvent(false, false)]
    // local procedure OnBeforeStatisticsAction(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    // begin
    // end;

    // [IntegrationEvent(false, false)]
    // local procedure OnBeforeValidateShipToOptions(var SalesHeader: Record "Sales Header"; ShipToOptions: Option; var IsHandled: Boolean)
    // begin
    // end;

    // [IntegrationEvent(false, false)]
    // local procedure OnAfterValidateShipToOptions(var SalesHeader: Record "Sales Header"; ShipToOptions: Option)
    // begin
    // end;

    // [IntegrationEvent(false, false)]
    // local procedure OnOpenPageOnAfterSetSecurityFilterOnRespCenter(var SalesHeader: Record "Sales Header")
    // begin
    // end;

    // [IntegrationEvent(true, false)]
    // local procedure OnAfterOnAfterGetRecord(var SalesHeader: Record "Sales Header")
    // begin
    // end;


    procedure PrintSalesHeader(SalesHeader: Record "Sales Header")
    begin
        DoPrintSalesHeader(SalesHeader, false);
    end;

  local procedure DoPrintSalesHeader(SalesHeader: Record "Sales Header"; SendAsEmail: Boolean)
    var
        ReportSelections: Record "Report Selections";
        ReportUsage: Enum "Report Selection Usage";
        IsPrinted: Boolean;
    begin
        ReportUsage := GetSalesDocTypeUsage(SalesHeader);

        SalesHeader.SetRange("Document Type", SalesHeader."Document Type");
        SalesHeader.SetRange("No.", SalesHeader."No.");
        //CalcSalesDisc(SalesHeader);
        OnBeforeDoPrintSalesHeader(SalesHeader, ReportUsage.AsInteger(), SendAsEmail, IsPrinted);
        if IsPrinted then
            exit;

        if SendAsEmail then
            ReportSelections.SendEmailToCust(
                ReportUsage.AsInteger(), SalesHeader, SalesHeader."No.", SalesHeader.GetDocTypeTxt(), true, SalesHeader.GetBillToNo())
        else
            ReportSelections.PrintForCust(ReportUsage, SalesHeader, SalesHeader.FieldNo("Bill-to Customer No."));

        OnAfterDoPrintSalesHeader(SalesHeader, SendAsEmail);
    end;

    procedure GetSalesDocTypeUsage(SalesHeader: Record "Sales Header") ReportSelectionUsage: Enum "Report Selection Usage"
    var
        ReportSelections: Record "Report Selections";
        TypeUsage: Integer;
        IsHandled: Boolean;
    begin

        exit(ReportSelections.Usage::LFLeistung);

        IsHandled := false;
        OnBeforeGetSalesDocTypeUsage(SalesHeader, ReportSelectionUsage, IsHandled);
        if IsHandled then
            exit(ReportSelectionUsage);

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Quote:
                exit(ReportSelections.Usage::"S.Quote");
            SalesHeader."Document Type"::"Blanket Order":
                exit(ReportSelections.Usage::"S.Blanket");
            SalesHeader."Document Type"::Order:
                exit(ReportSelections.Usage::"S.Order");
            SalesHeader."Document Type"::"Return Order":
                exit(ReportSelections.Usage::"S.Return");
            SalesHeader."Document Type"::Invoice:
                exit(ReportSelections.Usage::"S.Invoice Draft");
            SalesHeader."Document Type"::"Credit Memo":
                exit(ReportSelections.Usage::"S.Invoice Draft");
            else begin
                IsHandled := false;
                OnGetSalesDocTypeUsageElseCase(SalesHeader, TypeUsage, IsHandled);
                if IsHandled then
                    exit("Report Selection Usage".FromInteger(TypeUsage));
                Error('');
            end;
        end;
    end;


  var
        SalesShptHeader: Record "Sales Header";
        SellToContact: Record Contact;
        BillToContact: Record Contact;
        FormatAddress: Codeunit "Format Address";
        IsBillToCountyVisible: Boolean;
        IsSellToCountyVisible: Boolean;
        IsShipToCountyVisible: Boolean;
        StatusStyleTxt: Text;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintRecords(SalesShptHeaderRec: Record "Sales Shipment Header"; var SalesShptHeaderToPrint: Record "Sales Shipment Header")
    begin
    end;

     [IntegrationEvent(false, false)]
    local procedure OnBeforeDoPrintSalesHeader(var SalesHeader: Record "Sales Header"; ReportUsage: Integer; SendAsEmail: Boolean; var IsPrinted: Boolean)
    begin
    end;

     [IntegrationEvent(false, false)]
    local procedure OnAfterDoPrintSalesHeader(var SalesHeader: Record "Sales Header"; SendAsEmail: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSalesDocTypeUsage(SalesHeader: Record "Sales Header"; var ReportSelectionUsage: Enum "Report Selection Usage"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetSalesDocTypeUsageElseCase(SalesHeader: Record "Sales Header"; var TypeUsage: Integer; var IsHandled: Boolean)
    begin
    end;

}


page 50104 "LFKostenFactBox"
{
    Caption = 'Kalkulation LF-Leistung';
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
                ToolTip = 'VK-Kosten';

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
                ToolTip = 'EK-Kosten';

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
            
             field(AALFAUFPROZ; CalcDBAbsolProz())
            {
                ApplicationArea = Jobs;
                Caption = 'Auf%';
                Visible = true;
                ToolTip = 'Auf%';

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
                ToolTip = 'DB Absolut';

                trigger OnDrillDown()
                var
                begin

                end;
            }
            field(AALFDBPROZ; CalcDB())
            {
                ApplicationArea = Jobs;
                Caption = 'DB%';
                Visible = true;
                ToolTip = 'DB%';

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
        CalcCosts();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin

        AALFBudget := 0;
        AALFVerbrauch := 0;
        AALFFakturiert := 0;

        exit(Rec.Find(Which));
    end;

    trigger OnOpenPage()
    begin
 
        CalcCosts();
    end;

    var

        AALFBudget: decimal;
        AALFVerbrauch: Decimal;
        AALFFakturiert: Decimal;

    local Procedure CalcDB(): Decimal;
    begin
        if AALFBudget <> 0 then
            exit(((AALFBudget - AALFVerbrauch) / AALFBudget) * 100)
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
        // PAGE.Run(PAGE::"Job Card", Rec);
    end;

    local procedure CalcCosts()
    var
        SalesHeader: record "Sales Header";
    begin
        //Budgetkosten - Aufrag + Angebot zusammen!!!
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::LFLeistung);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcBudgetCosts(Salesheader."No.",  SalesHeader."Document Type"::LFLeistung)
            until SalesHeader.Next() = 0;

        // //Budgetkosten - Aufrag + Angebot zusammen!!!
        // SalesHeader.Reset();
        // SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        // SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Quote);
        // SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        // if SalesHeader.FindSet() then
        //     repeat
        //         CalcBudgetCosts(Salesheader."No.", SalesHeader."Document Type"::Quote)
        //     until SalesHeader.Next() = 0;

        //Verbrauch IST-Kosten
        SalesHeader.Reset();
        SalesHeader.SetRange("AALFProjektNr", Rec."No.");
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::LFLeistung);
        SalesHeader.SetRange(Status, SalesHeader."Status"::Released);

        if SalesHeader.FindSet() then
            repeat
                CalcVerbrauchCosts(Salesheader."No.", SalesHeader."Document Type"::LFLeistung)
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
        SalesLine.SetRange("Document Type", DOCTYPE);
        //SalesLine.SetAutoCalcFields("Amount");

        if SalesLine.FindSet() then
            repeat
                AALFFakturiert += SalesLine."Amount";
            until SalesLine.Next() = 0;
    end;

}

