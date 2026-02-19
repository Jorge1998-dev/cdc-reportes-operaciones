report 50607 "CDC Lineas Anuladas"
{
    //LS-05.AD++
    Caption = 'CDC Lineas Anuladas';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layouts/CDCNVoidedLines.rdlc';

    dataset
    {
        dataitem(PosVoidedTransLine; "LSC POS Voided Trans. Line")
        {
            DataItemTableView = SORTING("Trans. Date");
            RequestFilterFields = "date filter", "store filter";
            column(TransDate; Format("Trans. Date", 0, 1))
            {
            }
            column(TransTime; Format("Trans. Time"))
            {
            }
            column(PosTerminalNo; "POS Terminal No.")
            {
            }
            column(StoreNo; "Store No.")
            {
            }
            column(StoreName; StoreName)
            {
            }
            column(ReceiptNo; "Receipt No.")
            {
            }
            column(TransactionStatus; txnstatus)
            {
            }
            column(CreatedByStaffID; "Created by Staff ID")
            {
            }
            column(StaffName; StaffName)
            {
            }
            column(Number; "Number")
            {
            }
            column(Description; "Description")
            {
            }
            column(Quantity; "Quantity")
            {
            }
            column(Price; "Price")
            {
            }
            column(NetPrice; "Net Price")
            {
            }
            column(DiscountAmount; "Discount Amount")
            {
            }
            column(Amount; "Amount")
            {
            }
            column(SalesType; "Sales Type")
            {
            }
            dataitem("LSC Transaction Header"; "LSC Transaction Header")
            {
                DataItemLink = "Receipt No." = field("Receipt No.");

                column(NCF_Nos__OPT; "NCF Nos. OPT")
                {
                }
                column(NCF_OPT; "NCF OPT")
                {
                }
                dataitem("LSC Hosp. Order KOT Status"; "LSC Hosp. Order KOT Status")
                {
                    DataItemLink = "Receipt No." = field("Receipt No.");
                    column(Estacion; Estacion)
                    {
                    }
                    trigger OnAfterGetRecord()
                    begin
                        if "Confirmed by Expeditor Station" = true then
                            Estacion := 'COCINA'
                        else
                            Estacion := 'BAR';
                    end;
                }


            }
            trigger OnPreDataItem()
            begin
                if PosVoidedTransLine.GetFilter("Store Filter") <> '' then
                    PosVoidedTransLine.Validate("Store Filter");

                if PosVoidedTransLine.GetFilter("date Filter") <> '' then
                    PosVoidedTransLine.Validate("date Filter");
            end;

            trigger OnAfterGetRecord()
            begin

                Clear(StoreName);
                clear(StaffName);
                Clear(txnStatus);

                Store.Get(PosVoidedTransLine."Store No.");
                StoreName := UpperCase(Store.Name);
                if Staff.Get(PosVoidedTransLine."Created by Staff ID") then
                    StaffName := UpperCase(Staff."First Name" + ' ' + Staff."Last Name");

                case "Entry Status" of
                    "Entry Status"::" ":
                        txnStatus := InvoicedTransLbl;
                    "Entry Status"::Voided:
                        txnStatus := VoidedTransLbl;
                end;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;
        layout
        {

        }
    }

    labels
    {
        l_Page = 'Page';
        l_ReportName = 'Voided Lines';
        l_TransDate = 'Date';
        l_TransTime = 'Time';
        l_PosTerminalNo = 'POS Terminal No.';
        l_StoreNo = 'Store No.';
        l_StoreName = 'Store Name';
        l_ReceiptNo = 'Receipt No.';
        l_TransactionStatus = 'Transaction Status';
        l_CreatedByStaffID = 'Staff ID';
        l_StaffName = 'Staff Name';
        l_Number = 'Number';
        l_Description = 'Description';
        l_Quantity = 'Qty';
        l_Price = 'Price';
        l_NetPrice = 'Net Price';
        l_DiscountAmount = 'Disc. Amount';
        l_Amount = 'Amount';
        l_SalesType = 'Sales Type';
    }
    trigger OnPreReport()
    begin
    end;

    var

        Store: record "LSC Store";
        StoreName: text;
        Staff: record "LSC Staff";
        StaffName: text;
        TxnStatus: Text;
        InvoicedTransLbl: Label 'Invoiced Transaction';
        VoidedTransLbl: Label 'Voided Transaction';
        Estacion: Text;

}
