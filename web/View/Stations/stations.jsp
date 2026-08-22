<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.List"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.StationModel"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    StationModel station=new StationModel();
    StationDAO statD=new StationDAO();
    int j=1;
    
    int id;
    DecimalFormat df=new DecimalFormat("#.##");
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
        <title> Station de service!</title>
        <link rel="stylesheet" href="Station.css">
    </head>
     <body>
        <header>
            <div class="wrapper">
                 <div class="image1">
                    <img src="../../Image/station-service-essence-carburant.jpg" alt="">
                 </div>
                <h1> <a href="../../index.jsp">Total</a> </h1>
                <nav>
                    <ul>
                        <li><a href="stations.jsp">Station </a></li>
                        <li><a href="../Commandes/commandes.jsp">Commande</a></li>
                        <li><a href="../Ventes/ventes.jsp"> Vente</a></li>
                        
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
                        <form action="../../Controlleur/Stations/controlleurEnr.jsp" method="POST" autocomplete="false">
                            <div class="box">
                                <label for="nom">Adresse *</label>
                                <input type="text" name="nom" id="nom" class="largeur" placeholder="Adresse" required><br>
                                <label for="capG"> CAPACITE GASOLINE *</label>
                                <input type="number" name="cptG" id="capG" class="largeur" step="0.01" min="100.00" required placeholder="Entrez La Capacité.."><br>
                                <label for="capD"> CAPACITE DIESEL *</label>
                                <input type="number" name="cptD" id="capD" class="largeur" step="0.01" min="100.00" required placeholder="Entrez La Capacité.."><br>
                                <input type="reset" value="Reset" id="bouton1">
                                <input type="submit" value="Send" id="bouton">
                            </div>
                        </form>
                        <a href="stations.jsp" class="modal_close">&times;</a>
                    </div>
                </div>
            </section>
            <section class="enregistre_station1">
                
                <div id="demo1" class="modal1">
                    

                    <div class="modal_content1">
                        <form action="../../Controlleur/Stations/controlleurMod.jsp" method="post" autocomplete="false">
                            <div class="box1">
                                <%
                                       statD=new StationDAO();
                                       String test=request.getParameter("edit");
                                       if(test!=null)
                                        id=Integer.parseInt(test);
                                       request.setAttribute("stationD", statD.afficher());


                                            List<StationModel> liste =(List<StationModel>)request.getAttribute("stationD");
                                            if(liste!=null){
                                                if(liste.size()>0){
                                                    for(int i=0;i<liste.size();i++){
                                                        if(liste.get(i).getID()==id){
                                                            
                                                            
                                  %>
                                  <input type="hidden" name="mod" id="nom1" class="largeur1" value="<%=liste.get(i).getID()%>"/><br>
                                
                                <label for="capG"> CAPACITE GASOLINE *</label>
                                <input type="number" name="cptG" id="capG1" class="largeur1" value="<%=liste.get(i).getCptG() %>"required min="<%=liste.get(i).getQteG() %>" step="0.01" ><br>
                                <label for="capD"> CAPACITE DIESEL *</label>
                                <input type="number" name="cptD" id="capD1" class="largeur1" value="<%=liste.get(i).getCptD() %>" required min="<%=liste.get(i).getQteD() %>" step="0.01" ><br>
                                 <%}}}}%>
                                <input type="reset" value="Reset" id="bouton11">
                                <input type="submit" value="Send" id="bouton2">
                            </div>
                           
                        </form>
                        <a href="stations.jsp" class="modal_close1">&times;</a>
                    </div>
                </div>
            </section>
            <section id="numero_station">
                    <div class="liste">
                        <h2> Liste Station</h2>
                        <form class="search" action="stations.jsp" method="post" autocomplete="false">
                            <input class="srch" type="search" name="search" placeholder="Type to text">
                            <input class="btn" type="submit" value="Search"/>
                        </form> 
                     </div>
                        <% 
                        String search=request.getParameter("search");
                        if(search!=null){
                            statD=new StationDAO();            
                         request.setAttribute("stationR", statD.rechercherCritere(search));
                         List<StationModel> listR =(List<StationModel>)request.getAttribute("stationR");
                                    if(listR!=null){
                                        
                                       if(listR.size()>0){
                                             
                                        
                                            for(int i=0;i<listR.size();i++)
                                            {
                   %>
                                            <div class="wrapper_station">
                                                  <div class="box_station">
                                                    <div class="box_s">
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
                                                                    <td>: <%=listR.get(i).getNom()%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Capacité En Gasoline</td>
                                                                    <td>: <%=listR.get(i).getCptG()%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>% Utilisation Gasoline </td>
                                                                    <td>: <%=listR.get(i).getpUtG()%> %</td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Capacité En Diesel</td>
                                                                    <td>: <%=listR.get(i).getCptD()%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>% Utilisation Diesel</td>
                                                                    <td>: <%=listR.get(i).getpUtD()%> %</td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Gasoline Disponible</td>
                                                                    <td>: <%=df.format(listR.get(i).getQteG())%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Diesel Disponible</td>
                                                                    <td>: <%=df.format(listR.get(i).getQteD())%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td>
                                                                        <form action="#demo1" class="bouton_enregistrer1" method="post">
                                                                            <button name="edit" value="<%=listR.get(i).getID()%>">Modifier</button>

                                                                      </form>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                       
                                                    </div>
                                                     
                                                 </div>
                                                </div>
                   
                   <% 
                       }
                                            j=1;
                                        }
                                    }}%>
                   
                
                   <% 
                       if(search==null) {
                           statD=new StationDAO();
                         
                         request.setAttribute("stationD", statD.afficher());
                         List<StationModel> list =(List<StationModel>)request.getAttribute("stationD");
                                    if(list!=null){
                                        if(list.size()>0){
                                            for(int i=0;i<list.size();i++){
                   %>
                                               <div class="wrapper_station">
                                                  <div class="box_station">
                                                    <div class="box_s">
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
                                                                    <td>Capacité En Gasoline</td>
                                                                    <td>: <%=list.get(i).getCptG()%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>% Utilisation Gasoline </td>
                                                                    <td>: <%=df.format(list.get(i).getpUtG())%> %</td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Capacité En Disel</td>
                                                                    <td>: <%=list.get(i).getCptD()%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>% Utilisation Diesel</td>
                                                                    <td>: <%=df.format(list.get(i).getpUtD())%> %</td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Gasoline Disponible</td>
                                                                    <td>: <%=df.format(list.get(i).getQteG())%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td>Quantité Diesel Disponible</td>
                                                                    <td>: <%=df.format(list.get(i).getQteD())%></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td></td>
                                                                </tr>
                                                                <tr>
                                                                    <td></td>
                                                                    <td>
                                                                        <form action="#demo1" class="bouton_enregistrer1" method="post">
                                                                            <button name="edit" value="<%=list.get(i).getID()%>">Modifier</button>

                                                                      </form>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                       
                                                    </div>
                                                     
                                                 </div>
                                                </div>
                                                      
                                                <% 
                                            }
                                            j=1;
                                        }
                                    }
}     
                                %>
        
                        
               
            </section>
        </section>
     </body>
</html>