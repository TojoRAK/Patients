<%@ page import="java.util.List" %>
<%@ page import="models.Sexe" %>
<% List<Sexe> sexes = (List<Sexe>) request.getAttribute("sexes"); %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nouveau patient · Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/app.css" rel="stylesheet">
</head>
<body>
<div class="app app-form">
    <%@ include file="/components/header.jsp" %>

    <main>
        <div class="head"><h1>Nouveau patient</h1>
            <p class="sub">Renseignez les informations essentielles du dossier.</p></div>
        <section class="panel"><p class="section-label">Informations personnelles</p>
            <form action="${pageContext.request.contextPath}/patients/create" method="post"><input type="hidden"
                                                                                                   name="id" value="0">
                <div class="row g-4">
                    <div class="col-md-6"><label class="form-label" for="nom">Nom</label><input class="form-control"
                                                                                                type="text" name="nom"
                                                                                                id="nom"></div>
                    <div class="col-md-6"><label class="form-label" for="prenoms">Prénoms</label><input
                            class="form-control" type="text" name="prenoms" id="prenoms"></div>
                    <div class="col-md-6"><label class="form-label" for="dateNaissance">Date de naissance</label><input
                            class="form-control" type="date" name="dateNaissance" id="dateNaissance"></div>
                    <div class="col-md-6"><label class="form-label" for="lieuNaissance">Lieu de naissance</label><input
                            class="form-control" type="text" name="lieuNaissance" id="lieuNaissance"></div>
                    <div class="col-md-6"><label class="form-label" for="sexe">Sexe</label><select class="form-select"
                                                                                                   name="sexe.id"
                                                                                                   id="sexe"><% for (Sexe s : sexes) { %>
                        <option value="<%=s.getId()%>"><%=s.getLibelle()%>
                        </option>
                        <% } %></select></div>
                </div>
                <p class="section-label mt-5">Coordonnées</p>
                <div class="row g-4">
                    <div class="col-12"><label class="form-label" for="adresse">Adresse</label><input
                            class="form-control" type="text" name="adresse" id="adresse"></div>
                    <div class="col-md-6"><label class="form-label" for="telephone">Téléphone</label><input
                            class="form-control" type="text" name="telephone" id="telephone"></div>
                    <div class="col-md-6"><label class="form-label" for="email">Email</label><input class="form-control"
                                                                                                    type="email"
                                                                                                    name="email"
                                                                                                    id="email"></div>
                </div>
                <div class="actions"><a class="btn btn-light"
                                        href="${pageContext.request.contextPath}/patients">Annuler</a>
                    <button class="btn btn-primary" type="submit"><i class="bi bi-check2 me-2"></i>Enregistrer le
                        patient
                    </button>
                </div>
            </form>
        </section>
    </main>
</div>
</body>
</html>
