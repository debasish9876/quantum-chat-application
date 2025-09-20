import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:io';

void main() {
  runApp(QuantumChatApp());
}

class QuantumChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuantumChat',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Color(0xFF0A0B1E),
        fontFamily: 'Segoe UI',
      ),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _controller.forward();

    // Navigate to WebView after splash
    Future.delayed(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => WebViewScreen(),
          transitionDuration: Duration(milliseconds: 800),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0B1E),
              Color(0xFF1E1B4B),
              Color(0xFF3730A3),
              Color(0xFF1E40AF),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Quantum Logo Animation
                      Container(
                        padding: EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.blue.withOpacity(0.3),
                              Colors.transparent,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.4),
                              spreadRadius: 15,
                              blurRadius: 40,
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer rotating ring
                            Transform.rotate(
                              angle: _controller.value * 6.28,
                              child: Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.blue[300]!.withOpacity(0.5),
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                            // Inner counter-rotating ring
                            Transform.rotate(
                              angle: -_controller.value * 4.18,
                              child: Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.cyan[300]!.withOpacity(0.7),
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            // Center security icon
                            Icon(
                              Icons.security,
                              size: 50,
                              color: Colors.blue[300],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 40),

                      // App title with glow effect
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [Colors.blue[300]!, Colors.cyan[300]!],
                          ).createShader(bounds),
                          child: Text(
                            'QuantumChat',
                            style: TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      // Subtitle
                      Text(
                        'The Future of Secure Messaging',
                        style: TextStyle(
                          color: Colors.blue[200],
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1,
                        ),
                      ),

                      SizedBox(height: 60),

                      // Loading animation
                      Container(
                        width: 200,
                        height: 4,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          color: Colors.white.withOpacity(0.1),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width: 200 * _controller.value,
                              height: 4,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2),
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.blue[400]!,
                                    Colors.cyan[300]!,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blue.withOpacity(0.5),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20),

                      Text(
                        'Initializing quantum encryption...',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class WebViewScreen extends StatefulWidget {
  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late WebViewController _controller;
  bool _isLoading = true;
  bool _hasError = false;
  String _currentUrl = 'https://quantum-chat-application.vercel.app/';

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF0A0B1E))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading progress if needed
          },
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
              _hasError = false;
              _currentUrl = url;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });

            // Inject custom CSS for better mobile experience
            _controller.runJavaScript('''
              // Add mobile optimizations
              var meta = document.createElement('meta');
              meta.name = 'viewport';
              meta.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';
              document.getElementsByTagName('head')[0].appendChild(meta);
              
              // Improve touch targets
              var style = document.createElement('style');
              style.innerHTML = `
                * { 
                  -webkit-tap-highlight-color: rgba(0,0,0,0); 
                  -webkit-touch-callout: none;
                  -webkit-user-select: none;
                  user-select: none;
                }
                button, a, input, textarea { 
                  -webkit-user-select: text;
                  user-select: text;
                }
                body { 
                  overflow-x: hidden; 
                  -webkit-overflow-scrolling: touch;
                }
              `;
              document.head.appendChild(style);
            ''');
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
              _hasError = true;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(_currentUrl));
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (await _controller.canGoBack()) {
          _controller.goBack();
          return false;
        }
        return _showExitDialog();
      },
      child: Scaffold(
        backgroundColor: Color(0xFF0A0B1E),
        body: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Container(
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E1B4B), Color(0xFF3730A3)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                      onPressed: () async {
                        if (await _controller.canGoBack()) {
                          _controller.goBack();
                        }
                      },
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.security, color: Colors.blue[300], size: 20),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'QuantumChat',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (_isLoading)
                                  Text(
                                    'Loading...',
                                    style: TextStyle(
                                      color: Colors.blue[300],
                                      fontSize: 11,
                                    ),
                                  )
                                else
                                  Row(
                                    children: [
                                      Icon(Icons.lock, color: Colors.green[400], size: 12),
                                      SizedBox(width: 4),
                                      Text(
                                        'Secure Connection',
                                        style: TextStyle(
                                          color: Colors.green[400],
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.refresh, color: Colors.white),
                      onPressed: () => _controller.reload(),
                    ),
                    PopupMenuButton<String>(
                      icon: Icon(Icons.more_vert, color: Colors.white),
                      color: Color(0xFF1E1B4B),
                      onSelected: _handleMenuAction,
                      itemBuilder: (BuildContext context) => [
                        PopupMenuItem(
                          value: 'home',
                          child: Row(
                            children: [
                              Icon(Icons.home, color: Colors.white, size: 20),
                              SizedBox(width: 10),
                              Text('Home', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'forward',
                          child: Row(
                            children: [
                              Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
                              SizedBox(width: 10),
                              Text('Forward', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'share',
                          child: Row(
                            children: [
                              Icon(Icons.share, color: Colors.white, size: 20),
                              SizedBox(width: 10),
                              Text('Share', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'desktop',
                          child: Row(
                            children: [
                              Icon(Icons.desktop_windows, color: Colors.white, size: 20),
                              SizedBox(width: 10),
                              Text('Desktop Site', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Loading indicator
              if (_isLoading)
                Container(
                  height: 3,
                  child: LinearProgressIndicator(
                    backgroundColor: Colors.blue.withOpacity(0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue[400]!),
                  ),
                ),

              // WebView content
              Expanded(
                child: _hasError ? _buildErrorWidget() : _buildWebView(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWebView() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: ClipRRect(
        child: WebViewWidget(controller: _controller),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      padding: EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.wifi_off,
            size: 80,
            color: Colors.grey[400],
          ),
          SizedBox(height: 30),
          Text(
            'Connection Error',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 15),
          Text(
            'Unable to load QuantumChat. Please check your internet connection and try again.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 16,
              height: 1.5,
            ),
          ),
          SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _hasError = false;
                _isLoading = true;
              });
              _controller.reload();
            },
            icon: Icon(Icons.refresh, color: Colors.white),
            label: Text('Try Again', style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[600],
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuAction(String action) async {
    switch (action) {
      case 'home':
        _controller.loadRequest(Uri.parse('https://quantum-chat-application.vercel.app/'));
        break;
      case 'forward':
        if (await _controller.canGoForward()) {
          _controller.goForward();
        }
        break;
      case 'share':
        _showShareDialog();
        break;
      case 'desktop':
        _controller.runJavaScript('''
          // Request desktop site
          var viewport = document.querySelector("meta[name=viewport]");
          if (viewport) {
            viewport.content = "width=1024";
          }
        ''');
        _controller.reload();
        break;
    }
  }

  void _showShareDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF1E1B4B),
        title: Text(
          'Share QuantumChat',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Share this secure messaging platform with others:',
              style: TextStyle(color: Colors.grey[300]),
            ),
            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                _currentUrl,
                style: TextStyle(
                  color: Colors.blue[300],
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _currentUrl));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Link copied to clipboard'),
                  backgroundColor: Colors.blue[600],
                ),
              );
            },
            child: Text('Copy Link', style: TextStyle(color: Colors.blue[400])),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close', style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  Future<bool> _showExitDialog() async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF1E1B4B),
        title: Text(
          'Exit QuantumChat?',
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to exit the app?',
          style: TextStyle(color: Colors.grey[300]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Exit', style: TextStyle(color: Colors.red[400])),
          ),
        ],
      ),
    ) ?? false;
  }
}