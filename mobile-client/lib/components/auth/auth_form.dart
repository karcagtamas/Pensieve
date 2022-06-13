import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pensieve/components/common/basic_input.dart';

class AuthForm extends StatefulWidget {
  final String title;
  final String? subTitle;
  final String? image;
  final String buttonText;
  final String redirectText;
  final String redirectTargetName;
  final List<BasicInput> inputs;
  final bool isLoading;
  final Function() onSubmit;
  final Function() onRedirect;

  const AuthForm({
    Key? key,
    this.title = "Pensieve",
    this.subTitle,
    this.image,
    this.isLoading = false,
    required this.inputs,
    required this.onSubmit,
    required this.buttonText,
    required this.onRedirect,
    required this.redirectText,
    required this.redirectTargetName,
  }) : super(key: key);

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: Align(
            alignment: Alignment.center,
            child: Container(
              width: MediaQuery.of(context).size.width > 400
                  ? 400
                  : double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Form(
                key: _form,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: 42,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.title,
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 34,
                            ),
                          ),
                          if (widget.image != null)
                            Container(
                              height: 180,
                              margin: const EdgeInsets.symmetric(
                                vertical: 20,
                              ),
                              child: Image.asset(widget.image as String),
                            ),
                          if (widget.subTitle != null)
                            Column(
                              children: [
                                const SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  widget.subTitle ?? "",
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ...List.generate(
                      widget.inputs.length,
                      ((index) => Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: widget.inputs[index],
                          )),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 30,
                        bottom: 20,
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 45,
                            child: widget.isLoading
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Center(
                                        child: Column(
                                          children: const [
                                            SizedBox(
                                              height: 25,
                                              width: 25,
                                              child:
                                                  CupertinoActivityIndicator(),
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  )
                                : SizedBox(
                                    width: 160,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        if (_form.currentState?.validate() ??
                                            false) {
                                          widget.onSubmit();
                                        }
                                      },
                                      style: ButtonStyle(
                                        padding: MaterialStateProperty.all(
                                          EdgeInsets.zero,
                                        ),
                                        foregroundColor:
                                            MaterialStateProperty.all(
                                          Theme.of(context).primaryColor,
                                        ),
                                        shape: MaterialStateProperty.all(
                                          RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        widget.buttonText,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                        top: 20,
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Row(
                          children: [
                            Text(
                              widget.redirectText,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            InkWell(
                              child: Text(
                                widget.redirectTargetName,
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onTap: () {
                                widget.onRedirect();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
