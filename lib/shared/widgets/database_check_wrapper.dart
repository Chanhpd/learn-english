// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../core/database/database_init_cubit.dart';
// import '../../../core/services/user_preferences_service.dart';
// import '../../../di/service_locator.dart';
// import '../../../shared/widgets/database_download_dialog.dart';
//
// /// Wrapper widget to check and ask user about database download on first launch
// class DatabaseCheckWrapper extends StatefulWidget {
//   final Widget child;
//
//   const DatabaseCheckWrapper({
//     super.key,
//     required this.child,
//   });
//
//   @override
//   State<DatabaseCheckWrapper> createState() => _DatabaseCheckWrapperState();
// }
//
// class _DatabaseCheckWrapperState extends State<DatabaseCheckWrapper> {
//   @override
//   void initState() {
//     super.initState();
//     // Check and show dialog after first frame
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _checkAndShowDatabaseDialog();
//     });
//   }
//
//   Future<void> _checkAndShowDatabaseDialog() async {
//     final prefs = getIt<UserPreferencesService>();
//
//     // Skip if already downloaded
//     if (prefs.hasDatabaseDownloaded()) {
//       return;
//     }
//
//     // Skip if already asked (user chose "Later")
//     if (prefs.hasAskedDatabaseDownload()) {
//       return;
//     }
//
//     // Mark as asked
//     await prefs.setAskedDatabaseDownload(true);
//
//     // Show dialog
//     if (!mounted) return;
//
//     final shouldDownload = await DatabaseDownloadDialog.show(context);
//
//     if (shouldDownload == true) {
//       // User chose to download
//       if (!mounted) return;
//
//       final cubit = getIt<DatabaseInitCubit>();
//
//       // Show progress dialog
//       DatabaseProgressDialog.show(context, cubit);
//
//       // Start download
//       await cubit.initializeDatabase(context: context);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return widget.child;
//   }
// }
