import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_router.dart';

class AppDrawer extends StatefulWidget {

  @override
  State<AppDrawer> createState() {
    return AppDrawerState();
  }

}
class AppDrawerState extends State<AppDrawer> {
  String _name = '';
  String _email = '';
  String _avatarPath = '';

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
    
  }

  void _loadUserInfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState((){
      _name = pref.getString("display_name") ?? '';
      _email = pref.getString("email") ?? '';
      _avatarPath = pref.getString("avatar") ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(_name),
            accountEmail: Text(_email),
            currentAccountPicture: CircleAvatar(
              backgroundImage: _avatarPath != '' ? NetworkImage(_avatarPath) : null,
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