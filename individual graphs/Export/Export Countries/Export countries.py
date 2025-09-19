
import pandas as pd
import plotly.express as px

def exports_by_country_py():
    """
    Reads export data from an Excel file and creates an interactive treemap
    visualizing oil exports to various countries in 2023.
    """
    # File path to the dataset
    file_path = "c:\\Users\\User\\Documents\\Monash University\\FIT 5147\\DVP\\AryanGupta_33499764_Code\\individual graphs\\Export\\Export Countries\\Combined_Exports_2023.xlsx"
    
    # Read the data using pandas
    try:
        exports_data = pd.read_excel(file_path)
    except FileNotFoundError:
        print(f"Error: The file was not found at {file_path}")
        return

    # Define column names for easier access
    value_col = "Total oil exports (inc. ships' and aircraft stores) (A$m)"
    volume_col = "Total oil exports (inc. ships' and aircraft stores) (ML)"
    country_col = "Destination country"

    # Convert specified columns to numeric, coercing errors to NaN (Not a Number)
    exports_data[value_col] = pd.to_numeric(exports_data[value_col], errors='coerce')
    exports_data[volume_col] = pd.to_numeric(exports_data[volume_col], errors='coerce')

    # Drop rows where the essential 'value_col' is NaN
    exports_data.dropna(subset=[value_col], inplace=True)

    # Create the interactive treemap using Plotly Express
    fig = px.treemap(
        exports_data,
        path=[px.Constant("All Exports"), country_col],
        values=value_col,
        color=volume_col,
        color_continuous_scale='Greens',
        title="Oil Exports to various countries - 2023",
        custom_data=[country_col, value_col, volume_col]
    )

    # Customize hover template
    fig.update_traces(
        hovertemplate="<b>%{customdata[0]}</b><br><br>" +
                      "Total oil exports (A$m): %{customdata[1]:,.2f}<br>" +
                      "Total oil exports (ML): %{customdata[2]:,.2f}" +
                      "<extra></extra>"  # Hides the secondary box
    )

    # Update layout for a cleaner look
    fig.update_layout(
        margin=dict(t=50, l=25, r=25, b=25)
    )

    return fig

if __name__ == '__main__':
    # Generate and display the plot
    fig = exports_by_country_py()
    if fig:
        fig.show()
