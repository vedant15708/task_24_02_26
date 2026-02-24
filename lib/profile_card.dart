import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileCardScreen extends StatefulWidget {
  const ProfileCardScreen({super.key});

  @override
  State<ProfileCardScreen> createState() => _ProfileCardScreenState();
}

class _ProfileCardScreenState extends State<ProfileCardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Profile Card", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12.w),
        itemCount: 8,
        itemBuilder: (context, index) {
          return ProfileCard();
        },
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.only(bottom: 20.h),
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipOval(
            child: SizedBox(
              height: 80.h,
              width: 90.w,
              child: Image.network(
                "https://images.pexels.com/photos/858115/pexels-photo-858115.jpeg?cs=srgb&dl=pexels-eberhardgross-858115.jpg&fm=jpg",
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;

                  return Center(
                    child: CircularProgressIndicator(strokeWidth: 2.w),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image);
                },
              ),
            ),
          ),
          16.horizontalSpace,

          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "John Doe",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                6.verticalSpace,
                Text(
                  "Flutter Developer",
                  style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                ),
                10.verticalSpace,
                Row(
                  children: [
                    Icon(Icons.email, size: 18.w),
                    6.horizontalSpace,
                    Text(
                      "john.doe@example.com",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                    8.horizontalSpace,
                    Icon(Icons.call, size: 18.w),
                    6.horizontalSpace,
                    Text(
                      "+1 (123) 456-7890",
                      style: TextStyle(fontSize: 13.sp),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//value:(0 to 1)determines whether the indicator is determinate (shows a specific percentage of completion) or indeterminate (spins continuously to show a process is ongoing),
// backgroundColor: used to set the color of the circular track behind the main spinning arc ,
// color:Sets the color of the spinning progress arc itself ,
// valueColor: used to define the color of the progress indicator's spinning arc ,
// strokeWidth: width of spinning arc,
// strokeAlign:(-1 to 1) determines where the indicator's stroke is drawn relative to its edge,
// semanticsLabel: it is a String used to provide a text description for screen readers,
// semanticsValue: provide a string representation of the progress for accessibility services,
// strokeCap:allows you to define the shape of the stroke ends  ,
// constraints: defines the minimum and maximum sizes for the widget,
// trackGap: defines the gap between the active (moving) part of the indicator and its background,
// padding: to give padding ,
// controller: control the animation of an indeterminate progress indicator. ,
