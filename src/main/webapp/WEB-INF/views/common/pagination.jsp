<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%-- Reusable DB-backed Pagination Component
     Expected model attributes:
       - currentPage (1-indexed int)
       - totalPages (int)
       - totalItems (long)
       - pageSize (int)
     Preserves ALL existing query parameters except 'page' (and updates 'size' / 'limit' cleanly).
--%>
<c:set var="_sizeParam" value="${not empty paramSizeName ? paramSizeName : 'size'}" />
<c:set var="_queryParams" value="" />
<c:forEach var="p" items="${paramValues}">
    <c:if test="${p.key != 'page' && p.key != _sizeParam}">
        <c:forEach var="val" items="${p.value}">
            <c:if test="${not empty val}">
                <c:set var="_queryParams" value="${_queryParams}&${p.key}=${val}" />
            </c:if>
        </c:forEach>
    </c:if>
</c:forEach>

<div class="vs-pagination-bar">
    <div class="d-flex flex-wrap align-items-center gap-2 small text-muted">
        <span>Tổng cộng <strong class="text-dark">${totalItems != null ? totalItems : 0}</strong> bản ghi</span>
        <span class="text-secondary">•</span>
        <span>Trang <strong class="text-dark">${totalPages > 0 ? currentPage : 0}</strong> / <strong class="text-dark">${totalPages != null ? totalPages : 0}</strong></span>
        <span class="text-secondary">•</span>
        <div class="d-inline-flex align-items-center gap-1">
            <span>Hiển thị:</span>
            <select class="form-select form-select-sm" style="width:auto;"
                    onchange="window.location.href='?page=1&${_sizeParam}=' + this.value + '${_queryParams}'">
                <c:choose>
                    <c:when test="${_sizeParam == 'limit'}">
                        <option value="8" ${pageSize == 8 ? 'selected' : ''}>8</option>
                        <option value="12" ${pageSize == 12 ? 'selected' : ''}>12</option>
                        <option value="24" ${pageSize == 24 ? 'selected' : ''}>24</option>
                        <option value="36" ${pageSize == 36 ? 'selected' : ''}>36</option>
                    </c:when>
                    <c:otherwise>
                        <option value="5" ${pageSize == 5 ? 'selected' : ''}>5</option>
                        <option value="10" ${pageSize == 10 ? 'selected' : ''}>10</option>
                        <option value="20" ${pageSize == 20 ? 'selected' : ''}>20</option>
                        <option value="50" ${pageSize == 50 ? 'selected' : ''}>50</option>
                    </c:otherwise>
                </c:choose>
            </select>
        </div>
    </div>

    <c:if test="${totalPages > 1}">
        <nav aria-label="Pagination">
            <ul class="pagination vs-pagination mb-0">
                <!-- Previous -->
                <li class="page-item ${currentPage <= 1 ? 'disabled' : ''}">
                    <a class="page-link" href="?page=${currentPage - 1}&${_sizeParam}=${pageSize}${_queryParams}" aria-label="Trước">
                        <i class="fas fa-chevron-left"></i>
                    </a>
                </li>

                <c:set var="_startPage" value="${currentPage - 2 > 1 ? currentPage - 2 : 1}" />
                <c:set var="_endPage" value="${currentPage + 2 < totalPages ? currentPage + 2 : totalPages}" />

                <c:if test="${_startPage > 1}">
                    <li class="page-item">
                        <a class="page-link" href="?page=1&${_sizeParam}=${pageSize}${_queryParams}">1</a>
                    </li>
                    <c:if test="${_startPage > 2}">
                        <li class="page-item disabled"><span class="page-link">…</span></li>
                    </c:if>
                </c:if>

                <c:forEach begin="${_startPage}" end="${_endPage}" var="i">
                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                        <a class="page-link" href="?page=${i}&${_sizeParam}=${pageSize}${_queryParams}">${i}</a>
                    </li>
                </c:forEach>

                <c:if test="${_endPage < totalPages}">
                    <c:if test="${_endPage < totalPages - 1}">
                        <li class="page-item disabled"><span class="page-link">…</span></li>
                    </c:if>
                    <li class="page-item">
                        <a class="page-link" href="?page=${totalPages}&${_sizeParam}=${pageSize}${_queryParams}">${totalPages}</a>
                    </li>
                </c:if>

                <!-- Next -->
                <li class="page-item ${currentPage >= totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="?page=${currentPage + 1}&${_sizeParam}=${pageSize}${_queryParams}" aria-label="Sau">
                        <i class="fas fa-chevron-right"></i>
                    </a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>
