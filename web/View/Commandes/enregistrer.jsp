<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.StationModel"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<%!
    StationModel station=new StationModel();
    StationDAO statD=new StationDAO();
    int j=1;
    DecimalFormat df=new DecimalFormat("#.##");
%>
<%
    String nom=(String)session.getAttribute("nom");
    if(nom==null)
        response.sendRedirect("/ProjetWeb");
%>
<html>
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-US-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title> Station de service!</title>
        <link rel="stylesheet" href="EnrCommande.css">
    </head>
    <body>
        <header>
            <div class="wrapper">
                <img src="../../Image/station-service-essence-carburant.jpg" alt="">
                <h1> <a href="../../index.jsp">Total</a> </h1>
                <nav>
                    <ul>
                        <li><a href="../Stations/stations.jsp">Station </a></li>
                        <li><a href="commandes.jsp">Commande</a></li>
                        <li><a href="../Ventes/ventes.jsp"> Vente</a></li>
                    </ul>
                </nav>
            </div>
        </header> 
        <div class="wrapper_detail">
                
            <h1> <a style="margin:  50px" class="tete" href="commandes.jsp"><img src="../../Image/back.png" alt=""></a>Details</h1>
            
                            
        <%
            statD=new StationDAO();
            request.setAttribute("stationD", statD.afficher());
            List<StationModel> list =(List<StationModel>)request.getAttribute("stationD");
            if(list!=null){
                if(list.size()>0){
                    for(int i=0;i<list.size();i++){ %>
                        <div class="box_detail">
                                <div class="box">
                        
                                    <table>
                                        <tbody>
                                            <tr>
                                                <td><h3>Station No <%=j++%></h3></td>
                                                <td></td>
                                            </tr>
                                            <tr>
                                                <td><hr/></td>
                                                <td></td>
                                            </tr>
                                            <tr>
                                                <td>Adresse</td>
                                                <td>: <%=list.get(i).getNom()%></td>
                                            </tr>
                                            <tr>
                                                <td>% Utilisation Gasoline </td>
                                                <td>: <%=df.format(list.get(i).getpUtG())%> %</td>
                                            </tr>
                                            <tr>
                                                <td>Quantite Gasoline Disponible</td>
                                                <td>: <%=df.format(list.get(i).getQteG())%></td>
                                            </tr>
                                             <tr>
                                                <td>Quantite Gasoline Manquante</td>
                                                <td>: <%=df.format(list.get(i).getCptG()-list.get(i).getQteG())%></td>
                                            </tr>
                                            <tr>
                                                <td>% Utilisation Diesel</td>
                                                <td>: <%=df.format(list.get(i).getpUtD())%> %</td>
                                            </tr>
                                            <tr>
                                                <td>Quantite Diesel Disponible</td>
                                                <td>: <%=df.format(list.get(i).getQteD())%></td>
                                            </tr>
                                             <tr>
                                                <td>Quantite Diesel Manquante</td>
                                                <td>: <%=df.format(list.get(i).getCptD()-list.get(i).getQteD())%></td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td></td>
                                            </tr>
                                            <tr>
                                                <td></td>
                                                <td></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                    <% }
                   j=1;
                }
            }%>
                 
        </div>
            <div class="tableau">
                <form action="../../Controlleur/Commandes/controlleurEnr.jsp" method="POST">
                    <div class="box_tableau">
                        <label for="" class="position"><h2>Enregistrement</h2></label><br>
                        <input type="checkbox" value="Gasoline" id="checkbox1" name="nom">Commande Gasoline<br>
                        <input type="checkbox" value="Diesel"  name="nom" id="checkbox2">Commande Diesel<br>
                        <input type="reset" value="Reset" id="bouton1">
                        <input type="submit" value="Send" id="bouton" disabled >
                    </div>
                </form>
                <script>
                    var checkbox1 = document.getElementById('checkbox1');
                    var checkbox2 = document.getElementById('checkbox2');
                    var submitBtn = document.getElementById('bouton');

                    checkbox1.addEventListener('change', function () {
                      submitBtn.disabled = !(checkbox1.checked || checkbox2.checked);
                    });

                    checkbox2.addEventListener('change', function () {
                      submitBtn.disabled = !(checkbox1.checked || checkbox2.checked);
                    });

            </script>

            </div>
    <body>
<html>