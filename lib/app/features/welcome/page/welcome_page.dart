import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tinh_app/app/core/extensions/context_l10n_x.dart';
import 'package:tinh_app/app/core/extensions/context_nav_x.dart';
import 'package:tinh_app/app/core/extensions/context_theme_x.dart';
import 'package:tinh_app/app/core/theme/app_spacing.dart';
import 'package:tinh_app/app/features/welcome/cubit/welcome_cubit.dart';
import 'package:tinh_app/app/features/welcome/cubit/welcome_state.dart';
import 'package:tinh_app/app/routes/app_routes.dart';
import 'package:tinh_app/app/widgets/app_button.dart';
import 'package:tinh_app/app/widgets/app_scaffold.dart';
import 'package:tinh_app/app/widgets/app_text_button.dart';
import 'package:tinh_app/gen/assets.gen.dart';

class WelcomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.5,
                      decoration: BoxDecoration(
                        borderRadius: .circular(AppRadius.sheet),
                      ),
                      clipBehavior: .hardEdge,
                      child: Image.asset(
                        Assets.images.banners.store.path,
                        fit: .cover,
                        alignment: .topCenter,
                      ),
                    ),

                    const SizedBox(height: 22),

                    RichText(
                      textAlign: .start,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'tinh',
                            style: context.text.titleLarge.copyWith(
                              color: context.colors.primary,
                              fontSize: 22,
                            ),
                          ),
                          TextSpan(
                            text: '.',
                            style: context.text.titleLarge.copyWith(
                              color: context.secondaryColor,
                              fontSize: 22,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      context.l10n.welcomeHeadlineLine1,
                      style: context.text.headline.copyWith(
                        color: context.onSurfaceColor,
                      ),
                    ),
                    Text(
                      context.l10n.welcomeHeadlineLine2,
                      style: context.text.headline.copyWith(
                        color: context.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      context.l10n.welcomeBody,
                      style: context.text.body.copyWith(
                        color: context.onSurfaceVariantColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                AppButton(
                  label: context.l10n.getStarted,
                  trailingIcon: Assets.icons.ui.send,
                  onPressed: () {
                    context.goHome();
                  },
                ),

                const SizedBox(height: 10),

                AppTextButton(
                  label: context.l10n.alreadyHaveAccount,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// class WelcomePage extends StatelessWidget {
//   const new({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: BlocBuilder<WelcomeCubit, WelcomeState>(
//           builder: (context, state) => Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(context.l10n.welcomeTitle),
//               Text('Page Index: ${state.pageIndex}'),
//               TextButton(
//                 onPressed: () {
//                   context.read<WelcomeCubit>().setPageIndex(
//                     state.pageIndex + 1,
//                   );
//                 },
//                 child: const Text('Increment Page Index'),
//               ),
//               TextButton(
//                 onPressed: () {
//                   context.go(AppRoutes.home);
//                 },
//                 child: const Text('Go to Home Page'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
