package dk.vaibhav.stockflow.model;

import jakarta.persistence.*;

import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
public class Business {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(nullable = false, updatable = false)
    private UUID id;

    @Column (nullable = false, length = 200)
    private String name;

    @Enumerated(EnumType.STRING)
    @Column(name = "business_type", nullable = false, length = 50)
    private BusinessType businessType;

    @Column(name = "created_at", nullable = false, updatable = false, insertable = false)
    private OffsetDateTime createdAt;

    protected Business() {}

    public Business(String name, BusinessType businessType) {
        this.name = name;
        this.businessType = businessType;
    }

    public UUID getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public BusinessType getBusinessType() {
        return businessType;
    }

    public OffsetDateTime getCreatedAt() {
        return createdAt;
    }
}
