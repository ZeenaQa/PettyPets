import 'package:flutter/material.dart';
import 'package:pettypets/shared_screens/login_screen.dart';

class AppColors {
  // Single, slightly darker navy used for both primary and accents
  static const Color navy = Color(0xFF001B66);
  static const Color white = Colors.white;

  static Color? get lightBlue => null;
}  

class AppPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool expand;
  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.expand = true,
  });

  @override
  Widget build(BuildContext context) {
    final child = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      child: Text(label),
    );

    if (expand) return SizedBox(width: double.infinity, child: child);
    return child;
  }
}

class AppOutlinedButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  const AppOutlinedButton({super.key, required this.label, this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.navy),
          foregroundColor: AppColors.navy,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Icon(icon, color: AppColors.navy), const SizedBox(width: 8), Text(label)],
              )
            : Text(label),
      ),
    );
  }
} 

class AppTextField extends StatelessWidget {
  final String label;
  final bool obscureText;
  final TextEditingController? controller;
  final int maxLines;
  final IconData? prefixIcon;
  const AppTextField({
    super.key,
    required this.label,
    this.obscureText = false,
    this.controller,
    this.maxLines = 1,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color.fromARGB(255, 90, 103, 139)),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppColors.navy) : null,
      
        filled: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      ),
    );
  }
}

class PetTypeDropdown extends StatefulWidget {
  final String? value;
  final ValueChanged<String?>? onChanged;
  final List<String>? items;
  final IconData? prefixIcon;
  final String label;

  const PetTypeDropdown({
    super.key,
    this.value,
    this.onChanged,
    this.items,
    this.prefixIcon,
    this.label = 'Type',
  });

  @override
  State<PetTypeDropdown> createState() => _PetTypeDropdownState();
}

class _PetTypeDropdownState extends State<PetTypeDropdown> {
  String? _value;
  final List<String> _defaults = const ['Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    final items = (widget.items ?? _defaults)
        .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontWeight: FontWeight.w600))))
        .toList();

    return DropdownButtonFormField<String>(
      value: _value,
      isExpanded: true,
      icon: const Icon(Icons.arrow_drop_down),
      iconEnabledColor: AppColors.navy,
      style: const TextStyle(color: AppColors.navy, fontSize: 16, fontWeight: FontWeight.w600),
      items: items,
      onChanged: (v) {
        setState(() => _value = v);
        if (widget.onChanged != null) widget.onChanged!(v);
      },
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: const TextStyle(color: Color.fromARGB(255, 90, 103, 139)),
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon, color: AppColors.navy) : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.navy.withOpacity(0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.navy),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontSize: 22, color: AppColors.navy, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Container(height: 4, width: 72, color: AppColors.navy.withOpacity(0.12)),
        ],
      ),
    );
  }
}

class PageHeader extends StatelessWidget {
  final String title;
  const PageHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        CircleAvatar(
          radius: 36,
          backgroundColor: AppColors.navy,
          child: const Icon(Icons.pets, color: Colors.white, size: 36),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 20,
                color: AppColors.navy,
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  const AppCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.navy.withOpacity(0.06)),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(12),
        child: child,
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  final VoidCallback? onProfileTap;
  final VoidCallback? onReportTap;
  final VoidCallback? onAdoptionTap;
  final VoidCallback? onDonateTap;
  final VoidCallback? onLostTap;
  final VoidCallback? onHelpTap;
  final VoidCallback? onOfferAdoptionTap;
  final VoidCallback? onPettyPits;

  const AppDrawer({
    super.key,
   this.onProfileTap,
     this.onReportTap,
    this.onAdoptionTap,
   this.onDonateTap,
    this.onLostTap,
     this.onHelpTap, this.onOfferAdoptionTap, 
    this.onPettyPits,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
  decoration: const BoxDecoration(color: Color(0xFF092183)),
  child: Center(
    child: Row(
 
      children: [
       ClipRRect(
  borderRadius: BorderRadius.circular(40),
  child: Image.asset(
    'assets/WhatsApp Image 2025-12-23 at 10.29.16 AM.jpeg',
    width: 100,
    height: 100,
    fit: BoxFit.cover,
  ),
),

        const SizedBox(width: 12),
        const Text(
          'Petty Pets',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ),
),


          _drawerItem(
            
            context: context,
            icon: Icons.person,
            title: 'Profile',
            onTap: onProfileTap,
          ),
          _drawerItem(context: context, icon: Icons.report, title: 'Report', onTap: onReportTap),
          _drawerItem(
            context: context,
            icon: Icons.pets,
            title: 'Adoption',
            onTap: onAdoptionTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.pets,
            title: 'Offer Adoption',
            onTap: onOfferAdoptionTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.volunteer_activism,
            title: 'Donate',
            onTap: onDonateTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.search,
            title: 'Lost Pets List',
            onTap: onLostTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.help_outline,
            title: 'Help Requests',
            onTap: onHelpTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.home,
            title: 'Petty Pets',
            onTap: onPettyPits,
          ),
      Spacer(),
      Padding(
        padding: const EdgeInsets.only(bottom: 20,left: 15),
        child: GestureDetector(
            onTap: (){
            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false);
            },
          child: Row(
            children: [
              Icon( Icons.logout, color: const Color.fromARGB(202, 0, 0, 0),),
              Text("log out", style:
               TextStyle(color: const Color.fromARGB(199, 0, 0, 0), fontWeight: FontWeight.w600),),
            ],
          ),
        ),
      ),
         
        ],
      ),
    );
  }
Widget _drawerItem({
  required BuildContext context,
  required IconData icon,
  required String title,
  required VoidCallback? onTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
    child: Material(
     
      borderRadius: BorderRadius.circular(14),
      
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap != null ? () {
          Navigator.pop(context);
          onTap();
        } : null,
        child: ListTile(
          leading: Icon(icon, color: AppColors.navy),
          title: Text(
            title,
            style: const TextStyle(color: AppColors.navy),
          ),
          tileColor: Colors.transparent, 
        ),
      ),
    ),
  );
}

}

class AppDrawer2 extends StatelessWidget {
  final VoidCallback? onProfileTap;
 
  final VoidCallback? onAdoptionTap;
  final VoidCallback? onLostTap;
  final VoidCallback? onHelpTap;
  final VoidCallback? onOfferAdoptionTap;
  final VoidCallback? onPettyPits;

  const AppDrawer2({
    super.key,
   this.onProfileTap,
  
    this.onAdoptionTap,
   
    this.onLostTap,
     this.onHelpTap, this.onOfferAdoptionTap, 
    this.onPettyPits,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
  decoration: const BoxDecoration(color: Color(0xFF092183)),
  child: Center(
    child: Row(
 
      children: [
       ClipRRect(
  borderRadius: BorderRadius.circular(40),
  child: Image.asset(
    'assets/WhatsApp Image 2025-12-23 at 10.29.16 AM.jpeg',
    width: 100,
    height: 100,
    fit: BoxFit.cover,
  ),
),

        const SizedBox(width: 12),
        const Text(
          'Petty Pets',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ),
),


          _drawerItem(
            
            context: context,
            icon: Icons.person,
            title: 'Profile',
            onTap: onProfileTap,
          ),
          
          _drawerItem(
            context: context,
            icon: Icons.pets,
            title: 'Adoption',
            onTap: onAdoptionTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.pets,
            title: 'Offer Adoption',
            onTap: onOfferAdoptionTap,
          ),
       
          _drawerItem(
            context: context,
            icon: Icons.search,
            title: 'Lost Pets List',
            onTap: onLostTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.help_outline,
            title: 'Help Requests',
            onTap: onHelpTap,
          ),
          _drawerItem(
            context: context,
            icon: Icons.home,
            title: 'Petty Pets',
            onTap: onPettyPits,
          ),
      Spacer(),
      Padding(
        padding: const EdgeInsets.only(bottom: 20,left: 15),
        child: GestureDetector(
            onTap: (){
            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false);
            },
          child: Row(
            children: [
              Icon( Icons.logout, color: const Color.fromARGB(202, 0, 0, 0),),
              Text("log out", style:
               TextStyle(color: const Color.fromARGB(199, 0, 0, 0), fontWeight: FontWeight.w600),),
            ],
          ),
        ),
      ),
         
        ],
      ),
    );
  }
Widget _drawerItem({
  required BuildContext context,
  required IconData icon,
  required String title,
  required VoidCallback? onTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
    child: Material(
     
      borderRadius: BorderRadius.circular(14),
      
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap != null ? () {
          Navigator.pop(context);
          onTap();
        } : null,
        child: ListTile(
          leading: Icon(icon, color: AppColors.navy),
          title: Text(
            title,
            style: const TextStyle(color: AppColors.navy),
          ),
          tileColor: Colors.transparent, 
        ),
      ),
    ),
  );
}

}

class AppActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const AppActionCard({super.key, required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 36, color: AppColors.navy),
              const SizedBox(height: 12),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}