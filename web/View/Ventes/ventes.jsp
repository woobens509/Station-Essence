
<%@page import="Model.StationModel"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.VenteModel"%>
<%@page import="java.util.List"%>
<%@page import="DAO.VenteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    StationDAO statD=new StationDAO();
    VenteDAO ventD=new VenteDAO();
    int j=1;
    double i=0;
    
  %>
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
        <title>Vente</title>
        <link rel="stylesheet" href="Vente.css">
    </head>
     <body>
        <header>
            <div class="wrapper">
                <img src="../../Image/station-service-essence-carburant.jpg" alt="">
                <h1> <a href="../../index.jsp">Total</a> </h1>
                <nav>
                    <ul>
                        <li><a href="../Stations/stations.jsp">Station </a></li>
                        <li><a href="../Commandes/commandes.jsp">Commande</a></li>
                        <li><a href="ventes.jsp"> Vente</a></li>
                    </ul>
                </nav>
            </div>
        </header>  
        
        <section id="station">
            <section class="enregistre_station">
                <div class="bouton_enregistrer">
                    <a href="#demo" class="bouton">Enregistrer</a>
                </div>
                <div id="demo" class="modal">
                    <div class="modal_content">
                        <form action="../../Controlleur/Ventes/controlleurEnr.jsp" method="POST" autocomplete="false">
                            <div class="box" style="text-align: center">
                                <label for="nom" class="adr">Adresse *</label>
                                <select name="nom" id="nom" class="largeur" width="130px">
                                    <%
                                      statD=new StationDAO();
                                      request.setAttribute("stationD", statD.afficher());


                                      List<StationModel> liste =(List<StationModel>)request.getAttribute("stationD");
                                      if(liste!=null){
                                          if(liste.size()>0){
                                              for(int i=0;i<liste.size();i++){ %>
                                              <option value="<%=liste.get(i).getNom()%>"  ><%=liste.get(i).getNom()%></option>
                                  <%}} }%>
                               </select>
                               <br/>
                               <label for="capG">GASOLINE(Gdes)</label>
                               <input type="number" name="gas" id="capG" class="largeur" step="0.01" min="0" value="<%=i%>" required ><br>
                               <label for="capD">DIESEL(Gdes)</label>
                               <input type="number" name="dies" id="capD" class="largeur" step="0.01" min="0" value="<%=i%>" required ><br>
                               <input type="reset" value="Reset" id="bouton1">
                               <input type="submit" value="Send" id="bouton">
                            </div>
                        </form>
                        <a href="ventes.jsp" class="modal_close">&times;</a>
                    </div>
                </div>
            </section>
           <section id="numero_station">
                    <div class="liste">
                        <h2> Liste Vente</h2>
                        <form class="search" action="ventes.jsp" method="post" autocomplete="false">
                            <input class="srch" type="search" name="search" placeholder="Type to text">
                            <input class="btn" type="submit" value="Search"/>
                        </form> 
                    </div>
                
                   <% 
                       String search=request.getParameter("search");
                        if(search!=null){
                            ventD=new VenteDAO();
                            request.setAttribute("venteR", ventD.rechercherCritere(search));
                            
                            List<VenteModel> listR =(List<VenteModel>)request.getAttribute("venteR");
                            if(listR!=null){
                                if(listR.size()>0){
                                    for(int i=0;i<listR.size();i++){ %>
                                            <div class="wrapper_station">
                                                <div class="box_station">
                                                    <div class="box_s">
                                                        <table>
                                                            <tbody>
                                                                <tr>
                                                                    <td><h3>Vente No <%=listR.get(i).getId()%></h3></td>
                                                                    <td></td>
                                                                </tr>
                                                                <tr>
                                                                    <td><hr/></td>
                                                                    <td></td>
                                                                </tr>
                                                                 <tr>
                                                                    <td></td>
                                                                    <td><%=listR.get(i).getDate() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td><br/></td>
                                                                </tr>
                                                                <tr>   
                                                                    <td>Adresse</td>
                                                                    <td>: <%=listR.get(i).getStation() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Gasoline</td>
                                                                    <td>: <%=listR.get(i).getQteGC() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Diesel</td>
                                                                    <td>: <%=listR.get(i).getQteDC() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td></td>
                                                                </tr>
                                                            </tbody>
                                                        </table>

                                                    </div>
                                                </div>
                                            </div>

                                    <%}
                                j=1;
                            }
                       }}
                        
                        if(search==null){
                            ventD=new VenteDAO();
                            request.setAttribute("venteD", ventD.afficher());


                            List<VenteModel> list =(List<VenteModel>)request.getAttribute("venteD");
                            if(list!=null){
                                if(list.size()>0){
                                    for(int i=0;i<list.size();i++){ %>
                                            <div class="wrapper_station">
                                                <div class="box_station">
                                                    <div class="box_s">
                                                        <table>
                                                            <tbody>
                                                                <tr>
                                                                    <td><h3>Vente No <%=list.get(i).getId()%></h3></td>
                                                                    <td></td>
                                                                </tr>
                                                                <tr>
                                                                    <td><hr/></td>
                                                                    <td></td>
                                                                </tr>
                                                                 <tr>
                                                                    <td></td>
                                                                    <td><%=list.get(i).getDate() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td><br/></td>
                                                                </tr>
                                                                <tr>   
                                                                    <td>Adresse</td>
                                                                    <td>: <%=list.get(i).getStation() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Gasoline</td>
                                                                    <td>: <%=list.get(i).getQteGC() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Diesel</td>
                                                                    <td>: <%=list.get(i).getQteDC() %></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td></td>
                                                                </tr>
                                                            </tbody>
                                                        </table>

                                                    </div>
                                                </div>
                                            </div>

                                    <%}
                                j=1;
                            }
                       }}
                                    %>
        
            </section>
        </section>
     </body>
</html>