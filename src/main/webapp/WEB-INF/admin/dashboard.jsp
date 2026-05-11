<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Tableau de bord" />
<c:set var="currentPage" value="dashboard" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold"><i class="bi bi-speedometer2 me-2 text-primary"></i>Tableau de bord</h5>
        <span class="text-muted small">Bienvenue, <strong>${sessionScope.user.username}</strong></span>
    </div>

    <!-- Statistiques -->
    <div class="row g-4 mb-4">
        <div class="col-md-3">
            <div class="card text-center p-3">
                <div style="font-size:2rem; color:#1a3c5e;"><i class="bi bi-buildings"></i></div>
                <h3 class="fw-bold mt-1">${nbImmeubles}</h3>
                <p class="text-muted mb-0">Immeubles</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3">
                <div style="font-size:2rem; color:#28a745;"><i class="bi bi-door-open"></i></div>
                <h3 class="fw-bold mt-1">${nbUnites}</h3>
                <p class="text-muted mb-0">Unités</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3">
                <div style="font-size:2rem; color:#fd7e14;"><i class="bi bi-people"></i></div>
                <h3 class="fw-bold mt-1">${nbLocataires}</h3>
                <p class="text-muted mb-0">Locataires</p>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-center p-3">
                <div style="font-size:2rem; color:#dc3545;"><i class="bi bi-cash-coin"></i></div>
                <h3 class="fw-bold mt-1">${nbPaiementsEnAttente}</h3>
                <p class="text-muted mb-0">Paiements en attente</p>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <!-- Contrats récents -->
        <div class="col-md-7">
            <div class="card">
                <div class="card-header"><i class="bi bi-file-earmark-text me-2"></i>Contrats récents</div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th>Locataire</th>
                                <th>Unité</th>
                                <th>Date début</th>
                                <th>Statut</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="contrat" items="${contratsRecents}">
                                <tr>
                                    <td>${contrat.locataire.nom} ${contrat.locataire.prenom}</td>
                                    <td>${contrat.unite.immeuble.nom}</td>
                                    <td>${contrat.dateDebut}</td>
                                    <td>
                                        <span class="badge ${contrat.statut == 'ACTIF' ? 'bg-success' : 'bg-secondary'}">
                                            ${contrat.statut}
                                        </span>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty contratsRecents}">
                                <tr><td colspan="4" class="text-center text-muted py-3">Aucun contrat</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Paiements en attente -->
        <div class="col-md-5">
            <div class="card">
                <div class="card-header"><i class="bi bi-clock-history me-2"></i>Paiements en attente</div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th>Locataire</th>
                                <th>Montant</th>
                                <th>Statut</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="paiement" items="${paiementsEnAttente}">
                                <tr>
                                    <td>${paiement.contrat.locataire.nom}</td>
                                    <td class="fw-bold">${paiement.montant} FCFA</td>
                                    <td><span class="badge bg-warning text-dark">${paiement.statut}</span></td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty paiementsEnAttente}">
                                <tr><td colspan="3" class="text-center text-muted py-3">Aucun paiement en attente</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
<%@ include file="/WEB-INF/common/footer.jsp" %>
