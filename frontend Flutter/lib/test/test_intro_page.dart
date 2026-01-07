import 'package:flutter/material.dart';
import 'test_questions_page.dart';
import '../theme/app_colors.dart';

class TestIntroPage extends StatelessWidget {
  final bool isDarkMode;

  const TestIntroPage({required this.isDarkMode});

  Color _getBackgroundColor() => isDarkMode ? AppColors.darkBackground : AppColors.lightBackground;
  Color _getTextColor() => isDarkMode ? AppColors.darkText : AppColors.lightText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _getBackgroundColor(),
      appBar: AppBar(
        title: Text('Teste Vocacional', style: TextStyle(color: _getTextColor())),
        backgroundColor: _getBackgroundColor(),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _getTextColor()),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Cabeçalho com imagem/gradiente
                        Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 600),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [AppColors.primary, AppColors.secondary],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                children: [
                                  Icon(Icons.psychology_alt, size: 60, color: Colors.white),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Descubra Suas 8 Inteligências',
                                    style: TextStyle(
                                      fontSize: constraints.maxWidth < 400 ? 24 : 28,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Teste Baseado na Teoria das Inteligências Múltiplas',
                                    style: TextStyle(
                                      fontSize: constraints.maxWidth < 400 ? 14 : 16,
                                      color: Colors.white.withOpacity(0.9),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Informações do teste
                        Expanded(
                          child: Column(
                            children: [
                              _buildInfoItem(Icons.help, '32 Perguntas', 'Avalie suas 8 inteligências diferentes'),
                              const SizedBox(height: 16),
                              _buildInfoItem(Icons.schedule, '10-15 Minutos', 'Tempo estimado para completar o teste'),
                              const SizedBox(height: 16),
                              _buildInfoItem(Icons.analytics, 'Resultado Detalhado', 'Análise completa das suas inteligências predominantes'),
                              const SizedBox(height: 16),
                              _buildInfoItem(Icons.emoji_events, '8 Inteligências', 'Linguística, Lógico-Matemática, Espacial, Corporal, Musical, Interpessoal, Intrapessoal, Naturalista'),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Botão de iniciar - SEMPRE VISÍVEL
                        Container(
                          width: double.infinity,
                          height: 56,
                          margin: EdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 20 : 0,
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TestQuestionsPage(isDarkMode: isDarkMode),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              elevation: 5,
                            ),
                            child: Text(
                              '🧠 Começar Teste de Inteligências',
                              style: TextStyle(
                                fontSize: constraints.maxWidth < 400 ? 16 : 18,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _getTextColor(),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: isDarkMode ? AppColors.darkGreyText : AppColors.lightGreyText,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}