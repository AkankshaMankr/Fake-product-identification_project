package com.prod_BC2;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;
 
import api.Base64Decoder;
import api.Param;
import api.Transactions;

@RestController
public class ProdController {
	@RequestMapping(value = "/getTransactions", method = RequestMethod.POST )
	public ResponseEntity getTransactions(@RequestBody Param response) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+response.getUserid());
		System.out.println("in api cache "+response.getUserid());
		Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			 obj.getTransactions(response.getIds()); 
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			obj.setProdName(e.getMessage());
		}
		return ResponseEntity.ok(obj);
		 
	//	return Response.status(201).entity(result).build();
	}
	@RequestMapping(value = "/insertTransactions", method = RequestMethod.POST )
	public ResponseEntity insertTransactions(@RequestBody Transactions trans) {
		//List<CacheGroups> response = new ArrayList<CacheGroups>();
		System.out.println("in api cache "+trans.getUserid());
		System.out.println("in api cache "+trans.getUserid());
		//Transactions obj=new Transactions();
		try { 
			//obj.getDocs(response.getUserid()); 
			//Base64Decoder decoder=new Base64Decoder();
			// String param1=decoder.decodeBase64String(param);
			 trans.InsertTrans(); 
			 trans.setProdName("Inserted");
		}
		catch (Exception e) {
			// TODO: handle exception
			System.out.println("err in usergroupapi="+e.getMessage());
			trans.setProdName(e.getMessage());
		}
		return ResponseEntity.ok(trans);
		 
	//	return Response.status(201).entity(result).build();
	}
	 
}
