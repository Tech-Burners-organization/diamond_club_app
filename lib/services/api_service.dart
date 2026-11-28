/*
import 'dart:io';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:whatyou_eat/services/token_service.dart';

class ApiService {
  static const String baseUrl = 'https://api.whatyoueatnext.com/api/v1';
  final Dio _dio;

  ApiService() : _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  )) {
    // Auth interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = TokenService.getAccessToken();

        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
          print('✓ Token added to request: ${options.path}');
          print('✓ Authorization header: Bearer ${token.substring(0, 20)}...');
        } else {
          print('⚠ No token found for request: ${options.path}');
        }

        return handler.next(options);
      },

      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          print('⚠ 401 Unauthorized - Token invalid or expired');
          TokenService.logout();
        }
        return handler.next(e);
      },
    ));

    // Logging interceptor
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
      requestHeader: true,
      responseHeader: false,
    ));
  }

  // Signup → returns signupToken
  Future<Map<String, dynamic>> signup({
    required String firstName,
    required String lastName,
    required String userName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post('/auth/signup', data: {
        'firstName': firstName,
        'lastName': lastName,
        'userName': userName,
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Signup successful',
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Signup failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Signup failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Forgot password OTP verify → otp-token header দিয়ে
  Future<Map<String, dynamic>> verifyOtp({
    String? signupToken,   // signup flow-এর জন্য
    String? otpToken,      // forgot password flow-এর জন্য
    required String otp,
  }) async {
    try {
      final Map<String, dynamic> headers = {};
      if (signupToken != null) headers['signup-token'] = signupToken;
      if (otpToken != null) headers['otp-token'] = otpToken;

      final response = await _dio.post(
        '/auth/verify-otp',
        data: {'otp': int.parse(otp)},
        options: Options(headers: headers),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'OTP verified successfully',
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'OTP verification failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Invalid OTP'};
      }
      return {'success': false, 'message': 'Network error. Please check your connection.'};
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Resend OTP → signup-token header দিয়ে
  Future<Map<String, dynamic>> resendOtp({
    required String signupToken,
    required String email,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/resend-otp',
        data: {'email': email},
        options: Options(headers: {'signup-token': signupToken}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'OTP resent successfully',
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to resend OTP'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to resend OTP'};
      }
      return {'success': false, 'message': 'Network error.'};
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Forgot Password
  Future<Map<String, dynamic>> forgotPassword({required String email}) async {
    try {
      final response = await _dio.post('/auth/forgot-password', data: {'email': email});
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'message': response.data['message'] ?? 'OTP sent successfully', 'data': response.data['data']};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to send OTP'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to send OTP'};
      }
      return {'success': false, 'message': 'Network error.'};
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Reset Password
  Future<Map<String, dynamic>> resetPasswordWithToken({
    required String newPassword,
    required String confirmPassword,
    required String resetToken,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/reset-password',
        data: {'newPassword': newPassword, 'confirmPassword': confirmPassword},
        options: Options(
          headers: {
            'reset-token': resetToken,       // ← 'resetToken' থেকে 'reset-token' করুন
            'Authorization': '',             // ← Bearer token override করুন (empty)
          },
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'message': response.data['message'] ?? 'Password reset successfully', 'data': response.data['data']};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to reset password'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to reset password'};
      }
      return {'success': false, 'message': 'Network error.'};
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Login API
  Future<Map<String, dynamic>> login({
    required String emailOrUsername,
    required String password,
  }) async {
    try {
      // Email কিনা check করি
      final bool isEmail = GetUtils.isEmail(emailOrUsername);

      final Map<String, dynamic> body = {
        if (isEmail) 'email': emailOrUsername
        else 'userName': emailOrUsername,
        'password': password,
      };

      print('✓ Login with ${isEmail ? "email" : "userName"}: $emailOrUsername');

      final response = await _dio.post('/auth/login', data: body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        final innerData = data['data'];

        final String? accessToken = innerData?['accessToken'];
        if (accessToken != null) {
          await TokenService.saveAccessToken(accessToken);
          return {
            'success': true,
            'message': data['message'] ?? 'Login successful',
            'data': innerData,
          };
        }
        return {'success': false, 'message': 'No access token received from server'};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Login failed'};
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Change Password
  Future<Map<String, dynamic>> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/change-password',
        data: {
          "currentPassword": currentPassword,
          "newPassword": newPassword,
          "confirmPassword": confirmPassword,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Password successfully updated',
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Password change failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to change password'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get User Profile  →  GET /api/v1/users/profile
  Future<Map<String, dynamic>> getUserProfile() async {
    try {
      final response = await _dio.get('/users/profile');   // ← fixed: users (plural)
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Profile retrieved successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to get profile',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to get profile',
        };
      }
      return {'success': false, 'message': 'Network error.'};
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Update User Profile  →  PATCH /api/v1/users/profile  (multipart/form-data)
  Future<Map<String, dynamic>> updateUserProfile({
    String? userName,
    String? firstName,
    String? lastName,
    String? bio,
    String? gender,
    String? dateOfBirth,
    String? location,
    File? profileImage,
    File? coverPhoto,
    bool removeCoverPhoto = false,
    bool removeProfileImage = false,
  }) async {
    try {
      final FormData formData = FormData();

      // ── Text fields (only send if not null) ──────────────────────────────
      if (userName != null && userName.isNotEmpty)
        formData.fields.add(MapEntry('userName', userName));
      if (firstName != null && firstName.isNotEmpty)
        formData.fields.add(MapEntry('firstName', firstName));
      if (lastName != null && lastName.isNotEmpty)
        formData.fields.add(MapEntry('lastName', lastName));
      if (bio != null)
        formData.fields.add(MapEntry('bio', bio));
      if (gender != null && gender.isNotEmpty)
        formData.fields.add(MapEntry('gender', gender));
      if (dateOfBirth != null && dateOfBirth.isNotEmpty)
        formData.fields.add(MapEntry('dateOfBirth', dateOfBirth));

      // ── Remove flags ─────────────────────────────────────────────────────
      if (removeCoverPhoto)
        formData.fields.add(const MapEntry('removeCoverPhoto', 'true'));
      if (removeProfileImage)
        formData.fields.add(const MapEntry('removeProfileImage', 'true'));

      // ── File fields ───────────────────────────────────────────────────────
      if (profileImage != null) {
        formData.files.add(MapEntry(
          'profileImage',
          await MultipartFile.fromFile(
            profileImage.path,
            filename: profileImage.path.split('/').last,
          ),
        ));
      }
      if (coverPhoto != null) {
        formData.files.add(MapEntry(
          'coverPhoto',
          await MultipartFile.fromFile(
            coverPhoto.path,
            filename: coverPhoto.path.split('/').last,
          ),
        ));
      }

      final response = await _dio.patch(
        '/users/profile',
        data: formData,
        options: Options(
          headers: {'Content-Type': 'multipart/form-data'},
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Profile updated successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to update profile',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to update profile',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

// ── Change Email: Step 1 → POST /users/profile/change-email/request ─────────
  Future<Map<String, dynamic>> changeEmailRequest({
    required String currentPassword,
    required String newEmail,
  }) async {
    try {
      final response = await _dio.post(
        '/users/profile/change-email/request',
        data: {
          'currentPassword': currentPassword,
          'newEmail': newEmail,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'OTP sent to new email',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to send OTP',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to send OTP',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // ── Change Email: Step 2 → POST /users/profile/change-email/verify ───────────
  Future<Map<String, dynamic>> changeEmailVerify({
    required int otp,
  }) async {
    try {
      final response = await _dio.post(
        '/users/profile/change-email/verify',
        data: {'otp': otp},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Email verified successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'OTP verification failed',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'OTP verification failed',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // ── Change Email: Resend OTP → POST /users/profile/change-email/resend-otp ───
  Future<Map<String, dynamic>> changeEmailResendOtp() async {
    try {
      final response = await _dio.post('/users/profile/change-email/resend-otp');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'OTP resent successfully',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to resend OTP',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to resend OTP',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Deactivate Account  →  PATCH /api/v1/users/deactivate
  Future<Map<String, dynamic>> deactivateAccount({
    required String password,
  }) async {
    try {
      final response = await _dio.patch(
        '/users/deactivate',
        data: {'password': password},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Account deactivated successfully',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to deactivate account',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to deactivate account',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Delete Account  →  DELETE /api/v1/users/delete
  Future<Map<String, dynamic>> deleteAccount({
    required String password,
  }) async {
    try {
      final response = await _dio.delete(
        '/users/delete',
        data: {'password': password},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Account deleted successfully',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to delete account',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to delete account',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Generic GET
  Future<Map<String, dynamic>> getRequest({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: queryParameters);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'message': response.data['message'] ?? 'Request successful', 'data': response.data['data']};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Request failed'};
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Generic POST
  Future<Map<String, dynamic>> postRequest({
    required String endpoint,
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await _dio.post(endpoint, data: data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'message': response.data['message'] ?? 'Request successful', 'data': response.data['data']};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Request failed'};
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Error handler
  Map<String, dynamic> _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return {'success': false, 'message': 'Connection timeout. Please check your internet connection.'};
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        final message = e.response?.data['message'] ?? 'Server error occurred';
        return {'success': false, 'message': 'Error $statusCode: $message'};
      case DioExceptionType.cancel:
        return {'success': false, 'message': 'Request was cancelled'};
      default:
        return {'success': false, 'message': 'Network error: ${e.message}'};
    }
  }

  // Create Post  →  POST /api/v1/social/posts
  Future<Map<String, dynamic>> createPost({
    required String caption,
    String? location,
    double? locationLat,
    double? locationLng,
    String visibility = 'public',
    bool allowComments = true,
    bool hideLikeCount = false,
    bool hideShareCount = false,
    int locationRating = 0,
    List<String> taggedUsers = const [],
    List<File> images = const [],
  }) async {
    try {
      final FormData formData = FormData();

      // Text fields
      formData.fields.add(MapEntry('caption', caption));
      formData.fields.add(MapEntry('visibility', visibility));
      formData.fields.add(MapEntry('allowComments', allowComments.toString()));
      formData.fields.add(MapEntry('hideLikeCount', hideLikeCount.toString()));
      formData.fields.add(MapEntry('hideShareCount', hideShareCount.toString()));
      formData.fields.add(MapEntry('locationRating', locationRating.toString()));

      if (location != null && location.isNotEmpty) {
        formData.fields.add(MapEntry('location', location));
      }
      if (locationLat != null) {
        formData.fields.add(MapEntry('locationLat', locationLat.toString()));
      }
      if (locationLng != null) {
        formData.fields.add(MapEntry('locationLng', locationLng.toString()));
      }

      // taggedUsers as JSON string: ["id1","id2"]
      if (taggedUsers.isNotEmpty) {
        formData.fields.add(MapEntry('taggedUsers', jsonEncode(taggedUsers)));
      }

      // Image files
      for (final file in images) {
        formData.files.add(MapEntry(
          'image',
          await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
        ));
      }

      final response = await _dio.post(
        '/social/posts',
        data: formData,
        options: Options(headers: {'Content-Type': 'multipart/form-data'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Post created successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to create post',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to create post',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Get Feed  →  GET /api/v1/social/feed
  Future<Map<String, dynamic>> getFeed() async {
    try {
      final response = await _dio.get('/social/feed');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to load feed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to load feed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get Comments  →  GET /api/v1/social/posts/{postId}/comments
  Future<Map<String, dynamic>> getComments({required String postId}) async {
    try {
      final response = await _dio.get('/social/posts/$postId/comments');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to load comments'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to load comments'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Save/Unsave Post  →  POST /api/v1/social/posts/{postId}/save
  Future<Map<String, dynamic>> savePost({required String postId}) async {
    try {
      final response = await _dio.post('/social/posts/$postId/save');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'saved': response.data['data']['saved'],
          'message': response.data['message'] ?? 'Done',
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Add Comment  →  POST /api/v1/social/posts/{postId}/comments
  Future<Map<String, dynamic>> addComment({
    required String postId,
    required String text,
  }) async {
    try {
      final response = await _dio.post(
        '/social/posts/$postId/comments',
        data: {'text': text},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
          'message': response.data['message'] ?? 'Comment added',
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to add comment'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to add comment'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Like/Unlike Comment  →  POST /api/v1/social/comments/{commentId}/like
  Future<Map<String, dynamic>> likeComment({required String commentId}) async {
    try {
      final response = await _dio.post('/social/comments/$commentId/like');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'liked': response.data['data']['liked'],
          'likesCount': response.data['data']['likesCount'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get Replies  →  GET /api/v1/social/comments/{commentId}/replies
  Future<Map<String, dynamic>> getReplies({required String commentId}) async {
    try {
      final response = await _dio.get('/social/comments/$commentId/replies');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'data': response.data['data']};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Add Reply  →  POST /api/v1/social/comments/{commentId}/replies
  Future<Map<String, dynamic>> addReply({
    required String commentId,
    required String text,
  }) async {
    try {
      final response = await _dio.post(
        '/social/comments/$commentId/replies',
        data: {'text': text},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
          'message': response.data['message'] ?? 'Reply added',
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Like/Unlike Post  →  POST /api/v1/social/posts/{postId}/like
  Future<Map<String, dynamic>> likePost({
    required String postId,
    String? type,
  }) async {
    try {
      final response = await _dio.post(
        '/social/posts/$postId/like',
        data: type != null ? {'type': type} : null,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'liked': response.data['data']['liked'],
          'reactionType': response.data['data']['reactionType'],
          'likesCount': response.data['data']['likesCount'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Share Post  →  POST /api/v1/social/posts/{postId}/share
  Future<Map<String, dynamic>> sharePost({required String postId}) async {
    try {
      final response = await _dio.post('/social/posts/$postId/share');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'sharesCount': response.data['data']['sharesCount'],
          'shareUrl': response.data['data']['shareUrl'],
          'message': response.data['message'] ?? 'Post shared successfully',
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to share'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to share'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get Suggested Users  →  GET /api/v1/users/suggested-for-you
  Future<Map<String, dynamic>> getSuggestedUsers({int limit = 20}) async {
    try {
      final response = await _dio.get(
        '/users/suggested-for-you',
        queryParameters: {'limit': limit},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get Post Likers  →  GET /api/v1/social/posts/{postId}/likes
  Future<Map<String, dynamic>> getPostLikers({required String postId}) async {
    try {
      final response = await _dio.get('/social/posts/$postId/likes');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get My Profile Posts  →  GET /api/v1/social/me/profile/posts
  Future<Map<String, dynamic>> getMyProfilePosts({String tab = 'all'}) async {
    try {
      final response = await _dio.get(
        '/social/me/profile/posts',
        queryParameters: {'tab': tab},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to load posts'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Delete Post  →  DELETE /api/v1/social/posts/{postId}
  Future<Map<String, dynamic>> deletePost({required String postId}) async {
    try {
      final response = await _dio.delete('/social/posts/$postId');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Post deleted successfully',
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to delete post'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed to delete post'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get Other User's Profile  →  GET /api/v1/social/users/{userId}/profile
  Future<Map<String, dynamic>> getUserProfileById({
    required String userId,
  }) async {
    try {
      final response = await _dio.get('/social/users/$userId/profile');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Profile fetched successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to get profile',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to get profile',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Get Other User's Profile Posts  →  GET /api/v1/social/users/{userId}/profile/posts?tab=all
  Future<Map<String, dynamic>> getUserProfilePostsById({
    required String userId,
    String tab = 'all',
  }) async {
    try {
      final response = await _dio.get(
        '/social/users/$userId/profile/posts',
        queryParameters: {'tab': tab},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Posts fetched successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to get posts',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to get posts',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Follow / Unfollow User  →  POST /api/v1/social/users/{targetUserId}/follow
  Future<Map<String, dynamic>> followUser({required String targetUserId}) async {
    try {
      final response = await _dio.post('/social/users/$targetUserId/follow');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'following': response.data['data']['following'],
          'message': response.data['message'] ?? 'Done',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to follow',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to follow',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Get My Followers  →  GET /api/v1/social/me/followers
  Future<Map<String, dynamic>> getMyFollowers() async {
    try {
      final response = await _dio.get('/social/me/followers');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get My Following  →  GET /api/v1/social/me/following
  Future<Map<String, dynamic>> getMyFollowing() async {
    try {
      final response = await _dio.get('/social/me/following');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get User Followers by ID  →  GET /api/v1/social/users/{userId}/followers
  Future<Map<String, dynamic>> getUserFollowers({required String userId}) async {
    try {
      final response = await _dio.get('/social/users/$userId/followers');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get User Following by ID  →  GET /api/v1/social/users/{userId}/following
  Future<Map<String, dynamic>> getUserFollowing({required String userId}) async {
    try {
      final response = await _dio.get('/social/users/$userId/following');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Send Message → POST /api/v1/social/messages/{receiverId}
  Future<Map<String, dynamic>> sendMessage({
    required String receiverId,
    required String text,
    String? replyToId,
    File? imageFile,
  }) async {
    try {
      final formData = FormData();

      if (text.isNotEmpty) {
        formData.fields.add(MapEntry('text', text));
      }

      // ✅ শুধু valid id থাকলেই পাঠাবে
      if (replyToId != null && replyToId.isNotEmpty) {
        formData.fields.add(MapEntry('replyTo', replyToId));
      }

      if (imageFile != null) {
        formData.files.add(MapEntry(
          'image',
          await MultipartFile.fromFile(
            imageFile.path,
            filename: imageFile.path.split('/').last,
          ),
        ));
      }

      final response = await _dio.post(
        '/social/messages/$receiverId',
        data: formData,
        options: Options(headers: {'Content-Type': 'multipart/form-data'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
          'message': response.data['message'] ?? 'Message sent successfully',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to send',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to send',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // DELETE Message → DELETE /api/v1/social/messages/{messageId}
  Future<Map<String, dynamic>> deleteMessage({
    required String messageId,
  }) async {
    try {
      final response = await _dio.delete('/social/messages/$messageId');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true};
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to delete',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to delete',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Document only → POST /api/v1/social/messages/{receiverId}
  Future<Map<String, dynamic>> sendDocumentOnly({
    required String receiverId,
    required File docFile,
    String? replyToId,
  }) async {
    try {
      final formData = FormData();

      // ✅ শুধু valid id থাকলেই পাঠাবে
      if (replyToId != null && replyToId.isNotEmpty) {
        formData.fields.add(MapEntry('replyTo', replyToId));
      }

      formData.files.add(MapEntry(
        'document',
        await MultipartFile.fromFile(
          docFile.path,
          filename: docFile.path.split('/').last,
        ),
      ));

      final response = await _dio.post(
        '/social/messages/$receiverId',
        data: formData,
        options: Options(headers: {'Content-Type': 'multipart/form-data'}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
          'message': response.data['message'] ?? 'Document sent successfully',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to send document',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to send',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Mark Conversation as Read → POST /api/v1/social/messages/conversations/{conversationId}/read
  Future<Map<String, dynamic>> markAsRead({
    required String conversationId,
  }) async {
    try {
      final response = await _dio.post(
        '/social/messages/conversations/$conversationId/read',
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true};
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Get Inbox  →  GET /api/v1/social/messages/inbox
  Future<Map<String, dynamic>> getInbox() async {
    try {
      final response = await _dio.get('/social/messages/inbox');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to load inbox'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get Conversation Messages  →  GET /api/v1/social/messages/conversations/{conversationId}
  Future<Map<String, dynamic>> getConversationMessages({
    required String conversationId,
  }) async {
    try {
      final response = await _dio.get('/social/messages/conversations/$conversationId');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed to load messages'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Get Notifications → GET /api/v1/notifications
  Future<Map<String, dynamic>> getNotifications({int page = 1, int limit = 20}) async {
    try {
      final response = await _dio.get(
        '/notifications',
        queryParameters: {'page': page, 'limit': limit},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'] ?? [],
          'meta': response.data['meta'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Get Unread Count → GET /api/v1/notifications/unread-count
  Future<int> getUnreadCount() async {
    try {
      final response = await _dio.get('/notifications/unread-count');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data['unreadCount'] ?? 0;
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  // Mark Read → POST /api/v1/notifications/mark-read
  // Pass empty list to mark ALL as read, or pass specific ids
  Future<Map<String, dynamic>> markNotificationsRead({List<String>? ids}) async {
    try {
      final Map<String, dynamic> body = {};
      if (ids != null && ids.isNotEmpty) {
        body['ids'] = ids;
      }
      final response = await _dio.post('/notifications/mark-read', data: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Delete Single → DELETE /api/v1/notifications/{id}
  Future<Map<String, dynamic>> deleteNotification({required String id}) async {
    try {
      final response = await _dio.delete('/notifications/$id');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Delete Multiple → POST /api/v1/notifications/delete-multiple
  // Pass empty list to delete ALL
  Future<Map<String, dynamic>> deleteMultipleNotifications({List<String>? ids}) async {
    try {
      final Map<String, dynamic> body = {};
      if (ids != null && ids.isNotEmpty) {
        body['ids'] = ids;
      }
      final response = await _dio.post('/notifications/delete-multiple', data: body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true};
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred'};
    }
  }

  // Block / Unblock User  →  PATCH /api/v1/users/profile/block
  Future<Map<String, dynamic>> blockUnblockUser({
    required String targetUserId,
    required bool enabled,  // true = block, false = unblock
  }) async {
    try {
      final response = await _dio.patch(
        '/users/profile/block',
        data: {
          'targetUserId': targetUserId,
          'enabled': enabled,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Done',
          'isBlocked': response.data['data']['isBlocked'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Search → GET /api/v1/social/search
  Future<Map<String, dynamic>> search({
    required String query,
    int limit = 10,
    String type = 'all',
  }) async {
    try {
      final response = await _dio.get(
        '/social/search',
        queryParameters: {'query': query, 'limit': limit, 'type': type},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {'success': false, 'message': response.data['message'] ?? 'Failed'};
    } on DioException catch (e) {
      if (e.response != null) {
        return {'success': false, 'message': e.response?.data['message'] ?? 'Failed'};
      }
      return _handleDioError(e);
    } catch (e) {
      return {'success': false, 'message': 'An unexpected error occurred: ${e.toString()}'};
    }
  }

  // Start Live Stream  →  POST /api/v1/live/start
  Future<Map<String, dynamic>> startLiveStream({
    required String audience,
    bool allowComments = true,
  }) async {
    try {
      final response = await _dio.post(
        '/live/start',
        data: {
          'audience': audience,
          'allowComments': allowComments,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'];
        return {
          'success': true,
          'message': response.data['message'] ?? 'Live stream started successfully',
          'live': data?['live'],
          'appId': data?['appId'],
          'token': data?['token'],
          'account': data?['account'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to start live stream',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to start live stream',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // End Live Stream  →  POST /api/v1/live/{liveId}/end
  Future<Map<String, dynamic>> endLiveStream({required String streamId}) async {
    try {
      final response = await _dio.post('/live/$streamId/end');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Live stream ended successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to end live stream',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to end live stream',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Join Live Stream (as viewer)  →  POST /api/v1/live/{liveId}/join
  Future<Map<String, dynamic>> joinLiveStream({required String liveId}) async {
    try {
      final response = await _dio.post('/live/$liveId/join');
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data['data'];
        return {
          'success': true,
          'message': response.data['message'] ?? 'Joined live stream successfully',
          'live': data?['live'],
          'appId': data?['appId'],
          'token': data?['token'],
          'account': data?['account'],
          'viewerCount': data?['viewerCount'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to join live stream',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to join live stream',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Leave Live Stream (as viewer)  →  POST /api/v1/live/{liveId}/leave
  Future<Map<String, dynamic>> leaveLiveStream({required String liveId}) async {
    try {
      final response = await _dio.post('/live/$liveId/leave');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Left live stream successfully',
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to leave live stream',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to leave live stream',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Post a comment on a live stream  →  POST /api/v1/live/{liveId}/comments
  // Confirmed from the Postman collection: body is { "text": "..." }.
  // The saved comment is broadcast back to everyone in the live's socket
  // room via the `live:comment` event — this call itself doesn't return
  // the comment to render locally, so callers should rely on that socket
  // event to update their UI rather than the response of this call.
  Future<Map<String, dynamic>> postLiveComment({
    required String liveId,
    required String text,
  }) async {
    try {
      final response = await _dio.post(
        '/live/$liveId/comments',
        data: {'text': text},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ?? 'Comment posted successfully',
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to post comment',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to post comment',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Get currently active live streams  →  GET /api/v1/live/active
  // Use this on the home screen to show whether any live stream is
  // currently active — no socket event is needed for this.
  Future<Map<String, dynamic>> getActiveLiveStreams() async {
    try {
      final response = await _dio.get('/live/active');
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to load active live streams',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to load active live streams',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Toggle global commenting on/off for a live stream (host only)
  // → POST /api/v1/live/{liveId}/toggle-commenting
  Future<Map<String, dynamic>> toggleCommenting({
    required String liveId,
    required bool enabled,
  }) async {
    try {
      final response = await _dio.post(
        '/live/$liveId/toggle-commenting',
        data: {'enabled': enabled},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ??
              (enabled ? 'Commenting turned on' : 'Commenting turned off'),
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to update commenting',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to update commenting',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }

  // Mute / unmute a specific viewer on a live stream (host only)
  // → POST /api/v1/live/{liveId}/mute-viewer
  Future<Map<String, dynamic>> muteLiveViewer({
    required String liveId,
    required String viewerId,
    required bool enabled, // true = mute, false = unmute
  }) async {
    try {
      final response = await _dio.post(
        '/live/$liveId/mute-viewer',
        data: {
          'viewerId': viewerId,
          'enabled': enabled,
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': true,
          'message': response.data['message'] ??
              (enabled ? 'Viewer muted' : 'Viewer unmuted'),
          'data': response.data['data'],
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Failed to update viewer',
      };
    } on DioException catch (e) {
      if (e.response != null) {
        return {
          'success': false,
          'message': e.response?.data['message'] ?? 'Failed to update viewer',
        };
      }
      return _handleDioError(e);
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred: ${e.toString()}',
      };
    }
  }
}*/
