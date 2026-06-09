import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'manage_tours_screen.dart';
import 'reservations_screen.dart';
import 'analytics_screen.dart';
import 'users_screen.dart';
class AdminDashboardScreen
    extends StatefulWidget {

  const AdminDashboardScreen({
    super.key,
  });

  @override
  State<AdminDashboardScreen>
      createState() =>
          _AdminDashboardScreenState();
}

class _AdminDashboardScreenState
    extends State<AdminDashboardScreen> {

  Map<String, dynamic>
      stats = {};
List<dynamic>
recentBookings = [];

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    loadStats();
  }

  Future<void> loadStats()
async {

  final data =

      await ApiService
          .getAdminStats();

  final bookings =

      await ApiService
          .getRecentBookings();

  setState(() {

    stats = data;

    recentBookings =
        bookings;

    isLoading = false;
  });
}

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Admin Dashboard",
        ),

        backgroundColor:
            Colors.black,

        foregroundColor:
            Colors.white,
      ),

      body:

          isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : SingleChildScrollView(

              padding:
                  const EdgeInsets
                      .all(16),

              child: Column(

                children: [

                  // =====================
                  // TOP CARDS
                  // =====================

                 GridView.count(
  shrinkWrap: true,
  physics:
      const NeverScrollableScrollPhysics(),

  crossAxisCount:
      MediaQuery.of(context)
                  .size
                  .width > 900
          ? 4
          : 2,

  crossAxisSpacing: 12,
  mainAxisSpacing: 12,

  children: [

    dashboardCard(
      title: "Bookings",
      value: "${stats['totalBookings'] ?? 0}",
      icon: Icons.book_online,
      color: Colors.blue,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const ReservationsScreen(),
          ),
        );
      },
    ),

    dashboardCard(
      title: "Revenue",
      value:
          "₺ ${stats['totalRevenue'] ?? 0}",
      icon: Icons.payments,
      color: Colors.green,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const AnalyticsScreen(),
          ),
        );
      },
    ),

    dashboardCard(
      title: "Users",
      value:
          "${stats['totalUsers'] ?? 0}",
      icon: Icons.people,
      color: Colors.orange,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const UsersScreen(),
          ),
        );
      },
    ),

    dashboardCard(
      title: "Tours",
      value:
          "${stats['totalTours'] ?? 0}",
      icon: Icons.flight,
      color: Colors.red,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const ManageToursScreen(),
          ),
        );
      },
    ),
  ],
),

                  const SizedBox(
                    height: 12,
                  ),

                  Row(

                    children: [

                      Expanded(

                        child:
                            dashboardCard(

                          title:
                              "Users",
onTap: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          const UsersScreen(),
    ),
  );
},
                          value:
"${stats['totalUsers'] ?? 0}",

                          icon:
                              Icons.people,

                          color:
                              Colors.orange,
                        ),
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      Expanded(

                        child:
                            dashboardCard(

                          title:
                              "Tours",
onTap: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          const ManageToursScreen(),
    ),
  );
},
                          value:
"${stats['totalTours'] ?? 0}",

                          icon:
                              Icons.flight,

                          color:
                              Colors.red,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  // =====================
                  // BUTTONS
                  // =====================

                  adminButton(

                    title:
                        "Manage Tours",

                    icon:
                        Icons.flight_takeoff,

                    color:
                        Colors.blue,

                   onTap: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          const ManageToursScreen(),
    ),
  );
},
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  adminButton(

                    title:
                        "View Reservations",

                    icon:
                        Icons.receipt_long,

                    color:
                        Colors.green,
onTap: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          const ReservationsScreen(),
    ),
  );
},
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  adminButton(

                    title:
                        "Users Management",

                    icon:
                        Icons.people_alt,

                    color:
                        Colors.orange,
onTap: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          const UsersScreen(),
    ),
  );
},
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  adminButton(

                    title:
                        "Analytics",

                    icon:
                        Icons.bar_chart,

                    color:
                        Colors.purple,

                    onTap: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          const AnalyticsScreen(),
    ),
  );
},
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  const Align(

                    alignment:
                        Alignment.centerLeft,

                    child: Text(

                      "Recent Bookings",

                      style: TextStyle(

                        fontSize: 22,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                 ListView.builder(

  shrinkWrap: true,

  physics:
      const NeverScrollableScrollPhysics(),

  itemCount:
      recentBookings.length,

  itemBuilder:
      (context, index) {

    final booking =
        recentBookings[index];

    return bookingTile(

      booking["tour"]["title"],

      booking["status"],
    );
  },
),
                ],
              ),
            ),
    );
  }

  Widget dashboardCard({

  required String title,

  required String value,

  required IconData icon,

  required Color color,

  required VoidCallback onTap,
})
   
  {

   return GestureDetector(

  onTap: onTap,

  child: Container(

      padding:
          const EdgeInsets.all(
              18),

      decoration: BoxDecoration(

        color: color,

        borderRadius:
            BorderRadius.circular(
                18),
      ),

      child: Column(

        children: [

          Icon(

            icon,

            color: Colors.white,

            size: 34,
          ),

          const SizedBox(
            height: 10,
          ),

          Text(

            value,

            style: const TextStyle(

              color: Colors.white,

              fontSize: 24,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 6,
          ),

          Text(

            title,

            style: const TextStyle(

              color: Colors.white70,
            ),
          ),
        ],
      )
    )
   );


    

  }

  Widget adminButton({

    required String title,

    required IconData icon,

    required Color color,

    required VoidCallback onTap,
  }) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        width: double.infinity,

        height: 70,

        decoration: BoxDecoration(

          color: color,

          borderRadius:
              BorderRadius.circular(
                  18),
        ),

        child: Row(

          children: [

            const SizedBox(
              width: 20,
            ),

            Icon(

              icon,

              color: Colors.white,

              size: 30,
            ),

            const SizedBox(
              width: 16,
            ),

            Text(

              title,

              style: const TextStyle(

                color: Colors.white,

                fontSize: 18,

                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bookingTile(

    String title,

    String status,
  ) {

    return Card(

      child: ListTile(

        leading: const CircleAvatar(

          backgroundColor:
              Colors.green,

          child: Icon(

            Icons.flight,

            color: Colors.white,
          ),
        ),

        title: Text(title),

        subtitle: Text(status),

        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
      ),
    );
  }
}