<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Locataires" />
<c:set var="currentPage" value="locataire" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold"><i class="bi bi-people me-2 text-primary"></i>Gestion des Locataires</h5>
        <a href="${pageContext.request.contextPath}/locataire?action=nouveau" class="btn btn-primary btn-sm">
            <i class="bi bi-person-plus me-1"></i>Nouveau locataire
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
            <span><i class="bi bi-list-ul me-2"></i>Liste des locataires</span>
            <span class="badge bg-light text-dark">${locataires.size()} locataire(s)</span>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Nom complet</th>
                        <th>Email</th>
                        <th>Téléphone</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="loc" items="${locataires}" varStatus="i">
                        <tr>
                            <td class="text-muted">${i.count}</td>
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center"
                                         style="width:32px;height:32px;font-size:0.8rem;font-weight:700;">
                                        ${loc.nom.substring(0,1)}${loc.prenom.substring(0,1)}
                                    </div>
                                    <span class="fw-semibold">${loc.nom} ${loc.prenom}</span>
                                </div>
                            </td>
                            <td>${loc.email}</td>
                            <td>${loc.telephone}</td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/locataire?action=modifier&id=${loc.id}"
                                   class="btn btn-sm btn-outline-warning me-1">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <button class="btn btn-sm btn-outline-danger"
                                        onclick="confirmerSuppression(${loc.id}, '${loc.nom} ${loc.prenom}')">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty locataires}">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">
                                <i class="bi bi-inbox" style="font-size:2rem;"></i>
                                <p class="mt-2">Aucun locataire enregistré</p>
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
            <div class="modal-body">Supprimer le locataire <strong id="nomLocataire"></strong> ?</div>
            <div class="modal-footer">
                <button class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
                <a id="lienSuppression" href="#" class="btn btn-danger"><i class="bi bi-trash me-1"></i>Supprimer</a>
            </div>
        </div>
    </div>
</div>

<script>
function confirmerSuppression(id, nom) {
    document.getElementById('nomLocataire').textContent = nom;
    document.getElementById('lienSuppression').href =
        '${pageContext.request.contextPath}/locataire?action=supprimer&id=' + id;
    new bootstrap.Modal(document.getElementById('modalSuppression')).show();
}
</script>

<%@ include file="/WEB-INF/common/footer.jsp" %>
