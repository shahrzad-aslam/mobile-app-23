import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../core/app_router.dart';
import '../screens/session_provider.dart';

class AppDrawer extends ConsumerStatefulWidget {

  @override
  ConsumerState<AppDrawer> createState() {
    return AppDrawerState();
  }

}
class AppDrawerState extends ConsumerState<AppDrawer> {
  

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
    
  }

  void _loadUserInfo() async {
    await ref.read(sessionProvider.notifier).loadSavedSession();
  }

  @override
  Widget build(BuildContext context) {
    String name = ref.watch(sessionProvider).name ?? "Guest";
    String email = ref.watch(sessionProvider).email ?? "";
    String avatarPath = ref.watch(sessionProvider).avatarPath ?? "";
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(name),
            accountEmail: Text(email),
            currentAccountPicture: CircleAvatar(
              backgroundImage: avatarPath != '' ? NetworkImage(avatarPath) : null,
            ),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/drawer_background.jpg"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.3), 
                BlendMode.darken,
              ),
              )
            ),
          ),
          ListTile(
            leading: Icon(Icons.radar),
            title: Text("Scan Location"),
            onTap: () {
            },
          ),
          ListTile(
            leading: Icon(Icons.search),
            title: Text("Uncovered Secrets"),
            onTap: () {
            },
          ),
          ListTile(
            leading: Icon(Icons.new_label),
            title: Text("Place Secret"),
            onTap: () {
            },
          ),
          Divider(height: 4,),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("My Profile"),
            onTap: () {
              context.push(PageNames.profile);
            },
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text("About App"),
            onTap: () {
              context.push(PageNames.developer);
            },
          ),
          ListTile(
            leading: Icon(Icons.power_settings_new),
            title: Text("Logout"),
            onTap: () {
              
            },
          ),
        ],
      ),
    );
  }

}