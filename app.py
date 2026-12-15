import os

import pandas as pd
import plotly.express as px
import streamlit as st

st.set_page_config(page_title="Telco Churn Dashboard", layout="wide")

RED = "#E4572E"  # color for churn


# ---------- 1. LOAD DATA ----------
@st.cache_data
def load_data():
    # supports both file names: telco_clear.csv and telco_clean.csv
    for name in ["data/telco_clear.csv", "data/telco_clean.csv"]:
        if os.path.exists(name):
            df = pd.read_csv(name)
            break
    else:
        st.error("CSV file not found. Put telco_clear.csv in the 'data' folder.")
        st.stop()

    df["SeniorCitizen"] = df["SeniorCitizen"].map({0: "No", 1: "Yes"})
    df["Churned"] = (df["Churn"] == "Yes").astype(int)  # 1 = left, 0 = stayed
    return df


df = load_data()

# ---------- 2. SIDEBAR FILTERS ----------
st.sidebar.header("Filters")


def filter_box(label, column):
    options = sorted(df[column].dropna().unique())
    return st.sidebar.multiselect(label, options, default=options)


genders = filter_box("Gender", "gender")
seniors = filter_box("Senior citizen", "SeniorCitizen")
contracts = filter_box("Contract", "Contract")
services = filter_box("Internet service", "InternetService")

data = df[
    df["gender"].isin(genders)
    & df["SeniorCitizen"].isin(seniors)
    & df["Contract"].isin(contracts)
    & df["InternetService"].isin(services)
]

if data.empty:
    st.warning("No data for these filters. Change the filters in the sidebar.")
    st.stop()

# ---------- 3. TITLE AND KPI CARDS ----------
st.title("Telco Customer Churn Dashboard")
st.caption("Why do customers leave, and who is at risk? Data: Telco Customer Churn (Kaggle).")

total_customers = len(data)
churn_rate = data["Churned"].mean() * 100
avg_monthly = data["MonthlyCharges"].mean()

k1, k2, k3 = st.columns(3)
k1.metric("Customers", f"{total_customers:,}")
k2.metric("Churn rate", f"{churn_rate:.1f}%")
k3.metric("Avg monthly charge", f"${avg_monthly:.2f}")

st.divider()


# ---------- 4. CHARTS ----------
def churn_chart(column, title, order=None, horizontal=False):
    """Bar chart: churn rate (%) for each value of a column."""
    grouped = data.groupby(column, as_index=False)["Churned"].mean()
    grouped["Churn rate (%)"] = (grouped["Churned"] * 100).round(1)

    if order:
        grouped[column] = pd.Categorical(grouped[column], categories=order, ordered=True)
        grouped = grouped.sort_values(column)

    if horizontal:
        fig = px.bar(grouped, x="Churn rate (%)", y=column, orientation="h",
                     text="Churn rate (%)", title=title)
    else:
        fig = px.bar(grouped, x=column, y="Churn rate (%)",
                     text="Churn rate (%)", title=title)

    fig.update_traces(marker_color=RED, texttemplate="%{text}%")
    fig.update_layout(yaxis_title=None if horizontal else "Churn rate (%)",
                      xaxis_title="Churn rate (%)" if horizontal else None)
    return fig


tenure_order = ["0-12 months", "13-24 months", "25-48 months", "49+ months"]

col1, col2 = st.columns(2)
col1.plotly_chart(churn_chart("Contract", "Churn rate by contract"), use_container_width=True)
col2.plotly_chart(churn_chart("tenure_group", "Churn rate by tenure", order=tenure_order),
                  use_container_width=True)

col3, col4 = st.columns(2)
col3.plotly_chart(churn_chart("PaymentMethod", "Churn rate by payment method", horizontal=True),
                  use_container_width=True)
col4.plotly_chart(churn_chart("InternetService", "Churn rate by internet service"),
                  use_container_width=True)

# ---------- 5. INSIGHTS ----------
st.divider()
st.subheader("Key insights")
st.markdown(
    """
1. **Contract:** month-to-month customers leave most often.
2. **Tenure:** most churn happens in the first 12 months.
3. **Payment:** electronic check users churn more than other users.
4. **Internet:** fiber optic customers have the highest churn.

**Recommendation:** offer discounts for longer contracts and give extra support to new customers.
"""
)

with st.expander("Show data table"):
    st.dataframe(data)
