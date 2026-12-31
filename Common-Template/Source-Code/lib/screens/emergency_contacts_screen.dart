import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/validators.dart';
import '../widgets/feedback_helpers.dart';

class EmergencyContact {
  const EmergencyContact({
    required this.name,
    required this.role,
    required this.phone,
    required this.icon,
  });

  final String name;
  final String role;
  final String phone;
  final IconData icon;
}

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  static const List<EmergencyContact> _officialContacts = [
    EmergencyContact(
      name: 'National Emergency',
      role: 'Police / Fire / Medical',
      phone: '112',
      icon: Icons.sos_rounded,
    ),
    EmergencyContact(
      name: 'Fire & Rescue',
      role: 'Fire Department',
      phone: '101',
      icon: Icons.local_fire_department_outlined,
    ),
    EmergencyContact(
      name: 'Ambulance',
      role: 'Medical Emergency',
      phone: '108',
      icon: Icons.medical_services_outlined,
    ),
    EmergencyContact(
      name: 'Disaster Helpline',
      role: 'NDMA / Relief',
      phone: '1078',
      icon: Icons.support_agent_outlined,
    ),
  ];

  final List<EmergencyContact> _familyContacts = [];
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _addFamilyContact() {
    final nameError = Validators.requiredField(
      _nameController.text,
      label: 'Contact name',
    );
    final phoneError = Validators.phone(_phoneController.text);
    if (nameError != null || phoneError != null) {
      AppFeedback.showError(context, nameError ?? phoneError!);
      return;
    }
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    setState(() {
      _familyContacts.add(
        EmergencyContact(
          name: name,
          role: 'Family / Personal',
          phone: phone,
          icon: Icons.person_outline,
        ),
      );
      _nameController.clear();
      _phoneController.clear();
    });
    AppFeedback.showSuccess(context, 'Added $name to emergency contacts.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Contacts')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Text(
                'Official Helplines',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primaryBlue,
                    ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ..._officialContacts.map(
                (c) => Card(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.accentOrange,
                      child: Icon(c.icon, color: AppColors.crispWhite),
                    ),
                    title: Text(c.name),
                    subtitle: Text(c.role),
                    trailing: Chip(
                      label: Text(
                        c.phone,
                        style: const TextStyle(
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      backgroundColor: AppColors.softBlue,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Personal & Family Contacts',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primaryBlue,
                    ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Name',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                    ),
                    onPressed: _addFamilyContact,
                    child: const Text('Add'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              ..._familyContacts.map(
                (c) => Card(
                  margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.primaryBlue,
                      child: Icon(Icons.person, color: AppColors.crispWhite),
                    ),
                    title: Text(c.name),
                    subtitle: Text(c.phone),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: AppColors.accentOrange,
                      ),
                      onPressed: () =>
                          setState(() => _familyContacts.remove(c)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
