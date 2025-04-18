//Todo: 1(MediaQuery,
import 'package:crud_api_v1/components/custom_components_p1.dart';
import 'package:crud_api_v1/components/custom_style_p1.dart';
import 'package:flutter/material.dart';

import '../rest_api/rest_client.dart';

class ProductCreateScreen extends StatefulWidget {
  const ProductCreateScreen({super.key});

  @override
  State<ProductCreateScreen> createState() => _ProductCreateScreenState();
}

class _ProductCreateScreenState extends State<ProductCreateScreen> {
  Map<String, String> formValues = {
    "Img": "",
    "ProductCode": "",
    "ProductName": "",
    "Qty": "",
    "TotalPrice": "",
    "UnitPrice": "",
    "Description": ""
  };
  bool loading = false;

  inputOnChange(key, valueOnChange) {
    setState(() {
      formValues.update(key, (value) => valueOnChange);
    });
  }

  formOnSubmit() async {
    if (formValues["ProductName"]!.isEmpty) {
      errorToast("Product name required...!");
    } else if (formValues["ProductCode"]!.isEmpty) {
      errorToast("Product code required...!");
    } else if (formValues["Img"]!.isEmpty) {
      errorToast("Image link required...!");
    } else if (formValues["Qty"]!.isEmpty) {
      errorToast("Product quantity required...!");
    } else if (formValues["UnitPrice"]!.isEmpty) {
      errorToast("Unit Price required...!");
    } else if (formValues["TotalPrice"]!.isEmpty) {
      errorToast("Total price required...!");
    } else {
      //on restAPI
      setState(() {
        loading = true;
      });
      await productCreateRequest(formValues);
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Product Create Page",
          style: appBarTitleMedium(context),
        ),
        backgroundColor: Colors.green,
      ),
      body: Stack(children: [
        Container(
          padding: const EdgeInsets.all(2.0),
          child: loading
              ? (const Center(
                  child: CircularProgressIndicator(),
                ))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextFormField(
                        onChanged: (content) {
                          inputOnChange("ProductName", content);
                        },
                        decoration: textFormFieldGeneralStyle(
                            labelText: "Product Name",
                            enableBorderColor: Colors.grey),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        onChanged: (content) {
                          inputOnChange("ProductCode", content);
                        },
                        decoration: textFormFieldGeneralStyle(
                            labelText: "Product Code",
                            enableBorderColor: Colors.grey),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        onChanged: (content) {
                          inputOnChange("Img", content);
                        },
                        decoration: textFormFieldGeneralStyle(
                            labelText: "Product Image",
                            enableBorderColor: Colors.grey),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      dropdownButtonStyleOne(
                        child: DropdownButton(
                          value: formValues["Qty"],
                          items: const [
                            DropdownMenuItem(
                              value: "",
                              child: Text("Select Qty"),
                            ),
                            DropdownMenuItem(
                              value: "1 pcs",
                              child: Text("1 Pcs"),
                            ),
                            DropdownMenuItem(
                              value: "2 pcs",
                              child: Text("2 Pcs"),
                            ),
                            DropdownMenuItem(
                              value: "3 pcs",
                              child: Text("3 Pcs"),
                            ),
                            DropdownMenuItem(
                              value: "4 pcs",
                              child: Text("4 Pcs"),
                            ),
                          ],
                          onChanged: (content) {
                            inputOnChange("Qty", content);
                          },
                          underline: Container(),
                          isExpanded: true,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),

                      TextFormField(
                        onChanged: (content) {
                          inputOnChange("UnitPrice", content);
                        },
                        decoration: textFormFieldGeneralStyle(
                            labelText: "Unit Price",
                            enableBorderColor: Colors.grey),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        onChanged: (content) {
                          inputOnChange("TotalPrice", content);
                        },
                        decoration: textFormFieldGeneralStyle(
                            labelText: "Total Price",
                            enableBorderColor: Colors.grey),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      // TextFormField(
                      //   maxLines: 2,
                      //   onChanged: (content) {
                      //     inputOnChange("Description", content);
                      //   },
                      //   decoration: textFormFieldGeneralStyle(
                      //       labelText: "Description", enableBorderColor: Colors.grey),
                      // ),
                      // const SizedBox(
                      //   height: 20,
                      // ),

                      ElevatedButton(
                          onPressed: () {
                            formOnSubmit();
                          },
                          style: elevatedButtonCommonStyle(),
                          child: Container(
                              alignment: Alignment.center,
                              width: double.infinity,
                              child: buttonChildStyleOne("Submit",
                                  textSize: 30, buttonHeight: 45)))
                    ],
                  ),
                ),
        ),
      ]),
    );
  }
}
