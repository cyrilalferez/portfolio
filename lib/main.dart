import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// import flutter material design
// text, container, scaffold, appbar, etc.
//
void main() {
  // starting point of every dart file

  runApp(const SimplePortfolioApp());
  // Flutter function that launch our application
  // function - standalone block of code
  // method - function that define w/in a class operates  on object data
  //
  // MyApp() - your application
}

class SimplePortfolioApp extends StatelessWidget {
  const SimplePortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

//State - return the objects
// State for the HomePage
// createState - Method
// _HomePageState() - hold data that can change, trigger rebuild our application

class _HomePageState extends State<HomePage> {
  String selectedPage = 'Home';
  late ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  Widget _buildContent() {
    if (selectedPage == 'Home') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipOval(
            child: Image.asset(
              'assets/images/pic.jpeg',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Cyril Richie O. Alferez',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'BSCS 2201',
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: const Color.fromARGB(255, 134, 40, 40),
            ),
          ),
        ],
      );
    }
    if (selectedPage == 'About') {
      return Text(
        '''Hi! I’m Cyril, I’m an independent and goal-driven student who enjoys learning new things and improving my skills step by step. I like working on creative and tech-related projects where I can express my ideas and challenge myself.

I grew up being responsible at an early age, which helped me become disciplined and self-motivated. I believe in doing things with effort and consistency, even if progress is slow. For me, growth is all about learning, adapting, and always trying to be better than yesterday.''',
        style: GoogleFonts.roboto(fontSize: 20, color: Colors.grey[800]),
        textAlign: TextAlign.center,
      );
    }

    if (selectedPage == 'Skills') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Skills',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'I have experience working with Flutter and Dart for building mobile applications with clean and simple UI designs. I also use JavaScript and Python for creating functional programs and solving different coding problems. I’m continuously improving my skills by practicing, building projects, and exploring new technologies.',
            style: GoogleFonts.roboto(fontSize: 20, color: Colors.grey[800]),
          ),
        ],
      );
    }
    if (selectedPage == 'Contact') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Contact',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Email: cyrilalferez47@gmail.com',
            style: GoogleFonts.roboto(fontSize: 18, color: Colors.grey[800]),
          ),
          Text(
            'Phone: 0916 220 1651',
            style: GoogleFonts.roboto(fontSize: 18, color: Colors.grey[800]),
          ),
        ],
      );
    }
    return Text('Coming soon: $selectedPage');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //page structure (hold AppBar, drawer, body)
      backgroundColor: const Color(0xFFF5F5F),
      appBar: AppBar(
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        title: Text(
          'Portfolio',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Color.fromARGB(92, 236, 42, 42),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 184, 93, 100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Cyril Alferez',
                    style: TextStyle(
                      color: Color.fromARGB(255, 126, 20, 12),
                      fontSize: 24,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text('My Information'),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Color.fromARGB(255, 87, 45, 50)),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  selectedPage = 'Home';
                });
              },
            ),
            ListTile(
              leading: Icon(
                Icons.person,
                color: Color.fromARGB(255, 87, 45, 50),
              ),
              title: Text('About'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  selectedPage = 'About';
                });
              },
            ),
            ListTile(
              leading: Icon(
                Icons.lightbulb,
                color: Color.fromARGB(255, 87, 45, 50),
              ),
              title: Text('Skills'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  selectedPage = 'Skills';
                });
              },
            ),
            ListTile(
              leading: Icon(
                Icons.email,
                color: Color.fromARGB(255, 87, 45, 50),
              ),
              title: Text('Contact'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  selectedPage = 'Contact';
                });
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(
                Icons.download,
                color: Color.fromARGB(255, 87, 45, 50),
              ),
              title: Text('Download Resume'),
              onTap: () {
                Navigator.pop(context);
                print('Download Resume tapped');
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Center(child: _buildContent()),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
