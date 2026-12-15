<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="models.Medecin" %>
<%@ page import="org.springframework.web.util.HtmlUtils" %>
<%@ page import="java.util.Objects" %>
<% List<Medecin> items = (List<Medecin>) request.getAttribute("items"); %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Médecins · Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/app.css" rel="stylesheet">
</head>
<body>
<div class="app">
    <%@ include file="/components/header.jsp" %>

    <main>
        <div class="head">
            <div><h1>Médecins</h1></div>
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/medecins/form"><i class="bi bi-plus-lg me-2"></i>Nouveau médecin</a>
        </div>
        <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert alert-danger">Suppression impossible : cet enregistrement est utilisé ailleurs.</div>
        <% } %>
        <section class="panel">
            <div class="panel-head"><h2 class="panel-title">Liste</h2><span class="count"><%=items.size()%> au total</span></div>
            <div class="table-responsive">
                <table class="table">
                    <thead>
                    <tr>
                        <th>Identifiant</th>
                        <th>Nom</th>
                        <th>Prénoms</th>
                        <th>Sexe</th>
                        <th>Adresse</th>
                        <th>Téléphone</th>
                        <th>Email</th>
                        <th class="text-end">Actions</th>
                    </tr>
                    </thead>
                    <tbody><% for (Medecin item : items) { %>
                    <tr>
                        <td>#<%=item.getId()%></td>
                        <td><%=HtmlUtils.htmlEscape(Objects.toString(item.getNom(), ""), "UTF-8")%></td>
                        <td><%=HtmlUtils.htmlEscape(Objects.toString(item.getPrenoms(), ""), "UTF-8")%></td>
                        <td><%=HtmlUtils.htmlEscape(Objects.toString((item.getSexe() == null ? null : item.getSexe().getLibelle()), ""), "UTF-8")%></td>
                        <td><%=HtmlUtils.htmlEscape(Objects.toString(item.getAdresse(), ""), "UTF-8")%></td>
                        <td><%=HtmlUtils.htmlEscape(Objects.toString(item.getTelephone(), ""), "UTF-8")%></td>
                        <td><%=HtmlUtils.htmlEscape(Objects.toString(item.getEmail(), ""), "UTF-8")%></td>
                        <td class="text-end">
                            <a class="btn btn-light btn-sm" href="${pageContext.request.contextPath}/medecins/form?id=<%=item.getId()%>"><i class="bi bi-pencil me-1"></i>Modifier</a>
                            <form class="d-inline" action="${pageContext.request.contextPath}/medecins/delete" method="post" onsubmit="return confirm('Confirmer la suppression ?')">
                                <input type="hidden" name="id" value="<%=item.getId()%>">
                                <button class="btn btn-danger btn-sm" type="submit"><i class="bi bi-trash3 me-1"></i>Supprimer</button>
                            </form>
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
