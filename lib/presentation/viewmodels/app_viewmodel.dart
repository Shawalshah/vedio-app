import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/models/video_model.dart';
import '../../data/services/storage_service.dart';

/// Main App ViewModel - Manages global app state
class AppViewModel extends ChangeNotifier {
  final StorageService _storageService;
  
  AppViewModel(this._storageService);
  
  bool _isLoading = true;
  bool _isOnboardingComplete = false;
  UserModel? _currentUser;
  List<VideoModel> _videos = [];
  List<VideoModel> _userVideos = [];
  int _selectedBottomNavIndex = 0;
  
  // Getters
  bool get isLoading => _isLoading;
  bool get isOnboardingComplete => _isOnboardingComplete;
  UserModel? get currentUser => _currentUser;
  List<VideoModel> get videos => _videos;
  List<VideoModel> get userVideos => _userVideos;
  int get selectedBottomNavIndex => _selectedBottomNavIndex;
  
  /// Get new arrivals (videos from last 24 hours)
  List<VideoModel> get newArrivals {
    final now = DateTime.now();
    return _videos.where((video) {
      final difference = now.difference(video.uploadedAt);
      return difference.inHours < 24;
    }).toList();
  }
  
  /// Initialize app state
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    
    await _storageService.init();
    _isOnboardingComplete = _storageService.isOnboardingComplete;
    
    // Load demo user if exists
    if (_storageService.userId != null) {
      _currentUser = UserModel(
        id: _storageService.userId!,
        name: _storageService.userName ?? 'User',
        email: _storageService.userEmail ?? 'user@email.com',
        avatarUrl: _storageService.userAvatar ?? '',
        isPremium: _storageService.isPremium,
      );
    } else {
      // Create demo user
      _currentUser = UserModel(
        id: 'demo_user_001',
        name: 'John Doe',
        email: 'john.doe@email.com',
        avatarUrl: '',
        isPremium: false,
        totalVideos: 12,
        totalViews: 45600,
        earnings: 234.50,
      );
      await _storageService.saveUserData(
        id: _currentUser!.id,
        name: _currentUser!.name,
        email: _currentUser!.email,
      );
    }
    
    // Load demo videos
    _loadDemoVideos();
    
    _isLoading = false;
    notifyListeners();
  }
  
  /// Load demo videos for testing
  void _loadDemoVideos() {
    final now = DateTime.now();
    
    _videos = [
      VideoModel(
        id: '1',
        title: 'Amazing Sunset Timelapse',
        thumbnailUrl: 'https://picsum.photos/seed/video1/400/225',
        videoUrl: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
        category: 'All Ages',
        uploaderId: 'demo_user_001',
        uploaderName: 'John Doe',
        uploaderAvatar: '',
        uploadedAt: now.subtract(const Duration(hours: 2)),
        views: 1250,
        likes: 89,
        duration: const Duration(minutes: 3, seconds: 45),
      ),
      VideoModel(
        id: '2',
        title: 'Kids Learning ABC',
        thumbnailUrl: 'https://picsum.photos/seed/video2/400/225',
        videoUrl: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
        category: 'Child',
        uploaderId: 'user_002',
        uploaderName: 'Sarah Smith',
        uploaderAvatar: '',
        uploadedAt: now.subtract(const Duration(hours: 5)),
        views: 8500,
        likes: 450,
        duration: const Duration(minutes: 10, seconds: 20),
      ),
      VideoModel(
        id: '3',
        title: 'Professional Cooking Tips',
        thumbnailUrl: 'https://picsum.photos/seed/video3/400/225',
        videoUrl: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
        category: 'Adult',
        uploaderId: 'user_003',
        uploaderName: 'Chef Mike',
        uploaderAvatar: '',
        uploadedAt: now.subtract(const Duration(hours: 12)),
        views: 25000,
        likes: 1200,
        duration: const Duration(minutes: 15, seconds: 30),
      ),
      VideoModel(
        id: '4',
        title: 'Morning Yoga for Seniors',
        thumbnailUrl: 'https://picsum.photos/seed/video4/400/225',
        videoUrl: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
        category: 'Old Age',
        uploaderId: 'user_004',
        uploaderName: 'Dr. Emma',
        uploaderAvatar: '',
        uploadedAt: now.subtract(const Duration(hours: 18)),
        views: 5600,
        likes: 320,
        duration: const Duration(minutes: 25, seconds: 0),
      ),
      VideoModel(
        id: '5',
        title: 'Fun Science Experiments',
        thumbnailUrl: 'https://picsum.photos/seed/video5/400/225',
        videoUrl: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
        category: 'Child',
        uploaderId: 'demo_user_001',
        uploaderName: 'John Doe',
        uploaderAvatar: '',
        uploadedAt: now.subtract(const Duration(days: 2)),
        views: 12500,
        likes: 890,
        duration: const Duration(minutes: 8, seconds: 15),
      ),
      VideoModel(
        id: '6',
        title: 'Tech Review: Latest Gadgets',
        thumbnailUrl: 'https://picsum.photos/seed/video6/400/225',
        videoUrl: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
        category: 'Adult',
        uploaderId: 'user_005',
        uploaderName: 'Tech Guru',
        uploaderAvatar: '',
        uploadedAt: now.subtract(const Duration(days: 3)),
        views: 45000,
        likes: 2500,
        duration: const Duration(minutes: 12, seconds: 45),
      ),
    ];
    
    // Filter user videos
    _userVideos = _videos.where((v) => v.uploaderId == _currentUser?.id).toList();
  }
  
  /// Complete onboarding
  Future<void> completeOnboarding() async {
    await _storageService.setOnboardingComplete(true);
    _isOnboardingComplete = true;
    notifyListeners();
  }
  
  /// Update selected bottom nav index
  void setSelectedBottomNavIndex(int index) {
    _selectedBottomNavIndex = index;
    notifyListeners();
  }
  
  /// Update user profile
  Future<void> updateUserProfile({
    String? name,
    String? email,
    String? avatarUrl,
  }) async {
    if (_currentUser == null) return;
    
    _currentUser = _currentUser!.copyWith(
      name: name ?? _currentUser!.name,
      email: email ?? _currentUser!.email,
      avatarUrl: avatarUrl ?? _currentUser!.avatarUrl,
    );
    
    await _storageService.saveUserData(
      id: _currentUser!.id,
      name: _currentUser!.name,
      email: _currentUser!.email,
      avatar: _currentUser!.avatarUrl,
    );
    
    notifyListeners();
  }
  
  /// Add new video
  void addVideo(VideoModel video) {
    _videos.insert(0, video);
    if (video.uploaderId == _currentUser?.id) {
      _userVideos.insert(0, video);
    }
    notifyListeners();
  }
  
  /// Delete video
  void deleteVideo(String videoId) {
    _videos.removeWhere((v) => v.id == videoId);
    _userVideos.removeWhere((v) => v.id == videoId);
    notifyListeners();
  }
}
