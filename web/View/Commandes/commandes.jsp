

<%@page import="java.util.Collections"%>
<%@page import="java.util.List"%>
<%@page import="DAO.CommandeDAO"%>
<%@page import="Model.CommandeModel"%>
<%@page import="Model.TriDesEtats"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    CommandeDAO comD=new CommandeDAO();
    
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
        <title>Commande</title>
        <link rel="stylesheet" href="Commande.css">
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
        
        <section id="station">
            <section class="enregistre_station">
                <div class="bouton_enregistrer">
                    <a href="enregistrer.jsp" class="bouton">Enregistrer</a>
                </div>
                <br/>
                 <div class="bouton_corbeille">
                    <a href="corbeille.jsp" class="bouton">Corbeille</a>
                </div>
            </section>
           <section id="numero_station">
                    <div class="liste">
                        <h2> Liste Commande</h2>
                        <form class="search" action="commandes.jsp" method="post" autocomplete="false">
                            <input class="srch" type="search" name="search" placeholder="Type to text">
                            <input class="btn" type="submit" value="Search"/>
                        </form> 
                    </div>
                
                   <% 
                       String search=request.getParameter("search");
                        if(search!=null){
                                comD=new CommandeDAO();
                                request.setAttribute("Com", comD.rechercherCritere(search));
                                
                                List<CommandeModel> listR =(List<CommandeModel>)request.getAttribute("Com");
                                Collections.sort(listR, new TriDesEtats());
                                if(listR!=null){
                                    
                                    if(listR.size()>0){
                                        
                                        for(int i=0;i<listR.size();i++){ 
                                            if(!(listR.get(i).getEtat().equalsIgnoreCase("NA"))){%>
                                                <div class="wrapper_station">
                                                    <div class="box_station">
                                                        <div class="box_s">
                                                            <table>
                                                                <tbody>
                                                                    <tr>
                                                                        <td><h3>Commande No <%=listR.get(i).getId()%></h3></td>
                                                                        <td></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td><hr/></td>
                                                                        <td></td>
                                                                    </tr>
                                                                     <tr>
                                                                        <td></td>
                                                                        <td><%=listR.get(i).getDateC() %></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td></td>
                                                                        <td><br/></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Quantité Gasoline</td>
                                                                        <td>: <%=listR.get(i).getQteG() %></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Quantité Diesel</td>
                                                                        <td>: <%=listR.get(i).getQteD() %></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Etat</td>
                                                                        <td>: <%=listR.get(i).getEtat() %></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td></td>
                                                                        <td>
                                                                            <%
                                                                                if(listR.get(i).getEtat().equalsIgnoreCase("N")){%>
                                                                                    <form action="../../Controlleur/Commandes/controlleurApp.jsp" method="get">
                                                                                       <button name="app" value="<%=listR.get(i).getId()%>">valider</button>
                                                                                   </form>
                                                                               <% }
                                                                                else{%>
                                                                                   <br/>
                                                                                <%}
                                                                            %>
                                                                        </td>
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
                                       }
                                    }
                           }
                        }
                        else if(search==null){
                                comD=new CommandeDAO();
                                request.setAttribute("ComD", comD.afficher());


                                List<CommandeModel> list =(List<CommandeModel>)request.getAttribute("ComD");
                                Collections.sort(list, new TriDesEtats());
                                if(list!=null){
                                    if(list.size()>0){
                                       
                                        for(int i=0;i<list.size();i++){ 
                                            if(!(list.get(i).getEtat().equalsIgnoreCase("NA"))){%>
                                                <div class="wrapper_station">
                                                    <div class="box_station">
                                                        <div class="box_s">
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
                                                                        <td>
                                                                            <%
                                                                                if(list.get(i).getEtat().equalsIgnoreCase("N")){%>
                                                                                    <form action="../../Controlleur/Commandes/controlleurApp.jsp" method="get">
                                                                                       <button name="app" value="<%=list.get(i).getId()%>">valider</button>
                                                                                   </form>
                                                                               <% }
                                                                                else{%>
                                                                                   <br/>
                                                                                <%}
                                                                            %>
                                                                        </td>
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

                                        <% }
                                       }
                                    }
                           }
                        }
                        
                   %>
            </section>
        </section>
     </body>
</html>