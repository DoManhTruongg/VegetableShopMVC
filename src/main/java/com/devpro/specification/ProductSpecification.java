package com.devpro.specification;

import org.springframework.data.jpa.domain.Specification;
import com.devpro.model.Product;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Predicate;
import jakarta.persistence.criteria.Root;

public class ProductSpecification implements Specification<Product> {

    private Long categoryId;
    private String priceRange;
    private Integer rating;
    private String sort;

    public ProductSpecification(Long categoryId, String priceRange, Integer rating, String sort) {
        this.categoryId = categoryId;
        this.priceRange = priceRange;
        this.rating = rating;
        this.sort = sort;
    }

    @Override
    public Predicate toPredicate(Root<Product> root, CriteriaQuery<?> query, CriteriaBuilder cb) {
        Predicate p = cb.conjunction();

        // Filter theo category_id
        if (categoryId != null) {
            p = cb.and(p, cb.equal(root.get("category").get("id"), categoryId));
        }

        // Filter theo khoảng giá
        if (priceRange != null && !priceRange.isEmpty()) {
            switch (priceRange) {
                case "under300":
                    p = cb.and(p, cb.lessThanOrEqualTo(root.get("price"), 300000));
                    break;
                case "300to500":
                    p = cb.and(p, cb.between(root.get("price"), 300000, 500000));
                    break;
                case "above500":
                    p = cb.and(p, cb.greaterThan(root.get("price"), 500000));
                    break;
            }
        }

        // Filter theo rating
        if (rating != null) {
            p = cb.and(p, cb.greaterThanOrEqualTo(root.get("rating"), rating));
        }

        // Sort
        if (sort != null && !sort.isEmpty()) {
            switch (sort) {
                case "newest":
                    query.orderBy(cb.desc(root.get("id"))); // id giảm dần -> mới nhất
                    break;
                case "priceAsc":
                    query.orderBy(cb.asc(root.get("price")));
                    break;
                case "priceDesc":
                    query.orderBy(cb.desc(root.get("price")));
                    break;
                case "ratingDesc":
                    query.orderBy(cb.desc(root.get("rating")));
                    break;
            }
        }

        return p;
    }
}
