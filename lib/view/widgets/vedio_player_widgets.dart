// import 'dart:async';
// import 'package:e_learning_app/view/vedio_playerScreen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:video_player/video_player.dart';

// class VideoPlayerScreen extends StatefulWidget {
//   final String videoUrl;
//   final String videoName;
//   final String? courseDescription;

//   const VideoPlayerScreen({
//     super.key,
//     required this.videoUrl,
//     required this.videoName,
//     this.courseDescription,
//   });

//   @override
//   State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
// }

// class _VideoPlayerScreenState extends State<VideoPlayerScreen>
//     with SingleTickerProviderStateMixin {
//   late VideoPlayerController _controller;
//   bool _isError = false;
//   bool _isFullscreen = false;
//   bool _showControls = true;
//   Timer? _hideControlsTimer;
//   late AnimationController _playPauseAnimController;

//   @override
//   void initState() {
//     super.initState();
//     _playPauseAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//     _initializePlayer();
//   }

//   void _initializePlayer() {
//     _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
//       ..initialize()
//           .then((_) {
//             if (!mounted) return;
//             setState(() {});
//             _controller.play();
//             _playPauseAnimController.forward();
//             _startHideControlsTimer();
//           })
//           .catchError((error) {
//             if (mounted) setState(() => _isError = true);
//           });
//   }

//   void _startHideControlsTimer() {
//     _hideControlsTimer?.cancel();
//     _hideControlsTimer = Timer(const Duration(seconds: 3), () {
//       if (mounted && _controller.value.isPlaying) {
//         setState(() => _showControls = false);
//       }
//     });
//   }

//   void _togglePlayPause() {
//     if (_controller.value.isPlaying) {
//       _controller.pause();
//       _playPauseAnimController.reverse();
//       _hideControlsTimer?.cancel();
//       setState(() => _showControls = true);
//     } else {
//       _controller.play();
//       _playPauseAnimController.forward();
//       _startHideControlsTimer();
//     }
//   }

//   void _seekRelative(Duration offset) {
//     final Duration currentPosition = _controller.value.position;

//     final Duration totalDuration = _controller.value.duration;

//     Duration newPos = currentPosition + offset;

//     // Manual clamping for Duration

//     if (newPos < Duration.zero) newPos = Duration.zero;

//     if (newPos > totalDuration) newPos = totalDuration;

//     _controller.seekTo(newPos);

//     _startHideControlsTimer();
//   }

//   void _toggleFullscreen() {
//     setState(() => _isFullscreen = !_isFullscreen);
//     if (_isFullscreen) {
//       SystemChrome.setPreferredOrientations([
//         DeviceOrientation.landscapeLeft,
//         DeviceOrientation.landscapeRight,
//       ]);
//       SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
//     } else {
//       SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
//       SystemChrome.setEnabledSystemUIMode(
//         SystemUiMode.manual,
//         overlays: SystemUiOverlay.values,
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _hideControlsTimer?.cancel();
//     _playPauseAnimController.dispose();
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: _isFullscreen
//           ? null
//           : AppBar(
//               backgroundColor: Colors.transparent,
//               elevation: 0,
//               title: Text(
//                 widget.videoName,
//                 style: const TextStyle(color: Colors.white, fontSize: 16),
//               ),
//             ),
//       body: _isFullscreen
//           ? _buildVideoArea()
//           : Column(
//               children: [
//                 _buildVideoArea(),
//                 Expanded(
//                   child: SingleChildScrollView(child: _buildInfoPanel()),
//                 ),
//               ],
//             ),
//     );
//   }

//   Widget _buildVideoArea() {
//     return AspectRatio(
//       aspectRatio: _isFullscreen
//           ? MediaQuery.of(context).size.aspectRatio
//           : 16 / 9,
//       child: GestureDetector(
//         onTap: () {
//           setState(() => _showControls = !_showControls);
//           if (_showControls) _startHideControlsTimer();
//         },
//         child: Container(
//           color: Colors.black,
//           child: Center(
//             child: _isError
//                 ? _buildErrorState()
//                 : !_controller.value.isInitialized
//                 ? const CircularProgressIndicator()
//                 : _buildPlayer(),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPlayer() {
//     return Stack(
//       alignment: Alignment.bottomCenter,
//       children: [
//         Center(
//           child: AspectRatio(
//             aspectRatio: _controller.value.aspectRatio,
//             child: VideoPlayer(_controller),
//           ),
//         ),
//         // Gradient from design file
//         AnimatedOpacity(
//           opacity: _showControls ? 1.0 : 0.0,
//           duration: const Duration(milliseconds: 250),
//           child: Container(
//             decoration: const BoxDecoration(
//               gradient: PlayerDesign.controlGradient,
//             ),
//           ),
//         ),
//         if (_showControls) ...[_buildCentreControls(), _buildBottomBar()],
//       ],
//     );
//   }

//   Widget _buildCentreControls() {
//     return Center(
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           IconControlButton(
//             icon: Icons.replay_10_rounded,
//             size: 42,
//             onTap: () => _seekRelative(const Duration(seconds: -10)),
//           ),
//           const SizedBox(width: 32),
//           PlayPauseCircle(
//             progress: _playPauseAnimController,
//             onTap: _togglePlayPause,
//           ),
//           const SizedBox(width: 32),
//           IconControlButton(
//             icon: Icons.forward_10_rounded,
//             size: 42,
//             onTap: () => _seekRelative(const Duration(seconds: 10)),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBottomBar() {
//     return Positioned(
//       bottom: 0,
//       left: 0,
//       right: 0,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         child: Column(
//           children: [
//             VideoProgressIndicator(
//               _controller,
//               allowScrubbing: true,
//               colors: const VideoProgressColors(
//                 playedColor: PlayerDesign.accentColor,
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 ValueListenableBuilder(
//                   valueListenable: _controller,
//                   builder: (context, value, _) => Text(
//                     "${_formatDuration(value.position)} / ${_formatDuration(value.duration)}",
//                     style: const TextStyle(color: Colors.white, fontSize: 12),
//                   ),
//                 ),
//                 IconControlButton(
//                   icon: _isFullscreen
//                       ? Icons.fullscreen_exit_rounded
//                       : Icons.fullscreen_rounded,
//                   size: 28,
//                   onTap: _toggleFullscreen,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoPanel() {
//     return Container(
//       width: double.infinity,
//       // Add this to ensure it fills the vertical space
//       constraints: BoxConstraints(
//         minHeight:
//             MediaQuery.of(context).size.height -
//             (MediaQuery.of(context).size.width * 9 / 16),
//       ),
//       padding: const EdgeInsets.all(24),
//       decoration: PlayerDesign.infoPanelDecoration.copyWith(
//         // Ensure the background color is solid white and corners are handled
//         color: Colors.white,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Center(
//             child: Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ),
//           const SizedBox(height: 24),
//           Text(
//             widget.videoName.replaceAll('.mp4', ''),
//             style: const TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             widget.courseDescription ?? "Video description goes here.",
//             style: TextStyle(
//               fontSize: 15,
//               color: Colors.grey[600],
//               height: 1.5,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatDuration(Duration d) {
//     final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
//     final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
//     return d.inHours > 0 ? '${d.inHours}:$m:$s' : '$m:$s';
//   }

//   Widget _buildErrorState() => Column(
//     mainAxisSize: MainAxisSize.min,
//     children: [
//       const Icon(Icons.error_outline, color: Colors.redAccent, size: 42),
//       TextButton(onPressed: _initializePlayer, child: const Text("Retry")),
//     ],
//   );
// }
