package com.fake.products;

import java.io.File;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Vector;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import prod.models.Cart;
import prod.models.JavaFuns;
import prod.models.Login;
import prod.models.MyOrders;
import prod.models.Orders;
import prod.models.Pass;
import prod.models.Products;
import prod.models.PurchasedProducts;
import prod.models.Transactions;
import prod.models.Transactions1;
import prod.models.UserReg;
import prod.services.APIManager1;
import prod.services.GenerateQRCode;
import prod.services.IPAddress;
import prod.services.Mail;
import prod.services.Param;
import prod.services.RandomString;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class FakeProductsController {
	@RequestMapping("/admin")
	public String admin()
	{
		return "admin.jsp";
	}
	
	@RequestMapping("/home")
	public String home()
	{
		return "index.jsp";
	}
	@RequestMapping("/forgot")
	public String forgot()
	{
		return "Forgot.jsp";
	}
	@RequestMapping("/ChangePass")
	public String ChangePass()
	{
		return "ChangePass.jsp";
	}
	@RequestMapping("/passRecoveryOTPAuth")
	public ModelAndView passRecoveryOTPAuth(UserReg user)
	{
		ModelAndView mv=new ModelAndView();
		try {
			if(user.getSentOTP().equals(user.getOtp()))
			{
				String pass=RandomString.getAlphaNumericString(8);
				user.setPass(pass);
				if(user.updatePass())
				{
					
				}
				
				
			    mv.setViewName("Success.jsp?type=passEmail");
			    
			    Mail mail=new Mail();
			    String msg="Dear "+user.getName()+" \n Your password has been reset to "+pass;
			    System.out.println("pass="+pass);
			    try
			    {
			    	if(mail.sendMail(msg,user.getEmail(), "New password"))
			    	{
			    		
			    	}
			    }
			    catch (Exception e) {
					// TODO: handle exception
				}
			}
			else
			{
				mv.setViewName("Failure.jsp?type=passEmail");
			}
			
		}
		catch (Exception e) {
			// TODO: handle exception
		}
		
	    return mv;
	}
	@RequestMapping("/passRecovery")
	public ModelAndView passRecovery(UserReg user)
	{
		ModelAndView mv=new ModelAndView();
		try {
			if(user.useridAuth())
			{
				String otp=RandomString.getAlphaNumericString(4);
				
			    mv.setViewName("ForgotOTP.jsp");
			    mv.addObject("userid",user.getUserid());
			    mv.addObject("otp",otp);
			    mv.addObject("email",user.getEmail());
			    Mail mail=new Mail();
			    String msg="Dear "+user.getName()+" \n Your one time password is "+otp;
			    System.out.println("otp="+otp);
			    try
			    {
			    	if(mail.sendMail(msg,user.getEmail(), "One Time Password"))
			    	{
			    		
			    	}
			    }
			    catch (Exception e) {
					// TODO: handle exception
				}
			}
			else
			{
				mv.setViewName("Failure.jsp?type=Auth");
			}
			
		}
		catch (Exception e) {
			// TODO: handle exception
		}
		
	    return mv;
	}
	 
	@RequestMapping("/ChangePassService")
	public String ChangePassService(Pass eobj,HttpSession ses)
	{ 
		 try
		 { 
			 JavaFuns jf=new JavaFuns();
			 Vector v=jf.getValue("select userid from users where userid='"+ses.getAttribute("userid").toString().trim()+"' and pass='"+eobj.getCurrentpass()+"'", 1);
			 if(v.size()>0)
			 {
			 eobj.setUserid(ses.getAttribute("userid").toString().trim());
			 if(eobj.changePassword())
			 { 
				 return "Success.jsp?type=ChangePass";
			 }
			 else
			 { 
				 return "Failure.jsp?type=ChangePass";
			 }
			 }
			 else
			 {
				 return "Failure.jsp?type=ChangePass";
			 }
		 }
		 catch (Exception e) {
			// TODO: handle exception
			 System.out.println("err="+e.getMessage());
			 return("Failure.jsp?type=Auth");
		}
		 
	}
	@RequestMapping("/supplier")
	public String distributor()
	{
		return "supplier.jsp";
	}
	@RequestMapping("/manufacturer")
	public String processor()
	{
		return "manufacturer.jsp";
	}
	@RequestMapping("/customer")
	public String customer()
	{
		return "customer.jsp";
	}
	@RequestMapping("/registration")
	public String registration()
	{
		return "Registration.jsp";
	}
	@RequestMapping("/Cities")
	public String cities()
	{
		return "Cities.jsp";
	}
	@RequestMapping("/ProcessOrder")
	public String ProcessOrder(HttpServletRequest request,HttpSession ses)
	{
    	 
    	try {
    	  JavaFuns jf=new JavaFuns();
    	  if(jf.execute("update orders set orderstatus='processed' where orderno="+request.getParameter("orderNo").trim()))
    	  {
    		  
    	  }
    	  
    	}
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return "Success.jsp?type=OrderProcess";
	}
	@RequestMapping("/PaidOrder")
	public String PaidOrder(Orders ord,HttpServletRequest request,HttpSession ses)
	{
    	 
    	try {
    	  JavaFuns jf=new JavaFuns();
    	 
    		  
    		  Transactions obj=new Transactions();
    		  obj.setUserid(request.getParameter("userid").trim());
    		  obj.setSellerUserid(ord.getSellerUserid());
    		  obj.setSellerName(ord.getSellerUsernm());
    		  //CallMinnerAPI miner=new CallMinnerAPI();
    		  APIManager1 miner=new  APIManager1();
    		  Vector v=jf.getValue("select productid,productname,quantity,price,date,userid from orderedprods where orderno="+ord.getOrderno() , 6);
    		  String transids="";
    		  for(int i=0;i<v.size();i=i+6)
    		  {
    			 obj.setProdId(Integer.parseInt(v.elementAt(i).toString().trim()));
    			 obj.setProdName(v.elementAt(i+1).toString().trim());
    			 obj.setPrice(Double.parseDouble(v.elementAt(i+3).toString().trim()));
    			 obj.setDt(v.elementAt(i+4).toString().trim());
    			 obj.setUserid(v.elementAt(i+5).toString().trim());
    			  String result=miner.insertTrans(obj);
    			  PurchasedProducts purchase=new PurchasedProducts();
        		  purchase.setProdId(obj.getProdId());
        		  purchase.setUserid(obj.getUserid());
        		  Vector v1=jf.getValue("select transId from products where prodId="+obj.getProdId(), 1);
        		  System.out.println("trans="+v1.elementAt(0).toString().trim());
        		  purchase.setTransid(v1.elementAt(0).toString().trim()+","+result);
        		  purchase.setProdName(obj.getProdName());
        		  if(purchase.registration())
        		  {
        			  
        		  }
    			  System.out.println("result="+result);
    			  
    		  }
    		  System.out.println("transids="+transids);
    		  
    		  if(jf.execute("update orders set orderstatus='paid', paymentsts='paid' where orderno="+request.getParameter("orderno").trim()))
        	  {   
        	  }
    	  
    	}
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return "Success.jsp?type=OrderProcess";
	}
	@RequestMapping("/MyOrders")
	public ModelAndView MyOrders(HttpServletRequest request,HttpSession ses)
	{
    	ModelAndView mv=new ModelAndView();
    	
    	try {
    	 MyOrders order=new MyOrders();
    	 order.setUserid(ses.getAttribute("userid").toString().trim());
    	 order.getMyOrders("all");
    	 List<MyOrders> lstorder=new ArrayList<MyOrders>();
    	 lstorder=order.getLstorders();
    	 mv.setViewName("orders.jsp");
    	 mv.addObject("lst",lstorder);
    	}
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return mv;
	}
	@RequestMapping("/viewOrderDetails")
	public ModelAndView viewOrderDetails(HttpServletRequest request,HttpSession ses)
	{
    	ModelAndView mv=new ModelAndView();
    	
    	try {
    	  Orders order=new  Orders();
    	  order.getOrderDetails(Integer.parseInt(request.getParameter("orderNo").trim()));
    	 List<Orders> lstorder=new ArrayList<Orders>();
    	 lstorder=order.getLstorders();
    	 mv.setViewName("OrderDetails.jsp");
    	 mv.addObject("lst",lstorder);
    	}
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return mv;
	}
	@RequestMapping("/PendingOrders")
	public ModelAndView PendingOrders(HttpServletRequest request,HttpSession ses)
	{
    	ModelAndView mv=new ModelAndView();
    	
    	try {
    	  MyOrders order=new  MyOrders();
    	  order.getPendingOrders(ses.getAttribute("userid").toString().trim());
    	 List<MyOrders> lstorder=new ArrayList<MyOrders>();
    	 lstorder=order.getLstorders();
    	 mv.setViewName("PendingOrders.jsp");
    	 mv.addObject("lst",lstorder);
    	}
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return mv;
	}
	@RequestMapping("/ProcessedOrders")
	public ModelAndView ProcessedOrders(HttpServletRequest request,HttpSession ses)
	{
    	ModelAndView mv=new ModelAndView();
    	
    	try {
    	  MyOrders order=new  MyOrders();
    	  order.getProcessedOrders(ses.getAttribute("userid").toString().trim());
    	 List<MyOrders> lstorder=new ArrayList<MyOrders>();
    	 lstorder=order.getLstorders();
    	 mv.setViewName("ProcessedOrders.jsp");
    	 mv.addObject("lst",lstorder);
    	}
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return mv;
	}
	@RequestMapping("/PaidOrders")
	public ModelAndView PaidOrders(HttpServletRequest request,HttpSession ses)
	{
    	ModelAndView mv=new ModelAndView();
    	
    	try {
    	  MyOrders order=new  MyOrders();
    	  order.getPaidOrders(ses.getAttribute("userid").toString().trim());
    	 List<MyOrders> lstorder=new ArrayList<MyOrders>();
    	 lstorder=order.getLstorders();
    	 mv.setViewName("PaidOrders.jsp");
    	 mv.addObject("lst",lstorder);
    	}
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return mv;
	}
	@RequestMapping("/UploadProduct")
	public ModelAndView UploadProduct(HttpServletRequest request)
	{
		ModelAndView mv=new ModelAndView();
		String transid=request.getParameter("transid").trim();
		mv.setViewName("UploadProduct.jsp");
		mv.addObject("transid",transid.trim());
		return mv;
	}
	@RequestMapping("viewSuppliers")
	public ModelAndView viewDistributors(HttpSession ses)
	{
		
		List<UserReg> lst = new ArrayList<UserReg>();
		UserReg obj=new UserReg();
		obj.setUtype("supplier");
		 obj.getUsers();
		 lst=obj.getLstuser();

		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewDistributors.jsp");
		mv.addObject("lst", lst); 
		return mv;
		 
	}
	@RequestMapping("viewSuppliers1")
	public ModelAndView viewDistributors1(HttpSession ses)
	{
		
		List<UserReg> lst = new ArrayList<UserReg>();
		UserReg obj=new UserReg();
		obj.setUtype("supplier");
		 obj.getUsers();
		 lst=obj.getLstuser();

		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewSuppliers1.jsp");
		mv.addObject("lst", lst); 
		return mv;
		 
	}
	@RequestMapping("viewManufacturers")
	public ModelAndView viewProcessor(HttpSession ses)
	{
		
		List<UserReg> lst = new ArrayList<UserReg>();
		UserReg obj=new UserReg();
		obj.setUtype("manufacturer");
		 obj.getUsers();
		 lst=obj.getLstuser();

		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewProcessors.jsp");
		mv.addObject("lst", lst); 
		return mv;
		 
	}
	@RequestMapping("viewManufacturers1")
	public ModelAndView viewManufacturers1(HttpSession ses)
	{
		
		List<UserReg> lst = new ArrayList<UserReg>();
		UserReg obj=new UserReg();
		obj.setUtype("manufacturer");
		 obj.getUsers();
		 lst=obj.getLstuser();

		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewManufacturer1.jsp");
		mv.addObject("lst", lst); 
		return mv;
		 
	}
	@RequestMapping("/viewCustomers")
	public ModelAndView viewCustomer(HttpSession ses)
	{
		
		List<UserReg> lst = new ArrayList<UserReg>();
		UserReg obj=new UserReg();
		obj.setUtype("customer");
		 obj.getUsers();
		 lst=obj.getLstuser();

		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewCust.jsp");
		mv.addObject("lst", lst); 
		return mv;
		 
	}
	@RequestMapping("/ChangeQuantity")
	public ModelAndView ChangeQuantity(HttpSession ses,Products obj)
	{
		
		List<Products> lst = new ArrayList<Products>();
		obj.updateQuan(); 
		 
		ModelAndView mv = new ModelAndView();

		mv.setViewName("Success.jsp?type=ProdUpdate");
		 
		return mv;
		 
	}
	@RequestMapping("/ChangePrice")
	public ModelAndView ChangePrice(HttpSession ses,Products obj)
	{
		
		List<Products> lst = new ArrayList<Products>();
		obj.updatePrice(); 
		 
		ModelAndView mv = new ModelAndView();

		mv.setViewName("Success.jsp?type=ProdUpdate");
		 
		return mv;
		 
	}
	@RequestMapping("/viewProducts")
	public ModelAndView viewFarmerProducts(HttpSession ses)
	{
		
		List<Products> lst = new ArrayList<Products>();
		Products obj=new Products();
		obj.setUserid(ses.getAttribute("userid").toString().trim());
		 obj.getProducts();
		 lst=obj.getLstprod();

		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewProd.jsp");
		mv.addObject("lst", lst); 
		return mv;
		 
	}
	@RequestMapping("/ShowCart")
	public ModelAndView ShowCart(Cart cart,HttpSession ses)
	{
		ModelAndView mv=new ModelAndView(); 
		cart.setUserid(ses.getAttribute("userid").toString().trim());
		 cart.getCartDetails();
			List<Cart> lstcart=cart.getLstcart();
			mv.addObject("lst",lstcart);
			mv.setViewName("Cart.jsp");
		 
	//mv.addObject("branch",request.getParameter("branch").toString().trim());
			return mv;
		 
	}
	@RequestMapping("/AddToCart")
	public ModelAndView addToCart(Cart cart,HttpSession ses,HttpServletRequest request)
	{
		ModelAndView mv=new ModelAndView(); 
		cart.setUserid(ses.getAttribute("userid").toString().trim());
		
		if(!cart.checkProductInCartORNOT(cart.getProdId(), ses.getAttribute("userid").toString().trim()))
		{
			if(cart.addToCart())
			{
				// JavaFuns jf=new JavaFuns();
		    	 // if(jf.execute("update products set searchCount=searchCount+1 where id="+cart.getProdId()))
		    	//  {
		    		  
		    	//  }
				
			}	
			List<Products> lst = new ArrayList<Products>();
			Products obj=new Products();
			obj.setUserid(request.getParameter("userid1").toString().trim());
			 obj.getProducts();
			 lst=obj.getLstprod();

		 
			mv.addObject("lst", lst);
				 System.out.println("list size="+lst.size());
				mv.addObject("stf",lst);
				mv.addObject("subcategory","NA");
				mv.addObject("category","NA");
				mv.addObject("availquan",request.getParameter("availquan").toString().trim());
				mv.setViewName(cart.getPage());
		}
		else
		{
			
			cart.getCartDetails();
			List<Cart> lstcart=cart.getLstcart();
			mv.addObject("lst",lstcart);
			mv.setViewName("Cart.jsp");
		}
	//mv.addObject("branch",request.getParameter("branch").toString().trim());
			return mv;
		 
	}
	@RequestMapping("/PlaceOrder")
	public String PlaceOrder(HttpServletRequest request,HttpSession ses)
	{
    	try {
    		JavaFuns jf=new JavaFuns();
    	 Orders order=new Orders();
    	 Vector v1=jf.getValue("select prodId,quantity from cart where userid='"+ses.getAttribute("userid").toString().trim()+"'",2);
    	 for(int i=0;i<v1.size();i=i+2)
    	 {
    		 if(jf.execute("update products set availQuantity=availQuantity-"+v1.elementAt(i+1).toString().trim()+" where prodId="+v1.elementAt(i).toString().trim()))
     	    {}
    	 }
    	 Vector v=jf.getValue("select distinct(sellerUserid),sellerUserName,sellerType  from cart where userid='"+ses.getAttribute("userid").toString().trim()+"'",3);
    	 for(int i=0;i<v.size();i=i+3)
    	 {
    		 order.setUserid(ses.getAttribute("userid").toString().trim());
    		 order.setSellerUserid(v.elementAt(i).toString().trim());
    		 order.setSellerUsernm(v.elementAt(i+1).toString().trim());
    		 order.setSellerUtype(v.elementAt(i+2).toString().trim());
    	   	 if(order.placeOrder()) {}
    	    	 
    	    	}
    	 }
    	 
    	catch (Exception e) {
    		System.out.println("err in place order="+e.getMessage());
			// TODO: handle exception
		}
    	return "Success.jsp?type=placeOrder";
	}
	
	@RequestMapping("/viewDetails")
	public ModelAndView viewDetails(HttpSession ses,HttpServletRequest request)
	{
		List<Transactions> lst = new ArrayList<Transactions>();
		List<Transactions1> lst1 = new ArrayList<Transactions1>();
		ModelAndView mv = new ModelAndView();
	  	try {
		JavaFuns jf=new JavaFuns();
		 
		Vector v=jf.getValue("select transid from products where prodId="+Integer.parseInt(request.getParameter("prodId").toString().trim()),1);
		//CallMinnerAPI api=new CallMinnerAPI();
		APIManager1 api=new APIManager1();
		Param param=new Param();
		param.setIds(v.elementAt(0).toString().trim());
		Transactions obj= api.getTransactions(param);
		Transactions1 obj1=new Transactions1();
		
		
		lst1=obj1.getTransactions(obj.getLsttrans());	
	  	}
	  	catch (Exception e) {
			// TODO: handle exception
		}
		mv.setViewName("viewProdHistory.jsp");
		mv.addObject("lst", lst1); 
		mv.addObject("prodId",Integer.parseInt(request.getParameter("prodId").toString().trim()));
		return mv;
		 
	}
	
	@RequestMapping("/GenerateQR")
	public ModelAndView GenerateQR(HttpSession ses,HttpServletRequest request)
	{
		
		List<Products> lst = new ArrayList<Products>();
		Products obj=new Products();
		obj.setUserid(request.getParameter("userid").toString().trim());
		 obj.getProducts();
		 lst=obj.getLstprod();
		 
		 String filepath=request.getServletContext().getRealPath("/")+"/Products/";
		  
		 System.out.println("path="+filepath);
		 File f=new File(filepath);
		 
		 filepath+="/"+request.getParameter("userid").toString().trim()+"/";
		
	
		 
			 int mx=Integer.parseInt(request.getParameter("prodId").toString().trim());
			 String str="http://"+IPAddress.getIP()+":8080/viewDetails?prodId="+String.valueOf(mx);
			try {
			 GenerateQRCode.QRgenerater(str, filepath+mx+"_qr.jpg");
			}
			catch (Exception e) {
				// TODO: handle exception
			}
		 
		 
		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewProd1.jsp");
		mv.addObject("lst", lst); 
		mv.addObject("userid",request.getParameter("userid").toString().trim());
		return mv;
		 
	}
	@RequestMapping("/ViewProducts1")
	public ModelAndView viewFarmerProducts1(HttpSession ses,HttpServletRequest request)
	{
		
		List<Products> lst = new ArrayList<Products>();
		Products obj=new Products();
		obj.setUserid(request.getParameter("userid").toString().trim());
		 obj.getProducts();
		 lst=obj.getLstprod();

		ModelAndView mv = new ModelAndView();

		mv.setViewName("viewProd1.jsp");
		mv.addObject("lst", lst); 
		mv.addObject("userid",request.getParameter("userid").toString().trim());
		return mv;
		 
	}
	@RequestMapping("/RemoveItem")
	public ModelAndView RemoveItem(Cart cart,HttpSession ses)
	{
		ModelAndView mv=new ModelAndView(); 
		if(cart.removeItems())
		{
			
		}
		cart.setUserid(ses.getAttribute("userid").toString().trim());
		 cart.getCartDetails();
			List<Cart> lstcart=cart.getLstcart();
			mv.addObject("lst",lstcart);
			mv.setViewName("Cart.jsp");
		 
	//mv.addObject("branch",request.getParameter("branch").toString().trim());
			return mv;
		 
	}
	@RequestMapping("/updateCart")
	public ModelAndView updateCart(HttpServletRequest request, HttpSession ses)
	{
		Cart cart=new Cart();
		int cartid=Integer.parseInt(request.getParameter("cartid").toString());
		int quant=Integer.parseInt(request.getParameter("quan").toString());
		cart.setCartid(cartid);
		cart.setQuantity(quant);
		ModelAndView mv=new ModelAndView(); 
		if(cart.updateItems())
		{
			
		}
		cart.setUserid(ses.getAttribute("userid").toString().trim());
		 cart.getCartDetails();
			List<Cart> lstcart=cart.getLstcart();
			mv.addObject("lst",lstcart);
			mv.setViewName("cartAjax.jsp");
		 System.out.println("in cart ajax");
	//mv.addObject("branch",request.getParameter("branch").toString().trim());
			return mv;
		 
	}
	@RequestMapping("RegProduct")
	public String RegProduct(Products obj,HttpServletRequest request,HttpSession ses)
	{
		boolean flag=true;
		double p=0;
		 try
		 {
			 JavaFuns jf=new JavaFuns();
			 if(ses.getAttribute("utype").equals("supplier") )
			 {
				 
				 if(obj.getPrice()>obj.getMrp())
				 {
					 flag=false;
				 }
			 }
			 if(flag)
			 {
			 MultipartFile file=obj.getFile();
		  
		 String filepath=request.getServletContext().getRealPath("/")+"/Products/";
		  
		 System.out.println("path="+filepath);
		 File f=new File(filepath);
		 f.mkdir();
		 filepath+="/"+ses.getAttribute("userid").toString().trim()+"/";
		 f=new File(filepath);
		 f.mkdir();
		  
			 obj.getId();
			 int mx=obj.getProdId();
			 String str="http://"+IPAddress.getIP()+":8080/viewDetails?prodId="+String.valueOf(mx);
			 GenerateQRCode.QRgenerater(str, filepath+mx+"_qr.jpg");
			 String fileName=mx+"."+ file.getOriginalFilename().split("\\.")[1];
			 file.transferTo(new File(filepath+"/"+fileName));
			 obj.setProdId(mx);
			 obj.setCoverphoto(fileName);
			 obj.setUserid(ses.getAttribute("userid").toString().trim());
			Date dt=new Date();
			obj.setDt(dt.getDate()+"/"+(dt.getMonth()+1)+"/"+(dt.getYear()+1900));
			obj.setTm(dt.getHours()+":"+(dt.getMinutes()));
			 
			obj.setUserType(ses.getAttribute("utype").toString().trim());
			obj.setProdType(ses.getAttribute("utype").toString().trim()+"Product");				 
			obj.setUsernm(ses.getAttribute("username").toString().trim());
			obj.setQrcode(mx+"_qr.jpg");
			System.out.println(ses.getAttribute("username").toString().trim());
			 if(obj.registration() )
			 {
				 
				 return "Success.jsp?type=RegProd";
			 }
			 else
			 { 
				 return "Failure.jsp?type=RegProd";
			 }
			 }
			 else
			 {
				 return "Failure.jsp?type=GreaterPrice&p="+p;
			 }
		 }
		 catch (Exception e) {
			// TODO: handle exception
			 System.out.println("err="+e.getMessage());
			 return("Failure.jsp?type=RegProd");
		}
	}
	@RequestMapping("RegUser")
	public String RegUser(UserReg obj)
	{
		 try
		 {
			 if(obj.registration() )
			 {
				 
				 return "Success.jsp?type=RegUser";
			 }
			 else
			 { 
				 return "Failure.jsp?type=RegUser";
			 }
		 }
		 catch (Exception e) {
			// TODO: handle exception
			 System.out.println("err="+e.getMessage());
			 return("Failure.jsp?type=RegUser");
		}
	}
	@RequestMapping("/login")
	public String login(HttpServletRequest request)
	{
		 Login obj=new Login();
		 try
		 {
			 jakarta.servlet.http.HttpSession ses=request.getSession(true);
			 
			 if(obj.chkAuthentication(request.getParameter("txtuserid").trim(), request.getParameter("txtpass").trim()))
			 {
				 ses.setAttribute("userid", obj.getUserid());
				 System.out.println("userid="+obj.getUserid());
				 System.out.println("userid="+obj.getuType());
				 System.out.println("userid="+obj.getUserName());
				 ses.setAttribute("utype", obj.getuType());
				 ses.setAttribute("email", obj.getEmail());
				 ses.setAttribute("username", obj.getUserName());
				 return obj.getuType().trim()+".jsp";
			 }
			 else
			 { 
				 return "Failure.jsp?type=Auth";
			 }
		 }
		 catch (Exception e) {
			// TODO: handle exception
			 System.out.println("err="+e.getMessage());
			 return("Failure.jsp?type=Auth");
		}
		 
	}
	@RequestMapping("/logout")
	public String logout(HttpSession session) {
        session.invalidate();
		return "Logout.jsp";
	}
}
