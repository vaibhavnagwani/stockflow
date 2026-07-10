package dk.vaibhav.stockflow.model;

import jakarta.persistence.*;

import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "item")
public class Item {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "business_id", nullable = false)
    private Business business;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id")
    private ItemCategory category;

    @Column(nullable = false, length = 200)
    private String name;

    @Column(length = 80)
    private String sku;

    @Column(nullable = false, length = 20)
    private String unit;

    @Column(name = "reorder_point", nullable = false)
    private int reorderPoint;  // minimum quantity on hand before the item needs to be reordered

    @Column(name = "quantity_on_hand", nullable = false)
    private int quantityOnHand;

    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime createdAt;

    protected Item() {
    }

    public Item(Business business, ItemCategory category, String name, String sku, String unit, int reorderPoint){
        this.business = business;
        this.category = category;
        this.name = name;
        this.sku = sku;
        this.unit = unit;
        this.reorderPoint = reorderPoint;
    }

    public UUID getId() {
        return id;
    }

    public Business getBusiness() {
        return business;
    }

    public ItemCategory getCategory() {
        return category;
    }

    public String getName() {
        return name;
    }

    public String getSku() {
        return sku;
    }

    public String getUnit() {
        return unit;
    }

    public int getReorderPoint() {
        return reorderPoint;
    }

    public int getQuantityOnHand() {
        return quantityOnHand;
    }

    public OffsetDateTime getCreatedAt() {
        return createdAt;
    }
}
