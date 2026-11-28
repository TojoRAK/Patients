<%@ page import="dto.PatientDto" %>
<%@ page import="config.AppConfig" %>
<% PatientDto patientDto = (PatientDto) request.getAttribute("patient");
    String qrPath = patientDto.getId() + "/qrcode/" + patientDto.getId() + "-qrcode.jpeg";
    String cdn = AppConfig.get("cdn.url"); %>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche patient · Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/app.css" rel="stylesheet">
</head>
<body>
<div class="app app-detail">
    <%@ include file="/components/header.jsp" %>

    <main>
        <div class="head">
            <div>
                <div class="eyebrow">
                    Dossier patient #<%=patientDto.getId()%>
                </div>
                <h1>Fiche patient</h1>
                <p class="sub">Consultez les informations enregistrées pour ce dossier.</p>
            </div>
            <a class="btn btn-light" href="${pageContext.request.contextPath}/patients"><i
                    class="bi bi-arrow-left me-2"></i>Retour à la liste</a></div>
        <section class="panel">
            <div class="profile">
                <div class="avatar"><%=patientDto.getPrenoms().substring(0, 1)%><%=patientDto.getNom().substring(0, 1)%>
                </div>
                <div><h2 class="name"><%=patientDto.getNom()%> <%=patientDto.getPrenoms()%>
                </h2><span class="badge-soft"><i class="bi bi-check-circle me-1"></i>Dossier enregistré</span></div>
            </div>
            <div class="row g-4">
                <div class="col-md-8">
                    <div class="row g-4">
                        <div class="col-sm-6"><p class="label">Date de naissance</p>
                            <p class="value"><%=patientDto.getDateNaissance()%>
                            </p></div>
                        <div class="col-sm-6"><p class="label">Lieu de naissance</p>
                            <p class="value"><%=patientDto.getLieuNaissance()%>
                            </p></div>
                        <div class="col-sm-6"><p class="label">Sexe</p>
                            <p class="value"><%=patientDto.getSexeLibelle()%>
                            </p></div>
                        <div class="col-sm-6"><p class="label">Téléphone</p>
                            <p class="value"><%=patientDto.getTelephone()%>
                            </p></div>
                        <div class="col-sm-6"><p class="label">Email</p>
                            <p class="value"><%=patientDto.getEmail()%>
                            </p></div>
                        <div class="col-sm-6"><p class="label">Adresse</p>
                            <p class="value"><%=patientDto.getAdresse()%>
                            </p></div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="qr"><img src="<%=cdn + "/" + qrPath%>" alt="QR code du dossier patient">
                        <p>QR code du dossier</p></div>
                </div>
            </div>
            <div class="actions"><a class="btn btn-light" href="${pageContext.request.contextPath}/patients"><i
                    class="bi bi-arrow-left me-2"></i>Retour</a>
                <form action="${pageContext.request.contextPath}/patients/delete" method="post"><input type="hidden"
                                                                                                       name="id"
                                                                                                       value="<%=patientDto.getId()%>">
                    <button class="btn btn-danger" type="submit"><i class="bi bi-trash3 me-2"></i>Supprimer le dossier
                    </button>
                </form>
            </div>
        </section>
    </main>
</div>
</body>
</html>
