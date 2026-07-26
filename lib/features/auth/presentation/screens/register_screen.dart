import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/widgets/auth_animated_background.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_social_section.dart';
import '../widgets/auth_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          const Positioned.fill(child: AuthAnimatedBackground()),
          Positioned.fill(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                child: Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        gradient: AppGradients.brand,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        '_awe',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Únete a la Celebración',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Accede al ecosistema de eventos más exclusivo del '
                      'mundo.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 32),
                    const AuthTextField(
                      label: 'Nombre Completo',
                      hint: 'Ej. Alejandro Valdivia',
                    ),
                    const SizedBox(height: 20),
                    const AuthTextField(
                      label: 'Correo o Teléfono',
                      hint: 'nombre@ejemplo.com',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),
                    const AuthTextField(
                      label: 'Contraseña',
                      hint: '••••••••',
                      obscureText: true,
                    ),
                    const SizedBox(height: 20),
                    const AuthTextField(
                      label: 'Confirmar',
                      hint: '••••••••',
                      obscureText: true,
                    ),
                    const SizedBox(height: 28),
                    AuthPrimaryButton(
                      label: 'Crear Cuenta',
                      onPressed: () => context.go('/home'),
                    ),
                    const SizedBox(height: 28),
                    AuthSocialSection(
                      onGooglePressed: () {},
                      onApplePressed: () {},
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          '¿Ya eres miembro? ',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                        GestureDetector(
                          onTap: () => context.go('/login'),
                          child: const Text(
                            'Inicia Sesión',
                            style: TextStyle(
                              color: AppColors.primary400,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
