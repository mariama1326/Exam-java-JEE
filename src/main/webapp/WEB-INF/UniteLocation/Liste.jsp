<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Unités de location" />
<c:set var="currentPage" value="unite" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold"><i class="bi bi-door-open me-2 text-primary"></i>Gestion des Unités</h5>
        <a href="${pageContext.request.contextPath}/unite?action=nouveau" class="btn btn-primary btn-sm">
            <i class="bi bi-plus-lg me-1"></i>Nouvelle unité
        </a>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">
            <i class="bi bi-check-circle me-2"></i>${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <span><i class="bi bi-list-ul me-2"></i>Liste des unités</span>
            <span class="badge bg-light text-dark">${unites.size()} unité(s)</span>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Immeuble</th>
                        <th>Pièces</th>
                        <th>Superficie</th>
                        <th>Loyer mensuel</th>
                        <th>Statut</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="unite" items="${unites}" varStatus="i">
                        <tr>
                            <td class="text-muted">${i.count}</td>
                            <td class="fw-semibold">${unite.immeuble.nom}</td>
                            <td>${unite.nombre_pieces} pièces</td>
                            <td>${unite.superficie} m²</td>
                            <td class="fw-bold text-success">${unite.loyer_mensuel} FCFA</td>
                            <td>
                                <span class="badge ${unite.statut == 'DISPONIBLE' ? 'bg-success' : 'bg-danger'}">
                                    ${unite.statut}
                                </span>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/unite?action=modifier&id=${unite.id}"
                                   class="btn btn-sm btn-outline-warning me-1">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <button class="btn btn-sm btn-outline-danger"
                                        onclick="confirmerSuppression(${unite.id})">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty unites}">
                        <tr>
                            <td colspan="7" class="text-center text-muted py-4">
                                <i class="bi bi-inbox" style="font-size:2rem;"></i>
                                <p class="mt-2">Aucune unité enregistrée</p>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<div class="modal fade" id="modalSuppression" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-danger"><i class="bi bi-exclamation-triangle me-2"></i>Confirmer</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">Voulez-vous vraiment supprimer cette unité ?</div>
            <div class="modal-footer">
                <button class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
                <a id="lienSuppression" href="#" class="btn btn-danger"><i class="bi bi-trash me-1"></i>Supprimer</a>
            </div>
        </div>
    </div>
</div>

<script>
function confirmerSuppression(id) {
    document.getElementById('lienSuppression').href =
        '${pageContext.request.contextPath}/unite?action=supprimer&id=' + id;
    new bootstrap.Modal(document.getElementById('modalSuppression')).show();
}
</script>

<%@ include file="/WEB-INF/common/footer.jsp" %>
