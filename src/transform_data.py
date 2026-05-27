import pandas as pd


def parse_decimal(value):
    if pd.isna(value):
        return None

    value = str(value).strip()

    if value == "":
        return None

    if "," in value and "." in value:
        if value.rfind(",") > value.rfind("."):
            value = value.replace(".", "").replace(",", ".")

    elif "," in value:
        value = value.replace(",", ".")

    return pd.to_numeric(value, errors="coerce")


def parse_date(value):
    """
    Trata formatos mistos de data:
    - dd/mm/yyyy
    - yyyy-mm-dd
    - yyyymmdd
    """

    if pd.isna(value):
        return pd.NaT

    value = str(value).strip()

    if value == "":
        return pd.NaT

    if value.isdigit() and len(value) == 8:
        return pd.to_datetime(value, format="%Y%m%d", errors="coerce")

    return pd.to_datetime(
        value,
        errors="coerce",
        dayfirst=True
    )


def standardize_columns(df):
    df.columns = (
        df.columns
        .str.lower()
        .str.strip()
        .str.replace(" ", "_")
    )
    return df


def clean_blank_values(df):
    return df.replace(r"^\s*$", None, regex=True)


def clean_text_columns(df):
    text_columns = df.select_dtypes(include="object").columns

    for col in text_columns:
        df[col] = (
            df[col]
            .astype(str)
            .str.strip()
            .str.upper()
        )

    return df


def transform_orders(df):
    df = df.copy()
    df = standardize_columns(df)
    df = clean_blank_values(df)

    df["order_date"] = df["order_date"].apply(parse_date)

    df["amount"] = df["amount"].apply(parse_decimal)
    df["discount_amount"] = df["discount_amount"].apply(parse_decimal)

    df["items_quantity"] = pd.to_numeric(
        df["items_quantity"],
        errors="coerce"
    ).astype("Int64")

    df["order_id"] = pd.to_numeric(
        df["order_id"],
        errors="coerce"
    ).astype("Int64")

    df = clean_text_columns(df)

    return df


def transform_marketing(df):
    df = df.copy()
    df = standardize_columns(df)
    df = clean_blank_values(df)

    df["spend_date"] = df["spend_date"].apply(parse_date)

    df["daily_investment"] = df["daily_investment"].apply(parse_decimal)

    df["impressions"] = pd.to_numeric(
        df["impressions"],
        errors="coerce"
    ).astype("Int64")

    df["clicks"] = pd.to_numeric(
        df["clicks"],
        errors="coerce"
    ).astype("Int64")

    df["landing_page_views"] = pd.to_numeric(
        df["landing_page_views"],
        errors="coerce"
    ).astype("Int64")

    df = clean_text_columns(df)

    return df


def transform_customers(df):
    df = df.copy()
    df = standardize_columns(df)
    df = clean_blank_values(df)

    df["created_at"] = df["created_at"].apply(parse_date)
    df["birth_date"] = df["birth_date"].apply(parse_date)

    df["engagement_score"] = pd.to_numeric(
        df["engagement_score"],
        errors="coerce"
    ).astype("Int64")

    df = clean_text_columns(df)

    return df