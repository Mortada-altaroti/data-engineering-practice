import pandas as pd
import numpy as np

tickets = pd.read_csv('input.csv')
categories = pd.read_csv('categories.csv')

tickets.head()

categories.head()

tickets.info()

categories.info()

tickets['branch_code'].unique()

tickets['issue_type'].unique()

tickets['day'].unique()

tickets['contact_channel'].value_counts()

tickets['satisfaction'].value_counts()

invalid_categories_branch = set(tickets['branch_code']).difference(categories['branch_code'])
invalid_categories_branch

invalid_categories_type = set(tickets['issue_type']).difference(categories['issue_type'])
invalid_categories_type

inconsistent_rows_branch = tickets['branch_code'].isin(invalid_categories_branch)
tickets[inconsistent_rows_branch]

inconsistent_rows_type = tickets['issue_type'].isin(invalid_categories_type)
tickets[inconsistent_rows_type]

consistent_rows_branch = tickets[~inconsistent_rows_branch]
consistent_rows_branch

consistent_rows_type = tickets[~inconsistent_rows_type]
consistent_rows_type

invalid_tickets = tickets[inconsistent_rows_branch | inconsistent_rows_type]
tickets = tickets[~(inconsistent_rows_branch | inconsistent_rows_type)].copy()

tickets.shape

tickets['contact_channel'] = tickets['contact_channel'].str.lower()
tickets['contact_channel'] = tickets['contact_channel'].str.strip()
tickets['satisfaction'] = tickets['satisfaction'].str.lower()
tickets['satisfaction'] = tickets['satisfaction'].str.strip()

ranges = [0, 15, 45, np.inf]
group_names_wite = ['short', 'medium', 'long']

tickets['wait_type'] = pd.cut(tickets['wait_min'], bins = ranges, labels = group_names_wite, include_lowest=True )

group_name_values = ['low', 'medium', 'high']
tickets['value_segment'] = pd.qcut(tickets['order_value_sar'], q = 3, labels = group_name_values)

mappings = {'Monday':'weekday', 'Tuesday':'weekday', 'Wednesday': 'weekday', 
            'Thursday': 'weekday', 'Friday': 'weekday', 
            'Saturday': 'weekend', 'Sunday': 'weekend'}

tickets['day_week'] = tickets['day'].replace(mappings)

tickets['phone_number'] = tickets['phone_number'].str.replace('+','00')
tickets['phone_number'] = tickets['phone_number'].str.replace(r'\D+','', regex = True)

digits = tickets['phone_number'].str.len()

tickets.loc[digits != 14, 'phone_number'] = np.nan

check_phone_number = tickets['phone_number'].str.len()

assert (tickets['phone_number'].dropna().str.len() == 14).all()

tickets.to_csv('output.csv', index = False)
