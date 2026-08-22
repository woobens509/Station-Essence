<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String nom=(String)session.getAttribute("nom");
    if(nom==null)
        response.sendRedirect("/ProjetWeb");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title> Station de service!</title>
        <link rel="stylesheet" href="style.css">
        <link href='http://fonts.googleapis.com/css?family=Crete+Round' rel="stylesheet">
    </head>
    <body>
        <header>
            <div class="wrapper">
                <div class="image">
                    <img src="Image/station-service-essence-carburant.jpg" alt="" >
                    <h1> <a href="index.jsp">Total</a> </h1>
                </div>
                <nav>
                    <ul>
                        <li><a href="View/Stations/stations.jsp">Station </a></li>
                        <li><a href="View/Commandes/commandes.jsp">Commande</a></li>
                        <li><a href="View/Ventes/ventes.jsp"> Vente</a></li>
                    </ul>
                </nav>
                
                <div class="user">
                    <label for="">UserName:<%=nom%></label>
                    <a href="/ProjetWeb" style="border: none;background: none;"> <img src="Image/logout_FILL0_wght400_GRAD0_opsz24.png" alt="" title="Deconnecter"></a>
                </div>
            </div>
        </header>
       <section id="image">
            <div class="wrapper">
            </div>
       </section>
    </body>
</html>