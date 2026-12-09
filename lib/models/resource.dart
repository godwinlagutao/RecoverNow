import 'package:material_ui/material_ui.dart';

enum ResourceCategory {
  science,
  testimonial,
  emergency,
  tool,
  mindfulness,
  media,
}

class Resource {
  final String title;
  final String summary;
  final String url;
  final ResourceCategory category;

  const Resource({
    required this.title,
    required this.summary,
    required this.url,
    required this.category,
  });
}

const List<Resource> resources = [
  // Science
  Resource(
    title: 'Your Brain on Porn',
    summary: 'How porn affects the brain\'s reward system.',
    url: 'https://www.yourbrainonporn.com/',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'Fight the New Drug',
    summary: 'Science-based nonprofit explaining porn\'s effects.',
    url: 'https://fightthenewdrug.org/',
    category: ResourceCategory.science,
  ),
  // Community stories
  Resource(
    title: 'r/pornfree',
    summary: 'Community of people in recovery.',
    url: 'https://www.reddit.com/r/pornfree/',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'r/NoFap',
    summary: 'Large recovery community with daily check-ins.',
    url: 'https://www.reddit.com/r/NoFap/',
    category: ResourceCategory.testimonial,
  ),
  // Emergency relief
  Resource(
    title: 'Urge Surfing Guide',
    summary: 'A 5-minute technique for riding out an urge.',
    url: 'https://www.psychologytoday.com/us/blog/the-addiction-connection/201503/urge-surfing',
    category: ResourceCategory.emergency,
  ),
  // Tools
  Resource(
    title: 'Fortify',
    summary: 'Recovery app with community and tracking.',
    url: 'https://www.fortifyprogram.org/',
    category: ResourceCategory.tool,
  ),
  // Mindfulness
  Resource(
    title: 'Insight Timer',
    summary: 'Free guided meditations, including urge surfing.',
    url: 'https://insighttimer.com/',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: 'Box Breathing',
    summary: 'A 4-4-4-4 breathing pattern to calm the nervous system.',
    url: 'https://www.healthline.com/health/box-breathing',
    category: ResourceCategory.mindfulness,
  ),
  // Books & podcasts
  Resource(
    title: 'The Porn Myth',
    summary: 'Book by Matt Fradd on porn\'s impact on relationships.',
    url: 'https://www.goodreads.com/book/show/23462754-the-porn-myth',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'Porn Free Radio',
    summary: 'Podcast for men in recovery.',
    url: 'https://www.pornfreeradio.com/',
    category: ResourceCategory.media,
  ),
  //High Noon Youtube catalog
  Resource(
    title: 'High Noon Youtube Catalog',
    summary: 'A full collection of our Youtube catalog',
    url: 'https://www.youtube.com/@HighNoonInternational',
    category: ResourceCategory.testimonial,
  ),
  //High Noon(Tools)
  Resource(
    title: 'High Noon Foundation',
    summary: 'Ready for real change? Join us at High Noon',
    url: 'https://highnoon.org',
    category: ResourceCategory.tool,
  ),
];

String resourceCategoryLabel(ResourceCategory c) {
  switch (c) {
    case ResourceCategory.science:
      return 'Science';
    case ResourceCategory.testimonial:
      return 'Community stories';
    case ResourceCategory.emergency:
      return 'Emergency relief';
    case ResourceCategory.tool:
      return 'Tools';
    case ResourceCategory.mindfulness:
      return 'Mindfulness';
    case ResourceCategory.media:
      return 'Books & podcasts';
  }
}

Color resourceCategoryColor(ResourceCategory c) {
  switch (c) {
    case ResourceCategory.science:
      return const Color(0xFF36ABA2);
    case ResourceCategory.testimonial:
      return const Color(0xFFF07F35);
    case ResourceCategory.emergency:
      return const Color(0xFFF2D332);
    case ResourceCategory.tool:
      return const Color(0xFF111111);
    case ResourceCategory.mindfulness:
      return const Color(0xFF5B8DB8);
    case ResourceCategory.media:
      return const Color(0xFF8E7AB5);
  }
}

IconData resourceCategoryIcon(ResourceCategory c) {
  switch (c) {
    case ResourceCategory.science:
      return Icons.science_outlined;
    case ResourceCategory.testimonial:
      return Icons.people_outline;
    case ResourceCategory.emergency:
      return Icons.health_and_safety_outlined;
    case ResourceCategory.tool:
      return Icons.handyman_outlined;
    case ResourceCategory.mindfulness:
      return Icons.self_improvement_outlined;
    case ResourceCategory.media:
      return Icons.menu_book_outlined;
  }
}



