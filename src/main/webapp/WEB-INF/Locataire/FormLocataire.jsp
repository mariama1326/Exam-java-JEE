<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="${empty locataire.id ? 'Nouveau locataire' : 'Modifier locataire'}" />
<c:set var="currentPage" value="locataire" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold">
            <i class="bi bi-person me-2 text-primary"></i>
            ${empty locataire.id ? 'Ajouter un locataire' : 'Modifier le locataire'}
        </h5>
        <a href="${pageContext.request.contextPath}/locataire" class="btn btn-outline-secondary btn-sm">
            <i class="bi bi-arrow-left me-1"></i>Retour
        </a>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card">
                <div class="card-header"><i class="bi bi-person-plus me-2"></i>Informations du locataire</div>
                <div class="card-body p-4">

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i>${erreur}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/locataire">
                        <input type="hidden" name="action" value="${empty locataire.id ? 'creer' : 'mettre-a-jour'}">
                        <c:if test="${not empty locataire.id}">
                            <input type="hidden" name="id" value="${locataire.id}">
                        </c:if>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Nom <span class="text-danger">*</span></label>
                                <input type="text" name="nom" class="form-control" value="${locataire.nom}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Prénom <span class="text-danger">*</span></label>
                                <input type="text" name="prenom" class="form-control" value="${locataire.prenom}" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email <span class="text-danger">*</span></label>
                            <input type="email" name="email" class="form-control" value="${locataire.email}" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Téléphone</label>
                            <input type="tel" name="telephone" class="form-control"
                                   value="${locataire.telephone}" placeholder="Ex: 77 000 00 00">
                        </div>

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/locataire" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-lg me-1"></i>
                                ${empty locataire.id ? 'Enregistrer' : 'Mettre à jour'}
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/common/footer.jsp" %>
