import 'constants.dart';
import 'custom_font.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

customDialog(BuildContext context, {required title, required content}) {
  AlertDialog alertDialog = AlertDialog(
    title: Text(title),
    content: Text(content),
    actions: <Widget>[
      ElevatedButton(
        child: Text('Okay'),
        style: ElevatedButton.styleFrom(
          backgroundColor: FB_DARK_PRIMARY, foregroundColor: Colors.white,
        ),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alertDialog;
    },
  );
}

customOptionDialog(BuildContext context,
    {required title, required content, required Function onYes}) {
  AlertDialog alertDialog = AlertDialog(
    title: CustomFont(
      text: title,
      fontSize: 30,
    ),
    content: Container(
      child: Text(content),
    ),
    actions: <Widget>[
      OutlinedButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: const CustomFont(text: 'No', fontSize: 14),
      ),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: FB_DARK_PRIMARY, foregroundColor: Colors.white),
        onPressed: () {
          Navigator.of(context).pop();
          onYes();
        },
        child: const CustomFont(
          text: 'Yes',
          fontSize: 14,
          color: FB_TEXT_COLOR_WHITE,
        ),
      ),
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alertDialog;
    },
  );
}

customShowImageDialog(BuildContext context, {required imageUrl}) {
  AlertDialog alertDialog = AlertDialog(
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox(width: 24),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Icon(Icons.close, size: 24),
        ),
      ],
    ),
    contentPadding: EdgeInsets.zero,
    content: SizedBox(
      height: 380,
      width: 350,
      child: Center(
        child: imageUrl.startsWith('http')
            ? CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                progressIndicatorBuilder: (context, url, downloadProgress) =>
                    CircularProgressIndicator(
                  color: FB_DARK_PRIMARY,
                  value: downloadProgress.progress,
                ),
                errorWidget: (context, url, error) => const Icon(
                  Icons.error,
                  size: 100,
                ),
              )
            : Image.asset(imageUrl, fit: BoxFit.cover),
      ),
    ),
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alertDialog;
    },
  );
}
