//todo: 1. class DataTimeFormats
//todo: 2. class AlertMessages
//todo: 3. class BottomSheets


import 'package:crud_api_v1/components/custom_style_p1.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

//Photos Resource
final myPhotoGalleryOne = [
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIBvc6GVZc4rxXOl0l0pG5fsF42RL80VbSkQ&usqp=CAU",
    "title": "Photo 1"
  },
  {
    "img": "https://cdn.pixabay.com/photo/2014/11/30/14/11/cat-551554_1280.jpg",
    "title": "Photo 2"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7oHSo7LlQ86aP3ohc2QRzhqoUI-Krb_Qm7g&usqp=CAU",
    "title": "Photo 3"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0QXvUxsQuJMmCZLvQ6BfiQYnJouBLCiR27Q&usqp=CAU",
    "title": "Photo 4"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHQ4KlPQKj6Ie5OlJYg-sLRDMSU9Taed1Tyw&usqp=CAU",
    "title": "Photo 5"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIBvc6GVZc4rxXOl0l0pG5fsF42RL80VbSkQ&usqp=CAU",
    "title": "Photo 1"
  },
  {
    "img": "https://cdn.pixabay.com/photo/2014/11/30/14/11/cat-551554_1280.jpg",
    "title": "Photo 2"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7oHSo7LlQ86aP3ohc2QRzhqoUI-Krb_Qm7g&usqp=CAU",
    "title": "Photo 3"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0QXvUxsQuJMmCZLvQ6BfiQYnJouBLCiR27Q&usqp=CAU",
    "title": "Photo 4"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHQ4KlPQKj6Ie5OlJYg-sLRDMSU9Taed1Tyw&usqp=CAU",
    "title": "Photo 5"
  },
  {
    "img":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIBvc6GVZc4rxXOl0l0pG5fsF42RL80VbSkQ&usqp=CAU",
    "title": "Photo 1"
  },
  {
    "img": "https://cdn.pixabay.com/photo/2014/11/30/14/11/cat-551554_1280.jpg",
    "title": "Photo 2"
  },
];

class ResponsiveComponents {
  /*String? imageAddress;
   ResponsiveComponents({this.imageAddress});*/
  Stack responsiveImageCardOne({imageAddressForMethod}) {
    return Stack(
      children: [
        const SizedBox(
          width: double.infinity,
          height: double.infinity,
        ),
        Align(
          alignment: Alignment.center,
          child: AspectRatio(
            aspectRatio: 1,
            child: ClipOval(
              child: Image.network(
                  imageAddressForMethod ??
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIhpHeXG9LCTRx-aYykeNSaPGTZAaspCCjtxThxc96XQ&s",
                  fit: BoxFit.fill),
            ),
          ),
        ),
      ],
    );
  }

  dynamic responsiveImageGrid() {
    return Center(
      child: AspectRatio(
        aspectRatio: 16 / 16,
        child: GridView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: myPhotoGalleryOne.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            itemBuilder: (context, index) {
              return Card(
                elevation: 20,
                child: Image.network("${myPhotoGalleryOne[index]["img"]}"),
              );
            }),
      ),
    );
  }

  dynamic responsiveImageCardTwo() {
    return Card(
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(children: [
          const Card(
            elevation: 20,
          ),
          Align(
            alignment: Alignment.center,
            child: Card(
              elevation: 10,
              child: Image.network(
                "$myPhotoGalleryOne",
                width: 150,
                height: 150,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class DateTimeFormats {
  formattedDateTimeStyleOne(dateTimeFormation, context) {
    return DateFormat("dd-MM-yyyy, hh:mma").format(dateTimeFormation.dateTime);
  }

  formattedDateTimeStyleTwo(dateTimeFormation, context) {
    return DateFormat("dd-MM-yyyy, hh:mm:ssa")
        .format(dateTimeFormation.dateTime);
  }

  formattedDateTimeStyleThree(dateTimeFormation, context) {
    return DateFormat("dd/MM/yyyy (hh:mm:ssa)").format(DateTime.now());
  }
}

//Alert Message for all kinds

class AlertMessages {
  mySnackBarOne(message, context) {
    return ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  showDialogOne(context) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Congratulations!"),
            content: const Text("You've bought 5 Product"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Ok"),
              ),
            ],
          );
        });
  }

  myAlertDialogOne(context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Expanded(
            child: AlertDialog(
              title: const Text("Alert___!"),
              content: const Text("Do you want to delete?"),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      mySnackBarOne("The book has been deleted...", context);
                    },
                    child: const Text("Yes")),
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text("No")),
              ],
            ),
          );
        });
  }
}

void errorToast(msg) {
  Fluttertoast.showToast(
    msg: msg,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 1,
    backgroundColor: Colors.red,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

void successToast(msg){
  Fluttertoast.showToast(msg:msg,
  toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 1,
    backgroundColor: Colors.green,
    textColor: colorWhiteOne,
    fontSize: 16.0,
  );
}
