<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="${empty unite.id ? 'Nouvelle unité' : 'Modifier unité'}" />
<c:set var="currentPage" value="unite" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold">
            <i class="bi bi-door-open me-2 text-primary"></i>
            ${empty unite.id ? 'Ajouter une unité' : 'Modifier l\'unité'}
        </h5>
        <a href="${pageContext.request.contextPath}/unite" class="btn btn-outline-secondary btn-sm">
            <i class="bi bi-arrow-left me-1"></i>Retour
        </a>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card">
                <div class="card-header"><i class="bi bi-door-open me-2"></i>Informations de l'unité</div>
                <div class="card-body p-4">

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i>${erreur}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/unite">
                        <input type="hidden" name="action" value="${empty unite.id ? 'creer' : 'mettre-a-jour'}">
                        <c:if test="${not empty unite.id}">
                            <input type="hidden" name="id" value="${unite.id}">
                        </c:if>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Immeuble <span class="text-danger">*</span></label>
                            <select name="immeubleId" class="form-select" required>
                                <option value="">-- Sélectionner un immeuble --</option>
                                <c:forEach var="imm" items="${immeubles}">
                                    <option value="${imm.id}" ${unite.immeuble.id == imm.id ? 'selected' : ''}>
                                        ${imm.nom}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Nombre de pièces <span class="text-danger">*</span></label>
                                <input type="number" name="nombre_pieces" class="form-control"
                                       value="${unite.nombre_pieces}" min="1" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Superficie (m²) <span class="text-danger">*</span></label>
                                <input type="number" name="superficie" class="form-control"
                                       value="${unite.superficie}" min="1" step="0.01" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Loyer mensuel (FCFA) <span class="text-danger">*</span></label>
                            <input type="number" name="loyer_mensuel" class="form-control"
                                   value="${unite.loyer_mensuel}" min="0" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Statut</label>
                            <select name="statut" class="form-select">
                                <option value="DISPONIBLE" ${unite.statut == 'DISPONIBLE' ? 'selected' : ''}>Disponible</option>
                                <option value="LOUE" ${unite.statut == 'LOUE' ? 'selected' : ''}>Loué</option>
                            </select>
                        </div>

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/unite" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-lg me-1"></i>
                                ${empty unite.id ? 'Enregistrer' : 'Mettre à jour'}
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/common/footer.jsp" %>
