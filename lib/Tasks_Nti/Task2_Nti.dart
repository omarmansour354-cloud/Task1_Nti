import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color mainColor = Color(0xffFFE500);

const String profileImage =
    "https://cdn.discordapp.com/attachments/1437091251055755454/1494108207893708941/3fa57e2cd1b8fa25.jpg?ex=69edee73&is=69ec9cf3&hm=a61986e4b60e5544de8edbca31b6797e6b55a58e922dc08f820c91a0a236114d&";

const String userName = "Omar Mansour";
const String userEmail = "omarmansour354@gmail.com";
const String joinDate = "Joined 25 April 2026";

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 5,
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          elevation: 5,
        ),
      ),

      home: ProfileScreen(
        isDark: isDark,
        onThemeChanged: () {
          setState(() {
            isDark = !isDark;
          });
        },
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: onThemeChanged,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(profileImage),
              ),

              const SizedBox(height: 15),

              const Text(
                userName,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              const Text(
                userEmail,
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: 180,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UpdateProfileScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              const Divider(),

              ProfileMenuWidget(
                icon: Icons.settings,
                title: "Settings",
                onTap: () {},
              ),

              ProfileMenuWidget(
                icon: Icons.account_balance_wallet,
                title: "Billing Details",
                onTap: () {},
              ),

              ProfileMenuWidget(
                icon: Icons.person,
                title: "User Management",
                onTap: () {},
              ),

              const Divider(),

              ProfileMenuWidget(
                icon: Icons.info,
                title: "Information",
                onTap: () {},
              ),

              ProfileMenuWidget(
                icon: Icons.logout,
                title: "Logout",
                textColor: Colors.red,
                endIcon: false,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileMenuWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;
  final bool endIcon;

  const ProfileMenuWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
    this.endIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,

      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: mainColor.withOpacity(0.2),
          borderRadius: BorderRadius.circular(100),
        ),
        child: Icon(icon, color: mainColor),
      ),

      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
      ),

      trailing: endIcon
          ? Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.15),
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Icon(Icons.arrow_forward_ios, size: 16),
            )
          : null,
    );
  }
}

class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile"), centerTitle: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 25),

              Stack(
                children: [
                  const CircleAvatar(
                    radius: 55,
                    backgroundImage: NetworkImage(profileImage),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: mainColor,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        size: 20,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 45),

              const ProfileTextField(
                icon: Icons.person_outline,
                hintText: "Full Name",
              ),

              const SizedBox(height: 15),

              const ProfileTextField(
                icon: Icons.email_outlined,
                hintText: "E-Mail",
              ),

              const SizedBox(height: 15),

              const ProfileTextField(
                icon: Icons.phone_outlined,
                hintText: "Phone No",
              ),

              const SizedBox(height: 15),

              const ProfileTextField(
                icon: Icons.fingerprint,
                hintText: "Password",
                obscureText: true,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Edit Profile",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    joinDate,
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.red.withOpacity(0.1),
                      foregroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Delete",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileTextField extends StatelessWidget {
  final IconData icon;
  final String hintText;
  final bool obscureText;

  const ProfileTextField({
    super.key,
    required this.icon,
    required this.hintText,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,

      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey),

        hintText: hintText,

        hintStyle: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.w600,
        ),

        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 20,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(35),
          borderSide: const BorderSide(color: Colors.grey, width: 1.5),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(35),
          borderSide: const BorderSide(color: mainColor, width: 2),
        ),
      ),
    );
  }
}
