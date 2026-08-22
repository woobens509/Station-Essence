<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.List"%>
<%@page import="java.time.LocalDate"%>
<%@page import="DAO.VenteDAO"%>
<%@page import="Model.VenteModel"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.StationModel"%>
<%!
    //StationModel station=new StationModel();
    StationDAO statD=new StationDAO();
    StationModel staM=new StationModel();
    VenteModel vente=new VenteModel();
    VenteDAO ventD=new VenteDAO();
    double qteGC=0;
    double qteDC=0;
    String nom;
    DecimalFormat df=new DecimalFormat("#.##");
%>
<%
    String nom1=(String)session.getAttribute("nom");
    if(nom1==null)
        response.sendRedirect("/ProjetWeb");
%>
<%
    nom=request.getParameter("nom");
    Double GaC=Double.parseDouble(request.getParameter("gas"));
    Double DiC=Double.parseDouble(request.getParameter("dies"));
    
    qteGC=GaC/250;
    qteDC=DiC/353;
    
    String t1=df.format(this.qteGC);
    String t2=df.format(this.qteDC);
    
    this.qteGC=Double.parseDouble(t1);
    this.qteDC=Double.parseDouble(t2);
        
     statD=new StationDAO();
     request.setAttribute("station", statD.afficher());
            
            
            List<StationModel> list =(List<StationModel>)request.getAttribute("station");
            if(list!=null){
                if(list.size()>0){
                    for(int i=0;i<list.size();i++){
                        if(list.get(i).getNom().equalsIgnoreCase(nom) && list.get(i).getQteG()>=this.qteGC && list.get(i).getQteD()>=this.qteDC){
                            
                            vente.setStation(nom);
                            vente.setQteGC(qteGC);
                            vente.setQteDC(qteDC);
                            vente.setDate(LocalDate.now());

                            ventD.enregistrer(vente);
                            
                            this.staM.setQteG(qteGC);
                            this.staM.setNom(nom);
                            this.statD.retirerG(staM);
                            
                            this.staM.setQteD(qteDC);
                            this.staM.setNom(nom);
                            this.statD.retirerD(staM);
                            
                            String ut1=df.format(list.get(i).getpUtG()+((this.qteGC*100)/list.get(i).getCptG()));
                            
                            this.staM.setpUtG(Double.parseDouble(ut1));
                            this.staM.setNom(nom);
                            this.statD.modifierUtG(staM);
                           
                            String ut2=df.format(list.get(i).getpUtD()+((this.qteDC*100)/list.get(i).getCptD()));
                            this.staM.setpUtD(Double.parseDouble(ut2));
                            this.staM.setNom(nom);
                            this.statD.modifierUtD(staM);
                            
                            
                                   
                        }
                    }     
                }
            }
      
       
   //}
%>
<script>
    <%
        if(ventD.isTest()==true){%>
            alert("Vente Effectuée avec succes !");
    <% 
            ventD.setTest(false);
        }
        else{%>
            alert("Erreur : Impossible d\'effectuer cette vente !");
     <%}
     %>
                
            window.location.href="../../View/Ventes/ventes.jsp";
        </script>

