import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class VideoCallScreen extends StatelessWidget {
  final String userID;
  final String userName;
  final String callID;

  const VideoCallScreen({
    super.key,
    required this.userID,
    required this.userName,
    required this.callID,
  });

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltCall(
      appID: 1025595969,
      appSign: '030952dc1005e17510eb2237671b40e4b470feacfdf7c6968333ef3f85ffb412',
      userID: userID,
      userName: userName,
      callID: callID,
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
    );
  }
}
