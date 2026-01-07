import 'package:flutter/material.dart';
import 'app.dart';
import 'services/api_service.dart';
import 'config/environment.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  print('=' * 60);
  print('🔍 DIAGNÓSTICO COMPLETO');
  print('=' * 60);
  
  // Teste 1: Environment
  print('1️⃣ Environment.getApiUrl(): "${Environment.getApiUrl()}"');
  print('   Termina com /api? ${Environment.getApiUrl().endsWith('/api')}');
  print('   Contém /api? ${Environment.getApiUrl().contains('/api')}');
  
  // Teste 2: ApiService
  print('2️⃣ ApiService.baseUrl: "${ApiService.baseUrl}"');
  
  // Teste 3: URLs completas
  print('3️⃣ URL de login: ${ApiService.baseUrl}/auth/login');
  print('   URL de perguntas: ${ApiService.baseUrl}/test/questions');
  
  print('=' * 60);
  
  runApp(UniDecideApp());
}