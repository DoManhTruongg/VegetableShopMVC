package com.devpro.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.devpro.dto.ProductAdminDTO;
import com.devpro.model.Product;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

@Service
public class ProductAdminService {

    @PersistenceContext
    private EntityManager entityManager;

    private static final String CANCELLED_STATUS_LIST = "('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'CANCEL', 'FAILED', 'Thất bại')";

    /**
     * Database-level paginated query for Admin Product Management with real sold quantity aggregation.
     */
    public Page<ProductAdminDTO> findAdminProducts(String keyword,
                                                   Integer categoryId,
                                                   Boolean status,
                                                   String stockFilter,
                                                   String soldFilter,
                                                   String sort,
                                                   Pageable pageable) {

        StringBuilder whereClause = new StringBuilder(" WHERE 1=1 ");
        Map<String, Object> params = new HashMap<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            whereClause.append(" AND LOWER(p.name) LIKE :keyword ");
            params.put("keyword", "%" + keyword.trim().toLowerCase() + "%");
        }
        if (categoryId != null) {
            whereClause.append(" AND p.category.id = :categoryId ");
            params.put("categoryId", categoryId);
        }
        if (status != null) {
            whereClause.append(" AND p.status = :status ");
            params.put("status", status);
        }
        if (stockFilter != null && !stockFilter.isBlank()) {
            switch (stockFilter) {
                case "in_stock":
                    whereClause.append(" AND p.quantity > 0 ");
                    break;
                case "low_stock":
                    whereClause.append(" AND p.quantity > 0 AND p.quantity <= 10 ");
                    break;
                case "out_of_stock":
                    whereClause.append(" AND p.quantity = 0 ");
                    break;
                default:
                    break;
            }
        }

        String soldExpr = "COALESCE((SELECT SUM(oi.quantity) FROM OrderItem oi JOIN oi.order o " +
                          "WHERE oi.product.id = p.id AND o.status NOT IN " + CANCELLED_STATUS_LIST + "), 0)";

        StringBuilder havingSoldFilter = new StringBuilder();
        if (soldFilter != null && !soldFilter.isBlank()) {
            switch (soldFilter) {
                case "has_sold":
                    havingSoldFilter.append(" AND ").append(soldExpr).append(" > 0 ");
                    break;
                case "no_sold":
                    havingSoldFilter.append(" AND ").append(soldExpr).append(" = 0 ");
                    break;
                case "best_seller":
                    havingSoldFilter.append(" AND ").append(soldExpr).append(" >= 10 ");
                    break;
                default:
                    break;
            }
        }

        String orderBy;
        if (sort == null) sort = "id_desc";
        switch (sort) {
            case "stock_asc":
                orderBy = " ORDER BY p.quantity ASC, p.id DESC ";
                break;
            case "stock_desc":
                orderBy = " ORDER BY p.quantity DESC, p.id DESC ";
                break;
            case "sold_asc":
                orderBy = " ORDER BY " + soldExpr + " ASC, p.id DESC ";
                break;
            case "sold_desc":
                orderBy = " ORDER BY " + soldExpr + " DESC, p.id DESC ";
                break;
            case "price_asc":
                orderBy = " ORDER BY p.price ASC, p.id DESC ";
                break;
            case "price_desc":
                orderBy = " ORDER BY p.price DESC, p.id DESC ";
                break;
            case "id_asc":
                orderBy = " ORDER BY p.id ASC ";
                break;
            case "id_desc":
            default:
                orderBy = " ORDER BY p.id DESC ";
                break;
        }

        String countJpql = "SELECT COUNT(p) FROM Product p " + whereClause + havingSoldFilter;
        TypedQuery<Long> countQuery = entityManager.createQuery(countJpql, Long.class);
        params.forEach(countQuery::setParameter);
        long total = countQuery.getSingleResult();

        String selectJpql = "SELECT p, " + soldExpr + " FROM Product p " +
                            whereClause + havingSoldFilter + orderBy;
        TypedQuery<Object[]> query = entityManager.createQuery(selectJpql, Object[].class);
        params.forEach(query::setParameter);
        query.setFirstResult((int) pageable.getOffset());
        query.setMaxResults(pageable.getPageSize());

        List<Object[]> rows = query.getResultList();
        List<ProductAdminDTO> content = new ArrayList<>(rows.size());
        for (Object[] row : rows) {
            Product product = (Product) row[0];
            Long soldQty = row[1] == null ? 0L : ((Number) row[1]).longValue();
            content.add(new ProductAdminDTO(product, soldQty));
        }

        return new PageImpl<>(content, pageable, total);
    }
}
