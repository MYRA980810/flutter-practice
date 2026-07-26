import 'package:flutter/material.dart';

class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.label,
    required this.icon,
    required this.subcategories,
  });

  final String id;
  final String label;
  final IconData icon;
  final List<String> subcategories;
}

const kServiceCategories = [
  ServiceCategory(
    id: 'espacio-estructura',
    label: 'Espacio y estructura',
    icon: Icons.villa_rounded,
    subcategories: [
      'Salones / venues de eventos',
      'Renta de mobiliario (mesas, sillas, carpas, pistas de baile)',
      'Decoración y ambientación',
      'Diseño de eventos / wedding & event planners',
    ],
  ),
  ServiceCategory(
    id: 'comida-bebida',
    label: 'Comida y bebida',
    icon: Icons.restaurant_rounded,
    subcategories: [
      'Banquetes / catering',
      'Barra de bebidas (open bar, mixología)',
      'Pastelería y mesa de postres',
      'Food trucks / estaciones especiales',
    ],
  ),
  ServiceCategory(
    id: 'personal-eventos',
    label: 'Personal para eventos',
    icon: Icons.groups_rounded,
    subcategories: [
      'Meseros y capitanes de meseros',
      'Bartenders / mixólogos',
      'Edecanes y hostess',
      'Valet parking',
      'Seguridad y control de acceso',
      'Coordinadores / asistentes de logística por hora',
      'Personal de limpieza',
      'Ayudantes de montaje y desmontaje',
    ],
  ),
  ServiceCategory(
    id: 'entretenimiento',
    label: 'Entretenimiento',
    icon: Icons.celebration_rounded,
    subcategories: [
      'Música y sonido (DJ, grupo versátil, mariachi, banda)',
      'Iluminación y efectos (pista LED, láser, pirotecnia fría)',
      'Animación e infantiles (payasos, inflables, shows)',
      'Shows especiales (bailarines, magos, fuegos artificiales)',
    ],
  ),
  ServiceCategory(
    id: 'registro-visual',
    label: 'Registro visual',
    icon: Icons.photo_camera_rounded,
    subcategories: [
      'Fotografía',
      'Video / cinematografía',
      'Cabina de fotos / photobooth',
      'Drones (foto/video aéreo)',
    ],
  ),
  ServiceCategory(
    id: 'belleza-vestimenta',
    label: 'Belleza y vestimenta',
    icon: Icons.checkroom_rounded,
    subcategories: [
      'Maquillaje y peinado',
      'Vestidos y trajes (renta o diseño)',
      'Accesorios y joyería',
    ],
  ),
  ServiceCategory(
    id: 'transporte-logistica',
    label: 'Transporte y logística',
    icon: Icons.directions_car_filled_rounded,
    subcategories: [
      'Transporte de invitados (autobuses, vans)',
      'Renta de autos especiales (limusinas, autos clásicos)',
      'Generadores / plantas de luz',
    ],
  ),
  ServiceCategory(
    id: 'papeleria-detalles',
    label: 'Papelería y detalles',
    icon: Icons.card_giftcard_rounded,
    subcategories: [
      'Invitaciones (físicas y digitales)',
      'Recuerdos / regalos para invitados',
      'Señalética y menús impresos',
    ],
  ),
  ServiceCategory(
    id: 'servicios-especiales',
    label: 'Servicios especiales',
    icon: Icons.workspace_premium_rounded,
    subcategories: [
      'Ceremonias religiosas/civiles (oficiantes)',
      'Coordinación del día del evento (day-of coordinator)',
      'Seguros para eventos',
    ],
  ),
  ServiceCategory(
    id: 'otros',
    label: 'Otros',
    icon: Icons.category_rounded,
    subcategories: [
      'Renta de baños portátiles',
      'Alojamiento para invitados foráneos',
      'Servicios de limpieza post-evento',
    ],
  ),
];
