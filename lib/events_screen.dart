// lib/events_screen.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/event_details_page.dart'; // Import the Event model and EventDetailsPage

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// --- Event Data Model (This class is defined in event_details_page.dart and imported here) ---
// The Event class definition is NOT present here to avoid duplication.
// It is expected to be imported from 'package:iesc_app/event_details_page.dart'.

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  // Mock event data, using the Event class imported from event_details_page.dart
  final List<Event> _allEvents = [
    Event(
      id: 'e001',
      title: 'AI Workshop: Intro to ML',
      imageUrl: 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Unsplash: AI/ML workshop
      date: DateTime(2025, 8, 10),
      time: '10:00 AM - 1:00 PM',
      brief: 'Dive into the basics of Machine Learning with hands-on exercises.',
      description: 'This interactive workshop will cover the fundamental concepts of Machine Learning, including supervised and unsupervised learning, model evaluation, and practical applications. Bring your laptop for hands-on coding sessions!',
      location: 'Main Campus, Hall A',
      isLimitedSeats: true,
      maxSeats: 40,
      bookedSeats: 35,
    ),
    Event(
      id: 'e002',
      title: 'Robotics Competition',
      imageUrl: 'https://images.unsplash.com/photo-1535378620160-74fbcde40e9d?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Unsplash: Robotics (re-used, but confirmed working)
      date: DateTime(2025, 8, 25),
      time: '2:00 PM - 6:00 PM',
      brief: 'Showcase your robot design and programming skills in a thrilling competition.',
      description: 'The annual Robotics Competition challenges teams to design, build, and program autonomous robots to complete a series of tasks. Open to all skill levels, from beginners to advanced roboticists. Great prizes for the winners!',
      location: 'Engineering Lab, Building C',
      isLimitedSeats: true,
      maxSeats: 20,
      bookedSeats: 20, // This event is full for demonstration
    ),
    Event(
      id: 'e003',
      title: 'Startup Pitch Day',
      imageUrl: 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Unsplash: Startup pitch (re-used, but confirmed working)
      date: DateTime(2025, 9, 5),
      time: '6:30 PM - 9:00 PM',
      brief: 'Present your innovative ideas to a panel of investors and mentors.',
      description: 'An exciting opportunity for aspiring entrepreneurs to pitch their startup ideas to a panel of experienced investors and mentors. Receive valuable feedback and potentially secure funding for your venture. Networking session to follow.',
      location: 'Auditorium, Business School',
      isLimitedSeats: false,
    ),
    Event(
      id: 'e004',
      title: 'Web Dev Hackathon',
      imageUrl: 'https://images.unsplash.com/photo-1587620962725-abab7fdc92ae?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Unsplash: Coding/Hackathon (re-used, but confirmed working)
      date: DateTime(2025, 9, 20),
      time: '9:00 AM (24 hours)',
      brief: 'Build amazing web applications in 24 hours. Prizes for top teams!',
      description: 'Join fellow developers for an intense 24-hour hackathon focused on web development. Form teams, brainstorm ideas, and bring your innovative web solutions to life. Free food, mentorship, and exciting prizes await!',
      location: 'Computer Science Dept, Lab 3',
      isLimitedSeats: true,
      maxSeats: 60,
      bookedSeats: 50,
    ),
    Event(
      id: 'e005',
      title: 'Mobile App Design Sprint',
      imageUrl: 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Unsplash: Mobile App Design (re-used, but confirmed working)
      date: DateTime(2025, 10, 1),
      time: '1:00 PM - 5:00 PM',
      brief: 'Learn UI/UX principles and design your first mobile app prototype.',
      description: 'This design sprint will guide you through the process of conceptualizing, wireframing, and prototyping a mobile application. Focus on user-centered design and create intuitive interfaces. No prior design experience needed.',
      location: 'Design Studio, Arts Building',
      isLimitedSeats: false,
    ),
    Event(
      id: 'e006',
      title: 'Data Science Summit',
      imageUrl: 'https://images.unsplash.com/photo-1542744173-8e7e53415bb0?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Unsplash: Data Science/Conference (re-used, but confirmed working)
      date: DateTime(2025, 10, 15),
      time: '9:00 AM - 5:00 PM',
      brief: 'A day of talks and workshops on the latest trends in data science and analytics.',
      description: 'Join leading experts and practitioners for a comprehensive summit on data science. Topics include big data, machine learning applications, data visualization, and ethical AI. Network with professionals and explore career opportunities.',
      location: 'Conference Center, Hall B',
      isLimitedSeats: true,
      maxSeats: 100,
      bookedSeats: 70,
    ),
    Event(
      id: 'e007',
      title: 'Game Dev Showcase',
      imageUrl: 'https://images.unsplash.com/photo-1616588589676-33a663b706f1?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Unsplash: Game Development (re-used, but confirmed working)
      date: DateTime(2025, 11, 1),
      time: '3:00 PM - 7:00 PM',
      brief: 'Discover innovative games created by student developers.',
      description: 'Come and experience a diverse range of games developed by talented student teams. From indie gems to VR experiences, this showcase highlights the creativity and technical skills of our game development community. Play, vote, and meet the creators!',
      location: 'Innovation Hub, Room 101',
      isLimitedSeats: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar( // This AppBar provides the title for the Events tab
        backgroundColor: kBackgroundColor,
        elevation: 0,
        title: const Text(
          'Events',
          style: TextStyle(
            color: kTextColor,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false, // Left-aligned
      ),
      body: SafeArea(
        child: _allEvents.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_note, size: 80, color: kPrimaryPink.withOpacity(0.6)),
                      const SizedBox(height: 20),
                      Text(
                        'No upcoming events at the moment.',
                        style: TextStyle(fontSize: 18, color: kTextColor.withOpacity(0.7)),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Check back later for exciting workshops, lectures, and social gatherings.',
                        style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.6)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: _allEvents.length,
                itemBuilder: (context, index) {
                  final event = _allEvents[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 10.0),
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    color: kBackgroundColor,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EventDetailsPage(event: event),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (event.imageUrl != null && event.imageUrl!.isNotEmpty)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  event.imageUrl!,
                                  height: 180,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    print('Error loading event image: ${event.imageUrl}');
                                    return Container(
                                      height: 180,
                                      color: kPrimaryPink.withOpacity(0.2),
                                      child: const Center(
                                        child: Icon(Icons.broken_image, color: kPrimaryPink, size: 50),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            if (event.imageUrl != null && event.imageUrl!.isNotEmpty) const SizedBox(height: 16),
                            Text(
                              event.title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: kTextColor,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              event.brief,
                              style: TextStyle(fontSize: 15, color: kTextColor.withOpacity(0.9)),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Icon(Icons.calendar_today, size: 16, color: kPrimaryPink),
                                const SizedBox(width: 5),
                                Text(
                                  '${event.date.day}/${event.date.month}/${event.date.year}',
                                  style: TextStyle(fontSize: 13, color: kTextColor.withOpacity(0.8)),
                                ),
                                const SizedBox(width: 15),
                                Icon(Icons.access_time, size: 16, color: kPrimaryPink),
                                const SizedBox(width: 5),
                                Text(
                                  event.time,
                                  style: TextStyle(fontSize: 13, color: kTextColor.withOpacity(0.8)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.location_on, size: 16, color: kPrimaryPink),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    event.location,
                                    style: TextStyle(fontSize: 13, color: kTextColor.withOpacity(0.8)),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            if (event.isLimitedSeats)
                              Padding(
                                padding: const EdgeInsets.only(top: 12.0),
                                child: Align(
                                  alignment: Alignment.bottomRight,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: event.isFull ? Colors.red.withOpacity(0.2) : kPrimaryPink.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      event.isFull ? 'Full' : '${event.remainingSeats} Seats Left',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: event.isFull ? Colors.red.shade700 : kPrimaryPink,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
