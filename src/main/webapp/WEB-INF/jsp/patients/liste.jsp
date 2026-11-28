<%@ page import="java.util.List" %>
<%@ page import="dto.PatientDto" %>
<% List<PatientDto> patients = (List<PatientDto>) request.getAttribute("patients"); %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patients · Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/app.css" rel="stylesheet">
</head>
<body>
<div class="app">
    <%@ include file="/components/header.jsp" %>

    <main>
        <div class="head">
            <div><h1>Patients</h1>
                <p class="sub">Retrouvez et consultez les dossiers patients enregistrés.</p></div>
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/patients/form"><i
                    class="bi bi-plus-lg me-2"></i>Nouveau patient</a></div>
        <% if (request.getAttribute("success") != null) { %>
        <div class="notice"><i class="bi bi-check-circle-fill"></i><%=request.getAttribute("success")%>
        </div>
        <% } %>
        <section class="panel">
            <div class="panel-head"><h2 class="panel-title">Tous les patients</h2><span
                    class="count"><%=patients.size()%> dossier<%=patients.size() > 1 ? "s" : ""%></span>
            </div>
            <div class="table-responsive">
                <table class="table">
                    <thead>
                    <tr>
                        <th>Identifiant</th>
                        <th>Patient</th>
                        <th>Date de naissance</th>
                        <th>Lieu de naissance</th>
                        <th>Sexe</th>
                        <th>Adresse</th>
                        <th>Téléphone</th>
                        <th>Email</th>
                    </tr>
                    </thead>
                    <tbody><% for (PatientDto p : patients) { %>
                    <tr>
                        <td><a class="patient-link"
                               href="${pageContext.request.contextPath}/patients/fiche?id=<%=p.getId()%>">#<%=p.getId()%>
                        </a></td>
                        <td class="patient-name"><%=p.getNom()%> <%=p.getPrenoms()%>
                        </td>
                        <td><%=p.getDateNaissance()%>
                        </td>
                        <td><%=p.getLieuNaissance()%>
                        </td>
                        <td><span class="badge-soft"><%=p.getSexeLibelle()%></span></td>
                        <td><%=p.getAdresse()%>
                        </td>
                        <td><%=p.getTelephone()%>
                        </td>
                        <td><%=p.getEmail()%>
                        </td>
                    </tr>
                    <% } %></tbody>
                </table>
            </div>
        </section>
    </main>
</div>
</body>
</html>
