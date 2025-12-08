 

#%%
# Import pandas library
# Used for data manipulation and analysis throughout the project.
import pandas as pd
import os
import re
import numpy as np
#%%

# Get current working directory
cwd = os.getcwd()
print("Current working directory:", cwd)
#os.chdir()



#%%
# Load datasets and inspect their shapes
# Reads the three hospital CSV files into separate DataFrames.
# The print statements show the number of rows and columns in each dataset.

general = pd.read_csv(r"Hospital_General_Information.csv")
readm = pd.read_csv(r"Readmissions_and_Deaths_-_Hospital.csv")
program = pd.read_csv(r"FY_2025_Hospital_Readmissions_Reduction_Program_Hospital.csv")

# Quick inspection
print("Hospital General Information:", general.shape)
print("Readmissions and Deaths:", readm.shape)
print("Readmission Reduction Program:", program.shape)
#%%




#%%
# Standardize column names
# Removes extra spaces, converts to lowercase, and replaces spaces with underscores
# so that all column names are consistent and SQL-friendly.

def clean_cols(df):
    df.columns = df.columns.str.strip().str.lower().str.replace(" ", "_")
    return df

general = clean_cols(general)
readm = clean_cols(readm)
program = clean_cols(program)
# %%





#%%
# split readm location into "addressall", "latitude", "longitude"


#import pandas as pd
#import re
def split_location(loc_str):
    if pd.isna(loc_str):
        return None, None, None
    
    # Look for coordinates in parentheses
    match = re.search(r"\(([^)]+)\)", loc_str)
    if match:
        coords = match.group(1).split(",")
        if len(coords) == 2:
            try:
                lat = float(coords[0].strip())
                lon = float(coords[1].strip())
            except ValueError:
                lat, lon = None, None
        else:
            lat, lon = None, None
    else:
        lat, lon = None, None
    
    # Remove coordinates from the original string to get just the address
    address = re.sub(r"\([^)]*\)", "", loc_str).strip()
    
    return address, lat, lon

# Apply safely
readm[["addressall", "latitude", "longitude"]] = readm["location"].apply(
    lambda x: pd.Series(split_location(x))
)

# %%


#%%
# Align primary key column names
# Renames the hospital identifier column in each dataset to the same name “hospital_id”
# so they can be merged later.

general.rename(columns={"facility_id": "hospital_id"}, inplace=True)
readm.rename(columns={"provider_id": "hospital_id"}, inplace=True)
program.rename(columns={"facility_id": "hospital_id"}, inplace=True)
#%%




#%%
# Remove rows with missing hospital_id values
# Ensures only valid records with identifiers are kept.

general = general.dropna(subset=["hospital_id"])
readm = readm.dropna(subset=["hospital_id"])
program = program.dropna(subset=["hospital_id"])
#%%




#%%
# Format hospital_id values
# Converts IDs to strings and pads with zeros so all IDs have a uniform 6-digit format.

for df in [general, readm, program]:
    df["hospital_id"] = df["hospital_id"].astype(str).str.zfill(6)
#%%





#%%
# Convert numeric columns to numbers
# Changes text columns containing numeric data into numeric types,
# coercing invalid values to NaN for easier analysis.

readm["score"] = pd.to_numeric(readm["score"], errors="coerce")
program["excess_readmission_ratio"] = pd.to_numeric(program["excess_readmission_ratio"], errors="coerce")
program["predicted_readmission_rate"] = pd.to_numeric(program["predicted_readmission_rate"], errors="coerce")
program["expected_readmission_rate"] = pd.to_numeric(program["expected_readmission_rate"], errors="coerce")
#%%




#%%
# Create a normalized measure_id in program from measure_name

program["measure_id"] = (
    program["measure_name"]
    .str.replace("-HRRP", "", regex=False)   # remove suffix
    .str.replace("-", "_")                   # replace dashes with underscores
)



#%%






#%%
# Merge the three datasets
# First merge combines hospital info with readmission data (inner join),
# then merges the result with the program data (left join) to preserve all hospitals.

merged1 = pd.merge(general, readm, on="hospital_id", how="inner")

merged2 = pd.merge(
    merged1,
    program,
    on=["hospital_id", "measure_id"],
    how="left"
)

#master = pd.merge(merged1, program, on="hospital_id", how="left")
#%%




#%%
# Save intermediate merged dataset and inspect its structure
# Exports the merged data to CSV and prints summary information for review.

merged2.to_csv("cleaned_hospital_master1.csv", index=False)

#%%
master=merged2
master.info()
master.describe()
master.isnull().sum()
for col in master.columns:
    print(col)
#%%




#%%
# Drop duplicate or unnecessary columns
# Removes redundant columns created during merging (e.g., _x/_y duplicates or location data).

drop_cols = [
    "facility_name_y", "address_y", "city", "state_y", "zip_code_y",
    "county_name", "phone_number", "footnote_x", "footnote_y",
    "index", "location",
    "measure_name_y","state","addressall","hospital_name"
]
master.drop(columns=[col for col in drop_cols if col in master.columns], inplace=True, errors='ignore')
#%%



#%%
# Rename columns for clarity
# Renames key columns to cleaner, standardized names (hospital_name, address, city, etc.).

master.rename(columns={
    "facility_name_x": "hospital_name",
    "address_x": "address",
    "city/town": "city",
    "state_x": "state",
    "zip_code_x": "zip_code",
    "county/parish": "county"
}, inplace=True)




# Current columns
cols = list(master.columns)

# Remove latitude/longitude from wherever they are now
cols.remove("latitude")
cols.remove("longitude")

# Insert them back at positions 7 and 8
cols.insert(6, "latitude")   # index 6 → 7th column
cols.insert(7, "longitude")  # index 7 → 8th column

# Reorder dataframe
master = master[cols]


#%%




#%%
# Check for missing key identifiers or names
# Counts any missing hospital IDs or names to ensure data integrity before saving.

missing_ids = master["hospital_id"].isna().sum()
missing_names = master["hospital_name"].isna().sum()
print(f"Missing hospital IDs: {missing_ids}")
print(f"Missing hospital names: {missing_names}")
#%%




#%%
# Remove duplicate records
# Drops any repeated hospital-measure combinations to keep the dataset unique.

before = master.shape[0]
master.drop_duplicates(subset=["hospital_id", "measure_id"], inplace=True)
after = master.shape[0]
print(f"Removed {before - after} duplicate rows.")
#%%




#%%
# Handle missing numeric values
# Fills all remaining NaN values in numeric columns with 0 to avoid null errors later.

#num_cols = master.select_dtypes(include=["float64", "int64"]).columns
#master[num_cols] = master[num_cols].fillna(0)

#import numpy as np

# Replace text placeholders with NaN across the whole dataframe
master = master.replace(["Not Available", "Too Few to Report"], np.nan)

# Now convert numeric columns safely
num_cols = master.select_dtypes(include=["float64", "int64"]).columns
master[num_cols] = master[num_cols].apply(pd.to_numeric, errors="coerce")

#%%




#%%
# Verify final structure
# Prints dataset info again to confirm column count, data types, and memory usage.

print("\n Final cleaned DataFrame info:")
print(master.info())
#%%






#%%
# Save the final cleaned dataset
# Exports the fully cleaned and verified dataset to a new CSV file
# ready for database import or analysis.

master.to_csv("hospital_master_finalV20251206.csv", index=False)
print("\n Final cleaned dataset saved as 'hospital_master_finalV20251206.csv'")
#%%

final2 = pd.read_csv(r"\hospital_master_finalV20251206.csv")
# Count unique hospital_id values
unique_count = final2["hospital_id"].nunique()
print("Number of unique hospital_id:", unique_count)
