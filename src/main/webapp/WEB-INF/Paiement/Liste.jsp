<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Paiements" />
<c:set var="currentPage" value="paiement" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold"><i class="bi bi-cash-coin me-2 text-primary"></i>Gestion des Paiements</h5>
        <a href="${pageContext.request.contextPath}/paiement?action=nouveau" class="btn btn-primary btn-sm">
            <i class="bi bi-plus-lg me-1"></i>Nouveau paiement
        </a>
    </div>

    <!-- Calcul des totaux dans le JSP -->
    <c:set var="totalPaye" value="0" />
    <c:set var="totalEnAttente" value="0" />
    <c:set var="totalEnRetard" value="0" />
    <c:forEach var="p" items="${paiements}">
        <c:if test="${p.statut == 'PAYE'}">
            <c:set var="totalPaye" value="${totalPaye + p.montant}" />
        </c:if>
        <c:if test="${p.statut == 'EN_ATTENTE'}">
            <c:set var="totalEnAttente" value="${totalEnAttente + p.montant}" />
        </c:if>
        <c:if test="${p.statut == 'EN_RETARD'}">
            <c:set var="totalEnRetard" value="${totalEnRetard + p.montant}" />
        </c:if>
    </c:forEach>

    <!-- Résumé -->
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card text-center p-3 border-start border-success border-4">
                <p class="text-muted mb-1 small">Total encaissé</p>
                <h4 class="fw-bold text-success mb-0">${totalPaye} FCFA</h4>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-center p-3 border-start border-warning border-4">
                <p class="text-muted mb-1 small">En attente</p>
                <h4 class="fw-bold text-warning mb-0">${totalEnAttente} FCFA</h4>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-center p-3 border-start border-danger border-4">
                <p class="text-muted mb-1 small">En retard</p>
                <h4 class="fw-bold text-danger mb-0">${totalEnRetard} FCFA</h4>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <span><i class="bi bi-receipt me-2"></i>Historique des paiements</span>
            <span class="badge bg-light text-dark">${paiements.size()} paiement(s)</span>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Locataire</th>
                        <th>Immeuble</th>
                        <th>Montant</th>
                        <th>Date paiement</th>
                        <th>Statut</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${paiements}" varStatus="i">
                        <tr>
                            <td class="text-muted">${i.count}</td>
                            <td class="fw-semibold">${p.contrat.locataire.nom} ${p.contrat.locataire.prenom}</td>
                            <td>${p.contrat.unite.immeuble.nom}</td>
                            <td class="fw-bold">${p.montant} FCFA</td>
                            <td>${not empty p.datePaiement ? p.datePaiement : '—'}</td>
                            <td>
                                <span class="badge ${p.statut == 'PAYE' ? 'bg-success' : p.statut == 'EN_RETARD' ? 'bg-danger' : 'bg-warning text-dark'}">
                                    ${p.statut}
                                </span>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/paiement?action=recu&id=${p.id}"
                                   class="btn btn-sm btn-outline-secondary me-1" title="Reçu">
                                    <i class="bi bi-printer"></i>
                                </a>
                                <c:if test="${p.statut != 'PAYE'}">
                                    <a href="${pageContext.request.contextPath}/paiement?action=valider&id=${p.id}"
                                       class="btn btn-sm btn-outline-success" title="Valider">
                                        <i class="bi bi-check2"></i>
                                    </a>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/paiement?action=supprimer&id=${p.id}"
                                   class="btn btn-sm btn-outline-danger" title="Supprimer"
                                   onclick="return confirm('Supprimer ce paiement ?')">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty paiements}">
                        <tr>
                            <td colspan="7" class="text-center text-muted py-4">
                                <i class="bi bi-inbox" style="font-size:2rem;"></i>
                                <p class="mt-2">Aucun paiement enregistré</p>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF//common/footer.jsp" %>
