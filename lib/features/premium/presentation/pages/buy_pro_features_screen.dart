import 'package:flutter/material.dart';

class BuyProFeaturesScreen extends StatefulWidget {
  const BuyProFeaturesScreen({super.key});

  @override
  State<BuyProFeaturesScreen> createState() => _BuyProFeaturesScreenState();
}

class _BuyProFeaturesScreenState extends State<BuyProFeaturesScreen> {
  bool _isAnnual = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const CloseButton(color: Colors.black),
        title: const Text('Actualizar a Premium', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Desbloquea tu Potencial Completo',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Accede a herramientas avanzadas, registros ilimitados y soporte prioritario.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 30),

            // Toggle Mensual/Anual
            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _isAnnual = false),
                      child: _ToggleOption(label: 'Mensual', isSelected: !_isAnnual),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _isAnnual = true),
                      child: _ToggleOption(label: 'Anual (Ahorra 20%)', isSelected: _isAnnual),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Plan Cards
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _PlanCard(
                    title: 'Free',
                    price: 'S/ 0',
                    features: const ['Registros Limitados', 'Notas Básicas', 'Backup Manual'],
                    lockedFeatures: const ['Reportes Avanzados', 'Sincro. Google Drive', 'Backup en la Nube', 'Soporte Prioritario'],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _PlanCard(
                    title: 'Premium',
                    price: _isAnnual ? 'S/ 287.99' : 'S/ 29.99',
                    duration: _isAnnual ? '/año' : '/mes',
                    isPremium: true,
                    features: const [
                      'Registros Ilimitados', 'Notas Básicas', 'Backup Manual',
                      'Reportes Avanzados', 'Sincro. Google Drive', 'Backup en la Nube', 'Soporte Prioritario'
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Action Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Actualizar a Premium', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                'Cancela en cualquier momento. Tu suscripción se renovará automáticamente.',
                style: TextStyle(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// --- HELPER WIDGETS ---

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

  const _PlanCard({
    required this.title,
    required this.price,
    this.duration = '',
    this.features = const [],
    this.lockedFeatures = const [],
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = isPremium ? const Color(0xFF1976D2) : Colors.grey.shade300;
    final headerColor = isPremium ? const Color(0xFF1976D2) : Colors.black87;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isPremium ? Colors.blue[50] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: isPremium ? 2.5 : 1),
        boxShadow: isPremium ? [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 10)] : [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(color: headerColor, fontSize: 18, fontWeight: FontWeight.bold)),
              if (isPremium)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFF1976D2), borderRadius: BorderRadius.circular(10)),
                  child: const Text('POPULAR', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(price, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
            Padding(padding: const EdgeInsets.only(bottom: 4, left: 4), child: Text(duration, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.bold))),
          ]),
          const SizedBox(height: 20),
          ...features.map((feature) => _FeatureRow(label: feature, isLocked: false)),
          if (lockedFeatures.isNotEmpty) const Divider(height: 20),
          ...lockedFeatures.map((feature) => _FeatureRow(label: feature, isLocked: true)),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String label;
  final bool isLocked;
  
  const _FeatureRow({required this.label, required this.isLocked});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            isLocked ? Icons.lock_outline : Icons.check_circle_outline,
            color: isLocked ? Colors.grey : Colors.green,
            size: 18,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: isLocked ? Colors.grey : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
