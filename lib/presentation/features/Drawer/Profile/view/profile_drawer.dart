import 'package:flutter/material.dart';
import '../../../../../data/models/user_model.dart';
import '../../../../../data/services/user_session_service.dart';
import '../../../Launch/view/launch_screen.dart';
import '../widgets/profile_drawer_overlay.dart';

class ProfileDrawer extends StatefulWidget {
  final VoidCallback? onClose;

  const ProfileDrawer({super.key, this.onClose});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  UserModel? _currentUser;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    // Initialize session service if not already done
    await UserSessionService.initialize();

    setState(() {
      _currentUser = UserSessionService.getCurrentUser();
      _isLoading = false;
    });
  }

  Future<void> _refreshUserProfile() async {
    setState(() {
      _isLoading = true;
    });

    await _loadUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    // Refresh user profile when drawer is built (opened)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_isLoading) {
        _refreshUserProfile();
      }
    });

    return ProfileDrawerOverlay(
      onClose: widget.onClose,
      currentUser: _currentUser,
      isLoading: _isLoading,
      onLogout: _handleLogout,
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    // Show confirmation dialog
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Log Out'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Log Out'),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true) {
      try {
     

        // Clear user session and all stored data
        await UserSessionService.clearSession();
       

        // Force reload the user state to ensure it's cleared
        await UserSessionService.reloadUserFromStorage();
        

        // Add a small delay to ensure session is fully cleared
        await Future.delayed(const Duration(milliseconds: 100));

        // Navigate to launch screen and clear entire navigation stack
        if (context.mounted) {
    
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LaunchScreen()),
            (route) => false,
          );
        
        } else {
         
        }
      } catch (e) {
        
        // Handle any errors during logout
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error during logout: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
}
