report 50609 "CDC VXP Conta"
{
    //LS-03.AD++
    ApplicationArea = All;
    Caption = 'CDC VXP Conta';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/layouts/CDCVXP.rdlc';
    AdditionalSearchTerms = 'ventas,producto,reporte,CDC,sales,items';

    dataset
    {
        dataitem("Trans. Sales Entry"; "LSC Trans. Sales Entry")
        {
            DataItemTableView = SORTING("Store No.", "POS Terminal No.", "Transaction No.", "Line No.");
            RequestFilterFields = "Store No.", "Trans. Date";
            column(COMPANYNAME; CompanyName)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(GETFILTERS; GetFilters)
            {
            }
            //Ordenado por Tienda, Terminal
            column(Store_No; "Store No.")
            {
            }
            column(Store_Name; store.Name)
            {
            }
            column(POS_TerminalNo; "POS Terminal No.")
            {
            }
            column(Receipt_No_; "Receipt No.")
            {
            }
            column(Trans_Date; "Trans. Date")
            {
            }
            column(Trans__Time; "Trans. Time")
            {
            }
            //Codigo de Producto
            column(Item_No; "Item No.")
            {
            }
            // column(Division_Code;"Division Code")
            // {
            // }
            column(Item_Description; Item.Description)
            {
            }
            column(Quantity; Quantity * -1)
            {
            }
            column(Trans_UoM; "Unit of Measure")
            {
            }
            // Factor de Conversion
            dataitem("Item Unit of Measure"; "Item Unit of Measure")
            {
                DataItemLink = "Item No." = field("Item No."), "Code" = field("Unit of Measure");
                column(Qty__per_Unit_of_Measure; "Qty. per Unit of Measure")
                {
                }
            }
            // column(F_Conversion; Conversion)
            // {
            // }
            // column(UOM; UOM)
            // {
            // }

            //Unidad Base
            // column(Base; Item."Base Unit of Measure")
            // {
            // }
            //Importe Neto de la tabla Sales Entry
            column(Net_Amount; "Net Amount" * -1)
            {
            }
            //Importe de Costo de la tabla Value Entry
            // column(Cost_Amount; CostAmount * -1)
            // {
            // }
            column(Costo; Item."Unit Cost")
            {
            }
            column(CostoUnitario; CostAmount)
            {
                DecimalPlaces = 5;
            }

            trigger OnAfterGetRecord()
            var
                SumCost: Decimal;
            begin
                // Carga datos básicos
                Item.Get("Item No.");
                Store.Get("Store No.");

                // // Calcular Costo del Producto segun la tabla movimiento al Valor (Value Entry)
                ValueEntry.Reset();
                ValueEntry.SetRange("Posting Date", "Trans. Date");
                // // ValueEntry.SetRange("Location Code", "Store No.");
                ValueEntry.SetRange("Item No.", "Item No.");
                ValueEntry.SetRange("Item Ledger Entry Type", ValueEntry."Item Ledger Entry Type"::Sale);

                // // SumCost := 0;
                ValueEntry.CalcSums("Cost Posted to G/L", "Item Ledger Entry Quantity");

                IF ValueEntry."Item Ledger Entry Quantity" = 0 THEN
                    ValueEntry."Item Ledger Entry Quantity" := 1
                ELSE

                if ValueEntry."Cost Posted to G/L" <> 0 then begin
                    CostAmount := ValueEntry."Cost Posted to G/L" / ValueEntry."Item Ledger Entry Quantity";
                end else begin
                    CostAmount := 0;
                end;

                
            end;


            trigger OnPreDataItem()
            begin
                LastFieldNo := FieldNo("Item No.");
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
        l_ReportName = 'Sales By Items';
        l_Page = 'Page';
        l_Date = 'Date';
        l_StoreNo = 'Store No.';
        l_storeName = 'Store Name';
        l_itemNo = 'Item No.';
        l_itemDescription = 'Item Description';
        l_quantity = 'Quantity';
        l_uoM = 'Unit of Measure';
    }


    var
        Store: Record "LSC Store";
        Item: Record Item;
        ValueEntry: Record "Value Entry";

        LastFieldNo: Integer;
        CostAmount: Decimal;

}