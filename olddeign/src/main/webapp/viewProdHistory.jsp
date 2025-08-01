
<%@page import="prod.models.Products"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Vector"%>
<%@page import="prod.models.JavaFuns"%>
<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Supply Chain Management</title>
</head>
<body>
<jsp:include page="DefaultTop2.jsp"></jsp:include>
<% try{ response.setHeader("Pragma", "No-cache");
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setDateHeader("Expires", -1);
 
%>
<div class="container-fluid">
   

       
<div class="row">
 
<div class="col-md-12"><br/>
  <center><h2>Product Transaction History</h2></center>
   <%
   List<Products> lstprod=(List<Products>)request.getAttribute("lst");
   JavaFuns jf=new JavaFuns();
   Vector v=jf.getValue("select title,prodDesc,price,unit,username,usertype,coverPhoto,userid from products where prodId="+request.getAttribute("prodId").toString().trim(), 8);
   if(lstprod.size()==0 && v.size()==0)
   {
	   %><br/><br/>
	   <div class="alert alert-info">
	   <h2 class="text-align-center">FAKE Product!!</h2></div><br/><br/>
	   <%  
   }else{
   if(lstprod.size()==0){
   %><br/><br/>
   <div class="alert alert-info">
   <h2 class="text-align-center">No Record Found!!</h2></div><br/><br/>
   <%} %>
 <c:forEach var="userdsc" items="${lst}">
		<table class="table table-bordered">
  		<tr>
		 <th>Buyer</th> <td>${userdsc.getUsername() }(${userdsc.getUtype() })</td>
		
		</tr><tr><th> Product Name</th><td>${userdsc.getProdName() }</td>
		</tr><tr><th>Price/unit</th><td>${userdsc.getPrice() }/unit</td>
		 </tr><tr><th>Seller Name</th><td>${userdsc.getSellerName() }(${userdsc.getSellertype() })</td>
		</tr><tr><th>Date</th><td>${userdsc.getDt() }</td> 
		</tr><tr> <th>Time </th><td>${userdsc.getTm() }</td> 
		  
		 </tr></table>
		</c:forEach> 
		 
		
		
  
 
<center><h2>Current Product Price Details</h2></center>
  
<% 
for(int i=0;i<v.size();i=i+8)
{%> <table class="table table-bordered">
<tr><td colspan="2">
<img src="Products/<%=v.elementAt(i+7).toString().trim() %>/<%=v.elementAt(i+6).toString().trim() %>" width="100px"/>
</td></tr>
 

	<tr><th>Product Name</th>
	<td><%=v.elementAt(i).toString().trim() %></td>
	</tr><tr><th>Product Description</th><td><%=v.elementAt(i+1).toString().trim() %></td>
	</tr><tr><th>Price/Unit</th><td><%=v.elementAt(i+2).toString().trim() %>(per unit)</td>
	</tr><tr><th>Seller Name</th><td><%=v.elementAt(i+4).toString().trim() %>(<%=v.elementAt(i+5).toString().trim() %>)</td>
	</tr>
<%}
}}
catch(Exception ex)
{
	System.out.println("err in re="+ex.getMessage());
} 
 %>  
</div>
</div>
 


</div>
</body>
</html>