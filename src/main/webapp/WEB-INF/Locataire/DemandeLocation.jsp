<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Demande de location - Gestions Locations</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .card { border: none; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        .card-header { background: #1a3c5e; color: #fff; border-radius: 12px 12px 0 0 !important; }
        .btn-primary { background: #1a3c5e; border-color: #1a3c5e; }
    </style>
</head>
<body>
<nav class="navbar navbar-dark" style="background: #1a3c5e;">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#"><i class="bi bi-building me-2"></i>Gestions Locations</a>
        <a href="${pageContext.request.contextPath}/offres" class="btn btn-outline-light btn-sm">
            <i class="bi bi-arrow-left me-1"></i>Retour aux offres
        </a>
    </div>
</nav>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-7">

            <!-- Récapitulatif unité -->
            <div class="card mb-4">
                <div class="card-header"><i class="bi bi-door-open me-2"></i>Unité sélectionnée</div>
                <div class="card-body p-4">
                    <div class="row">
                        <div class="col-md-6">
                            <p class="mb-1"><strong>Immeuble :</strong> ${unite.immeuble.nom}</p>
                            <p class="mb-1"><strong>Adresse :</strong> ${unite.immeuble.adresse}</p>
                            <p class="mb-1"><strong>Pièces :</strong> ${unite.nombre_pieces}</p>
                        </div>
                        <div class="col-md-6">
                            <p class="mb-1"><strong>Superficie :</strong> ${unite.superficie} m²</p>
                            <p class="mb-1"><strong>Loyer :</strong> <span class="fw-bold text-success">${unite.loyer_mensuel} FCFA/mois</span></p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Formulaire demande -->
            <div class="card">
                <div class="card-header"><i class="bi bi-send me-2"></i>Votre demande de location</div>
                <div class="card-body p-4">

                    <c:if test="${not empty erreur}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-2"></i>${erreur}</div>
                    </c:if>
                    <c:if test="${not empty success}">
                        <div class="alert alert-success"><i class="bi bi-check-circle me-2"></i>${success}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/demande">
                        <input type="hidden" name="uniteId" value="${unite.id}">

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Votre email <span class="text-danger">*</span></label>
                            <input type="email" name="email" class="form-control"
                                   placeholder="Email enregistré dans le système" required>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Date de début souhaitée <span class="text-danger">*</span></label>
                                <input type="date" name="dateDebut" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-semibold">Date de fin (optionnel)</label>
                                <input type="date" name="dateFin" class="form-control">
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Montant proposé (FCFA) <span class="text-danger">*</span></label>
                            <input type="number" name="montant" class="form-control"
                                   value="${unite.loyer_mensuel}" min="0" required>
                            <small class="text-muted">Loyer mensuel suggéré : ${unite.loyer_mensuel} FCFA</small>
                        </div>

                        <div class="d-flex gap-2 justify-content-end">
                            <a href="${pageContext.request.contextPath}/offres" class="btn btn-secondary">Annuler</a>
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-send me-1"></i>Envoyer la demande
                            </button>
                        </div>
                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
