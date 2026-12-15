<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="models.Etablissement" %>
<%@ page import="org.springframework.web.util.HtmlUtils" %>
<%@ page import="java.util.Objects" %>
<% Etablissement item = (Etablissement) request.getAttribute("item"); %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%=item == null ? "Nouvel établissement" : "Modifier l’établissement"%> · Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/app.css" rel="stylesheet">
</head>
<body>
<div class="app app-form">
    <%@ include file="/components/header.jsp" %>

    <main>
        <div class="head"><h1><%=item == null ? "Nouvel établissement" : "Modifier l’établissement"%></h1></div>
        <section class="panel">
            <form action="${pageContext.request.contextPath}/etablissements/save" method="post">
                <input type="hidden" name="id" value="<%=item == null ? "" : item.getId()%>">
                <div class="row g-4">
                    <div class="col-md-6"><label class="form-label" for="nom">Nom</label>
                        <input class="form-control" type="text" maxlength="50" name="nom" id="nom" value="<%=item == null ? "" : HtmlUtils.htmlEscape(Objects.toString(item.getNom(), ""), "UTF-8")%>" required></div>
                    <div class="col-md-6"><label class="form-label" for="lieu">Lieu</label>
                        <input class="form-control" type="text" maxlength="50" name="lieu" id="lieu" value="<%=item == null ? "" : HtmlUtils.htmlEscape(Objects.toString(item.getLieu(), ""), "UTF-8")%>"></div>
                </div>
                <div class="actions"><a class="btn btn-light" href="${pageContext.request.contextPath}/etablissements">Annuler</a>
                    <button class="btn btn-primary" type="submit"><i class="bi bi-check2 me-2"></i>Enregistrer</button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>
