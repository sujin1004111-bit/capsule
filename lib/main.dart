import 'package:flutter/material.dart';

void main() {
  runApp(const KMemoryCapsuleApp());
}

class KMemoryCapsuleApp extends StatelessWidget {
  const KMemoryCapsuleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Capsule',
      theme: ThemeData(
        // 빛바랜 한지/종이 배경색
        scaffoldBackgroundColor: const Color(0xFFF4F1EA), 
        primaryColor: const Color(0xFF2E2B2A), // 나전칠기함 연상시키는 색
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E2B2A)),
        fontFamily: 'Serif', // 명조체 느낌을 내기 위해 폰트 패밀리 지정 (실제 프로젝트에선 폰트 파일 추가 권장)
      ),
      home: const LoginPage(),
    );
  }
}


//로그인 화면

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _handleLogin() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('이메일과 비밀번호를 모두 입력해주세요. 📜')),
      );
      return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavigationPage()));
  }

  void _handleSocialLogin(String provider) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('🗝️ $provider(으)로 기억의 문을 엽니다.')));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavigationPage()));
  }

  @override
  Widget build(BuildContext context) {
    const Color textColor = Color(0xFF2E2B2A); // 짙은 먹색
    const Color textLightColor = Color(0xFF7A756D); // 바랜 잉크색
    const Color pointRedColor = Color(0xFFA14040); // 봉인 인장 붉은색

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. K-메모리 캡슐 로고/아이콘 (붉은 인장 느낌)
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    color: pointRedColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: pointRedColor, width: 2),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Icons.lock_person_rounded, size: 45, color: pointRedColor), 
                ),
                const SizedBox(height: 20),
                const Text('캡슐', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: textColor)),
                const SizedBox(height: 8),
                const Text('특별한 순간의 감동을 다시 느껴보세요', style: TextStyle(color: textLightColor, fontSize: 14)),
                const SizedBox(height: 45),

                // 2. 이메일/비밀번호 입력 (종이 카드 느낌)
                _buildTextField(
                  controller: _emailController,
                  icon: Icons.email_outlined,
                  hintText: '이메일',
                ),
                const SizedBox(height: 15),
                _buildTextField(
                  controller: _passwordController,
                  icon: Icons.key_outlined,
                  hintText: '비밀번호',
                  isPassword: true,
                ),
                const SizedBox(height: 35),

                // 3. 일반 로그인 버튼 (깊은 다크 브라운/먹색)
                SizedBox(
                  width: double.infinity, height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: textColor, 
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), 
                      elevation: 2,
                    ),
                    onPressed: _handleLogin,
                    child: const Text('기록 꺼내보기', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.5)),
                  ),
                ),
                const SizedBox(height: 25),

                // 구분선
                const Row(
                  children: [
                    Expanded(child: Divider(thickness: 1, color: Color(0xFFD6D1C4))),
                    Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: Text('간편하게 열기', style: TextStyle(color: textLightColor, fontSize: 12))),
                    Expanded(child: Divider(thickness: 1, color: Color(0xFFD6D1C4))),
                  ],
                ),
                const SizedBox(height: 20),

                // 카카오 로그인
                _buildSocialButton(
                  color: const Color(0xFFFEE500),
                  textColor: const Color(0xFF3C1E1E),
                  icon: Icons.chat_bubble,
                  text: '카카오로 시작하기',
                  onPressed: () => _handleSocialLogin('카카오'),
                ),
                const SizedBox(height: 12),

                // 구글 로그인
                _buildSocialButton(
                  color: Colors.white,
                  textColor: textColor,
                  icon: Icons.g_mobiledata,
                  iconColor: Colors.red,
                  text: 'Google로 시작하기',
                  isBordered: true,
                  onPressed: () => _handleSocialLogin('구글'),
                ),

                const SizedBox(height: 35),

                // 4. 회원가입 이동
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('아직 기록을 남기지 않으셨나요?', style: TextStyle(color: textLightColor)),
                    TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpPage())),
                      child: const Text('회원가입 시작하기', style: TextStyle(fontWeight: FontWeight.bold, color: pointRedColor)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 텍스트 필드 공통 위젯
  Widget _buildTextField({required TextEditingController controller, required IconData icon, required String hintText, bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Color(0xFF2E2B2A)),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF7A756D)), 
        hintText: hintText, 
        hintStyle: const TextStyle(color: Color(0xFFA8A398)),
        filled: true, 
        fillColor: const Color(0xFFFAF9F6), // 카드 배경색
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE5E0D8))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE5E0D8))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF2E2B2A))),
      ),
    );
  }

  // 소셜 로그인 버튼 공통 위젯
  Widget _buildSocialButton({required Color color, required Color textColor, required IconData icon, Color? iconColor, required String text, bool isBordered = false, required VoidCallback onPressed}) {
    return SizedBox(
      width: double.infinity, height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color, 
          foregroundColor: textColor, 
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), 
          side: isBordered ? const BorderSide(color: Color(0xFFD6D1C4), width: 1) : BorderSide.none, 
          elevation: isBordered ? 0 : 1,
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon == Icons.g_mobiledata) // 구글 아이콘을 위해 특별히 사이즈 조정
              Container(padding: const EdgeInsets.all(2), decoration: BoxDecoration(color: Colors.red[50], shape: BoxShape.circle), child: Icon(icon, color: iconColor ?? textColor, size: 24))
            else
              Icon(icon, size: 18, color: iconColor ?? textColor), 
            const SizedBox(width: 10),
            Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}


// 회원가입 화면 

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nicknameController = TextEditingController();

  void _handleSignUp() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty || _nicknameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('모든 기록을 채워주세요. 🖋️')));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('회원가입이 완료되었습니다. 로그인 해주세요.')));
    Navigator.pop(context); 
  }

  @override
  Widget build(BuildContext context) {
    const Color textColor = Color(0xFF2E2B2A);
    const Color textLightColor = Color(0xFF7A756D);
    const Color pointRedColor = Color(0xFFA14040);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F1EA),
      appBar: AppBar(
        title: const Text('기록자 등록', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        backgroundColor: Colors.transparent,
        foregroundColor: textColor,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('환영합니다', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: textColor)),
              const SizedBox(height: 8),
              const Text('미래의 나에게 남길 소중한 생각을 적어주세요.', style: TextStyle(color: textLightColor, height: 1.5)),
              const SizedBox(height: 40),

              _buildLabel('여행자 이름 (닉네임)'),
              _buildTextField(controller: _nicknameController, icon: Icons.person_outline, hintText: '사용할 닉네임'),
              const SizedBox(height: 20),

              _buildLabel('이메일'),
              _buildTextField(controller: _emailController, icon: Icons.email_outlined, hintText: 'example@email.com'),
              const SizedBox(height: 20),

              _buildLabel('비밀번호'),
              _buildTextField(controller: _passwordController, icon: Icons.vpn_key_outlined, hintText: '6자리 이상 입력', isPassword: true),
              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity, height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pointRedColor, // 가입 버튼은 붉은 인장 색상으로 강조
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), 
                    elevation: 2
                  ),
                  onPressed: _handleSignUp,
                  child: const Text('회원가입 완료하기', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.0)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF2E2B2A))),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required IconData icon, required String hintText, bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Color(0xFF2E2B2A)),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF7A756D)), 
        hintText: hintText, 
        hintStyle: const TextStyle(color: Color(0xFFA8A398)),
        filled: true, 
        fillColor: const Color(0xFFFAF9F6),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE5E0D8))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE5E0D8))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF2E2B2A))),
      ),
    );
  }
}


// 🗺️ 메인 네비게이션 (로그인 후 화면 - 임시)

class MainNavigationPage extends StatelessWidget {
  const MainNavigationPage({super.key});
  @override 
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F1EA), 
    appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Color(0xFF2E2B2A))),
    body: const Center(child: Text('타임캡슐 메인 화면 (지도 및 추억 컬렉션)', style: TextStyle(color: Color(0xFF2E2B2A), fontSize: 16)))
  );
}