// import '/flutter_flow/flutter_flow_icon_button.dart';
// import '/flutter_flow/flutter_flow_theme.dart';
// import '/flutter_flow/flutter_flow_util.dart';
// import '/flutter_flow/flutter_flow_widgets.dart';
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';

// import 'home_page_model.dart';
// export 'home_page_model.dart';

// class HomePageWidget extends StatefulWidget {
//   const HomePageWidget({super.key});

//   static String routeName = 'HomePage';
//   static String routePath = '/homePage';

//   @override
//   State<HomePageWidget> createState() => _HomePageWidgetState();
// }

// class _HomePageWidgetState extends State<HomePageWidget> {
//   late HomePageModel _model;

//   final scaffoldKey = GlobalKey<ScaffoldState>();

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => HomePageModel());

//     _model.userNameTextController ??= TextEditingController(text: 'User Name');
//     _model.userNameFocusNode ??= FocusNode();

//     _model.passwordTextController ??= TextEditingController(text: 'Password');
//     _model.passwordFocusNode ??= FocusNode();
//   }

//   @override
//   void dispose() {
//     _model.dispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         FocusScope.of(context).unfocus();
//         FocusManager.instance.primaryFocus?.unfocus();
//       },
//       child: Scaffold(
//         key: scaffoldKey,
//         backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
//         body: SafeArea(
//           top: true,
//           child: Column(
//             mainAxisSize: MainAxisSize.max,
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Image.asset(
//                   'assets/images/Final_.png',
//                   width: 180,
//                   height: 100,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Align(
//                 alignment: AlignmentDirectional(0, 0),
//                 child: Padding(
//                   padding: EdgeInsetsDirectional.fromSTEB(10, 20, 10, 50),
//                   child: Text(
//                     'Welcome Back ! Glad to see you, Again!',
//                     style: FlutterFlowTheme.of(context).headlineSmall.override(
//                           font: GoogleFonts.interTight(
//                             fontWeight: FontWeight.w200,
//                             fontStyle: FlutterFlowTheme.of(context)
//                                 .headlineSmall
//                                 .fontStyle,
//                           ),
//                           color: FlutterFlowTheme.of(context).primaryText,
//                           letterSpacing: 0.0,
//                           fontWeight: FontWeight.w200,
//                           fontStyle: FlutterFlowTheme.of(context)
//                               .headlineSmall
//                               .fontStyle,
//                         ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 0),
//                 child: TextFormField(
//                   controller: _model.userNameTextController,
//                   focusNode: _model.userNameFocusNode,
//                   autofocus: false,
//                   obscureText: false,
//                   decoration: InputDecoration(
//                     isDense: true,
//                     labelStyle:
//                         FlutterFlowTheme.of(context).labelMedium.override(
//                               font: GoogleFonts.inter(
//                                 fontWeight: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontWeight,
//                                 fontStyle: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontStyle,
//                               ),
//                               letterSpacing: 0.0,
//                               fontWeight: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontWeight,
//                               fontStyle: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontStyle,
//                             ),
//                     hintText: 'TextField',
//                     hintStyle:
//                         FlutterFlowTheme.of(context).labelMedium.override(
//                               font: GoogleFonts.inter(
//                                 fontWeight: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontWeight,
//                                 fontStyle: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontStyle,
//                               ),
//                               letterSpacing: 0.0,
//                               fontWeight: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontWeight,
//                               fontStyle: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontStyle,
//                             ),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Color(0x00000000),
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Color(0x00000000),
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     errorBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: FlutterFlowTheme.of(context).error,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     focusedErrorBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: FlutterFlowTheme.of(context).error,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     filled: true,
//                     fillColor: FlutterFlowTheme.of(context).secondaryBackground,
//                     suffixIcon: Icon(
//                       Icons.person_sharp,
//                     ),
//                   ),
//                   style: FlutterFlowTheme.of(context).bodyMedium.override(
//                         font: GoogleFonts.inter(
//                           fontWeight: FontWeight.w600,
//                           fontStyle:
//                               FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                         ),
//                         letterSpacing: 0.0,
//                         fontWeight: FontWeight.w600,
//                         fontStyle:
//                             FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                       ),
//                   textAlign: TextAlign.start,
//                   cursorColor: FlutterFlowTheme.of(context).primaryText,
//                   validator: _model.userNameTextControllerValidator
//                       .asValidator(context),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(20, 20, 20, 0),
//                 child: TextFormField(
//                   controller: _model.passwordTextController,
//                   focusNode: _model.passwordFocusNode,
//                   autofocus: false,
//                   obscureText: !_model.passwordVisibility,
//                   decoration: InputDecoration(
//                     isDense: true,
//                     labelStyle:
//                         FlutterFlowTheme.of(context).labelMedium.override(
//                               font: GoogleFonts.inter(
//                                 fontWeight: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontWeight,
//                                 fontStyle: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontStyle,
//                               ),
//                               letterSpacing: 0.0,
//                               fontWeight: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontWeight,
//                               fontStyle: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontStyle,
//                             ),
//                     hintText: 'TextField',
//                     hintStyle:
//                         FlutterFlowTheme.of(context).labelMedium.override(
//                               font: GoogleFonts.inter(
//                                 fontWeight: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontWeight,
//                                 fontStyle: FlutterFlowTheme.of(context)
//                                     .labelMedium
//                                     .fontStyle,
//                               ),
//                               letterSpacing: 0.0,
//                               fontWeight: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontWeight,
//                               fontStyle: FlutterFlowTheme.of(context)
//                                   .labelMedium
//                                   .fontStyle,
//                             ),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Color(0x00000000),
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Color(0x00000000),
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     errorBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: FlutterFlowTheme.of(context).error,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     focusedErrorBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: FlutterFlowTheme.of(context).error,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     filled: true,
//                     fillColor: FlutterFlowTheme.of(context).secondaryBackground,
//                     suffixIcon: InkWell(
//                       onTap: () => safeSetState(
//                         () => _model.passwordVisibility =
//                             !_model.passwordVisibility,
//                       ),
//                       focusNode: FocusNode(skipTraversal: true),
//                       child: Icon(
//                         _model.passwordVisibility
//                             ? Icons.visibility_outlined
//                             : Icons.visibility_off_outlined,
//                         size: 22,
//                       ),
//                     ),
//                   ),
//                   style: FlutterFlowTheme.of(context).bodyMedium.override(
//                         font: GoogleFonts.inter(
//                           fontWeight: FontWeight.w600,
//                           fontStyle:
//                               FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                         ),
//                         letterSpacing: 0.0,
//                         fontWeight: FontWeight.w600,
//                         fontStyle:
//                             FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                       ),
//                   textAlign: TextAlign.start,
//                   cursorColor: FlutterFlowTheme.of(context).primaryText,
//                   validator: _model.passwordTextControllerValidator
//                       .asValidator(context),
//                 ),
//               ),
//               Align(
//                 alignment: AlignmentDirectional(1, -1),
//                 child: Padding(
//                   padding: EdgeInsetsDirectional.fromSTEB(0, 15, 60, 0),
//                   child: Text(
//                     'Forgot Password?',
//                     style: FlutterFlowTheme.of(context).bodyMedium.override(
//                           font: GoogleFonts.inter(
//                             fontWeight: FlutterFlowTheme.of(context)
//                                 .bodyMedium
//                                 .fontWeight,
//                             fontStyle: FlutterFlowTheme.of(context)
//                                 .bodyMedium
//                                 .fontStyle,
//                           ),
//                           color: FlutterFlowTheme.of(context).primary,
//                           fontSize: 16,
//                           letterSpacing: 0.0,
//                           fontWeight: FlutterFlowTheme.of(context)
//                               .bodyMedium
//                               .fontWeight,
//                           fontStyle:
//                               FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                           decoration: TextDecoration.underline,
//                         ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(20, 25, 20, 0),
//                 child: FFButtonWidget(
//                   onPressed: () {
//                     print('Buttonsubmit pressed ...');
//                   },
//                   text: 'SUBMIT',
//                   options: FFButtonOptions(
//                     width: 400,
//                     height: 40,
//                     padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
//                     iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
//                     color: Color(0xFF4428D2),
//                     textStyle: FlutterFlowTheme.of(context).titleSmall.override(
//                       font: GoogleFonts.interTight(
//                         fontWeight:
//                             FlutterFlowTheme.of(context).titleSmall.fontWeight,
//                         fontStyle:
//                             FlutterFlowTheme.of(context).titleSmall.fontStyle,
//                       ),
//                       color: Colors.white,
//                       letterSpacing: 0.0,
//                       fontWeight:
//                           FlutterFlowTheme.of(context).titleSmall.fontWeight,
//                       fontStyle:
//                           FlutterFlowTheme.of(context).titleSmall.fontStyle,
//                       shadows: [
//                         Shadow(
//                           color: FlutterFlowTheme.of(context).secondaryText,
//                           offset: Offset(2.0, 2.0),
//                           blurRadius: 2.0,
//                         )
//                       ],
//                     ),
//                     elevation: 0,
//                     borderSide: BorderSide(
//                       color: FlutterFlowTheme.of(context).alternate,
//                     ),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
//                 child: Text(
//                   'Or Login with',
//                   style: FlutterFlowTheme.of(context).bodyMedium.override(
//                         font: GoogleFonts.inter(
//                           fontWeight: FlutterFlowTheme.of(context)
//                               .bodyMedium
//                               .fontWeight,
//                           fontStyle:
//                               FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                         ),
//                         color: FlutterFlowTheme.of(context).primaryText,
//                         fontSize: 16,
//                         letterSpacing: 0.0,
//                         fontWeight:
//                             FlutterFlowTheme.of(context).bodyMedium.fontWeight,
//                         fontStyle:
//                             FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                       ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 0),
//                 child: Container(
//                   width: 349.7,
//                   height: 100,
//                   decoration: BoxDecoration(
//                     color: FlutterFlowTheme.of(context).primaryBackground,
//                     shape: BoxShape.rectangle,
//                   ),
//                   alignment: AlignmentDirectional(0, 0),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.max,
//                     children: [
//                       FlutterFlowIconButton(
//                         borderRadius: 8,
//                         buttonSize: 40,
//                         fillColor: FlutterFlowTheme.of(context).primary,
//                         icon: Icon(
//                           Icons.facebook_sharp,
//                           color: FlutterFlowTheme.of(context).info,
//                           size: 24,
//                         ),
//                         onPressed: () {
//                           print('IconButton pressed ...');
//                         },
//                       ),
//                       Row(
//                         mainAxisSize: MainAxisSize.max,
//                         children: [
//                           FlutterFlowIconButton(
//                             borderRadius: 8,
//                             buttonSize: 40,
//                             fillColor: FlutterFlowTheme.of(context).primary,
//                             icon: Icon(
//                               Icons.mail,
//                               color: FlutterFlowTheme.of(context).info,
//                               size: 24,
//                             ),
//                             onPressed: () {
//                               print('IconButton pressed ...');
//                             },
//                           ),
//                         ],
//                       ),
//                       FlutterFlowIconButton(
//                         borderRadius: 8,
//                         buttonSize: 40,
//                         fillColor: FlutterFlowTheme.of(context).primary,
//                         icon: Icon(
//                           Icons.apple,
//                           color: FlutterFlowTheme.of(context).info,
//                           size: 24,
//                         ),
//                         onPressed: () {
//                           print('IconButton pressed ...');
//                         },
//                       ),
//                     ].divide(SizedBox(width: 60)).around(SizedBox(width: 60)),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsetsDirectional.fromSTEB(0, 50, 0, 0),
//                 child: Text(
//                   'Don\'t have account? Register Here',
//                   style: FlutterFlowTheme.of(context).bodyMedium.override(
//                         font: GoogleFonts.inter(
//                           fontWeight: FlutterFlowTheme.of(context)
//                               .bodyMedium
//                               .fontWeight,
//                           fontStyle:
//                               FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                         ),
//                         color: FlutterFlowTheme.of(context).primary,
//                         letterSpacing: 0.0,
//                         fontWeight:
//                             FlutterFlowTheme.of(context).bodyMedium.fontWeight,
//                         fontStyle:
//                             FlutterFlowTheme.of(context).bodyMedium.fontStyle,
//                         decoration: TextDecoration.underline,
//                       ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
