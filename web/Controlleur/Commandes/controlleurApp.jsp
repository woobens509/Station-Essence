<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.List"%>
<%@page import="DAO.StationDAO"%>
<%@page import="Model.StationModel"%>
<%@page import="DAO.CommandeDAO"%>
<%@page import="Model.CommandeModel"%>
<%
    String nom=(String)session.getAttribute("nom");
    if(nom==null)
        response.sendRedirect("/ProjetWeb");
%>
<%!
    String id;
    double cQteG=0;
    double cQteD=0;
    double qteG=0;
    double qteD=0;
    
    CommandeModel cModel=new CommandeModel();
    CommandeDAO cDao=new CommandeDAO();
    StationModel sModel=new StationModel();
    StationDAO sDao=new StationDAO();
    DecimalFormat df=new DecimalFormat("#.##");
    
%>
<%
         //Modifier Etat Commande a "P"
        id=request.getParameter("app");
        cModel.setEtat("P");
        cModel.setId(id);
        cDao.modifier(cModel);
 
        //Modifier les autres commandes de "N" a "NA"
         cDao=new CommandeDAO();
          request.setAttribute("commandeD", cDao.afficher());
            
            
            List<CommandeModel> list =(List<CommandeModel>)request.getAttribute("commandeD");
            if(list!=null){
                if(list.size()>0){
                    for(int i=0;i<list.size();i++){ 
                        if(list.get(i).getId().equalsIgnoreCase(id)){
                            cQteG=list.get(i).getQteG();
                            cQteD=list.get(i).getQteD();
                        }
                        if(list.get(i).getEtat().equalsIgnoreCase("N")){
                            cModel=new CommandeModel();
                            cModel.setEtat("NA");
                            cModel.setId(list.get(i).getId());
                            cDao.modifier(cModel);
                        }
                    }
                }
            }
           
         // Ajout Dans Les Stations
         sDao=new StationDAO();
          request.setAttribute("stationDa", sDao.afficher());
         List<StationModel> liste =(List<StationModel>)request.getAttribute("stationDa");
            if(liste!=null){
                if(liste.size()>0){
                    for(int i=0;i<liste.size();i++){ 
                        if(liste.get(i).getCptG()>liste.get(i).getQteG() || (liste.get(i).getCptD()>liste.get(i).getQteD())){
                            if(this.cQteG>0 && this.cQteD>0){
                                this.qteG=liste.get(i).getCptG()-liste.get(i).getQteG();
                                this.qteD=liste.get(i).getCptD()-liste.get(i).getQteD();
                                
                               String t1=df.format(this.qteG);
                                String t2=df.format(this.qteD);

                                this.qteG=Double.parseDouble(t1);
                                this.qteD=Double.parseDouble(t2);
                                
                                sModel=new StationModel();
                                sModel.setQteG(qteG);
                                sModel.setID(liste.get(i).getID());
                                sDao.ajouterG(sModel);
                                sModel=new StationModel();
                                sModel.setQteD(qteD);
                                sModel.setID(liste.get(i).getID());
                                sDao.ajouterD(sModel);
                                sModel=new StationModel();
                                sModel.setpUtG(0);
                                sModel.setNom(liste.get(i).getNom());
                                sDao.modifierUtG(sModel);
                                 sModel=new StationModel();
                                sModel.setpUtD(0);
                                sModel.setNom(liste.get(i).getNom());
                                sDao.modifierUtD(sModel);
                                this.qteG=0;
                                this.qteD=0;
                            }
                            else if(this.cQteG>0){
                                sModel=new StationModel();
                                this.qteG=liste.get(i).getCptG()-liste.get(i).getQteG();
                                String t1=df.format(this.qteG);
                                this.qteG=Double.parseDouble(t1);
                                sModel.setQteG(this.qteG);
                                sModel.setID(liste.get(i).getID());
                                sDao.ajouterG(sModel);
                                sModel=new StationModel();
                                sModel.setpUtG(0);
                                sModel.setNom(liste.get(i).getNom());
                                sDao.modifierUtG(sModel);
                            }
                            else if(this.cQteD>0){
                                sModel=new StationModel();
                               this.qteD=liste.get(i).getCptD()-liste.get(i).getQteD();
                               String t2=df.format(this.qteD);
                                this.qteD=Double.parseDouble(t2);
                                sModel.setQteD(qteD);
                                sModel.setID(liste.get(i).getID());
                                sDao.ajouterD(sModel);
                                sModel=new StationModel();
                                sModel.setpUtD(0);
                                sModel.setNom(liste.get(i).getNom());
                                sDao.modifierUtD(sModel); 
                            }
                        }
                    }
                }
            }
            //response.sendRedirect("commandes.jsp");
          response.sendRedirect("../../View/Commandes/commandes.jsp");
%>