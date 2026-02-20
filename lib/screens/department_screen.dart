import 'package:flutter/material.dart';

class DepartmentScreen extends StatefulWidget {
  const DepartmentScreen({super.key});

  @override
  State<DepartmentScreen> createState() => _DepartmentScreenState();
}

class _DepartmentScreenState extends State<DepartmentScreen> {
  final List<Map<String, dynamic>> _departments = [
    {
      'name': 'Cardiology',
      'description': 'Heart and cardiovascular system care',
      'icon': Icons.favorite,
      'color': Colors.red,
      'doctors': 12,
      'waitTime': '15-30 min',
      'services': ['ECG', 'Echocardiography', 'Angioplasty', 'Pacemaker'],
      'image':
          'https://images.unsplash.com/photo-1586773860418-dc22f8b874bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 101',
    },
    {
      'name': 'Neurology',
      'description': 'Brain and nervous system disorders',
      'icon': Icons.psychology,
      'color': Colors.purple,
      'doctors': 8,
      'waitTime': '20-40 min',
      'services': ['EEG', 'MRI Scan', 'Neuro Surgery', 'Stroke Care'],
      'image':
          'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 102',
    },
    {
      'name': 'Orthopedics',
      'description': 'Bone, joint, and muscle treatment',
      'icon': Icons.accessibility,
      'color': Colors.green,
      'doctors': 10,
      'waitTime': '25-45 min',
      'services': [
        'Fracture Care',
        'Joint Replacement',
        'Arthroscopy',
        'Sports Injury',
      ],
      'image':
          'https://images.unsplash.com/photo-1579684385127-1ef15d508118?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 103',
    },
    {
      'name': 'Pediatrics',
      'description': 'Healthcare for infants, children, and adolescents',
      'icon': Icons.child_care,
      'color': Colors.blue,
      'doctors': 15,
      'waitTime': '10-25 min',
      'services': [
        'Vaccination',
        'Growth Monitoring',
        'Child Nutrition',
        'Newborn Care',
      ],
      'image':
          'https://images.unsplash.com/photo-1629909613654-28e377c37b09?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 104',
    },
    {
      'name': 'Gynecology',
      'description': 'Women\'s reproductive health and wellness',
      'icon': Icons.health_and_safety,
      'color': Colors.pink,
      'doctors': 9,
      'waitTime': '20-35 min',
      'services': [
        'Prenatal Care',
        'Menopause',
        'Family Planning',
        'Women\'s Health',
      ],
      'image':
          'https://images.unsplash.com/photo-1551601651-2a8555f1a136?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 105',
    },
    {
      'name': 'Dermatology',
      'description': 'Skin, hair, and nail conditions',
      'icon': Icons.face,
      'color': Colors.orange,
      'doctors': 7,
      'waitTime': '15-30 min',
      'services': [
        'Skin Biopsy',
        'Laser Therapy',
        'Acne Treatment',
        'Hair Care',
      ],
      'image':
          'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 106',
    },
    {
      'name': 'Emergency',
      'description': '24/7 emergency medical services',
      'icon': Icons.local_hospital,
      'color': Colors.redAccent,
      'doctors': 18,
      'waitTime': 'Immediate',
      'services': [
        'Trauma Care',
        'Resuscitation',
        'Emergency Surgery',
        'Critical Care',
      ],
      'image':
          'https://images.unsplash.com/photo-1586773860418-dc22f8b874bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 107',
    },
    {
      'name': 'Oncology',
      'description': 'Cancer diagnosis and treatment',
      'icon': Icons.healing,
      'color': Colors.teal,
      'doctors': 6,
      'waitTime': '30-50 min',
      'services': [
        'Chemotherapy',
        'Radiation',
        'Cancer Screening',
        'Palliative Care',
      ],
      'image':
          'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 108',
    },
    {
      'name': 'ENT',
      'description': 'Ear, Nose, and Throat disorders',
      'icon': Icons.hearing,
      'color': Colors.cyan,
      'doctors': 5,
      'waitTime': '20-40 min',
      'services': [
        'Hearing Tests',
        'Endoscopy',
        'Sinus Surgery',
        'Voice Therapy',
      ],
      'image':
          'https://images.unsplash.com/photo-1579684385127-1ef15d508118?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 109',
    },
    {
      'name': 'Physiotherapy',
      'description': 'Physical rehabilitation and therapy',
      'icon': Icons.directions_run,
      'color': Colors.deepOrange,
      'doctors': 8,
      'waitTime': '15-30 min',
      'services': [
        'Rehabilitation',
        'Pain Management',
        'Sports Therapy',
        'Mobility Training',
      ],
      'image':
          'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'contact': 'Ext: 110',
    },
  ];

  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Hospital Departments",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade50, Colors.white],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Find Your Department",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Browse our specialized medical departments and find the right care",
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 20),

                // Quick Stats
                Row(
                  children: [
                    _buildQuickStat("24/7", "Emergency"),
                    const SizedBox(width: 15),
                    _buildQuickStat("10+", "Departments"),
                    const SizedBox(width: 15),
                    _buildQuickStat("50+", "Specialists"),
                  ],
                ),
              ],
            ),
          ),

          // Filter Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Filter by Speciality",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip("All"),
                      _buildFilterChip("Emergency"),
                      _buildFilterChip("General"),
                      _buildFilterChip("Specialist"),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search departments...",
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  prefixIcon: Icon(Icons.search, color: Colors.blue.shade700),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ),
          ),

          // Departments List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              physics: const BouncingScrollPhysics(),
              itemCount: _departments.length,
              itemBuilder: (context, index) {
                return _buildDepartmentCard(_departments[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStat(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
          border: Border.all(color: Colors.blue.shade100),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(label),
        selected: _selectedFilter == label,
        selectedColor: Colors.blue.shade800,
        labelStyle: TextStyle(
          color: _selectedFilter == label ? Colors.white : Colors.grey.shade700,
          fontWeight: FontWeight.w500,
        ),
        onSelected: (selected) {
          setState(() {
            _selectedFilter = label;
          });
        },
      ),
    );
  }

  Widget _buildDepartmentCard(Map<String, dynamic> department) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          onTap: () {
            _showDepartmentDetails(context, department);
          },
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Department Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: department['color'].withOpacity(0.1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  children: [
                    // Icon
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: department['color'].withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        department['icon'],
                        color: department['color'],
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Department Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            department['name'],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            department['description'],
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Contact Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue.shade100),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.phone,
                            size: 14,
                            color: Colors.blue.shade700,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            department['contact'],
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Department Details
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Services
                    Text(
                      "Available Services:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: (department['services'] as List<String>)
                          .map(
                            (service) => Chip(
                              label: Text(
                                service,
                                style: const TextStyle(fontSize: 12),
                              ),
                              backgroundColor: department['color'].withOpacity(
                                0.1,
                              ),
                              labelStyle: TextStyle(color: department['color']),
                            ),
                          )
                          .toList(),
                    ),

                    const SizedBox(height: 16),

                    // Department Stats
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildDepartmentStat(
                          icon: Icons.people,
                          label: "Specialists",
                          value: "${department['doctors']} Doctors",
                        ),
                        _buildDepartmentStat(
                          icon: Icons.access_time,
                          label: "Wait Time",
                          value: department['waitTime'],
                        ),
                        _buildDepartmentStat(
                          icon: Icons.event_available,
                          label: "Availability",
                          value: "Mon-Sun",
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              _showDoctorsList(context, department['name']);
                            },
                            icon: Icon(
                              Icons.people,
                              color: Colors.blue.shade700,
                            ),
                            label: Text(
                              "View Doctors",
                              style: TextStyle(color: Colors.blue.shade700),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              side: BorderSide(color: Colors.blue.shade300),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _bookAppointment(context, department['name']);
                            },
                            icon: const Icon(Icons.calendar_today, size: 20),
                            label: const Text("Book Appointment"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: department['color'],
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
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
      ),
    );
  }

  Widget _buildDepartmentStat({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: Colors.blue.shade700),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  void _showDepartmentDetails(
    BuildContext context,
    Map<String, dynamic> department,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Department Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: department['color'].withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      department['icon'],
                      color: department['color'],
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          department['name'],
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          department['description'],
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // About Department
              const Text(
                "About This Department",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                _getDepartmentDescription(department['name']),
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 24),

              // Services
              const Text(
                "Services Offered",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: (department['services'] as List<String>)
                    .map(
                      (service) => Chip(
                        label: Text(service),
                        backgroundColor: department['color'].withOpacity(0.1),
                        labelStyle: TextStyle(
                          color: department['color'],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 24),

              // Contact Information
              const Text(
                "Contact Information",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.phone, color: Colors.blue.shade700),
                      title: Text(
                        "Department Contact",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        department['contact'],
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.blue.shade800,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.access_time,
                        color: Colors.blue.shade700,
                      ),
                      title: Text(
                        "Working Hours",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        "Monday - Sunday: 8:00 AM - 8:00 PM\nEmergency: 24/7",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Close"),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _bookAppointment(context, department['name']);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: department['color'],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text("Book Appointment"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getDepartmentDescription(String departmentName) {
    final descriptions = {
      'Cardiology':
          'Our Cardiology Department specializes in diagnosing and treating heart conditions. We offer state-of-the-art facilities for cardiac care including angiography, echocardiography, and pacemaker implantation. Our team of experienced cardiologists provides comprehensive heart care.',
      'Neurology':
          'The Neurology Department provides advanced care for disorders of the brain and nervous system. We specialize in treating conditions such as epilepsy, stroke, Parkinson\'s disease, and multiple sclerosis with the latest diagnostic and treatment technologies.',
      'Orthopedics':
          'Our Orthopedics Department offers comprehensive care for bone, joint, and muscle disorders. We specialize in joint replacement surgeries, fracture management, sports injuries, and spinal disorders using minimally invasive techniques.',
      'Pediatrics':
          'The Pediatrics Department provides specialized healthcare for infants, children, and adolescents. We focus on preventive care, growth monitoring, vaccination, and treatment of childhood illnesses in a child-friendly environment.',
      'Gynecology':
          'Our Gynecology Department offers comprehensive women\'s health services including prenatal care, family planning, menopause management, and gynecological surgeries. We prioritize women\'s wellness at every stage of life.',
      'Dermatology':
          'The Dermatology Department specializes in diagnosing and treating skin, hair, and nail conditions. We offer advanced treatments for acne, psoriasis, skin allergies, and cosmetic dermatology procedures.',
      'Emergency':
          'Our 24/7 Emergency Department is equipped to handle all medical emergencies. We provide immediate care for trauma, cardiac emergencies, strokes, and other critical conditions with rapid response teams.',
      'Oncology':
          'The Oncology Department offers comprehensive cancer care including chemotherapy, radiation therapy, and surgical oncology. We provide personalized treatment plans and supportive care for cancer patients.',
      'ENT':
          'Our ENT Department specializes in disorders of the ear, nose, and throat. We provide treatment for hearing loss, sinusitis, tonsillitis, and perform advanced ENT surgeries.',
      'Physiotherapy':
          'The Physiotherapy Department offers rehabilitation services for injuries, surgeries, and chronic conditions. We provide customized therapy programs to restore mobility and improve quality of life.',
    };
    return descriptions[departmentName] ??
        'Comprehensive medical care department.';
  }

  void _showDoctorsList(BuildContext context, String departmentName) {
    // Navigate to doctors page filtered by department
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Showing doctors from $departmentName department"),
        backgroundColor: Colors.blue.shade800,
      ),
    );
  }

  void _bookAppointment(BuildContext context, String departmentName) {
    // Navigate to appointment booking
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Booking appointment with $departmentName"),
        backgroundColor: Colors.green.shade600,
      ),
    );
  }
}
