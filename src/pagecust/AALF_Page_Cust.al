/// <summary>
/// Unknown Configuration1.
/// </summary>

// Erste Verusch der Seiten-Anpassung
pagecustomization AALFCust customizes "Sales Quote Subform"
{
    layout
    {
        modify("Item Reference No.")
        {
            Visible = false;
        }
        modify("Qty. to Assemble to Order")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Visible = false;
        }
        moveafter("Line Amount"; "Location Code")
        modify(FilteredTypeField)
        {
            Width = 8;
        }

    }

    actions
    {
        modify(Dimensions)
        {
            Visible = false;
        }
        modify("Item Availability by")
        {
            Visible = false;
        }
        modify("Item &Tracking Lines")
        {
            Visible = false;
        }
        modify("Select Item Substitution")
        {
            Visible = false;
        }
        modify("Select Nonstoc&k Items")
        {
            Visible = false;
        }
        modify("Assemble to Order")
        {
            Visible = false;
        }
 
        modify("E&xplode BOM")
        {
            Visible = false;
        }
        modify(RedistributeAccAllocations)
        {
            Visible = false;
        }
        modify(ReplaceAllocationAccountWithLines)
        {
            Visible = false;
        }

    }

}  

// Hier die weiteren Seiten-Anpassungen
pagecustomization AALFCustSalesQuoteSubForm customizes "Sales Quote Subform"
{
    layout
    {
        modify("Item Reference No.")
        {
            Visible = false;
        }
        modify("Qty. to Assemble to Order")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Visible = false;
        }
        moveafter("Line Amount"; "Location Code")
        modify(FilteredTypeField)
        {
            Width = 8;
        }

        modify("Service Commitments")
        {
            Visible = false;
        }
        modify("Customer Contract No.")
        {
            Visible = false;
        }
        modify("Vendor Contract No.")
        {
            Visible = false;
        }
    }

    actions
    {
        modify(Dimensions)
        {
            Visible = false;
        }
        modify("Item Availability by")
        {
            Visible = false;
        }
        modify("Item &Tracking Lines")
        {
            Visible = false;
        }
        modify("Select Item Substitution")
        {
            Visible = false;
        }
        modify("Select Nonstoc&k Items")
        {
            Visible = false;
        }
        modify("Assemble to Order")
        {
            Visible = false;
        }
        modify(ShowSalesServiceCommitments)
        {
            Visible = false;
        }
        modify("E&xplode BOM")
        {
            Visible = false;
        }
        modify(RedistributeAccAllocations)
        {
            Visible = false;
        }
        modify(ReplaceAllocationAccountWithLines)
        {
            Visible = false;
        }
        modify(AddSalesServiceCommitment)
        {
            Visible = false;
        }
        modify("Co&mments")
        {
            Visible = false;
        }
    }
}

pagecustomization AALFCustSalesQuote customizes Microsoft.Sales.Document."Sales Quote"
{
    layout
    {
        modify(Control1903720907)
        {
            Visible = false;
        }
        modify(Control1906127307)
        {
            Visible = false;
        }
    }
   actions
    {
        modify(MakeInvoice_Promoted)
        {
            Visible = true;
        }
        modify("Archive Document_Promoted")
        {
            Visible = false;
        }
        modify(GetRecurringSalesLines_Promoted)
        {
            Visible = false;
        }
        modify(CalculateInvoiceDiscount_Promoted)
        {
            Visible = false;
        }
        modify("Category_Incoming Document")
        {
            Visible = false;
        }
        modify(Category_Category6)
        {
            Visible = false;
        }
        modify(Category_Category7)
        {
            Visible = false;
        }
        modify(Dimensions_Promoted)
        {
            Visible = false;
        }
        modify(Statistics_Promoted)
        {
            Visible = false;
        }
        modify(Approvals_Promoted)
        {
            Visible = false;
        }
        modify(Action59)
        {
            Visible = true;
        }
        modify(Approval)
        {
            Visible = false;
        }

        
        modify(Create)
        {
            Visible = true;
        }
        modify(MakeInvoice)
        {
            visible = true;
        }
       modify(MakeOrder)
        {
            visible = False;
        }
        modify("C&reate Customer")
        {
            visible = False;
        }
        modify("Create &Task")
        {
            visible = False;
        }
 
        modify("Request Approval")
        {
            Visible = false;
        }
        modify(Action3)
        {
            Visible = true;
        }
        modify("F&unctions")
        {
            Visible = false;
        }
        modify("&Quote")
        {
            Visible = true;
        }
        modify("&View")
        {
            Visible = false;
        }
        modify(History)
        {
            Visible = false;
        }
        modify(Category_Prepare)
        {
            Visible = false;
        }
        modify(Statistics)
        {
            Visible = false;
        }
        modify(CustomerStatistics)
        {
            Visible = false;
        }
        modify(GetRecurringSalesLines)
        {
            Visible = false;
        }
    }

}

pagecustomization AALFCustSalesOrder customizes Microsoft.Sales.Document."Sales Order"
{
    layout
    {
        modify(Control1903720907)
        {
            Visible = false;
        }
        modify(Control1906127307)
        {
            Visible = false;
        }
        modify(Control1901314507)
        {
            Visible = false;
        }
        modify(IncomingDocAttachFactBox)
        {
            Visible = false;
        }
        modify("Transaction Specification")
        {
            Visible = false;
        }
        modify("Transaction Type")
        {
            Visible = false;
        }
        modify("Transport Method")
        {
            Visible = false;
        }
        modify("Exit Point")
        {
            Visible = false;
        }
        modify("Area")
        {
            Visible = false;
        }

        modify(Control1900316107)
        {
            Visible = false;
        }
    }
    actions
    {
        modify("Create &Warehouse Shipment_Promoted")
        {
            Visible = false;
        }
        modify("Create Inventor&y Put-away/Pick_Promoted")
        {
            Visible = false;
        }
        modify("Archive Document_Promoted")
        {
            Visible = false;
        }
        modify(GetRecurringSalesLines_Promoted)
        {
            Visible = false;
        }
        modify("Category_Incoming Document")
        {
            Visible = false;
        }
        modify(CalculateInvoiceDiscount_Promoted)
        {
            Visible = false;
        }
        modify(MoveNegativeLines_Promoted)
        {
            Visible = false;
        }
        modify("Pick Instruction_Promoted")
        {
            Visible = false;
        }
        modify("Work Order_Promoted")
        {
            Visible = true;
        }
        modify(Category_Category9)
        {
            Visible = false;
        }
        modify(Dimensions_Promoted)
        {
            Visible = false;
        }
        modify(Statistics_Promoted)
        {
            Visible = false;
        }
        modify(Approvals_Promoted)
        {
            Visible = false;
        }
        modify(Invoices_Promoted)
        {
            Visible = false;
        }
        modify("S&hipments_Promoted")
        {
            Visible = false;
        }
        modify("F&unctions")
        {
            Visible = true;
        }
        modify(Plan)
        {
            Visible = false;
        }
        modify("Request Approval")
        {
            Visible = false;
        }
        modify(Action3)
        {
            Visible = false;
        }
        // modify("E-Document")
        // {
        //     Visible = false;
        // }
        modify("&Print")
        {
            Visible = false;
        }
        modify("P&osting")
        {
            Visible = true;
        }
        modify("Create Purchase Document")
        {
            Visible = false;
        }
        modify(CalculateInvoiceDiscount)
        {
            Visible = false;
        }
        modify(GetRecurringSalesLines)
        {
            Visible = false;
        }
        modify(MoveNegativeLines)
        {
            Visible = false;
        }
        modify("Archive Document")
        {
            Visible = false;
        }
        modify("Send IC Sales Order")
        {
            Visible = false;
        }
        modify(IncomingDocument)
        {
            Visible = false;
        }
        modify("Reject IC Sales Order")
        {
            Visible = false;
        }
        modify("O&rder")
        {
            Visible = false;
        }
        modify(Documents)
        {
            Visible = false;
        }
        modify(Warehouse)
        {
            Visible = false;
        }
        modify(Prepayment)
        {
            Visible = false;
        }
        modify(History)
        {
            Visible = false;
        }

        modify(CustomerStatistics)
        {
            Visible = false;
        }
    }
}
pagecustomization AALFCustSalesOrderSubForm customizes Microsoft.Sales.Document."Sales Order Subform"
{
    layout
    {
        modify("Qty. to Assemble to Order")
        {
            Visible = false;
        }
        modify("Reserved Quantity")
        {
            Visible = false;
        }
        modify("Service Commitments")
        {
            Visible = false;
        }
        modify("Customer Contract No.")
        {
            Visible = false;
        }
        modify("Vendor Contract No.")
        {
            Visible = false;
        }

        modify("Qty. to Ship")
        {
            Visible = false;
        }
        modify("Quantity Shipped")
        {
            Visible = false;
        }
        modify("Qty. to Invoice")
        {
            Visible = false;
        }
        modify("Quantity Invoiced")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Item Charge Qty. to Handle")
        {
            Visible = false;
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }
        modify("Planned Delivery Date")
        {
            Visible = false;
        }
        modify("Planned Shipment Date")
        {
            Visible = false;
        }
        modify("Shipment Date")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Visible = false;
        }
        modify("Item Reference No.")
        {
            Visible = false;
        }
        modify("Location Code")
        {
            Visible = false;
        }
    }
    actions
    {
        modify("Item Availability by")
        {
            Visible = false;
        }
        modify("Related Information")
        {
            Visible = false;
        }
        modify(ExplodeBOM_Functions)
        {
            Visible = false;
        }
        modify(Reserve)
        {
            Visible = false;
        }
        modify(OrderTracking)
        {
            Visible = false;
        }
        modify("Select Nonstoc&k Items")
        {
            Visible = false;
        }
        modify(AddSalesServiceCommitment)
        {
            Visible = false;
        }
        modify("Get Li&ne Discount")
        {
            Visible = false;
        }
        modify("Dr&op Shipment")
        {
            Visible = false;
        }
        modify("Speci&al Order")
        {
            Visible = false;
        }
        modify(BlanketOrder)
        {
            Visible = false;
        }
    }
}

pagecustomization AALFCustSalesInvoice customizes Microsoft.Sales.Document."Sales Invoice"
{
    layout
    {
        modify("Transaction Specification")
        {
            Visible = false;
        }
        modify("Transaction Type")
        {
            Visible = false;
        }
        modify("Transport Method")
        {
            Visible = false;
        }
        modify("Exit Point")
        {
            Visible = false;
        }
        modify("Area")
        {
            Visible = false;
        }

         modify(Control1902018507)
        {
            Visible = false;
        }
        modify(Control1900316107)
        {
            Visible = false;
        }
        modify(Control1901314507)
        {
            Visible = false;
        }
        modify(IncomingDocAttachFactBox)
        {
            Visible = false;
        }
    }
}

pagecustomization AALFCustSalesInvoiceSub customizes Microsoft.Sales.Document."Sales Invoice Subform"
{
    layout
    {
        modify("Item Reference No.")
        {
            Visible = false;
        }
        modify("Location Code")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Visible = false;
        }
    }
    actions
    {
        modify("&Line")
        {
            Visible = true;
        }
        modify("Item Availability by")
        {
            Visible = false;
        }
        modify("Related Information")
        {
            Visible = false;
        }
        modify("E&xplode BOM")
        {
            Visible = false;
        }
        modify(GetShipmentLines)
        {
            Visible = false;
        }
        modify(GetJobPlanningLines)
        {
            Visible = false;
        }
    }
}

pagecustomization AALFCustSalesLFLeistungSub customizes "Sales LFLeistungen Subform"
{
    layout
    {
        modify("Item Reference No.")
        {
            Visible = false;
        }
        modify("Location Code")
        {
            Visible = false;
        }
        modify("Qty. to Assemble to Order")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 1 Code")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Visible = false;
        }
    }
    actions
    {
        modify(Dimensions)
        {
            Visible = false;
        }
        modify(InsertExtTexts)
        {
            Visible = false;
        }
        modify("Item Availability by")
        {
            Visible = false;
        }
        modify("Select Item Substitution")
        {
            Visible = false;
        }
        modify("Item &Tracking Lines")
        {
            Visible = false;
        }
        modify("Select Nonstoc&k Items")
        {
            Visible = false;
        }
        modify("Assemble to Order")
        {
            Visible = false;
        }
        // modify("Get Li&ne Discount")
        // {
        //     Visible = false;
        // }
        // modify("E&xplode BOM")
        // {
        //     Visible = false;
        // }
        // modify(RedistributeAccAllocations)
        // {
        //     Visible = false;
        // }
        // modify(ReplaceAllocationAccountWithLines)
        // {
        //     Visible = false;
        // }
    }
}

pagecustomization AALFCustServiceOrders customizes Microsoft.Service.Document."Service Orders"
{
    layout
    {
        addafter(Name)
        {
            field(Description82885; Rec.Description)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}

// Hier die PageExt

pageextension 50114 AALFSalesCommentSheet extends "Sales Comment Sheet"
{

    layout
    {
        addafter(Control1)
        {
                 group("Work Description")
                {
                    Caption = 'AALF Bemerkung';
                    // field(_AALFBemerkung; _AALFBemerkung)
                    // {
                    //     ApplicationArea = Basic, Suite;
                    //     Importance = Additional;
                    //     MultiLine = true;
                    //     ShowCaption = false;
                    //     ToolTip = 'Specifies the products or service being offered';

                    //     trigger OnValidate()
                    //     begin
                    //         Rec.SetWorkDescription(_AALFBemerkung);
                    //     end;
                    // }

                    field(AALFBemerkungTxt;Rec.AALFBemerkungTxt)
                    {
                        ApplicationArea = All;
                        //Caption = 'AALF Bemerkung Text';
                        ShowCaption = false;
                        MultiLine = true;
                        ToolTip = 'Freitext Eingabe bis max. 2000 Zeichen.';
                    }
                }
        }
    
    }

    // var
    // _AALFBemerkung: Text;

    // trigger OnAfterGetRecord()
    // begin
   
    //     _AALFBemerkung := Rec.GetWorkDescription();
  
    //  end;


}

pageextension 50115 AALFSalesInvioceSubform extends "Sales Invoice Subform"
{

     actions
    {
        addafter("F&unctions")
         {
            // action("Bemerkung")
            //     {
            //         ApplicationArea = All;
            //         Caption = 'Bemerkung';
            //         Image = ViewComments;
            //         RunObject = Page "Sales Comment Sheet";
            //         RunPageLink = "Document Type" = field("Document Type"),
            //                       "No." = field("No."),
            //                       "Document Line No." = const(0);
            //         ToolTip = 'Anzeige der Bemerkungen';
             
            //    }

                // action("Bemerkung")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Be&merkungen';
                //     Image = ViewComments;
                //     ToolTip = 'Zeigt Bemerkungen der ausgewählten Zeile.';

                //     trigger OnAction()
                //     begin
                //         Rec.AALFShowTextFeldZeile();
                //     end;
                // }

                action("AALFEKEdit")
                {
                    ApplicationArea = All;
                    Caption = 'Korrektur EK';
                    Image = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Category6;
                    Scope = Repeater;

                    // RunObject = Page "Sales Comment Sheet";
                    // RunPageLink = "Document Type" = field("Document Type"),
                    //               "No." = field("No."),
                    //               "Document Line No." = const(0);
                    ToolTip = 'Korrektur des Einstandspreise';

                    trigger OnAction()
                    begin
                        Rec.AALFEKCorrect();
                    end;          
               }
            
         }

    }

}

pageextension 50116 AALFSalesOrderSubform extends "Sales Order Subform"
{

 layout
    {

        modify("Line No.")
        {
            Visible = true;
            // trigger OnAfterValidate()
            // begin
            //     rec.AALFLinePos := rec."Line No.";
            // end;
        }

        moveafter(Type; "Line No.")

        addbefore(Type)
        {
            field("AALFLinePos"; Rec.AALFLinePos)
            {
                ApplicationArea = All;
                Editable = true;
            }
        }

    }

     actions
    {
        addafter("F&unctions")
         {
   

                action("Bemerkung")
                {
                    ApplicationArea = All;
                    Caption = 'Be&merkungen';
                    Image = ViewComments;
                    ToolTip = 'Zeigt Bemerkungen der ausgewählten Zeile.';

                    trigger OnAction()
                    begin
                        Rec.ShowLineComments();
                    end;
                }

                action("AALFEKEdit")
                {
                    ApplicationArea = All;
                    Caption = 'Korrektur EK';
                    Image = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Category6;
                    Scope = Repeater;

                    // RunObject = Page "Sales Comment Sheet";
                    // RunPageLink = "Document Type" = field("Document Type"),
                    //               "No." = field("No."),
                    //               "Document Line No." = const(0);
                    ToolTip = 'Korrektur des Einstandspreise';

                    trigger OnAction()
                    begin
                        Rec.AALFEKCorrect();
                    end;            
                }

                action("AALFMoveUp")
                {
                    Caption = 'AALF-Zeile nach oben';
                    ApplicationArea = All;
                    Image = MoveUp;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Scope = Repeater;
                    ToolTip = 'Aktuelle Zeile nach oben verschieben.';

                    trigger OnAction()
                    begin
                        MoveSalesLine(-10000);
                    end;
                }

                action("AALFMoveDown")
                {
                    Caption = 'AALF-Zeile nach unten';
                    ApplicationArea = All;
                    Image = MoveDown;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Scope = Repeater;
                    ToolTip = 'Aktuelle Zeile nach unten verschieben.';

                    trigger OnAction()
                    begin
                        MoveSalesLine(10000);
                    end;
                }
           
         }

    }

    trigger OnOpenPage()
    begin

        Rec.SetCurrentKey(AALFLinePos);
        Rec.Ascending(true); 

    end;

    Local procedure MoveSalesLine(MoveBy: Integer)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", Rec."Document Type");
        SalesLine.SetRange("Document No.", Rec."Document No.");
        SalesLine.SetRange("AALFLinePos", Rec.AALFLinePos + MoveBy);
        //SalesLine.SetRange("Line No.", Rec."Line No." + MoveBy);
        if SalesLine.FindFirst then begin
            SalesLine."AALFLinePos" -= MoveBy;
            SalesLine.Modify();
            Rec."AALFLinePos" += MoveBy;
            Rec.Modify();
            //ALFCalcZWSummeLinePos();
        end;

    end;

    Local procedure ALFCalcZWSummeLinePos() 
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

}

pageextension 50118 AALFSalesQoutaSubform extends "Sales Quote Subform"
{

     actions
    {
        addafter("F&unctions")
         {
   

                action("Bemerkung")
                {
                    ApplicationArea = All;
                    Caption = 'Be&merkungen';
                    Image = ViewComments;
                    ToolTip = 'Zeigt Bemerkungen der ausgewählten Zeile.';

                    trigger OnAction()
                    begin
                        Rec.ShowLineComments();
                    end;
                }

                action("AALFEKEdit")
                {
                    ApplicationArea = All;
                    Caption = 'Korrektur EK';
                    Image = CostAccounting;
                    Promoted = true;
                    PromotedCategory = Category6;
                    Scope = Repeater;

                    // RunObject = Page "Sales Comment Sheet";
                    // RunPageLink = "Document Type" = field("Document Type"),
                    //               "No." = field("No."),
                    //               "Document Line No." = const(0);
                    ToolTip = 'Korrektur des Einstandspreise';

                    trigger OnAction()
                    begin
                        Rec.AALFEKCorrect();
                    end;             
                }
            
         }

    }

}

// ****** Funktionen sind direkt in der Sub-Page eingebaut *****
// pageextension 50120 AALFSalesLFSubform extends "Sales LFLeistungen Subform"
// {

//      actions
//     {
//         addafter("F&unctions")
//          {
   

//                 action("Bemerkung")
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Be&merkungen';
//                     Image = ViewComments;
//                     ToolTip = 'Zeigt Bemerkungen der ausgewählten Zeile.';

//                     trigger OnAction()
//                     begin
//                         Rec.ShowLineComments();
//                     end;
//                 }

//                 action("AALFEKEdit")
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Korrektur EK';
//                     Image = CostAccounting;
//                     Promoted = true;
//                     PromotedCategory = Category6;
//                     Scope = Repeater;

//                     // RunObject = Page "Sales Comment Sheet";
//                     // RunPageLink = "Document Type" = field("Document Type"),
//                     //               "No." = field("No."),
//                     //               "Document Line No." = const(0);
//                     ToolTip = 'Korrektur des Einstandspreise';

//                     trigger OnAction()
//                     begin
//                         Rec.AALFEKCorrect();
//                     end;
             
//                }
            
//          }

//     }

// }


// Mandat Anpassungen
pageextension 50120 AALFMandatFirmendaten extends "Company Information"
{
    layout
    {
        addafter("Picture")
        {
            field(PrOK; Rec.PrOK)
            {
                caption = 'AALF Projekt erfolgreich in % wenn >';
                ApplicationArea = All;
                //Editable = true;
            }
            field(PrNOK; Rec.PrNOK)
            {
                 caption = 'AALF Projekt nicht erfolgreich in % wenn <';
                ApplicationArea = All;
                //Editable = true;
            }
        }
    }
}
