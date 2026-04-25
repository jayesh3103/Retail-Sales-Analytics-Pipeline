import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
import os

# Set plotting style
plt.style.use('seaborn-v0_8-whitegrid')
sns.set_palette("husl")

def load_data(filepath):
    """Load dataset from CSV file."""
    print(f"Loading data from {filepath}...")
    try:
        df = pd.read_csv(filepath)
        print(f"Dataset loaded successfully with {df.shape[0]} rows and {df.shape[1]} columns.")
        return df
    except Exception as e:
        print(f"Error loading data: {e}")
        return None

def clean_data(df):
    """Perform data cleaning."""
    print("\n--- Starting Data Cleaning ---")
    
    df_clean = df.copy()
    
    # 1. Check for missing values
    missing_data = df_clean.isnull().sum()
    print(f"Missing values by column:\n{missing_data[missing_data > 0]}")
    
    # 2. Convert date columns to datetime objects
    date_columns = ['Order Date', 'Ship Date']
    for col in date_columns:
        if col in df_clean.columns:
            df_clean[col] = pd.to_datetime(df_clean[col])
            print(f"Converted '{col}' to datetime.")
            
    # 3. Add derived columns
    if 'Order Date' in df_clean.columns:
        df_clean['Order Year'] = df_clean['Order Date'].dt.year
        df_clean['Order Month'] = df_clean['Order Date'].dt.month
        df_clean['Order Year-Month'] = df_clean['Order Date'].dt.to_period('M')
        
    # 4. Remove duplicates if any
    duplicates = df_clean.duplicated().sum()
    if duplicates > 0:
        df_clean = df_clean.drop_duplicates()
        print(f"Removed {duplicates} duplicate rows.")
        
    print("--- Data Cleaning Complete ---\n")
    return df_clean

def perform_eda(df):
    """Perform Exploratory Data Analysis and generate visualizations."""
    print("\n--- Starting Exploratory Data Analysis ---")
    
    # Create an output directory for plots if it doesn't exist
    os.makedirs('visualizations', exist_ok=True)
    
    # 1. Sales Trend Over Time
    print("Generating Sales Trend Over Time...")
    plt.figure(figsize=(14, 6))
    sales_trend = df.groupby('Order Year-Month')['Sales'].sum().reset_index()
    sales_trend['Order Year-Month'] = sales_trend['Order Year-Month'].astype(str)
    
    sns.lineplot(data=sales_trend, x='Order Year-Month', y='Sales', marker='o')
    plt.title('Monthly Sales Trend', fontsize=16)
    plt.xlabel('Date (Year-Month)', fontsize=12)
    plt.ylabel('Total Sales ($)', fontsize=12)
    plt.xticks(rotation=45)
    plt.tight_layout()
    plt.savefig('visualizations/monthly_sales_trend.png', dpi=300)
    plt.close()
    
    # 2. Sales by Category
    print("Generating Sales by Category...")
    plt.figure(figsize=(10, 6))
    category_sales = df.groupby('Category')['Sales'].sum().sort_values(ascending=False)
    
    sns.barplot(x=category_sales.index, y=category_sales.values)
    plt.title('Total Sales by Product Category', fontsize=16)
    plt.xlabel('Category', fontsize=12)
    plt.ylabel('Total Sales ($)', fontsize=12)
    
    # Add value labels on top of bars
    for i, v in enumerate(category_sales.values):
        plt.text(i, v + (max(category_sales.values)*0.01), f"${v:,.0f}", ha='center', va='bottom')
        
    plt.tight_layout()
    plt.savefig('visualizations/sales_by_category.png', dpi=300)
    plt.close()
    
    # 3. Profit vs Discount Analysis
    print("Generating Profit vs Discount Analysis...")
    plt.figure(figsize=(10, 6))
    sns.scatterplot(data=df, x='Discount', y='Profit', hue='Category', alpha=0.6)
    plt.title('Impact of Discount on Profit', fontsize=16)
    plt.axhline(0, color='red', linestyle='--', alpha=0.5) # Zero profit line
    plt.tight_layout()
    plt.savefig('visualizations/profit_vs_discount.png', dpi=300)
    plt.close()
    
    # 4. Regional Performance
    print("Generating Regional Performance...")
    plt.figure(figsize=(12, 6))
    region_metrics = df.groupby('Region').agg({'Sales': 'sum', 'Profit': 'sum'}).sort_values('Sales', ascending=False)
    
    # Plotting double bar chart
    x = np.arange(len(region_metrics.index))
    width = 0.35
    
    fig, ax = plt.subplots(figsize=(12, 6))
    ax.bar(x - width/2, region_metrics['Sales'], width, label='Sales', color='skyblue')
    ax.bar(x + width/2, region_metrics['Profit'], width, label='Profit', color='lightgreen')
    
    ax.set_title('Sales and Profit by Region', fontsize=16)
    ax.set_xticks(x)
    ax.set_xticklabels(region_metrics.index)
    ax.legend()
    
    plt.tight_layout()
    plt.savefig('visualizations/regional_performance.png', dpi=300)
    plt.close()
    
    # Generate Summary Statistics
    summary_stats = df[['Sales', 'Quantity', 'Discount', 'Profit']].describe()
    summary_stats.to_csv('data/summary_statistics.csv')
    print("Saved summary statistics to 'data/summary_statistics.csv'")
    
    print("--- Exploratory Data Analysis Complete ---")
    print("All visualizations saved in 'visualizations/' folder.")

def main():
    filepath = '../data/sales_data.csv'
    
    # Create necessary directories
    os.makedirs('../data', exist_ok=True)
    
    # In a real scenario, the CSV would be in the data folder.
    # Since we are running from inside the python folder, we expect data to be one level up.
    
    if not os.path.exists(filepath):
        print(f"Could not find {filepath}. Please ensure the dataset is in the 'data' directory.")
        return
        
    # Load
    df = load_data(filepath)
    if df is not None:
        # Clean
        df_clean = clean_data(df)
        
        # Save cleaned dataset
        cleaned_path = '../data/sales_data_cleaned.csv'
        df_clean.to_csv(cleaned_path, index=False)
        print(f"\nSaved cleaned dataset to: {cleaned_path}")
        
        # Analyze
        perform_eda(df_clean)

if __name__ == "__main__":
    main()
