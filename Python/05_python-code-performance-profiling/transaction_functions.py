"""Baseline revenue calculation for runtime and memory profiling."""

def calculate_revenue(quantities, unit_prices):
    """Return the revenue of each transaction, in input order."""
    transaction_pairs = list(zip(quantities, unit_prices))
    revenues = []

    for quantity, unit_price in transaction_pairs:
        revenue = quantity * unit_price
        revenues.append(revenue)

    return revenues
