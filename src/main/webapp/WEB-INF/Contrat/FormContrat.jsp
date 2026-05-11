<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="${empty contrat.id ? 'Nouveau contrat' : 'Modifier contrat'}" />
<c:set var="currentPage" value="contrat" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold">
            <i class="bi bi-file-earmark-plus me-2 text-primary"></i>
            ${empty contrat.id ? 'Créer un contrat' : 'Modifier le contrat'}
        </h5>
        <a href="${pageContext.request.contextPath}/contrat" class="btn btn-outline-secondary btn-sm">
            <i class="bi bi-arrow-left me-1"></i>Retour
        </a>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card">
                <div class="card-header"><i class="bi bi-file-earmark-text me-2"></i>Informations du contrat</div>
                <div class="card-body p-4">

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i>${erreur}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/contrat">
                        <input type="hidden" name="action" value="${empty contrat.id ? 'creer' : 'mettre-a-jour'}">
                        <c:if test="${not empty contrat.id}">
                            <input type="hidden" name="id" value="${contrat.id}">
                        </c:if>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Locataire <span class="text-danger">*</span></label>
                            <select name="locataireId" class="form-select" required>
                                <option value="">-- Sélectionner un locataire --</option>
                                <c:forEach var="loc" items="${locataires}">
                                    <option value="${loc.id}" ${contrat.locataire.id == loc.id ? 'selected' : ''}>
                                        ${loc.nom} ${loc.prenom} – ${loc.email}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Unité disponible <span class="text-danger">*</span></label>
                            <select name="uniteId" class="form-select" required>
                                <option value="">-- Sélectionner une unité --</option>
                                <c:forEach var="u" items="${unitesDisponibles}">
                                    <option value="${u.id}" ${contrat.unite.id == u.id ? 'selected' : ''}>
                                        ${u.immeuble.nom} – ${u.nombre_pieces} pièces – ${u.loyer_mensuel} FCFA
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Date de début <span class="text-danger">*</span></label>
                                <input type="date" name="dateDebut" class="form-control"
                                       value="${contrat.dateDebut}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Date de fin</label>
                                <input type="date" name="dateFin" class="form-control" value="${contrat.dateFin}">
                                <small class="text-muted">Laisser vide si durée indéterminée</small>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Montant (FCFA) <span class="text-danger">*</span></label>
                            <input type="number" name="montant" class="form-control"
                                   value="${contrat.montant}" min="0" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Statut</label>
                            <select name="statut" class="form-select">
                                <option value="ACTIF" ${contrat.statut == 'ACTIF' || empty contrat.statut ? 'selected' : ''}>Actif</option>
                                <option value="EXPIRE" ${contrat.statut == 'EXPIRE' ? 'selected' : ''}>Expiré</option>
                                <option value="RESILIE" ${contrat.statut == 'RESILIE' ? 'selected' : ''}>Résilié</option>
                            </select>
                        </div>

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/contrat" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-lg me-1"></i>
                                ${empty contrat.id ? 'Créer le contrat' : 'Mettre à jour'}
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/common/footer.jsp" %>
