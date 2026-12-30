package com.devpro.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.devpro.dto.UserAdminDTO;
import com.devpro.model.User;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

@Service
public class UserAdminService {

    @PersistenceContext
    private EntityManager entityManager;

    private static final String CANCELLED_STATUS_LIST = "('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'CANCEL', 'FAILED', 'Thất bại')";

    /**
     * Database-level paginated query for Admin User Management with real valid order & item counts.
     * Excludes cancelled/failed orders.
     */
    public Page<UserAdminDTO> findAdminUsers(String keyword,
                                             Boolean status,
                                             Integer roleId,
                                             String orderFilter,
                                             String itemFilter,
                                             String sort,
                                             Pageable pageable) {

        StringBuilder whereClause = new StringBuilder(" WHERE 1=1 ");
        Map<String, Object> params = new HashMap<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            whereClause.append(" AND (LOWER(COALESCE(u.fullName, '')) LIKE :keyword OR LOWER(u.email) LIKE :keyword) ");
            params.put("keyword", "%" + keyword.trim().toLowerCase() + "%");
        }
        if (status != null) {
            whereClause.append(" AND u.status = :status ");
            params.put("status", status);
        }
        if (roleId != null) {
            whereClause.append(" AND u.role.id = :roleId ");
            params.put("roleId", roleId);
        }

        String orderCountExpr = "COALESCE((SELECT COUNT(o) FROM Order o WHERE o.user.id = u.id AND o.status NOT IN " + CANCELLED_STATUS_LIST + "), 0)";
        String itemCountExpr = "COALESCE((SELECT SUM(oi.quantity) FROM OrderItem oi JOIN oi.order o WHERE o.user.id = u.id AND o.status NOT IN " + CANCELLED_STATUS_LIST + "), 0)";
        String totalSpentExpr = "COALESCE((SELECT SUM(o.total) FROM Order o WHERE o.user.id = u.id AND o.status NOT IN " + CANCELLED_STATUS_LIST + "), 0)";

        StringBuilder aggFilter = new StringBuilder();
        if (orderFilter != null && !orderFilter.isBlank()) {
            switch (orderFilter) {
                case "none":
                    aggFilter.append(" AND ").append(orderCountExpr).append(" = 0 ");
                    break;
                case "1to5":
                    aggFilter.append(" AND ").append(orderCountExpr).append(" BETWEEN 1 AND 5 ");
                    break;
                case "above5":
                    aggFilter.append(" AND ").append(orderCountExpr).append(" > 5 ");
                    break;
                case "has_orders":
                    aggFilter.append(" AND ").append(orderCountExpr).append(" > 0 ");
                    break;
                default:
                    break;
            }
        }
        if (itemFilter != null && !itemFilter.isBlank()) {
            switch (itemFilter) {
                case "none":
                    aggFilter.append(" AND ").append(itemCountExpr).append(" = 0 ");
                    break;
                case "1to10":
                    aggFilter.append(" AND ").append(itemCountExpr).append(" BETWEEN 1 AND 10 ");
                    break;
                case "above10":
                    aggFilter.append(" AND ").append(itemCountExpr).append(" > 10 ");
                    break;
                default:
                    break;
            }
        }

        String orderBy;
        if (sort == null) sort = "id_desc";
        switch (sort) {
            case "items_asc":
                orderBy = " ORDER BY " + itemCountExpr + " ASC, u.id DESC ";
                break;
            case "items_desc":
                orderBy = " ORDER BY " + itemCountExpr + " DESC, u.id DESC ";
                break;
            case "orders_asc":
                orderBy = " ORDER BY " + orderCountExpr + " ASC, u.id DESC ";
                break;
            case "orders_desc":
                orderBy = " ORDER BY " + orderCountExpr + " DESC, u.id DESC ";
                break;
            case "id_asc":
                orderBy = " ORDER BY u.id ASC ";
                break;
            case "id_desc":
            default:
                orderBy = " ORDER BY u.id DESC ";
                break;
        }

        String countJpql = "SELECT COUNT(u) FROM User u " + whereClause + aggFilter;
        TypedQuery<Long> countQuery = entityManager.createQuery(countJpql, Long.class);
        params.forEach(countQuery::setParameter);
        long total = countQuery.getSingleResult();

        String selectJpql = "SELECT u, " + orderCountExpr + ", " + itemCountExpr + ", " + totalSpentExpr +
                            " FROM User u " +
                            whereClause + aggFilter + orderBy;
        TypedQuery<Object[]> query = entityManager.createQuery(selectJpql, Object[].class);
        params.forEach(query::setParameter);
        query.setFirstResult((int) pageable.getOffset());
        query.setMaxResults(pageable.getPageSize());

        List<Object[]> rows = query.getResultList();
        List<UserAdminDTO> content = new ArrayList<>(rows.size());
        for (Object[] row : rows) {
            User user = (User) row[0];
            Long orderCount = row[1] == null ? 0L : ((Number) row[1]).longValue();
            Long itemCount = row[2] == null ? 0L : ((Number) row[2]).longValue();
            Double totalSpent = row[3] == null ? 0.0 : ((Number) row[3]).doubleValue();
            content.add(new UserAdminDTO(user, orderCount, itemCount, totalSpent));
        }

        return new PageImpl<>(content, pageable, total);
    }
}
