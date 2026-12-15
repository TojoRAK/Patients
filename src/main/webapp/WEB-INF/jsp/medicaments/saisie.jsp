<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="models.Medicament" %>
<%@ page import="org.springframework.web.util.HtmlUtils" %>
<%@ page import="java.util.Objects" %>
<%@ page import="models.TypeMedicament" %>
<% Medicament item = (Medicament) request.getAttribute("item"); %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%=item == null ? "Nouveau médicament" : "Modifier le médicament"%> · Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/app.css" rel="stylesheet">
</head>
<body>
<div class="app app-form">
    <%@ include file="/components/header.jsp" %>

    <main>
        <div class="head"><h1><%=item == null ? "Nouveau médicament" : "Modifier le médicament"%></h1></div>
        <section class="panel">
            <form action="${pageContext.request.contextPath}/medicaments/save" method="post">
                <input type="hidden" name="id" value="<%=item == null ? "" : item.getId()%>">
                <div class="row g-4">
                    <div class="col-md-6"><label class="form-label" for="nom">Nom</label>
                        <input class="form-control" type="text" maxlength="50" name="nom" id="nom" value="<%=item == null ? "" : HtmlUtils.htmlEscape(Objects.toString(item.getNom(), ""), "UTF-8")%>" required></div>
                    <div class="col-md-6"><label class="form-label" for="quantite">Quantité</label>
                        <input class="form-control" type="number" step="any" min="0" name="quantite" id="quantite" value="<%=item == null ? "" : HtmlUtils.htmlEscape(Objects.toString(item.getQuantite(), ""), "UTF-8")%>"></div>
                    <div class="col-md-6"><label class="form-label" for="typeMedicament">Type</label>
                        <select class="form-select" name="typeMedicament.id" id="typeMedicament" required>
                            <option value="">Choisir…</option>
                            <% for (TypeMedicament o : (List<TypeMedicament>) request.getAttribute("typeMedicamentList")) { %>
                            <option value="<%=o.getId()%>" <%=item != null && item.getTypeMedicament() != null && item.getTypeMedicament().getId().equals(o.getId()) ? "selected" : ""%>><%=HtmlUtils.htmlEscape(Objects.toString(o.getLibelle(), ""), "UTF-8")%></option>
                            <% } %>
                        </select></div>
                </div>
                <div class="actions"><a class="btn btn-light" href="${pageContext.request.contextPath}/medicaments">Annuler</a>
                    <button class="btn btn-primary" type="submit"><i class="bi bi-check2 me-2"></i>Enregistrer</button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>
