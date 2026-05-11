<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Reçu #${paiement.id} - Gestions Locations</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #f4f6f9; }
        .recu { max-width: 650px; margin: 40px auto; background: #fff; border-radius: 12px; box-shadow: 0 4px 20px rgba(0,0,0,0.1); overflow: hidden; }
        .recu-header { background: linear-gradient(135deg, #1a3c5e, #2d6a9f); color: #fff; padding: 30px 40px; position: relative; }
        .recu-body { padding: 30px 40px; }
        .recu-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #f0f0f0; }
        .recu-row:last-child { border-bottom: none; }
        .recu-label { color: #666; font-size: 0.9rem; }
        .recu-value { font-weight: 600; }
        .montant-total { background: #e8f5e9; border-radius: 8px; padding: 15px; text-align: center; margin-top: 20px; }
        .stamp {
            position: absolute; top: 20px; right: 30px;
            border: 3px solid #28a745; color: #28a745;
            border-radius: 50%; width: 80px; height: 80px;
            display: flex; align-items: center; justify-content: center;
            font-weight: 700; font-size: 0.75rem; text-align: center;
            transform: rotate(-15deg); background: rgba(255,255,255,0.1);
        }
        @media print {
            body { background: #fff; }
            .no-print { display: none !important; }
            .recu { box-shadow: none; margin: 0; }
        }
    </style>
</head>
<body>
<div class="recu">
    <div class="recu-header">
        <h4 class="fw-bold mb-0"><i class="bi bi-receipt me-2"></i>Reçu de Paiement</h4>
        <p class="mb-0 mt-1 opacity-75">Gestion Locations – Gestion des locations d'immeubles</p>
        <div class="stamp">${paiement.statut}</div>
    </div>

    <div class="recu-body">
        <div class="d-flex justify-content-between mb-4">
            <div>
                <p class="text-muted small mb-0">N° Reçu</p>
                <strong>#${paiement.id}</strong>
            </div>
            <div class="text-end">
                <p class="text-muted small mb-0">Date de paiement</p>
                <strong>${not empty paiement.datePaiement ? paiement.datePaiement : '—'}</strong>
            </div>
        </div>

        <h6 class="text-muted text-uppercase small fw-bold mb-3">Locataire</h6>
        <div class="recu-row">
            <span class="recu-label">Nom complet</span>
            <span class="recu-value">${paiement.contrat.locataire.nom} ${paiement.contrat.locataire.prenom}</span>
        </div>
        <div class="recu-row">
            <span class="recu-label">Email</span>
            <span class="recu-value">${paiement.contrat.locataire.email}</span>
        </div>
        <div class="recu-row mb-3">
            <span class="recu-label">Téléphone</span>
            <span class="recu-value">${paiement.contrat.locataire.telephone}</span>
        </div>

        <h6 class="text-muted text-uppercase small fw-bold mb-3 mt-3">Logement</h6>
        <div class="recu-row">
            <span class="recu-label">Immeuble</span>
            <span class="recu-value">${paiement.contrat.unite.immeuble.nom}</span>
        </div>
        <div class="recu-row mb-3">
            <span class="recu-label">Adresse</span>
            <span class="recu-value">${paiement.contrat.unite.immeuble.adresse}</span>
        </div>

        <h6 class="text-muted text-uppercase small fw-bold mb-3 mt-3">Paiement</h6>
        <div class="recu-row">
            <span class="recu-label">Statut</span>
            <span class="recu-value">
                <span class="badge ${paiement.statut == 'PAYE' ? 'bg-success' : paiement.statut == 'EN_RETARD' ? 'bg-danger' : 'bg-warning text-dark'}">
                    ${paiement.statut}
                </span>
            </span>
        </div>

        <div class="montant-total">
            <p class="text-muted mb-1 small">Montant</p>
            <h3 class="fw-bold text-success mb-0">${paiement.montant} FCFA</h3>
        </div>

        <div class="text-center mt-4 no-print">
            <button onclick="window.print()" class="btn btn-primary me-2">
                <i class="bi bi-printer me-1"></i>Imprimer
            </button>
            <a href="${pageContext.request.contextPath}/paiement" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left me-1"></i>Retour
            </a>
        </div>

        <p class="text-center text-muted small mt-4">
            Document généré automatiquement par Gestions Locations.
        </p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
