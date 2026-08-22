<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.Date"%>
<%@page import="java.time.LocalDate"%>
<%@page import="DAO.CommandeDAO"%>
<%@page import="Model.CommandeModel"%>
<%@page import="java.util.List"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.StationModel"%>
<%!
    StationModel station=new StationModel();
    StationDAO statD=new StationDAO();
    CommandeModel commande=new CommandeModel();
    CommandeDAO comD=new CommandeDAO();
    LocalDate date=null;
    double cQteG=0;
    double cQteD=0;
    DecimalFormat df=new DecimalFormat("#.##");
%>
<%
    String nom1=(String)session.getAttribute("nom");
    if(nom1==null)
        response.sendRedirect("/ProjetWeb");
%>
<%
    //Modifier les autres commandes de "N" a "NA"
         comD=new CommandeDAO();
          request.setAttribute("commandeD", comD.afficher());
            
            
            List<CommandeModel> liste =(List<CommandeModel>)request.getAttribute("commandeD");
            if(liste!=null){
                if(liste.size()>0){
                    for(int i=0;i<liste.size();i++){ 
                        
                        if(liste.get(i).getEtat().equalsIgnoreCase("N")){
                            commande=new CommandeModel();
                            commande.setEtat("NA");
                            commande.setId(liste.get(i).getId());
                            comD.modifier(commande);
                        }
                    }
                }
            }
           
             statD=new StationDAO();
            request.setAttribute("stationD", statD.afficher());
            double sumG=0;
            double sumD=0;
            
            List<StationModel> list =(List<StationModel>)request.getAttribute("stationD");
            if(list!=null){
                if(list.size()>0){
                    for(int i=0;i<list.size();i++){ 
                        sumG+=(list.get(i).getCptG()-list.get(i).getQteG());
                        sumD+=(list.get(i).getCptD()-list.get(i).getQteD());
                    }
                    
               
                }
            }
            
        String[] nom=request.getParameterValues("nom");
        if(nom.length==1){
            if(nom[0].equalsIgnoreCase("Gasoline")){
                cQteG=0;
                cQteG=1.10*sumG;
            }
            else if(nom[0].equalsIgnoreCase("Diesel")){
                cQteD=0;
                cQteD=1.25*sumD;
            }   
        }
        else{
                cQteG=0;
                cQteD=0;
                cQteG=1.10*sumG;
                cQteD=1.25*sumD;
        }

       String t1=df.format(this.cQteG);
       String t2=df.format(this.cQteD);
       
       this.cQteG=Double.parseDouble(t1);
       this.cQteD=Double.parseDouble(t2);
         
        commande.setQteG(this.cQteG);
        commande.setQteD(this.cQteD);
        date= LocalDate.now();
        commande.setDateC(date);
        commande.setEtat("N");
        if(cQteG>0 || cQteD>0 ){
            comD.enregistrer(commande);
        }
        else{%>
            <script>
                alert("Il y'a pas quantité manquante !");
                 
            </script>
        <%}
            
        cQteG=0;
         cQteD=0;%>
         <script>
            window.location.href="../../View/Commandes/commandes.jsp";
         </script>
        
