import 'package:flutter/material.dart';

void main() {
  runApp(const FlutterAi());
}

class FlutterAi extends StatelessWidget {
  const FlutterAi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutterAI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        primaryColor: const Color.fromARGB(255, 0, 4, 25),
        scaffoldBackgroundColor: const Color.fromARGB(255, 191, 244, 204),
      ),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey homeKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey publicationsKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey coursesKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  void scrollTo(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "FlutterAI",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 49, 49, 51),
                  ),
                ),
                Row(
                  children: [
                    navButton("Home", homeKey),
                    navButton("About Us", aboutKey),
                    navButton("Publications", publicationsKey),
                    navButton("Projects", projectsKey),
                    navButton("Courses", coursesKey),
                    navButton("Contact", contactKey),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            sectionContainer(homeKey, const HomeSection()),
            sectionContainer(aboutKey, const AboutSection()),
            sectionContainer(publicationsKey, const PublicationsSection()),
            sectionContainer(projectsKey, const ProjectsSection()),
            sectionContainer(coursesKey, const CoursesSection()),
            sectionContainer(contactKey, const ContactSection()),
          ],
        ),
      ),
    );
  }

  Widget navButton(String title, GlobalKey key) {
    return TextButton(
      onPressed: () => scrollTo(key),
      child: Text(
        title,
        style: const TextStyle(color: Colors.black87, fontSize: 16),
      ),
    );
  }

  Widget sectionContainer(GlobalKey key, Widget child) {
    return Container(key: key, child: child);
  }
}

//
// 🏠 HOME SECTION
//
class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color.fromARGB(255, 26, 27, 29), Color.fromARGB(255, 207, 241, 223)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Empowering Innovation with Artificial Intelligence",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 222, 215, 215),
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "FlutterAI builds intelligent digital solutions to simplify modern challenges.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.white70),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color.fromARGB(255, 184, 235, 183),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text("Explore Our Work"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//
// 🧭 ABOUT US SECTION
//
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(50),
      child: Column(
        children: [
          const Text(
            "About Us",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "FlutterAI is a technology-driven organization focused on building AI-powered solutions for education, healthcare, and enterprise automation.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              InfoCard(icon: Icons.visibility, title: "Vision", desc: "To create a smarter future through AI-driven innovation."),
              // InfoCard(icon: Icons.flag, title: "Mission", desc: "Deliver intelligent and ethical AI solutions that empower industries."),
              InfoCard(icon: Icons.favorite, title: "Values", desc: "Integrity, innovation, and continuous learning."),
            ],
          ),
        ],
      ),
    );
  }
}

//
// 📚 PUBLICATIONS SECTION
//
class PublicationsSection extends StatelessWidget {
  const PublicationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F5F5),
      padding: const EdgeInsets.all(50),
      child: Column(
        children: [
          const Text(
            "Our Research & Publications",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              PublicationCard(title: "AI in Healthcare", desc: "Exploring predictive diagnosis models for early-stage disease detection."),
              PublicationCard(title: "Natural Language Processing", desc: "Enhancing conversational AI for real-time business support."),
              PublicationCard(title: "Ethical AI Systems", desc: "Building transparent and fair AI systems for enterprises."),
            ],
          ),
        ],
      ),
    );
  }
}

//
// 🧩 PROJECTS SECTION
//
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(50),
      child: Column(
        children: [
          const Text(
            "Featured Projects",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              ProjectCard(title: "AI Chatbot", desc: "Conversational assistant for e-commerce and customer service."),
              ProjectCard(title: "Smart Healthcare", desc: "AI-based medical report analysis and diagnostics."),
              ProjectCard(title: "Predictive Analytics", desc: "Business insights using machine learning forecasting models."),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 64, 205, 114),
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
            ),
            child: const Text("View All Projects"),
          ),
        ],
      ),
    );
  }
}

//
// 🎓 COURSES SECTION
//
class CoursesSection extends StatelessWidget {
  const CoursesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F5F5),
      padding: const EdgeInsets.all(50),
      child: Column(
        children: [
          const Text(
            "Our Learning Programs",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              CourseCard(title: "Machine Learning Fundamentals", level: "Beginner", duration: "6 Weeks"),
              CourseCard(title: "AI for Business Applications", level: "Intermediate", duration: "8 Weeks"),
              CourseCard(title: "Data Science Bootcamp", level: "Advanced", duration: "10 Weeks"),
            ],
          ),
        ],
      ),
    );
  }
}

//
// 📞 CONTACT SECTION
//
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 19, 72, 32),
      padding: const EdgeInsets.all(40),
      child: Column(
        children: const [
          Text(
            "Contact Us",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          SizedBox(height: 15),
          Text("Email: contact@infera.ai", style: TextStyle(color: Colors.white70)),
          Text("Phone: +91 98765 43210", style: TextStyle(color: Colors.white70)),
          Text("Address: Chennai, India", style: TextStyle(color: Colors.white70)),
          SizedBox(height: 30),
          Divider(color: Colors.white38),
          Text("© 2025 InferA.ai | All Rights Reserved", style: TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }
}

//
// ♻️ REUSABLE WIDGETS
//
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const InfoCard({super.key, required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: 250,
        height: 180,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color.fromARGB(255, 63, 181, 136), size: 40),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 10),
              Text(desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}

class PublicationCard extends StatelessWidget {
  final String title;
  final String desc;
  const PublicationCard({super.key, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: 280,
        height: 200,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 10),
              Text(desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 15),
              TextButton(onPressed: () {}, child: const Text("Read More")),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String desc;
  const ProjectCard({super.key, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: 280,
        height: 200,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome, color: const Color.fromARGB(255, 63, 181, 102), size: 40),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 10),
              Text(desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String title;
  final String duration;
  final String level;
  const CourseCard({super.key, required this.title, required this.duration, required this.level});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: 260,
        height: 180,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              Text("Duration: $duration"),
              Text("Level: $level"),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 21, 148, 91),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10)),
                child: const Text("Enroll Now"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class HoverInfoCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String desc;
  const HoverInfoCard({super.key, required this.icon, required this.title, required this.desc});

  @override
  State<HoverInfoCard> createState() => _HoverInfoCardState();
}

class _HoverInfoCardState extends State<HoverInfoCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {
          // You can add navigation or popup behavior here
          setState(() => _hovered = !_hovered);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: 250,
          height: 180,
          // Uncomment the following line if your Flutter version supports the 'transform' property on AnimatedContainer:
          // transform: _hovered ? Matrix4.identity()..scale(1.05) : Matrix4.identity(),
          decoration: BoxDecoration(
            color: _hovered ? const Color(0xFFE8EAF6) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _hovered ? const Color.fromARGB(255, 63, 181, 100).withOpacity(0.3) : Colors.black12,
                blurRadius: _hovered ? 20 : 8,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(widget.icon, color: const Color.fromARGB(255, 63, 181, 132), size: 40),
                const SizedBox(height: 10),
                Text(
                  widget.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.desc,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class PublicationCardHover extends StatefulWidget {
  final String title;
  final String desc;
  const PublicationCardHover({super.key, required this.title, required this.desc});

  @override
  State<PublicationCardHover> createState() => _PublicationCardHoverState();
}

class _PublicationCardHoverState extends State<PublicationCardHover> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => setState(() => _hovered = !_hovered),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          width: 280,
          height: 200,
          decoration: BoxDecoration(
            color: _hovered ? Colors.indigo.shade50 : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _hovered ? const Color.fromARGB(255, 63, 181, 71).withOpacity(0.3) : const Color.fromARGB(31, 0, 0, 0),
                blurRadius: _hovered ? 20 : 8,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 10),
                Text(widget.desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 15),
                TextButton(onPressed: () {}, child: const Text("Read More")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
