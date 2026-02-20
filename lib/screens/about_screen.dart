import 'package:flutter/material.dart';
import 'package:path/path.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  final List<Map<String, String>> doctors = const [
    {
      'name': 'Dr. Sarah Johnson',
      'specialization': 'Cardiologist',
      'phone': '+1 (555) 123-4567',
      'experience': '15 years',
      'image':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
    },
    {
      'name': 'Dr. Michael Chen',
      'specialization': 'Neurosurgeon',
      'phone': '+1 (555) 234-5678',
      'experience': '12 years',
      'image':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
    },
    {
      'name': 'Dr. Emily Rodriguez',
      'specialization': 'Pediatrician',
      'phone': '+1 (555) 345-6789',
      'experience': '10 years',
      'image':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
    },
    {
      'name': 'Dr. James Wilson',
      'specialization': 'Orthopedic Surgeon',
      'phone': '+1 (555) 456-7890',
      'experience': '18 years',
      'image':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
    },
    {
      'name': 'Dr. Lisa Park',
      'specialization': 'Dermatologist',
      'phone': '+1 (555) 567-8901',
      'experience': '8 years',
      'image':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
    },
    {
      'name': 'Dr. Robert Miller',
      'specialization': 'Oncologist',
      'phone': '+1 (555) 678-9012',
      'experience': '14 years',
      'image':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
    },
  ];

  final List<Map<String, dynamic>> facilities = const [
    {
      'icon': Icons.local_hospital,
      'name': '24/7 Emergency',
      'color': Colors.red,
    },
    {'icon': Icons.monitor_heart, 'name': 'ICU & CCU', 'color': Colors.purple},
    {'icon': Icons.science, 'name': 'Advanced Lab', 'color': Colors.blue},
    {'icon': Icons.scanner, 'name': 'MRI & CT Scan', 'color': Colors.teal},
    {'icon': Icons.child_care, 'name': 'NICU', 'color': Colors.pink},
    {
      'icon': Icons.airline_seat_flat,
      'name': '300+ Beds',
      'color': Colors.green,
    },
  ];

  final List<Map<String, String>> achievements = const [
    {
      'year': '2023',
      'title': 'Best Hospital Award',
      'description': 'National Healthcare Excellence',
    },
    {
      'year': '2022',
      'title': 'JCI Accreditation',
      'description': 'International Quality Standards',
    },
    {
      'year': '2021',
      'title': 'Patient Safety Award',
      'description': 'Zero Infection Rate',
    },
    {
      'year': '2020',
      'title': 'COVID Hero Award',
      'description': 'Excellence in Pandemic Response',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "About Us",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue.shade800, Colors.blue.shade600],
                ),
              ),
              child: Stack(
                children: [
                  // Background Pattern
                  Positioned(
                    right: 20,
                    bottom: 20,
                    child: Icon(
                      Icons.medical_services,
                      size: 100,
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "City Medical Center",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Excellence in Healthcare Since 1995",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: const Text(
                              "500+ Specialist Doctors | 98% Patient Satisfaction",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Mission & Vision
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Our Mission & Vision",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 16, 74, 139),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  "Our Mission",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "To provide world-class healthcare services with compassion, "
                            "integrity, and innovation, making quality medical care "
                            "accessible to all sections of society.",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade700,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Row(
                            children: [
                              Icon(Icons.remove_red_eye, color: Colors.blue),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  "Our Vision",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "To be the most trusted and preferred healthcare provider "
                            "globally, setting benchmarks in medical excellence, "
                            "research, and patient-centered care.",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade700,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Facilities
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Our Facilities",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 22, 118, 228),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "State-of-the-art medical infrastructure and technology",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 20),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 1,
                        ),
                    itemCount: facilities.length,
                    itemBuilder: (context, index) {
                      return _buildFacilityCard(facilities[index]);
                    },
                  ),
                ],
              ),
            ),

            // Doctor Contacts Section
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.green.shade50, Colors.blue.shade50],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.phone, color: Colors.green),
                      SizedBox(width: 10),
                      Text(
                        "Contact Our Doctors",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 41, 114, 45),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Direct contact numbers for appointment consultation",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 20),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: doctors.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 15),
                    itemBuilder: (context, index) {
                      return _buildDoctorContactCard(doctors[index]);
                    },
                  ),
                ],
              ),
            ),

            // Achievements Timeline
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Our Achievements",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 12, 91, 182),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Milestones in healthcare excellence",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 20),
                  ...achievements
                      .map((achievement) => _buildAchievementCard(achievement))
                      .toList(),
                ],
              ),
            ),

            // Statistics
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue.shade800, Colors.blue.shade600],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    "By The Numbers",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 1.5,
                        ),
                    itemCount: _getStatistics().length,
                    itemBuilder: (context, index) {
                      return _buildStatCard(_getStatistics()[index]);
                    },
                  ),
                ],
              ),
            ),

            // Contact Information
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.grey.shade100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Contact Information",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 21, 101, 192),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildContactInfo(
                    icon: Icons.location_on,
                    title: "Address",
                    detail: "123 Medical Street, Healthcare City, State 12345",
                  ),
                  const SizedBox(height: 15),
                  _buildContactInfo(
                    icon: Icons.phone,
                    title: "General Inquiries",
                    detail: "+1 (555) 987-6543",
                  ),
                  const SizedBox(height: 15),
                  _buildContactInfo(
                    icon: Icons.email,
                    title: "Email",
                    detail: "info@citymedical.com",
                  ),
                  const SizedBox(height: 15),
                  _buildContactInfo(
                    icon: Icons.access_time,
                    title: "Working Hours",
                    detail: "24/7 Emergency | OPD: 8 AM - 8 PM",
                  ),
                ],
              ),
            ),

            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.blue.shade900,
              child: Column(
                children: [
                  const Text(
                    "City Medical Center",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Committed to Excellence in Healthcare",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),
                  const Divider(color: Colors.white38),
                  const SizedBox(height: 15),
                  Text(
                    "© 2024 City Medical Center. All rights reserved.",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.7),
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

  List<Map<String, String>> _getStatistics() {
    return [
      {'value': '25+', 'label': 'Years of Service'},
      {'value': '500+', 'label': 'Expert Doctors'},
      {'value': '50K+', 'label': 'Surgeries'},
      {'value': '98%', 'label': 'Success Rate'},
      {'value': '300+', 'label': 'Hospital Beds'},
      {'value': '24/7', 'label': 'Emergency'},
    ];
  }

  Widget _buildFacilityCard(Map<String, dynamic> facility) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: facility['color'].withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: facility['color'].withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Icon(facility['icon'], color: facility['color'], size: 32),
        ),
        const SizedBox(height: 10),
        Text(
          facility['name'],
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
          maxLines: 2,
        ),
      ],
    );
  }

  Widget _buildDoctorContactCard(Map<String, String> doctor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            // Doctor Image
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                image: DecorationImage(
                  image: NetworkImage(doctor['image']!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 15),
            // Doctor Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor['name']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    doctor['specialization']!,
                    style: TextStyle(fontSize: 14, color: Colors.blue.shade600),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Experience: ${doctor['experience']!}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            // Call Button
            IconButton(
              onPressed: () {
                _showCallDialog(
                  context as BuildContext,
                  doctor['name']!,
                  doctor['phone']!,
                );
              },
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.call, color: Colors.green),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementCard(Map<String, String> achievement) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  achievement['year']!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    achievement['title']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    achievement['description']!,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(Map<String, String> stat) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            stat['value']!,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            stat['label']!,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo({
    required IconData icon,
    required String title,
    required String detail,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue.shade700, size: 24),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                detail,
                style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showCallDialog(
    BuildContext context,
    String doctorName,
    String phoneNumber,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Call Doctor"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Call $doctorName?", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text(
              phoneNumber,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Here you would typically implement actual phone call functionality
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Calling $doctorName at $phoneNumber"),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.call, size: 20),
                SizedBox(width: 8),
                Text("Call Now"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
