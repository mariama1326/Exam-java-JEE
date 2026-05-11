<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Contrats" />
<c:set var="currentPage" value="contrat" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold"><i class="bi bi-file-earmark-text me-2 text-primary"></i>Gestion des Contrats</h5>
        <a href="${pageContext.request.contextPath}/contrat?action=nouveau" class="btn btn-primary btn-sm">
            <i class="bi bi-plus-lg me-1"></i>Nouveau contrat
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
            <span><i class="bi bi-list-ul me-2"></i>Liste des contrats</span>
            <span class="badge bg-light text-dark">${contrats.size()} contrat(s)</span>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Locataire</th>
                        <th>Immeuble</th>
                        <th>Date début</th>
                        <th>Date fin</th>
                        <th>Montant</th>
                        <th>Statut</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="contrat" items="${contrats}" varStatus="i">
                        <tr>
                            <td class="text-muted">${i.count}</td>
                            <td class="fw-semibold">${contrat.locataire.nom} ${contrat.locataire.prenom}</td>
                            <td>${contrat.unite.immeuble.nom}</td>
                            <td>${contrat.dateDebut}</td>
                            <td>${not empty contrat.dateFin ? contrat.dateFin : '—'}</td>
                            <td class="fw-bold text-success">${contrat.montant} FCFA</td>
                            <td>
                                <span class="badge ${contrat.statut == 'ACTIF' ? 'bg-success' : contrat.statut == 'RESILIE' ? 'bg-danger' : 'bg-secondary'}">
                                    ${contrat.statut}
                                </span>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/contrat?action=modifier&id=${contrat.id}"
                                   class="btn btn-sm btn-outline-warning me-1">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/paiement?action=nouveau&contratId=${contrat.id}"
                                   class="btn btn-sm btn-outline-success me-1" title="Ajouter paiement">
                                    <i class="bi bi-cash-coin"></i>
                                </a>
                                <button class="btn btn-sm btn-outline-danger"
                                        onclick="confirmerSuppression(${contrat.id})">
                                    <i class="bi bi-trash"></i>
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty contrats}">
                        <tr>
                            <td colspan="8" class="text-center text-muted py-4">
                                <i class="bi bi-inbox" style="font-size:2rem;"></i>
                                <p class="mt-2">Aucun contrat enregistré</p>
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
            <div class="modal-body">Voulez-vous vraiment supprimer ce contrat ?</div>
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
        '${pageContext.request.contextPath}/contrat?action=supprimer&id=' + id;
    new bootstrap.Modal(document.getElementById('modalSuppression')).show();
}
</script>

<%@ include file="/WEB-INF/common/footer.jsp" %>
