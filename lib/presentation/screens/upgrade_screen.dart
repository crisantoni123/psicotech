import 'package:flutter/material.dart';

class UpgradeScreen extends StatelessWidget {
  const UpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const CloseButton(color: Colors.black), // Botón 'X' para cerrar
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              'Desbloquea tu Potencial',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Elige el plan que mejor se adapte a tu práctica profesional.',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Toggle Mensual/Anual (Solo visual - Sigue igual)
            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ToggleOption(label: 'Mensual', isSelected: true),
                    _ToggleOption(label: 'Anual (Ahorra 20%)', isSelected: false),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // --- NUEVO LAYOUT SCROLLABLE CON 3 PLANES ---
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // PLAN 1: GRATUITO (Mantiene el ancho original)
                  SizedBox(
                    width: 250, 
                    child: _PlanCard(
                      title: 'Free',
                      price: 'S/ 0',
                      features: const ['Registros Limitados', 'Notas Básicas', 'Backup Manual'],
                      lockedFeatures: const ['Reportes Avanzados', 'Sincro. Google Drive', 'Soporte Prioritario', 'Backup en la Nube'],
                      isPremium: false,
                    ),
                  ),
                  const SizedBox(width: 16),

                  // PLAN 2: ESTÁNDAR (¡EL NUEVO PLAN!)
                  SizedBox(
                    width: 250, 
                    child: _PlanCard(
                      title: 'Estándar',
                      price: 'S/ 24.99',
                      duration: '/mes',
                      features: const [
                        'Registros Ilimitados', 'Notas Básicas', 'Backup Manual', 'Sincro. Google Drive (Manual)'
                      ],
                      lockedFeatures: const ['Reportes Avanzados', 'Soporte Prioritario', 'Backup en la Nube'],
                      isPremium: false,
                      isBestValue: true, // Para destacarlo
                    ),
                  ),
                  const SizedBox(width: 16),

                  // PLAN 3: PREMIUM (EL MÁS CARO)
                  SizedBox(
                    width: 250, 
                    child: _PlanCard(
                      title: 'Premium',
                      price: 'S/ 29.99',
                      duration: '/mes',
                      features: const [
                        'Registros Ilimitados', 'Notas Básicas', 'Backup Manual', 
                        'Reportes Avanzados', 'Sincro. Google Drive', 'Backup en la Nube', 'Soporte Prioritario'
                      ],
                      isPremium: true,
                    ),
                  ),
                ],
              ),
            ),
            // --- FIN DEL LAYOUT SCROLLABLE ---

            const SizedBox(height: 40),

            // Botón de Acción Final
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  // Lógica para iniciar el proceso de pago
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Actualizar a Premium', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'Cancela en cualquier momento. Tu suscripción se renovará automáticamente.',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// --- WIDGETS AUXILIARES ---

class _ToggleOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _ToggleOption({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)] : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.black : Colors.grey[700],
          fontSize: 14,
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String duration;
  final List<String> features;
  final List<String> lockedFeatures;
  final bool isPremium;
  final bool isBestValue;

  const _PlanCard({
    required this.title,
    required this.price,
    this.duration = '',
    required this.features,
    this.lockedFeatures = const [],
    required this.isPremium,
    this.isBestValue = false,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = isPremium 
        ? const Color(0xFF1976D2) 
        : isBestValue ? Colors.blue.shade200 : Colors.grey.shade300;
    
    final backgroundColor = isPremium ? Colors.blue[50] : Colors.white;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: isPremium ? 2 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isPremium || isBestValue)
            Align(
              alignment: Alignment.topRight,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: borderColor, borderRadius: BorderRadius.circular(10)),
                child: Text(isPremium ? 'Premium' : 'Recomendado', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ),
          
          Text(title, style: TextStyle(color: isPremium ? const Color(0xFF1976D2) : (isBestValue ? Colors.green[800] : Colors.black87), fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(price, style: TextStyle(fontSize: isPremium ? 32 : 28, fontWeight: FontWeight.w900)),
          Text(duration, style: TextStyle(color: Colors.grey[700])),
          
          const SizedBox(height: 20),

          // Lista de Características
          ...features.map((feature) => _FeatureRow(
            label: feature,
            isLocked: false,
            isPremium: isPremium || isBestValue,
          )),
          
          // Características bloqueadas
          ...lockedFeatures.map((feature) => _FeatureRow(
            label: feature,
            isLocked: true,
            isPremium: isPremium || isBestValue,
          )),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String label;
  final bool isLocked;
  final bool isPremium;
  
  const _FeatureRow({required this.label, required this.isLocked, required this.isPremium});

  @override
  Widget build(BuildContext context) {
    final showLock = isLocked && !isPremium;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            showLock ? Icons.lock_outline : Icons.check_circle_outline,
            color: showLock ? Colors.grey : Colors.green,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: showLock ? Colors.grey : Colors.black87,
              decoration: showLock ? TextDecoration.lineThrough : null,
            ),
          ),
        ],
      ),
    );
  }
}