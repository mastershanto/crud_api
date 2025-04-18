import 'package:crud_api_v1/components/custom_style_p1.dart';
import 'package:crud_api_v1/rest_api/rest_client.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';

class ProductGridViewScreen extends StatefulWidget {
  const ProductGridViewScreen({super.key});

  @override
  State<ProductGridViewScreen> createState() => _ProductGridViewScreenState();
}

class _ProductGridViewScreenState extends State<ProductGridViewScreen> {
  List productList = [];
  bool isLoading = true;

  @override
  initState() {
    super.initState();
    callData();
  }

  callData() async {
    isLoading = true;
    var data = await productGridViewRequest();
    setState(() {
      productList = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product List"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          screenSvgBackground(context),
          Container(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : RefreshIndicator(
                  onRefresh: () async {
                   await callData();
                  },
                  child: GridView.builder(
                      itemCount: productList.length,
                      gridDelegate: productGridViewStyle(),
                      itemBuilder: (context, index) {
                        return Card(
                          // clipBehavior: ,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,

                            children: [
                              Expanded(
                                  child: Image.network(
                                productList[index]["Img"],
                                fit: BoxFit.fill,
                              )),
                              Container(
                                padding: const EdgeInsets.fromLTRB(5, 5, 5, 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(productList[index]["ProductName"]),
                                    const SizedBox(
                                      height: 7,
                                    ),
                                    Text(
                                        "Price: ${productList[index]["UnitPrice"]} BDT"),
                                    const SizedBox(
                                      height: 7,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        OutlinedButton(
                                            onPressed: () {},
                                            child: const Icon(CupertinoIcons
                                                .ellipsis_vertical_circle,size: 18,color: colorGreenOne,)),
                                        const SizedBox(width: 4 ,),
                                        OutlinedButton(
                                            onPressed: () {},
                                            child: const Icon(CupertinoIcons
                                                .delete,size: 18,color: colorRedOne,)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                ),
          ),
        ],
      ),
    );
  }
}
