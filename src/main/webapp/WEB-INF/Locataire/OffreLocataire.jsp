<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Offres disponibles - GestLocations</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .card-offre { border: none; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); transition: transform 0.2s; }
        .card-offre:hover { transform: translateY(-4px); }
        .loyer-badge { font-size: 1.2rem; font-weight: 700; color: #1a3c5e; }
    </style>
</head>
<body>
<nav class="navbar navbar-dark" style="background: #1a3c5e;">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#"><i class="bi bi-building me-2"></i>Gestions Locations</a>
        <div class="d-flex gap-2 align-items-center">
            <span class="text-light small"><i class="bi bi-person-circle me-1"></i>${sessionScope.user.username}</span>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">
                <i class="bi bi-box-arrow-left me-1"></i>Déconnexion
            </a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <h4 class="fw-bold mb-1">Offres de location disponibles</h4>
    <p class="text-muted mb-4">${unitesDisponibles.size()} logement(s) disponible(s)</p>

    <!-- Filtres -->
    <div class="card mb-4 p-3">
        <form method="get" action="${pageContext.request.contextPath}/offres" class="row g-3 align-items-end">
            <div class="col-md-4">
                <label class="form-label small fw-semibold">Immeuble</label>
                <select name="immeubleId" class="form-select form-select-sm">
                    <option value="">Tous</option>
                    <c:forEach var="imm" items="${immeubles}">
                        <option value="${imm.id}" ${param.immeubleId == imm.id ? 'selected' : ''}>${imm.nom}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label small fw-semibold">Loyer max (FCFA)</label>
                <input type="number" name="loyerMax" class="form-control form-control-sm"
                       value="${param.loyerMax}" placeholder="Ex: 200000">
            </div>
            <div class="col-md-2">
                <label class="form-label small fw-semibold">Pièces min</label>
                <input type="number" name="piecesMin" class="form-control form-control-sm"
                       value="${param.piecesMin}" min="1" placeholder="Ex: 2">
            </div>
            <div class="col-md-3 d-flex gap-2">
                <button type="submit" class="btn btn-primary btn-sm flex-fill">
                    <i class="bi bi-search me-1"></i>Filtrer
                </button>
                <a href="${pageContext.request.contextPath}/offres" class="btn btn-outline-secondary btn-sm flex-fill">
                    <i class="bi bi-x me-1"></i>Reset
                </a>
            </div>
        </form>
    </div>

    <!-- Grille offres -->
    <div class="row g-4">
        <c:forEach var="unite" items="${unitesDisponibles}">
            <div class="col-md-4">
                <div class="card card-offre h-100">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between align-items-start mb-3">
                            <div>
                                <h6 class="fw-bold mb-1">${unite.immeuble.nom}</h6>
                                <p class="text-muted small mb-0"><i class="bi bi-geo-alt me-1"></i>${unite.immeuble.adresse}</p>
                            </div>
                            <span class="badge bg-success">Disponible</span>
                        </div>
                        <div class="d-flex gap-4 mb-3">
                            <div class="text-center">
                                <i class="bi bi-door-open text-muted"></i>
                                <p class="small mb-0">${unite.nombre_pieces} pièces</p>
                            </div>
                            <div class="text-center">
                                <i class="bi bi-arrows-angle-expand text-muted"></i>
                                <p class="small mb-0">${unite.superficie} m²</p>
                            </div>
                        </div>
                        <c:if test="${not empty unite.immeuble.equipements}">
                            <p class="text-muted small"><i class="bi bi-check2-all me-1"></i>${unite.immeuble.equipements}</p>
                        </c:if>
                        <hr>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="loyer-badge">${unite.loyer_mensuel} FCFA<small class="text-muted fw-normal">/mois</small></span>
                            <a href="${pageContext.request.contextPath}/demande?uniteId=${unite.id}"
                               class="btn btn-primary btn-sm">
                                <i class="bi bi-send me-1"></i>Demander
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
        <c:if test="${empty unitesDisponibles}">
            <div class="col-12 text-center py-5">
                <i class="bi bi-search" style="font-size:3rem; color:#ccc;"></i>
                <h5 class="mt-3 text-muted">Aucune offre disponible</h5>
                <a href="${pageContext.request.contextPath}/offres" class="btn btn-outline-primary mt-2">Voir toutes les offres</a>
            </div>
        </c:if>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
