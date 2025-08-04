import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funix/cubit/auth_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final supabase = Supabase.instance.client;
  String selectedAvatar = 'lib/images/7294794.jpg';
  bool avatarSelected = false;
  bool isLoading = false;

  final List<String> avatars = [
    'lib/images/7294794.jpg',
    'lib/images/7309685.jpg',
    'lib/images/9334176.jpg',
    'lib/images/9334183.jpg',
    'lib/images/9334389.jpg',
    'lib/images/7309689.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _loadAvatar();
  }

  void _loadAvatar() {
    final meta = supabase.auth.currentUser?.userMetadata;
    if (meta != null && meta['avatar'] != null) {
      setState(() {
        selectedAvatar = meta['avatar'];
        avatarSelected = true;
      });
    }
  }

  Future<void> _selectAvatar() async {
    if (avatarSelected) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: GridView.builder(
            shrinkWrap: true,
            itemCount: avatars.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
            ),
            itemBuilder: (_, index) {
              final avatarPath = avatars[index];
              return GestureDetector(
                onTap: () async {
                  setState(() => isLoading = true);
                  Navigator.pop(context);

                  try {
                    await supabase.auth.updateUser(
                      UserAttributes(data: {'avatar': avatarPath}),
                    );
                    setState(() {
                      selectedAvatar = avatarPath;
                      avatarSelected = true;
                    });
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Avatar saved to Supabase'),
                        ),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Error: $e')));
                    }
                  } finally {
                    setState(() => isLoading = false);
                  }
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage(avatarPath),
                  radius: 40,
                ),
              );
            },
          ),
        );
      },
    );
  }

  void conformdelect() {
    showDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          content: Text("Are you sure you want to delect your account?"),
          actions: [
            TextButton(
              onPressed: () {},
              child: Text(
                'Delect',
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel', style: TextStyle(fontSize: 18)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: const Text('Profile'),
          ),
          body: Column(
            children: [
              const SizedBox(height: 50),

              GestureDetector(
                onTap: _selectAvatar,
                child: SizedBox(
                  height: 150,
                  width: 150,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(75),
                    child: Image.asset(selectedAvatar, fit: BoxFit.cover),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Text(
                avatarSelected ? 'Avatar Set' : 'Tap to select your avatar',
                style: TextStyle(
                  color: avatarSelected ? Colors.green : Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 40),

              Text(
                supabase.auth.currentUser!.email!,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 40),
              // buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CupertinoButton(
                    onPressed: () {
                      context.read<AuthCubit>().signOut();
                    },
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.black,
                    child: Text(
                      'Logout',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  SizedBox(width: 20),
                  CupertinoButton(
                    onPressed: () {
                      conformdelect();
                    },
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.red,
                    child: Text(
                      'Delete Acoount',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Show loading spinner
        if (isLoading)
          Opacity(
            opacity: 0.3,
            child: Container(
              color: Colors.black,
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}
