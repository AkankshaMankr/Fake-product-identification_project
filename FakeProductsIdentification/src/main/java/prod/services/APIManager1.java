package prod.services;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.client.RestTemplate;

import com.sun.jersey.api.client.Client;
import com.sun.jersey.api.client.ClientResponse;
import com.sun.jersey.api.client.WebResource;

import prod.models.Transactions;
 
 

public class APIManager1 {
	public String insertTrans( Transactions input) {
 
		try {

			Client client = Client.create();
			System.out.println("in api");
		  

			RestTemplate restTemplate=new RestTemplate();
			input= restTemplate.postForObject(
					  "http://localhost:8081/insertTransactions",
					  input,
					  Transactions.class);
		 	//if (response.getStatus() != 201) {
			//	throw new RuntimeException("Failed : HTTP error code : "
			//	     + response.getStatus());
			//}

			System.out.println("Output from Server .... \n");
			 // output = response.getEntity(String.class);
			System.out.println(input.getProdName());
		 

		  } catch (Exception e) {
			  System.out.println("err="+e.getMessage());
			e.printStackTrace();

		  }
		return input.getTransids();
		}
	public Transactions getTransactions( Param input) {

		Transactions output=new Transactions();
		try {

			Client client = Client.create();
			System.out.println("in api");
		  

			RestTemplate restTemplate=new RestTemplate();
			output= restTemplate.postForObject(
					  "http://localhost:8081/getTransactions",
					  input,
					  Transactions.class);
		 	//if (response.getStatus() != 201) {
			//	throw new RuntimeException("Failed : HTTP error code : "
			//	     + response.getStatus());
			//}

			System.out.println("Output from Server .... \n");
			 // output = response.getEntity(String.class);
			System.out.println(output);
		 

		  } catch (Exception e) {
			  System.out.println("err="+e.getMessage());
			e.printStackTrace();

		  }
		return output;

		}
}
