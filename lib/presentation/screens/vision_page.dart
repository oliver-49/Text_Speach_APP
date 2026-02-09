import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../../helper.dart/services/api_service.dart';
import '../../helper.dart/services/voice_service.dart';

class VisionPage extends StatefulWidget {
  final String mode;
  final String title;
  const VisionPage({super.key, required this.mode, required this.title});

  @override
  State<VisionPage> createState() => _VisionPageState();
}

class _VisionPageState extends State<VisionPage> {
  CameraController? _controller;
  String _resultText = "وجه الكاميرا واضغط للتصوير";
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
    VoiceService.speak("أنت الآن في ${widget.title}");
  }

  Future<void> _initCamera() async {
    final cams = await availableCameras();
    _controller = CameraController(cams[0], ResolutionPreset.high);
    await _controller!.initialize();
    if (mounted) setState(() {});
  }

  Future<void> _capture() async {
    if (_controller == null || _isLoading) return;
    setState(() => _isLoading = true);
    VoiceService.speak("جاري التحليل");

    final img = await _controller!.takePicture();
    final response = await ApiService.processImage(img.path, widget.mode);

    setState(() {
      _resultText = response;
      _isLoading = false;
    });
    VoiceService.speak(response);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized)
      return const Scaffold();
    return Scaffold(
      body: Stack(
        children: [
          CameraPreview(_controller!),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 250,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildWaves(),
                  const SizedBox(height: 15),
                  Text(
                    _resultText,
                      maxLines: widget.mode != "Read Text" ? 2 : 1,
                      overflow: TextOverflow.ellipsis,
                    
                      style:widget.mode!=""? const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A237E),
                    ):
                    const TextStyle(
                      fontSize: 16,
                      // fontWeight: FontWeight.bold,
                      color: Color(0xFF1A237E),
                      // overflow: TextOverflow.ellipsis,
                      
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: CircleAvatar(
                      radius: 38,
                      backgroundColor: const Color(0xFF1A237E),
                      child: IconButton(
                        onPressed: _isLoading ? null : _capture,
                        icon: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                                size: 35,
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWaves() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        8,
        (i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 4,
          height: (i.isEven) ? 35 : 20,
          decoration: BoxDecoration(
            color: Colors.blue[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
