import 'package:flutter/material.dart';
// NOTE: Uncomment the line below after adding 'image_picker' to pubspec.yaml
// import 'package:image_picker/image_picker.dart';



// ============================================================================
// MAIN CONTROLLER
// ============================================================================
class MainAppController extends StatefulWidget {
  const MainAppController({super.key});

  @override
  State<MainAppController> createState() => _MainAppControllerState();
}

class _MainAppControllerState extends State<MainAppController> {
  int _currentIndex = 0;

  // We use IndexedStack to keep the state of tabs (inputs, photos) alive
  // when switching between them.
  final List<Widget> _pages = [
    const DashboardTab(),
    const RemoteCheckInTab(), // Now Stateful
    const ProfileTab(),       // Now Stateful
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5B67CA),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fact_check_rounded),
            label: 'Check-In',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// TAB 1: ATTENDANCE DASHBOARD (Unchanged mostly, just UI)
// ============================================================================
class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Attendance Dashboard",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: const NetworkImage("https://i.pravatar.cc/150?img=9"),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Status Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFAEB8FE), Color(0xFF8893F2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF8893F2).withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check, color: Color(0xFF5B67CA), size: 28),
                    ),
                    const SizedBox(width: 16),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Today's Status",
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Checked In",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "9:30 AM - Online Learning",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Stats
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStatItem("Total Classes", "45", Colors.purple),
                    _buildDivider(),
                    _buildStatItem("Present", "40", Colors.blue, sub: "(88%)"),
                    _buildDivider(),
                    _buildStatItem("Absent", "5", Colors.orange),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Attendance History",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildHistoryCard("Math 101", "Oct 26 - Present", 0.9, Colors.green),
              _buildHistoryCard("History 202", "Oct 25 - Absent", 0.3, Colors.redAccent),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String count, Color color, {String? sub}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8, height: 8,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: 2)),
            ),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            if (sub != null)
              Text(" $sub", style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildDivider() => Container(height: 30, width: 1, color: Colors.grey[200]);

  Widget _buildHistoryCard(String subject, String date, double progress, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(color == Colors.redAccent ? Icons.close : Icons.check, color: color, size: 16),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// TAB 2: REMOTE CHECK-IN (INTERACTIVE)
// ============================================================================
class RemoteCheckInTab extends StatefulWidget {
  const RemoteCheckInTab({super.key});

  @override
  State<RemoteCheckInTab> createState() => _RemoteCheckInTabState();
}

class _RemoteCheckInTabState extends State<RemoteCheckInTab> {
  // Store file paths or status
  String? _idPhotoPath;
  String? _roomPhotoPath;
  bool _isLocationActive = false;
  
  // Simulation method - In a real app, use ImagePicker()
  Future<void> _handleCameraClick(bool isIdPhoto) async {
    // Show loading
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (c) => const Center(child: CircularProgressIndicator())
    );

    // Simulate Network/Camera Delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Logic to use Real Camera if available:
    /*
    final ImagePicker picker = ImagePicker();
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if(photo != null) {
       setState(() {
         if (isIdPhoto) _idPhotoPath = photo.path;
         else _roomPhotoPath = photo.path;
       });
    }
    */

    // MOCK RESULT for Demo:
    if(mounted) {
      Navigator.pop(context); // Close loader
      setState(() {
        if(isIdPhoto) {
          _idPhotoPath = "mock_path_id"; // Just a flag to say we have it
        } else {
          _roomPhotoPath = "mock_path_room";
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Photo captured successfully!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Mark Attendance", style: TextStyle(color: Colors.black, fontSize: 17, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Column(
                children: [
                  Text("Remote Learning Check-in", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  SizedBox(height: 4),
                  Text("Verify your presence and readiness.", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Camera Capture Section
            const Text("Camera Capture", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildCaptureCard(
                    "Class ID Photo", 
                    Icons.badge, 
                    _idPhotoPath != null, 
                    () => _handleCameraClick(true)
                  )
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildCaptureCard(
                    "Room Setup", 
                    Icons.monitor, 
                    _roomPhotoPath != null, 
                    () => _handleCameraClick(false)
                  )
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Live Location
            const Text("Live Location", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                setState(() => _isLocationActive = true);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Location Shared!")));
              },
              child: Container(
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _isLocationActive ? Colors.green.withOpacity(0.5) : Colors.grey[200]!, width: _isLocationActive ? 2 : 1),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 100,
                      decoration: BoxDecoration(
                        color: _isLocationActive ? Colors.green[50] : const Color(0xFFE3E8EF),
                        borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                      ),
                      child: Center(child: Icon(Icons.map, color: _isLocationActive ? Colors.green : Colors.blueGrey)),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isLocationActive ? "Location Active" : "Share Location", 
                              style: TextStyle(
                                color: _isLocationActive ? Colors.green : Colors.blue, 
                                fontWeight: FontWeight.bold, 
                                fontSize: 14
                              )
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isLocationActive ? "Lat: 40.7128, Long: -74.0060" : "Tap to activate", 
                              style: const TextStyle(fontSize: 11, color: Colors.grey)
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: (_idPhotoPath != null && _roomPhotoPath != null && _isLocationActive) 
                ? () {
                    // Logic to submit
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Attendance Submitted Successfully!")));
                  } 
                : null, // Disable if not complete
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  disabledBackgroundColor: Colors.grey[300],
                ),
                child: const Text("Submit Attendance", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCaptureCard(String title, IconData icon, bool isCaptured, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isCaptured ? Colors.blue[50] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: isCaptured ? Border.all(color: Colors.blue) : null,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: Colors.blue, size: 20),
                if(isCaptured) 
                  const Icon(Icons.check_circle, color: Colors.green, size: 18)
              ],
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, height: 1.2)),
            const SizedBox(height: 4),
            Text(isCaptured ? "Retake photo" : "Tap to take", style: const TextStyle(fontSize: 10, color: Colors.grey)),
            const SizedBox(height: 8),
            Container(
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
                image: isCaptured 
                  ? const DecorationImage(
                      image: NetworkImage("https://picsum.photos/200"), // MOCK IMAGE for demo
                      fit: BoxFit.cover
                    )
                  : null
              ),
              child: isCaptured ? null : const Icon(Icons.camera_alt, color: Colors.grey),
            )
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// TAB 3: PROFILE (INTERACTIVE & EDITABLE)
// ============================================================================
class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  // State for Profile Info
  String _name = "Alexandra Chen";
  String _role = "8th Grader at Northwood High | Aspiring Scientist";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Profile", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.black),
            onPressed: () async {
              // Navigate to Edit Screen and wait for result
              final result = await Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => EditProfileScreen(initialName: _name, initialRole: _role))
              );

              // If result is returned (User saved), update state
              if (result != null && result is Map<String, String>) {
                setState(() {
                  _name = result['name']!;
                  _role = result['role']!;
                });
              }
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
              ),
              child: Column(
                children: [
                   Stack(
                     alignment: Alignment.bottomRight,
                     children: [
                       const CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=9"),
                                           ),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.camera_alt, size: 14, color: Colors.blue),
                        )
                     ],
                   ),
                  const SizedBox(height: 16),
                  Text(_name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    _role,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600], height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const SendMessageScreen()));
                          },
                          icon: const Icon(Icons.send, size: 16, color: Colors.white),
                          label: const Text("Send Message", style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4A86F7),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            // ... (Rest of profile UI remains similar, stripped for brevity but can be added back)
             const SizedBox(height: 20),
            // Attendance Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFFD1FADF), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.check_circle_outline, color: Color(0xFF039855)),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Attendance Summary", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        SizedBox(height: 4),
                        Text("Excellent", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NEW SCREEN: EDIT PROFILE
// ============================================================================
class EditProfileScreen extends StatefulWidget {
  final String initialName;
  final String initialRole;

  const EditProfileScreen({super.key, required this.initialName, required this.initialRole});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _roleController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _roleController = TextEditingController(text: widget.initialRole);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _roleController,
              maxLines: 2,
              decoration: const InputDecoration(labelText: "Bio / Role", border: OutlineInputBorder()),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Return data to previous screen
                  Navigator.pop(context, {
                    'name': _nameController.text,
                    'role': _roleController.text,
                  });
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5B67CA)),
                child: const Text("Save Changes"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NEW SCREEN: SEND MESSAGE
// ============================================================================
class SendMessageScreen extends StatefulWidget {
  const SendMessageScreen({super.key});

  @override
  State<SendMessageScreen> createState() => _SendMessageScreenState();
}

class _SendMessageScreenState extends State<SendMessageScreen> {
  final TextEditingController _msgController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Message", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("To: Mr. Anderson (Homeroom)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            Expanded(
              child: TextField(
                controller: _msgController,
                maxLines: null, // Expands as you type
                keyboardType: TextInputType.multiline,
                decoration: const InputDecoration(
                  hintText: "Type your message here...",
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  if(_msgController.text.isNotEmpty) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Message Sent!")));
                  }
                },
                icon: const Icon(Icons.send),
                label: const Text("Send"),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4A86F7)),
              ),
            )
          ],
        ),
      ),
    );
  }
}