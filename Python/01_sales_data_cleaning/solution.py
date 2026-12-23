import pandas as pd
import datetime as dt

df = pd.read_csv('input.csv')

original_df_len = len(df)
print(original_df_len)

print(df.head())

df.info()

df['revenue'] = df['revenue'].str.strip('SAR')

df['revenue'] = df['revenue'].astype('int')
df['order_status'] = df['order_status'].astype('category')
df['order_date'] = pd.to_datetime(df['order_date']).dt.date

assert df['revenue'].dtype == 'int'

qty_error = df.loc[df['quantity'] < 1, 'quantity']
print(qty_error)

df.drop(qty_error.index, inplace=True)

assert (df['quantity'] >= 1 ).all()

df.loc[df['customer_rating'] < 1, 'customer_rating'] = 1
df.loc[df['customer_rating'] > 5, 'customer_rating'] = 5

assert ((df['customer_rating'] >= 1) & (df['customer_rating'] <= 5)).all()

today = dt.date.today()

order_date_error = df.loc[df['order_date'] > today, 'order_date']
print(order_date_error)

df.drop(order_date_error.index, inplace = True)

assert (df['order_date'] <= today).all()

dup_records = df.duplicated()
print(df[dup_records])

df = df.drop_duplicates()

dup_by_id = df.duplicated(subset = 'order_id', keep = False)
print(df[dup_by_id].sort_values(by = 'order_id'))

statistics = {'customer_id' : 'first',
              'product_name' : 'first',
              'revenue' : 'first',
              'quantity' : 'first',
              'customer_rating' : 'mean',
              'order_date' : 'first',
              'order_status' : 'first'}

df = df.groupby('order_id').agg(statistics).reset_index()

assert df['order_id'].is_unique

print('total records before cleaning:', original_df_len)
print('total records after cleaning:', len(df))

print(df)

df.to_csv('output.csv', index = False)
