<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.List"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.StationModel"%>
<%!
    StationModel station=new StationModel();
    StationDAO statD=new StationDAO();
    int id;
    double cptG=0;
    double cptD=0;
    double cptG1=0;
    double cptD2=0;
     DecimalFormat df=new DecimalFormat("#.##");
%>
<%
    String nom=(String)session.getAttribute("nom");
    if(nom==null)
        response.sendRedirect("/ProjetWeb");
%>
<%
     
    id=Integer.parseInt(request.getParameter("mod"));
   cptG=Double.parseDouble(request.getParameter("cptG"));
   cptD=Double.parseDouble(request.getParameter("cptD"));
   
   
   
    
   // Ajout Dans Les Stations
         statD=new StationDAO();
          request.setAttribute("stationDa", statD.afficher());
         List<StationModel> liste =(List<StationModel>)request.getAttribute("stationDa");
            if(liste!=null){
                if(liste.size()>0){
                    for(int i=0;i<liste.size();i++){ 
                        if(liste.get(i).getID()==id){
                            
                            station.setID(id);
                            station.setCptG(cptG);
                            station.setCptD(cptD);
                            statD.modifier(station);
                            if(liste.get(i).getQteG()<this.cptG){
                            
                             this.cptG1=this.cptG-liste.get(i).getQteG();
                             double cptg=(cptG1*100)/this.cptG;
                             String convert=df.format(cptg);
                            this.station.setpUtG(Double.parseDouble(convert));
                            this.station.setNom(liste.get(i).getNom());
                            this.statD.modifierUtG(station);
                            
                           
                            }
                            else{
                            this.cptG1=liste.get(i).getQteG()-this.cptG;
                            double cptg=(cptG1*100)/this.cptG;
                             
                            String convert=df.format(cptg);
                            this.station.setpUtG(Double.parseDouble(convert));
                            this.station.setNom(liste.get(i).getNom());
                            this.statD.modifierUtG(station);
                            
                            }
                             if(liste.get(i).getQteD()<this.cptD){
                            
                             this.cptD2=this.cptD-liste.get(i).getQteD();
                             double cptd=(cptD2*100)/this.cptD;
                             String convert=df.format(cptd);
                            this.station.setpUtD(Double.parseDouble(convert));
                            this.station.setNom(liste.get(i).getNom());
                            this.statD.modifierUtD(station);
                           
                            }
                            else{
                            this.cptD2=liste.get(i).getQteD()-this.cptD;
                            double cptd=(cptD2*100)/this.cptD;
                             String convert=df.format(cptd);
                            this.station.setpUtD(Double.parseDouble(convert));
                            this.station.setNom(liste.get(i).getNom());
                            this.statD.modifierUtD(station);
                            
                            }
                        } 
                    }
                }
            }
   
%>
<script>
                <%
                    if(statD.isTest()==true){%>
                      alert("Station Modifiée avec succes !");
                 <% 
                     statD.setTest(false);
                     }
                  else{%>
                      alert("Erreur : Impossible de modifier cette station");
                  <%}
                %>
                
            window.location.href="../../View/Stations/stations.jsp";
        </script>
                    
