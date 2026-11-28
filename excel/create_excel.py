import pandas as pd
from pathlib import Path

# Project folder
project_path = Path(__file__).resolve().parent.parent

# Load cleaned dataset
file_path = project_path / "data" / "processed" / "BlinkIT_Cleaned_Data.csv"

df = pd.read_csv(file_path)

print("Dataset Loaded:", df.shape)

# Create Excel workbook
output_path = project_path / "excel" / "BlinkIT_Analysis.xlsx"

with pd.ExcelWriter(output_path, engine="openpyxl") as writer:

    # Cleaned Data
    df.to_excel(writer, sheet_name="Cleaned Data", index=False)

    # Sales by Item Type
    sales_col = next(
        (c for c in ["Item Outlet Sales", "Sales", "Total_Sales"] if c in df.columns),
        None
    )

    if sales_col and "Item Type" in df.columns:
        df.groupby("Item Type")[sales_col].sum().reset_index().to_excel(
            writer, sheet_name="Sales by Item", index=False
        )

    # Sales by Outlet Type
    if sales_col and "Outlet Type" in df.columns:
        df.groupby("Outlet Type")[sales_col].sum().reset_index().to_excel(
            writer, sheet_name="Sales by Outlet", index=False
        )

    # Sales by Fat Content
    if sales_col and "Item Fat Content" in df.columns:
        df.groupby("Item Fat Content")[sales_col].sum().reset_index().to_excel(
            writer, sheet_name="Fat Content Analysis", index=False
        )

print("Excel Workbook Created Successfully!")
print(output_path)