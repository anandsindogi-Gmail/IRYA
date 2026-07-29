# IRYA Architecture

## Principle

PIN Code is the source of truth.

PIN ├── Area ├── Available Retailers ├── Prices ├── Availability └──
Delivery Estimates

## High-Level Flow

Flutter App → PIN Validation → Retailer Discovery → Parallel Retailer
Search → Result Aggregation → Ranking Engine → Results

## Core Models

-   User
-   Retailer
-   Product
-   Offer

## Retailer Adapter Interface

abstract class RetailerAdapter { Future\<List`<Offer>`{=html}\>
search(String product, String pinCode); }
