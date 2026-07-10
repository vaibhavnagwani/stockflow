CREATE TABLE business (
                          id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                          name VARCHAR(200) NOT NULL,
                          business_type VARCHAR(50) NOT NULL,  -- eg CAFE, RETAIL etc
                          created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_user (
                          id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                          business_id UUID NOT NULL REFERENCES business(id) ON DELETE RESTRICT,
                          email VARCHAR(320) NOT NULL,
                          password_hash VARCHAR(255) NOT NULL,
                          role VARCHAR(50) NOT NULL,  -- OWNER, STAFF
                          created_at TIMESTAMPTZ NOT NULL DEFAULT now(),

                          CONSTRAINT uk_app_user_business_email UNIQUE (business_id, email)
);

CREATE TABLE category (
                          id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                          business_id UUID NOT NULL REFERENCES business(id) ON DELETE RESTRICT,
                          name VARCHAR(120) NOT NULL,
                          created_at TIMESTAMPTZ NOT NULL DEFAULT now(),

                          CONSTRAINT uk_category_business_name UNIQUE (business_id, name)
);

CREATE TABLE item (
                      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                      business_id UUID NOT NULL REFERENCES business(id) ON DELETE RESTRICT,
                      category_id UUID NULL REFERENCES category(id) ON DELETE SET NULL,
                      name VARCHAR(200) NOT NULL,
                      sku VARCHAR(80),
                      unit VARCHAR(20) NOT NULL,        -- PCS, KG, L, etc.
                      reorder_point INTEGER NOT NULL DEFAULT 0,  -- min acceptable stock before it needs to be reordered
                      quantity_on_hand INTEGER NOT NULL DEFAULT 0,

                      created_at TIMESTAMPTZ NOT NULL DEFAULT now(),

                      CONSTRAINT chk_item_qty_nonnegative CHECK (quantity_on_hand >= 0),
                      CONSTRAINT chk_item_reorder_nonnegative CHECK (reorder_point >= 0),

    -- sku unique per business when provided
                      CONSTRAINT uk_item_business_sku UNIQUE (business_id, sku)
);

CREATE TABLE stock_movement (
                                id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
                                business_id UUID NOT NULL REFERENCES business(id) ON DELETE RESTRICT,
                                item_id UUID NOT NULL REFERENCES item(id) ON DELETE RESTRICT,
                                created_by_user_id UUID NOT NULL REFERENCES app_user(id) ON DELETE RESTRICT,

                                movement_type VARCHAR(30) NOT NULL,  -- RECEIVE, SALE, ADJUSTMENT, WASTE, TRANSFER
                                quantity_change INTEGER NOT NULL,      -- positive or negative
                                reason TEXT NULL,
                                created_at TIMESTAMPTZ NOT NULL DEFAULT now(),

                                CONSTRAINT chk_stock_movement_delta_nonzero CHECK (quantity_change <> 0)
);

-- indexes
CREATE INDEX idx_app_user_business_id ON app_user(business_id);
CREATE INDEX idx_category_business_id ON category(business_id);
CREATE INDEX idx_item_business_id ON item(business_id);
CREATE INDEX idx_stock_movement_business_id ON stock_movement(business_id);

CREATE INDEX idx_item_category_id ON item(category_id);
CREATE INDEX idx_stock_movement_item_id ON stock_movement(item_id);
CREATE INDEX idx_stock_movement_created_at ON stock_movement(created_at);
