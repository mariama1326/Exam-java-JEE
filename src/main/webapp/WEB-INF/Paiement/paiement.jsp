<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Nouveau paiement" />
<c:set var="currentPage" value="paiement" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold">
            <i class="bi bi-cash-coin me-2 text-primary"></i>Enregistrer un paiement
        </h5>
        <a href="${pageContext.request.contextPath}/paiement" class="btn btn-outline-secondary btn-sm">
            <i class="bi bi-arrow-left me-1"></i>Retour
        </a>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <div class="card-header"><i class="bi bi-receipt me-2"></i>Détails du paiement</div>
                <div class="card-body p-4">

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i>${erreur}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/paiement">
                        <input type="hidden" name="action" value="creer">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Contrat <span class="text-danger">*</span></label>
                            <select name="contratId" class="form-select" required>
                                <option value="">-- Sélectionner un contrat actif --</option>
                                <c:forEach var="c" items="${contratsActifs}">
                                    <option value="${c.id}" ${param.contratId == c.id ? 'selected' : ''}>
                                        ${c.locataire.nom} ${c.locataire.prenom} – ${c.unite.immeuble.nom} (${c.montant} FCFA)
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Montant (FCFA) <span class="text-danger">*</span></label>
                            <input type="number" name="montant" class="form-control"
                                   value="${paiement.montant}" min="0" step="0.01" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Date de paiement</label>
                            <input type="date" name="datePaiement" class="form-control" value="${paiement.datePaiement}">
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Statut</label>
                            <select name="statut" class="form-select">
                                <option value="PAYE">Payé</option>
                                <option value="EN_ATTENTE" selected>En attente</option>
                                <option value="EN_RETARD">En retard</option>
                            </select>
                        </div>

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/paiement" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-lg me-1"></i>Enregistrer
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/common/footer.jsp" %>
