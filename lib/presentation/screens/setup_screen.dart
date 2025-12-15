import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  bool _biometricAccessEnabled = true;
  bool _googleSyncEnabled = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Configura tu aplicación',
                style: GoogleFonts.manrope(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : const Color(0xFF111418),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'PsiTech Perú necesita algunos permisos para habilitar funciones clave como la seguridad y la copia de seguridad de datos. Tu información siempre estará segura.',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  color: isDarkMode ? Colors.grey[400] : const Color(0xFF617589),
                ),
              ),
              const SizedBox(height: 32),

              // Toggles
              _PermissionToggle(
                icon: Icons.fingerprint,
                title: 'Acceso Biométrico',
                subtitle: 'Para un inicio de sesión rápido y seguro con Face ID o Touch ID,...',
                value: _biometricAccessEnabled,
                onChanged: (value) {
                  setState(() {
                    _biometricAccessEnabled = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              _PermissionToggle(
                icon: Icons.switch_account_outlined,
                title: 'Sincronización con Google',
                subtitle: 'Para respaldar y sincronizar automáticamente tus notas,...',
                value: _googleSyncEnabled,
                onChanged: (value) {
                  setState(() {
                    _googleSyncEnabled = value;
                  });
                },
              ),

              const Spacer(), // Pushes buttons to the bottom

              // Buttons
              ElevatedButton(
                onPressed: () {
                  // TODO: Handle continue action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Aceptar y Continuar',
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () {
                    // TODO: Handle skip action
                  },
                  child: Text(
                    'Saltar por ahora',
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: theme.primaryColor,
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

class _PermissionToggle extends StatelessWidget {
  const _PermissionToggle({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode ? theme.dividerColor : Colors.grey[200]!,
        )
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: isDarkMode ? Colors.white70 : Colors.grey[700], size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.manrope(
                    color: isDarkMode ? Colors.grey[400] : const Color(0xFF617589),
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: theme.primaryColor,
          ),
        ],
      ),
    );
  }
}
