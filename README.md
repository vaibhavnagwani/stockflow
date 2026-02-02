erDiagram
  BUSINESS ||--o{ APP_USER : has
  BUSINESS ||--o{ CATEGORY : has
  BUSINESS ||--o{ ITEM : has
  CATEGORY ||--o{ ITEM : groups
  ITEM ||--o{ STOCK_MOVEMENT : logs
  APP_USER ||--o{ STOCK_MOVEMENT : creates

  BUSINESS {
    UUID id PK
    VARCHAR name
    VARCHAR business_type
    TIMESTAMPTZ created_at
  }

  APP_USER {
    UUID id PK
    UUID business_id FK
    VARCHAR email
    VARCHAR password_hash
    VARCHAR role
    TIMESTAMPTZ created_at
  }

  CATEGORY {
    UUID id PK
    UUID business_id FK
    VARCHAR name
    TIMESTAMPTZ created_at
  }

  ITEM {
    UUID id PK
    UUID business_id FK
    UUID category_id FK
    VARCHAR name
    VARCHAR sku
    VARCHAR unit
    INT reorder_point
    INT quantity_on_hand
    TIMESTAMPTZ created_at
  }

  STOCK_MOVEMENT {
    UUID id PK
    UUID business_id FK
    UUID item_id FK
    UUID created_by_user_id FK
    VARCHAR movement_type
    INT quantity_delta
    TEXT reason
    TIMESTAMPTZ created_at
  }
