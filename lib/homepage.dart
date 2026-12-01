import 'package:flutter/cupertino.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:flutter/material.dart';

class Assets {
  Image ltoLogo = Image.asset(
    "resources/lto_logo.png",
    width: 80,
    height: 80
  );
}

class FontSizeGeneric {
  static const double normal = 12;
  static const double medium = 20;
  static const double header = 25;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => LoginPage();
}

class RequirementTab extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const RequirementTab({
    super.key,
    required this.icon,
    required this.title,
    required this.description
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color.fromARGB(255, 202, 213, 226)),
        color: Colors.white
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: <Widget> [
          SizedBox(
            width: 40,
            height: 40,
            child: Container(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 239, 246, 255)
              ),
              child: Icon(
                icon,
                size: 25,
                color: Color.fromARGB(255, 25, 60, 184)
              )
            )
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget> [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 20,
                children: <Widget> [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: FontSizeGeneric.normal,
                      color: Colors.black
                    )
                  ),
                  SizedBox(
                      width: 70,
                      height: 20,
                      child: Container(
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 239, 246, 255),
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: Text(
                            "Required",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: FontSizeGeneric.normal,
                              color: Colors.black
                            )
                          )
                      )
                  )
                ]
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: FontSizeGeneric.normal,
                  color: Colors.black
                )
              )
            ]
          )
        ]
      )
    );
  }
}

class CheckBoxGeneric extends StatefulWidget{
  const CheckBoxGeneric({super.key});
  @override
  State<CheckBoxGeneric> createState() => CheckBoxInstance();
}

class CheckBoxInstance extends State<CheckBoxGeneric> {
  bool? isChecked = false;
  @override
  Widget build(BuildContext build) {
    return Checkbox(
      isError: true,
      value: isChecked,
      onChanged: (bool? value) {
        setState(() {
          isChecked = value;
        });
      },
      checkColor: Colors.white,
      activeColor: Color.fromARGB(255, 20, 71, 230),
      side: BorderSide(color: Colors.black),
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (!states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return null;
      })
    );
  }
}

class RenewTab extends StatelessWidget {
  const RenewTab({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        spacing: 20,
        children: <Widget> [
          Text(
              "YOUR MOBILE WORKSPACE",
              style: TextStyle(
                  color: Color.fromARGB(255, 20, 71, 230),
                  fontSize: FontSizeGeneric.normal,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2
              )
          ),
          Text(
              "Driver's License Renewal",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: FontSizeGeneric.header,
                  fontWeight: FontWeight.bold
              )
          ),
          Text(
              "A simple journey, one step at a time.",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: FontSizeGeneric.normal
              )
          ),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Color.fromARGB(255, 202, 213, 226)),
              color: Colors.white
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 20,
              children: <Widget> [
                Icon(
                    PhosphorIconsRegular.identificationCard,
                    size: 25,
                    color: Color.fromARGB(255, 25, 60, 184)
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget> [
                    Text(
                        "Early Renewal",
                        style: TextStyle(
                            color: Color.fromARGB(255, 18, 54, 107),
                            fontSize: FontSizeGeneric.normal,
                            fontWeight: FontWeight.bold
                        )
                    ),
                    Text(
                        "Current License Valid Until [ SET DATE ]",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: FontSizeGeneric.normal
                        )
                    )
                  ]
                )
              ]
            )
          ),
          Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Color.fromARGB(255, 190, 219, 255)),
                  color: Color.fromARGB(255, 239, 246, 255)
              ),
              child: Column( spacing: 10, children:  <Widget> [Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20,
                  children: <Widget> [
                    Icon(
                        PhosphorIconsRegular.identificationCard,
                        size: 25,
                        color: Color.fromARGB(255, 25, 60, 184)
                    ),
                    Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget> [
                          Text(
                              "About 10-15 Minutes to Prepare",
                              style: TextStyle(
                                  color: Color.fromARGB(255, 18, 54, 107),
                                  fontSize: FontSizeGeneric.normal,
                                  fontWeight: FontWeight.bold
                              )
                          ),
                          Text(
                              "Follow the five steps below. Review your\ninformation before confirming.",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: FontSizeGeneric.normal
                              )
                          )
                        ]
                    )
                  ]
              ),
                Divider(
                    height: 10,
                    color: Color.fromARGB(255, 190, 219, 255)
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget> [
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        fixedSize: const Size(100, 30),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color: Color.fromARGB(255, 142, 197, 255),
                            width: 1
                          )
                        )
                      ),
                      child: Text(
                        "Save Draft",
                        style: TextStyle(
                          color: Color.fromARGB(255, 18, 54, 107)
                        )
                      )
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Resume Saved Draft",
                        style: TextStyle(
                          color: Color.fromARGB(255, 18, 54, 107),
                          decoration: TextDecoration.underline
                        )
                      )
                    )
                  ]
                )
              ]
            )
          ),
          Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Color.fromARGB(255, 202, 213, 226)),
                  color: Colors.white
              ),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  spacing: 20,
                  children: <Widget> [
                    Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 20,
                        children: <Widget> [
                          Row(
                            children: [
                              Text(
                                  "Requirements",
                                  style: TextStyle(
                                      color: Color.fromARGB(255, 18, 54, 107),
                                      fontSize: FontSizeGeneric.normal,
                                      fontWeight: FontWeight.bold
                                  )
                              ),
                              Text(
                                "1 of 5".padLeft(67, ' '),
                                style: TextStyle(
                                    color: Color.fromARGB(255, 18, 54, 107),
                                    fontSize: FontSizeGeneric.normal,
                                    fontWeight: FontWeight.bold,
                                )
                              )
                            ]
                          ),
                          Container(
                            padding: EdgeInsets.all(10),
                            child: Row(
                            children: <Widget> [
                              CircleAvatar(
                                backgroundColor: Color.fromARGB(255, 20, 71, 230),
                                radius: 15,
                                child: Text(
                                    "1",
                                  style: TextStyle(
                                    color: Colors.white
                                  )
                                )
                              ),
                              Icon(
                                CupertinoIcons.minus,
                                size: 30,
                                color: Color.fromARGB(255, 190, 219, 255)
                              ),
                              CircleAvatar(
                                  backgroundColor: Color.fromARGB(255, 245, 247, 251),
                                  radius: 15,
                                  child: Text(
                                      "2",
                                      style: TextStyle(
                                          color: Colors.black
                                      )
                                  )
                              ),
                              Icon(
                                  CupertinoIcons.minus,
                                  size: 30,
                                  color: Color.fromARGB(255, 190, 219, 255)
                              ),
                              CircleAvatar(
                                  backgroundColor: Color.fromARGB(255, 245, 247, 251),
                                  radius: 15,
                                  child: Text(
                                      "3",
                                      style: TextStyle(
                                          color: Colors.black
                                      )
                                  )
                              ),
                              Icon(
                                  CupertinoIcons.minus,
                                  size: 30,
                                  color: Color.fromARGB(255, 190, 219, 255)
                              ),
                              CircleAvatar(
                                  backgroundColor: Color.fromARGB(255, 245, 247, 251),
                                  radius: 15,
                                  child: Text(
                                      "4",
                                      style: TextStyle(
                                          color: Colors.black
                                      )
                                  )
                              ),
                              Icon(
                                  CupertinoIcons.minus,
                                  size: 30,
                                  color: Color.fromARGB(255, 190, 219, 255)
                              ),
                              CircleAvatar(
                                  backgroundColor: Color.fromARGB(255, 245, 247, 251),
                                  radius: 15,
                                  child: Text(
                                      "5",
                                      style: TextStyle(
                                          color: Colors.black
                                      )
                                  )
                              ),
                            ]
                          ) ),
                          Text(
                            "Next: Personal Details",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: FontSizeGeneric.normal
                            )
                          ),
                        ]
                    )
                  ]
              )
          ),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color.fromARGB(255, 202, 213, 226)),
                color: Colors.white
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                    "STEP 1 OF 5",
                    style: TextStyle(
                        color: Color.fromARGB(255, 20, 71, 230),
                        fontSize: FontSizeGeneric.normal,
                        fontWeight: FontWeight.bold
                    )
                ),
                Text(
                    "Let's Get You Ready",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: FontSizeGeneric.header,
                        fontWeight: FontWeight.bold
                    )
                ),
                Text(
                    "Here’s what you’ll need for a smooth renewal.",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: FontSizeGeneric.normal,
                    )
                ),
                Divider(
                    height: 10,
                    color: Color.fromARGB(255, 190, 219, 255)
                ),
                RequirementTab(
                  title: "Your Current Driver's\nLicense",
                  description: "Have your existing license and license\nnumber ready.",
                  icon: PhosphorIconsRegular.identificationCard
                ),
                RequirementTab(
                  title: "CDE Certificate Of   \nCompletion",
                  description: "Complete the Comprehensive Driver’s\nEducation course and exam..",
                  icon: CupertinoIcons.book
                ),
                RequirementTab(
                  title: "Medical Certificate",
                  description: "Get examined at an LTO-accredited\nmedical clinic.",
                  icon: CupertinoIcons.checkmark_shield
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 20,
                  children: [
                    CheckBoxGeneric(),
                    Text(
                      "I’ve reviewed the requirements and I’m\nready to begin.",
                      style: TextStyle(
                        fontSize: FontSizeGeneric.normal,
                        color: Colors.black
                      )
                    )
                  ]
                ),
                Divider(
                    height: 10,
                    color: Color.fromARGB(255, 190, 219, 255)
                ),
                Row(

                )
              ]
            )
          )
        ]
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(110),
        child: Container(
          padding: EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(
                color: Color.fromARGB(255, 202, 213, 226),
                width: 1
              ),
              top: BorderSide(
                color: Color.fromARGB(255, 179, 38, 46),
                width: 10
              )
            )
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: <Widget> [
              Assets().ltoLogo,
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget> [
                  Text(
                    "LTMS",
                    style: TextStyle(
                      fontSize: FontSizeGeneric.header,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 18, 54, 107)
                    )
                  ),
                  Text(
                      "Land Transportation Office",
                      style: TextStyle(
                          fontSize: FontSizeGeneric.normal,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 18, 54, 107)
                      )
                  ),
                ]
              )
            ]
          )
        )
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: RenewTab()
      ),
      backgroundColor: Color.fromARGB(255, 245, 247, 251)
    );
  }
}

class LoginAppBar extends StatelessWidget {
  final Color barColor;
  final Color textColor;
  const LoginAppBar({
    super.key,
    required this.barColor,
    required this.textColor
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Color.fromARGB(255, 179, 38, 46),
            width: 10
          )
        ),
        color: barColor
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 30,
        children: <Widget>[
          Row(
            //mainAxisAlignment: MainAxisAlignment.center,
            //crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Assets().ltoLogo,
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "LTMS",
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontSize: FontSizeGeneric.header,
                      color: textColor,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  Text(
                    "Land Transportation Office",
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontSize: FontSizeGeneric.normal,
                      color: textColor
                    )
                  )
                ]
              )
            ]
          ),
          Divider(
              height: 10,
              color: textColor
          ),
          Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                    "LAND TRANSPORTATION MANAGEMENT SYSTEM",
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                        fontSize: FontSizeGeneric.normal,
                        color: textColor,
                        letterSpacing: 2
                    )
                ),
                Text(
                    "Your Licensing Services,\nMade Simpler.",
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                        fontSize: FontSizeGeneric.header,
                        color: textColor,
                        fontWeight: FontWeight.bold
                    )
                ),
                Text(
                    "Renew, apply, and prepare—one clear step at a time.",
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                        fontSize: FontSizeGeneric.normal,
                        color: textColor
                    )
                ),
              ]
          )
        ]
      )
    );
  }
}

class TextFieldGeneric extends StatefulWidget {
  final bool isThereSuffix;
  final String supportText;
  final String hintText;
  const TextFieldGeneric({
    super.key,
    required this.isThereSuffix,
    required this.supportText,
    required this.hintText,
  });
  @override
  State<TextFieldGeneric> createState() => TextFieldBody();
}

class TextFieldBody extends State<TextFieldGeneric>{
  bool obscured = true;
  String altText = "show";
  bool show = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 5,
      children: <Widget> [
        Text(
          widget.supportText,
          textDirection: TextDirection.ltr
        ),
        TextField(
          obscureText: (widget.isThereSuffix)? obscured : false,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color.fromARGB(255, 20, 71, 230))
            ),
            hintText: widget.hintText,
            suffix: (widget.isThereSuffix)?
            SizedBox( height: 30, child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Color.fromARGB(0, 0, 0, 0)
              ),
              onPressed: () {
                setState(() {
                  obscured = !obscured;
                  (!obscured)? altText = "hide" : altText = "show";
                });
              },
              child: Text(
                altText,
                style: TextStyle(
                  color: Color.fromARGB(255, 20, 71, 230),
                  fontWeight:FontWeight.bold,
                  fontSize: FontSizeGeneric.normal
                )
              )
            ) ): null)
        )
      ]
    );
  }
}

class LoginPage extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(280),
        child: LoginAppBar(
          barColor: Color.fromARGB(255, 18, 54, 107),
          textColor: Colors.white
        )
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: <Widget>[
            Text(
              "Sign In",
              style: TextStyle(
                color: Colors.black,
                fontSize: FontSizeGeneric.medium,
                fontWeight: FontWeight.bold
              ),
            ),
            Text(
              "Access your license applications and appointments.",
              style: TextStyle(
                color: Colors.black,
                fontSize: FontSizeGeneric.normal
              )
            ),
            TextFieldGeneric(
                isThereSuffix: false,
                supportText: "Email or Username",
                hintText: "Enter your email or username"
            ),
            TextFieldGeneric(
                isThereSuffix: true,
                supportText: "Password",
                hintText: "Enter your password"
            ),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => MenuPage(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 20, 71, 230),
                      padding: EdgeInsets.all(20)
                    ),
                    child: Text(
                      "Sign In",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: FontSizeGeneric.medium
                      )
                    )
                  )
                )
              ]
            )
          ]
        )
      )
    );
  }
}

