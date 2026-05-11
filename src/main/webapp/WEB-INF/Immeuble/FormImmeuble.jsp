<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="${empty immeuble.id ? 'Nouvel immeuble' : 'Modifier immeuble'}" />
<c:set var="currentPage" value="immeuble" />
<%@ include file="/WEB-INF/common/header.jsp" %>

<div class="main-content">
    <div class="topbar d-flex justify-content-between align-items-center">
        <h5 class="mb-0 fw-bold">
            <i class="bi bi-buildings me-2 text-primary"></i>
            ${empty immeuble.id ? 'Ajouter un immeuble' : 'Modifier l\'immeuble'}
        </h5>
        <a href="${pageContext.request.contextPath}/immeuble" class="btn btn-outline-secondary btn-sm">
            <i class="bi bi-arrow-left me-1"></i>Retour
        </a>
    </div>

    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card">
                <div class="card-header"><i class="bi bi-building me-2"></i>Informations de l'immeuble</div>
                <div class="card-body p-4">

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i>${erreur}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/immeuble">
                        <input type="hidden" name="action" value="${empty immeuble.id ? 'creer' : 'mettre-a-jour'}">
                        <c:if test="${not empty immeuble.id}">
                            <input type="hidden" name="id" value="${immeuble.id}">
                        </c:if>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Nom <span class="text-danger">*</span></label>
                            <input type="text" name="nom" class="form-control"
                                   value="${immeuble.nom}" placeholder="Ex: Résidence Les Acacias" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Adresse <span class="text-danger">*</span></label>
                            <input type="text" name="adresse" class="form-control"
                                   value="${immeuble.adresse}" placeholder="Ex: Rue 10 x Rue 11, Dakar" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Nombre d'unités</label>
                            <input type="number" name="nombre_unites" class="form-control"
                                   value="${immeuble.nombre_unites}" min="0" placeholder="Ex: 12">
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-semibold">Équipements</label>
                            <textarea name="equipements" class="form-control" rows="3"
                                      placeholder="Ex: Gardiennage, parking...">${immeuble.equipements}</textarea>
                        </div>

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/immeuble" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-lg me-1"></i>
                                ${empty immeuble.id ? 'Enregistrer' : 'Mettre à jour'}
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/common/footer.jsp" %>
