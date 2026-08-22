<%@page import="Model.CommandeModel"%>
<%@page import="java.util.List"%>
<%@page import="DAO.CommandeDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%!
    CommandeDAO comD=new CommandeDAO();
    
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
        <link rel="stylesheet" href="Corbeille.css">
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
            <h1 > <a style="margin-right:  70px"class="tete" href="commandes.jsp"><img src="../../Image/back.png" alt=""></a>Liste Des Commandes Non Approvisionnées</h1>
                            
        <% 
                        comD=new CommandeDAO();
                        request.setAttribute("ComD", comD.afficher());


                        List<CommandeModel> list =(List<CommandeModel>)request.getAttribute("ComD");
                        if(list!=null){
                            if(list.size()>0){
                                for(int i=0;i<list.size();i++){ 
                                    if((list.get(i).getEtat().equalsIgnoreCase("NA"))){%>
                                        <div class="box_detail">
                                            <div class="box">
                                                    <table>
                                                        <tbody>
                                                            <tr>
                                                                <td><h3>Commande No <%=list.get(i).getId()%></h3></td>
                                                                <td></td>
                                                            </tr>
                                                            <tr>
                                                                <td><hr/></td>
                                                                <td></td>
                                                            </tr>
                                                             <tr>
                                                                <td></td>
                                                                <td><%=list.get(i).getDateC() %></td>
                                                            </tr>
                                                            <tr>
                                                                <td></td>
                                                                <td><br/></td>
                                                            </tr>
                                                            <tr>
                                                                <td>Quantité Gasoline</td>
                                                                <td>: <%=list.get(i).getQteG() %></td>
                                                            </tr>
                                                            <tr>
                                                                <td>Quantité Diesel</td>
                                                                <td>: <%=list.get(i).getQteD() %></td>
                                                            </tr>
                                                            <tr>
                                                                <td>Etat</td>
                                                                <td>: <%=list.get(i).getEtat() %></td>
                                                            </tr>
                                                            <tr>
                                                                <td></td>
                                                                <td></td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                       
                                                </div>
                                            </div>
                                       
                                               
                                <%}
                               }
                            }
                   }%>
                 
        </div>
            
    <body>
<html>