import 'dart:convert';
import 'package:crud_api_v1/components/custom_components_p1.dart';
import 'package:http/http.dart' as http;


Future<List> productGridViewRequest() async {
  var readProductUrl=Uri.parse("https://crud.teamrabbil.com/api/v1/ReadProduct");
  var postHeader={"content-type":"application/json"};
  var response=await http.get(readProductUrl,headers: postHeader);

  var resultCode=response.statusCode;
  var resultBody=json.decode(response.body);

  if(resultCode==200 && resultBody["status"]=="success"){
    successToast("Request success!");
    return resultBody["data"];
  }else{
    errorToast("Request failed! Try again.");
    return [];
  }
}

Future <bool> productCreateRequest(formValues) async {
  var createProductUrl=Uri.parse("https://crud.teamrabbil.com/api/v1/CreateProduct");
  var postBody=json.encode(formValues);
  var postHeader={"content-type":"application/json"};
  var response=await http.post(createProductUrl,headers: postHeader,body: postBody);

  var resultCode=response.statusCode;
  var resultBody=json.decode(response.body);

  if(resultCode==200 && resultBody["status"]=="success"){
   successToast("Request  Success");
   return true;
  }else {
    errorToast("Request failed! Try again.");
    return false;
  }
}

Future<bool> productDeleteRequest(id) async{
  var deleteUrl=Uri.parse("https://crud.teamrabbil.com/api/v1/DeleteProduct/$id");
  var postHeader={"content-type":"application/json"};
  var response=await http.get(deleteUrl,headers: postHeader,);


}