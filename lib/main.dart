
import 'package:flutter/material.dart';

void main() {
  runApp(const NancyBeautyHub());
}

const Color pink = Color(0xFFB85C78);
const Color darkPink = Color(0xFF8F3F59);
const Color cream = Color(0xFFFFFAF7);
const Color lightPink = Color(0xFFF6E7EB);
const Color dark = Color(0xFF30242A);

class NancyBeautyHub extends StatelessWidget {
  const NancyBeautyHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Nancy's Beauty Hub",
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: pink),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final homeKey = GlobalKey();
  final servicesKey = GlobalKey();
  final aboutKey = GlobalKey();
  final galleryKey = GlobalKey();
  final contactKey = GlobalKey();

  void goTo(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
    );
  }

  void bookAppointment() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: cream,
        title: const Text(
          'Book Your Appointment',
          style: TextStyle(
            color: darkPink,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Contact us to book your preferred hairstyle.'),
            SizedBox(height: 20),
            Text(
              '0553863655',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '0506343998',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Text('Location: Sunyani, UENR area.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: pink),
            ),
          ),
        ],
      ),
    );
  }

  Widget navItem(String text, GlobalKey key) {
    return TextButton(
      onPressed: () => goTo(key),
      child: Text(
        text,
        style: const TextStyle(
          color: dark,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool mobile = constraints.maxWidth < 750;

          return SingleChildScrollView(
            child: Column(
              children: [

                // NAVIGATION BAR

                Container(
                  key: homeKey,
                  padding: EdgeInsets.symmetric(
                    horizontal: mobile ? 20 : 65,
                    vertical: 20,
                  ),
                  color: cream,
                  child: mobile
                      ? Column(
                          children: [
                            const Text(
                              "NANCY'S BEAUTY HUB",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                                color: darkPink,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 5,
                              children: [
                                navItem('Home', homeKey),
                                navItem('Services', servicesKey),
                                navItem('About', aboutKey),
                                navItem('Gallery', galleryKey),
                                navItem('Contact', contactKey),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            const Text(
                              "NANCY'S BEAUTY HUB",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                                color: darkPink,
                              ),
                            ),
                            const Spacer(),
                            navItem('Home', homeKey),
                            navItem('Services', servicesKey),
                            navItem('About Us', aboutKey),
                            navItem('Gallery', galleryKey),
                            navItem('Contact', contactKey),
                            const SizedBox(width: 15),
                            ElevatedButton(
                              onPressed: bookAppointment,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: pink,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 25,
                                  vertical: 18,
                                ),
                              ),
                              child: const Text('BOOK NOW'),
                            ),
                          ],
                        ),
                ),

                // HERO SECTION

                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: mobile ? 25 : 80,
                    vertical: mobile ? 65 : 100,
                  ),
                  color: lightPink,
                  child: mobile
                      ? Column(
                          children: [
                            heroText(),
                            const SizedBox(height: 40),
                            heroImage(),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(child: heroText()),
                            const SizedBox(width: 50),
                            Expanded(child: heroImage()),
                          ],
                        ),
                ),

                // SERVICES SECTION

                Container(
                  key: servicesKey,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 85,
                  ),
                  child: Column(
                    children: [
                      sectionHeading(
                        'WHAT WE OFFER',
                        'Our Beauty Services',
                        'Beautiful styles. Professional touch. Beautiful you.',
                      ),
                      const SizedBox(height: 45),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 22,
                        runSpacing: 22,
                        children: [
                          serviceCard(
                            '01',
                            'Knotless Braids',
                            'Beautiful, neat and protective braids.',
                            Icons.auto_awesome,
                          ),
                          serviceCard(
                            '02',
                            'Jayda Wayda',
                            'Trendy styles that make a statement.',
                            Icons.spa,
                          ),
                          serviceCard(
                            '03',
                            'Sew-in',
                            'Beautiful sew-in styles with a flawless finish.',
                            Icons.face_retouching_natural,
                          ),
                          serviceCard(
                            '04',
                            'Box Braids',
                            'Classic braids with a stylish finish.',
                            Icons.brush,
                          ),
                          serviceCard(
                            '05',
                            'Cornrows',
                            'Neat and beautifully designed cornrows.',
                            Icons.design_services,
                          ),
                          serviceCard(
                            '06',
                            'Ghana Weaving',
                            'Traditional beauty with a modern touch.',
                            Icons.star,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ABOUT SECTION

                Container(
                  key: aboutKey,
                  color: lightPink,
                  padding: EdgeInsets.symmetric(
                    horizontal: mobile ? 25 : 90,
                    vertical: 85,
                  ),
                  child: mobile
                      ? Column(
                          children: [
                            aboutImage(),
                            const SizedBox(height: 35),
                            aboutText(),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(child: aboutImage()),
                            const SizedBox(width: 70),
                            Expanded(child: aboutText()),
                          ],
                        ),
                ),

                // GALLERY SECTION

                Container(
                  key: galleryKey,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 85,
                  ),
                  child: Column(
                    children: [
                      sectionHeading(
                        'OUR WORK',
                        'Beauty In Every Detail',
                        'Discover the beauty of a perfect hairstyle.',
                      ),
                      const SizedBox(height: 40),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 20,
                        runSpacing: 20,
                        children: [
                          galleryImage(
                            'https://images.unsplash.com/photo-1595476108010-b4d1f102b1b1?w=700',
                          ),
                          galleryImage(
                            'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=700',
                          ),
                          galleryImage(
                            'https://images.unsplash.com/photo-1560869713-da86a9ecb9b8?w=700',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // BOOKING BANNER

                Container(
                  width: double.infinity,
                  color: darkPink,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 70,
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Your Beauty, Our Passion.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Let us give you a look worth remembering.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: bookAppointment,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: cream,
                          foregroundColor: darkPink,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 35,
                            vertical: 20,
                          ),
                        ),
                        child: const Text(
                          'BOOK YOUR APPOINTMENT',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // CONTACT SECTION

                Container(
                  key: contactKey,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 80,
                  ),
                  child: Column(
                    children: [
                      sectionHeading(
                        'GET IN TOUCH',
                        'Visit Our Beauty Hub',
                        'We cannot wait to make you look amazing.',
                      ),
                      const SizedBox(height: 40),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 50,
                        runSpacing: 35,
                        children: [
                          contactCard(
                            Icons.phone,
                            'CALL US',
                            '0553863655\n0506343998',
                          ),
                          contactCard(
                            Icons.location_on,
                            'LOCATION',
                            'Sunyani, behind Obroni Store,\nUENR area.',
                          ),
                          contactCard(
                            Icons.access_time,
                            'OPENING HOURS',
                            'Monday – Sunday\n8:00 AM – 8:00 PM',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // FOOTER

                Container(
                  width: double.infinity,
                  color: dark,
                  padding: const EdgeInsets.all(35),
                  child: Column(
                    children: [
                      const Text(
                        "NANCY'S BEAUTY HUB",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          letterSpacing: 3,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Beauty Begins With You.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 25),
                      const Divider(color: Colors.white24),
                      const SizedBox(height: 15),
                      const Text(
                        '© 2026 Nancy\'s Beauty Hub. All Rights Reserved.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // HERO TEXT

  Widget heroText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'WELCOME TO NANCY\'S BEAUTY HUB',
          style: TextStyle(
            color: pink,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Beauty Begins\nWith You.',
          style: TextStyle(
            color: darkPink,
            fontSize: 55,
            height: 1.15,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Look beautiful. Feel confident.\nBe unforgettable.',
          style: TextStyle(
            color: dark,
            fontSize: 19,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 35),
        ElevatedButton(
          onPressed: bookAppointment,
          style: ElevatedButton.styleFrom(
            backgroundColor: pink,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 20,
            ),
          ),
          child: const Text('BOOK AN APPOINTMENT'),
        ),
      ],
    );
  }

  // HERO IMAGE

  Widget heroImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: Image.network(
        'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=1000',
        height: 420,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 420,
            color: Colors.white,
            child: const Icon(
              Icons.spa,
              color: pink,
              size: 100,
            ),
          );
        },
      ),
    );
  }

  // SECTION HEADING

  Widget sectionHeading(
    String small,
    String heading,
    String subtitle,
  ) {
    return Column(
      children: [
        Text(
          small,
          style: const TextStyle(
            color: pink,
            fontSize: 13,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          heading,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: darkPink,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.black54,
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  // SERVICE CARD

  Widget serviceCard(
    String number,
    String name,
    String description,
    IconData icon,
  ) {
    return Container(
      width: 270,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: lightPink),
        boxShadow: [
          BoxShadow(
            color: pink.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: pink, size: 35),
              Text(
                number,
                style: const TextStyle(
                  color: lightPink,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Text(
            name,
            style: const TextStyle(
              color: darkPink,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              color: Colors.black54,
              height: 1.6,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // ABOUT IMAGE

  Widget aboutImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        'https://images.unsplash.com/photo-1560869713-da86a9ecb9b8?w=900',
        height: 380,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 380,
            color: Colors.white,
            child: const Icon(Icons.spa, size: 90, color: pink),
          );
        },
      ),
    );
  }

  // ABOUT TEXT

  Widget aboutText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'WHO WE ARE',
          style: TextStyle(
            color: pink,
            fontSize: 13,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'More Than Hair.\nIt Is Confidence.',
          style: TextStyle(
            color: darkPink,
            fontSize: 36,
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Welcome to Nancy\'s Beauty Hub, where beauty meets confidence. '
          'We are passionate about helping every client look and feel '
          'beautiful through quality hairstyling services.\n\n'
          'Our goal is to give every client a beautiful experience, '
          'a stylish look and a reason to smile.',
          style: TextStyle(
            color: dark,
            fontSize: 16,
            height: 1.8,
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Your beauty is our priority.',
          style: TextStyle(
            color: pink,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // GALLERY IMAGE

  Widget galleryImage(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.network(
        imageUrl,
        height: 300,
        width: 280,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 300,
            width: 280,
            color: lightPink,
            child: const Icon(
              Icons.image,
              size: 50,
              color: pink,
            ),
          );
        },
      ),
    );
  }

  // CONTACT CARD

  Widget contactCard(
    IconData icon,
    String title,
    String details,
  ) {
    return SizedBox(
      width: 230,
      child: Column(
        children: [
          Icon(icon, size: 38, color: pink),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: darkPink,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            details,
            textAlign: TextAlign.center,
            style: const TextStyle(
              height: 1.7,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
