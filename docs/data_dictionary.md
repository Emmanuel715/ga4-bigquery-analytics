# GA4 Ecommerce Dataset

## Data Source

Project:
bigquery-public-data

Dataset:
ga4_obfuscated_sample_ecommerce

Table pattern:
events_*

Description:

The dataset contains GA4 event-level ecommerce data from the Google Merchandise Store.



# GA4 Data Dictionary

## Event

Description:
Information about the user event.

Columns:

- event_name
- event_date
- event_timestamp

---

## User

Description:
Information identifying the user.

Columns:

- user_pseudo_id
- user_first_touch_timestamp

---

## Device

Description:
Information about the user's device.

Columns:

- device.category
- device.language
- device.operating_system
- device.browser

---

## Geography

Description:
User location.

Columns:

- geo.country
- geo.region
- geo.city
- geo.continent

---

## Traffic Source

Description:
Marketing acquisition source.

Columns:

- traffic_source.source
- traffic_source.medium
- traffic_source.name

---

## Ecommerce

Description:
Purchase information.

Columns:

- ecommerce.purchase_revenue
- ecommerce.transaction_id
- ecommerce.total_item_quantity
