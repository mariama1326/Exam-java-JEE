<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion Locations - ${pageTitle}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background-color: #f4f6f9; }
        .sidebar {
            min-height: 100vh;
            background: linear-gradient(180deg, #1a3c5e 0%, #2d6a9f 100%);
            width: 240px;
            position: fixed;
            top: 0; left: 0;
        }
        .sidebar .nav-link { color: #cce0f5; padding: 10px 20px; border-radius: 6px; margin: 2px 10px; }
        .sidebar .nav-link:hover, .sidebar .nav-link.active { background: rgba(255,255,255,0.15); color: #fff; }
        .sidebar .brand { color: #fff; font-size: 1.2rem; font-weight: 700; padding: 20px; border-bottom: 1px solid rgba(255,255,255,0.2); }
        .main-content { margin-left: 240px; padding: 30px; }
        .topbar { background: #fff; border-radius: 10px; padding: 12px 20px; margin-bottom: 24px; box-shadow: 0 1px 4px rgba(0,0,0,0.08); }
        .card { border: none; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,0.07); }
        .card-header { background: #1a3c5e; color: #fff; border-radius: 10px 10px 0 0 !important; padding: 14px 20px; font-weight: 600; }
        .btn-primary { background: #1a3c5e; border-color: #1a3c5e; }
        .btn-primary:hover { background: #2d6a9f; border-color: #2d6a9f; }
        .table thead th { background: #f0f4f8; color: #1a3c5e; font-weight: 600; border: none; }
    </style>
</head>
<body>
<div class="sidebar d-flex flex-column">
    <div class="brand"><i class="bi bi-building me-2"></i>Gestion Locations</div>
    <nav class="nav flex-column mt-3">
        <a class="nav-link ${currentPage == 'dashboard' ? 'active' : ''}" href="${pageContext.request.contextPath}/dashboard">
            <i class="bi bi-speedometer2 me-2"></i>Tableau de bord
        </a>
        <a class="nav-link ${currentPage == 'immeuble' ? 'active' : ''}" href="${pageContext.request.contextPath}/immeuble">
            <i class="bi bi-buildings me-2"></i>Immeubles
        </a>
        <a class="nav-link ${currentPage == 'unite' ? 'active' : ''}" href="${pageContext.request.contextPath}/unite">
            <i class="bi bi-door-open me-2"></i>Unités
        </a>
        <a class="nav-link ${currentPage == 'locataire' ? 'active' : ''}" href="${pageContext.request.contextPath}/locataire">
            <i class="bi bi-people me-2"></i>Locataires
        </a>
        <a class="nav-link ${currentPage == 'contrat' ? 'active' : ''}" href="${pageContext.request.contextPath}/contrat">
            <i class="bi bi-file-earmark-text me-2"></i>Contrats
        </a>
        <a class="nav-link ${currentPage == 'paiement' ? 'active' : ''}" href="${pageContext.request.contextPath}/paiement">
            <i class="bi bi-cash-coin me-2"></i>Paiements
        </a>
    </nav>
    <div class="mt-auto p-3">
        <div class="text-light small px-2 mb-2">
            <i class="bi bi-person-circle me-1"></i>${sessionScope.user.username}
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="nav-link text-danger">
            <i class="bi bi-box-arrow-left me-2"></i>Déconnexion
        </a>
    </div>
</div>
