import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class DoctorScreen extends StatefulWidget {
  const DoctorScreen({super.key});

  @override
  State<DoctorScreen> createState() => _DoctorScreenState();
}

class _DoctorScreenState extends State<DoctorScreen> {
  late Future<List<Map<String, dynamic>>> _doctorsFuture;
  String _selectedDepartment = 'All';
  List<String> _departments = ['All'];

  @override
  void initState() {
    super.initState();
    _doctorsFuture = _fetchDoctors();
  }

  Future<List<Map<String, dynamic>>> _fetchDoctors() async {
    final db = await DBHelper.database;
    final doctors = await db.query('doctors');

    // Extract unique departments
    final departments = doctors
        .map((doc) => doc['department'] as String)
        .toSet()
        .toList();
    _departments = ['All', ...departments];

    // Add additional data for UI enhancement
    final enhancedDoctors = List<Map<String, dynamic>>.from(doctors);

    // Add more sample doctors based on your database structure
    enhancedDoctors.addAll([
      {'id': 3, 'name': 'Dr. Sarah Johnson', 'department': 'Cardiology'},
      {'id': 4, 'name': 'Dr. Michael Chen', 'department': 'Neurology'},
      {'id': 5, 'name': 'Dr. Emily Rodriguez', 'department': 'Pediatrics'},
      {'id': 6, 'name': 'Dr. James Wilson', 'department': 'Orthopedics'},
      {'id': 7, 'name': 'Dr. Lisa Park', 'department': 'Dermatology'},
      {'id': 8, 'name': 'Dr. Robert Miller', 'department': 'Oncology'},
      {'id': 9, 'name': 'Dr. Maria Garcia', 'department': 'Gynecology'},
      {'id': 10, 'name': 'Dr. David Kim', 'department': 'ENT'},
    ]);

    return enhancedDoctors;
  }

  String _getDoctorImage(String name) {
    // Return doctor images based on name
    final doctorImages = {
      'Dr. Rahman':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. Ahmed':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. Sarah Johnson':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. Michael Chen':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. Emily Rodriguez':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. James Wilson':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. Lisa Park':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. Robert Miller':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. Maria Garcia':
          'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      'Dr. David Kim':
          'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
    };
    return doctorImages[name] ??
        'https://images.unsplash.com/photo-1537368910025-700350fe46c7?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80';
  }

  String _getDoctorExperience(String name) {
    final experiences = {
      'Dr. Rahman': '12 years',
      'Dr. Ahmed': '8 years',
      'Dr. Sarah Johnson': '15 years',
      'Dr. Michael Chen': '10 years',
      'Dr. Emily Rodriguez': '9 years',
      'Dr. James Wilson': '18 years',
      'Dr. Lisa Park': '7 years',
      'Dr. Robert Miller': '14 years',
      'Dr. Maria Garcia': '11 years',
      'Dr. David Kim': '6 years',
    };
    return experiences[name] ?? '8 years';
  }

  String _getDoctorSuccessRate(String name) {
    final successRates = {
      'Dr. Rahman': '96%',
      'Dr. Ahmed': '94%',
      'Dr. Sarah Johnson': '98%',
      'Dr. Michael Chen': '95%',
      'Dr. Emily Rodriguez': '97%',
      'Dr. James Wilson': '99%',
      'Dr. Lisa Park': '93%',
      'Dr. Robert Miller': '96%',
      'Dr. Maria Garcia': '97%',
      'Dr. David Kim': '92%',
    };
    return successRates[name] ?? '95%';
  }

  String _getDoctorPatients(String name) {
    final patients = {
      'Dr. Rahman': '3500+',
      'Dr. Ahmed': '2500+',
      'Dr. Sarah Johnson': '5000+',
      'Dr. Michael Chen': '3000+',
      'Dr. Emily Rodriguez': '4000+',
      'Dr. James Wilson': '6000+',
      'Dr. Lisa Park': '2000+',
      'Dr. Robert Miller': '4500+',
      'Dr. Maria Garcia': '3200+',
      'Dr. David Kim': '1800+',
    };
    return patients[name] ?? '2500+';
  }

  double _getDoctorRating(String name) {
    final ratings = {
      'Dr. Rahman': 4.7,
      'Dr. Ahmed': 4.5,
      'Dr. Sarah Johnson': 4.9,
      'Dr. Michael Chen': 4.6,
      'Dr. Emily Rodriguez': 4.8,
      'Dr. James Wilson': 4.9,
      'Dr. Lisa Park': 4.4,
      'Dr. Robert Miller': 4.7,
      'Dr. Maria Garcia': 4.6,
      'Dr. David Kim': 4.3,
    };
    return ratings[name] ?? 4.5;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Our Doctors",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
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
              children: [
                // Stats Cards
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStatCard(
                      value: "20+",
                      label: "Doctors",
                      icon: Icons.medical_services,
                      color: Colors.blue,
                    ),
                    _buildStatCard(
                      value: "10+",
                      label: "Departments",
                      icon: Icons.category,
                      color: Colors.green,
                    ),
                    _buildStatCard(
                      value: "98%",
                      label: "Success Rate",
                      icon: Icons.star,
                      color: Colors.amber,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Department Filter
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Filter by Department",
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
                        children: _departments.map((dept) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: ChoiceChip(
                              label: Text(dept),
                              selected: _selectedDepartment == dept,
                              selectedColor: Colors.blue.shade800,
                              labelStyle: TextStyle(
                                color: _selectedDepartment == dept
                                    ? Colors.white
                                    : Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                              onSelected: (selected) {
                                setState(() {
                                  _selectedDepartment = dept;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Doctors List
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _doctorsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return _buildLoadingState();
                }

                if (snapshot.hasError) {
                  return _buildErrorState(snapshot.error.toString());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return _buildEmptyState();
                }

                final doctors = snapshot.data!;
                final filteredDoctors = _selectedDepartment == 'All'
                    ? doctors
                    : doctors
                          .where(
                            (doc) => doc['department'] == _selectedDepartment,
                          )
                          .toList();

                return _buildDoctorsList(filteredDoctors);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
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
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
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

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: Colors.blue.shade800),
          const SizedBox(height: 20),
          Text(
            "Loading our medical experts...",
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: Colors.red, size: 60),
          const SizedBox(height: 20),
          Text(
            "Unable to load doctors",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              error,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _doctorsFuture = _fetchDoctors();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade800,
            ),
            child: const Text("Try Again"),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_outline, color: Colors.grey.shade400, size: 80),
          const SizedBox(height: 20),
          Text(
            "No doctors available",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Please check back later",
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorsList(List<Map<String, dynamic>> doctors) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        final doctor = doctors[index];
        return _buildDoctorCard(doctor);
      },
    );
  }

  Widget _buildDoctorCard(Map<String, dynamic> doctor) {
    final name = doctor['name'] as String;
    final department = doctor['department'] as String;
    final experience = _getDoctorExperience(name);
    final successRate = _getDoctorSuccessRate(name);
    final patients = _getDoctorPatients(name);
    final rating = _getDoctorRating(name);
    final imageUrl = _getDoctorImage(name);
    final color = _getDepartmentColor(department);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          onTap: () {
            // Navigate to doctor details or appointment booking
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Doctor Image
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Doctor Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and Department
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: color.withOpacity(0.3)),
                            ),
                            child: Text(
                              department,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: color,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Stats Row
                      Row(
                        children: [
                          _buildStatIcon(
                            icon: Icons.work,
                            value: experience,
                            color: Colors.blue,
                          ),
                          _buildStatIcon(
                            icon: Icons.verified,
                            value: successRate,
                            color: Colors.green,
                          ),
                          _buildStatIcon(
                            icon: Icons.people,
                            value: patients,
                            color: Colors.purple,
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Rating and Actions
                      Row(
                        children: [
                          // Rating
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 16,
                                color: Colors.amber.shade600,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                rating.toString(),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Rating",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          // Book Appointment Button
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
                                  Icons.calendar_today,
                                  size: 14,
                                  color: Colors.blue.shade700,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Book",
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
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatIcon({
    required IconData icon,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 14, color: color),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Color _getDepartmentColor(String department) {
    final colorMap = {
      'Cardiology': Colors.red,
      'Neurology': Colors.purple,
      'Pediatrics': Colors.blue,
      'Orthopedics': Colors.green,
      'Dermatology': Colors.pink,
      'Oncology': Colors.orange,
      'Gynecology': Colors.deepPurple,
      'ENT': Colors.teal,
    };
    return colorMap[department] ?? Colors.blue.shade800;
  }
}
