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
  // ───────────────────────────── SCIENCE ─────────────────────────────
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
  Resource(
    title: 'Mind Over Explicit Matter (Book)',
    summary: 'A neuroscientist\'s step-by-step program to rewire the brain and heal from porn addiction.',
    url: 'https://www.goodreads.com/book/show/214142058-mind-over-explicit-matter',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'The Great Porn Experiment (TEDx Talk)',
    summary: 'A TEDx talk explaining how internet porn differs from real sex and its effect on the brain.',
    url: 'https://www.youtube.com/watch?v=wSF82AwSDiU',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'Cambridge Study: Porn & Brain Response',
    summary: 'Peer-reviewed research linking compulsive porn use to altered brain reactivity.',
    url: 'https://pubmed.ncbi.nlm.nih.gov/24242207/',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'The Reward Foundation',
    summary: 'Charity translating neuroscience of sex and porn into accessible education.',
    url: 'https://rewardfoundation.org/',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'Your Brain on Porn: The Research',
    summary: 'Curated list of peer-reviewed studies on porn and the brain.',
    url: 'https://www.yourbrainonporn.com/research/',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'Pornography Addiction: A Neuroscience Perspective',
    summary: 'Academic paper framing compulsive porn use through an addiction model.',
    url: 'https://www.ncbi.nlm.nih.gov/pmc/articles/PMC3050060/',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'Dopamine Nation (Book)',
    summary: 'Dr. Anna Lembke explains how compulsive behaviors hijack the brain\'s pleasure-pain balance.',
    url: 'https://www.goodreads.com/book/show/55969253-dopamine-nation',
    category: ResourceCategory.science,
  ),
  Resource(
    title: 'The Science of Porn Recovery (YouTube)',
    summary: 'Video series breaking down withdrawal, flatlines, and rebooting neuroscience.',
    url: 'https://www.youtube.com/@YourBrainOnPorn',
    category: ResourceCategory.science,
  ),

  // ───────────────────────── COMMUNITY STORIES ─────────────────────────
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
  Resource(
    title: 'High Noon Youtube Catalog',
    summary: 'A full collection of our Youtube catalog',
    url: 'https://www.youtube.com/@HighNoonInternational',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'Porn Addicts Anonymous (PAA)',
    summary: 'A 12-step fellowship offering peer-led meetings and sponsorship.',
    url: 'https://pornaddictsanonymous.org/',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'SMART Recovery',
    summary: 'Secular, evidence-based support group using cognitive-behavioral tools.',
    url: 'https://smartrecovery.org/',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'r/pornfree 30-Day Challenge',
    summary: 'Community-driven 30-day challenges with daily accountability threads.',
    url: 'https://www.reddit.com/r/pornfree/',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'Fight the New Drug: Get Help',
    summary: 'Stories and forums from people in recovery and their partners.',
    url: 'https://fightthenewdrug.org/get-help/',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'NoFap Emergency Forums',
    summary: 'Active peer forum for urgent urges and daily accountability.',
    url: 'https://www.nofap.com/forum/',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'The Rebooting Community (Your Brain on Porn)',
    summary: 'Long-running forum of people sharing reboot journals and success stories.',
    url: 'https://www.yourbrainonporn.com/rebooting-forums/',
    category: ResourceCategory.testimonial,
  ),
  Resource(
    title: 'Sex Addicts Anonymous (SAA)',
    summary: 'A 12-step fellowship with in-person and online meetings.',
    url: 'https://saa-recovery.org/',
    category: ResourceCategory.testimonial,
  ),

  // ──────────────────────── EMERGENCY RELIEF ────────────────────────
  Resource(
    title: 'Urge Surfing Guide',
    summary: 'A 5-minute technique for riding out an urge.',
    url: 'https://www.psychologytoday.com/us/blog/the-addiction-connection/201503/urge-surfing',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'Troubled Desire: Urge Surfing Exercise',
    summary: 'A structured 5-step guide to observe an urge like a wave and let it pass.',
    url: 'https://troubled-desire.com/en/self-help/impulse-control',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'Grounding Techniques for Cravings',
    summary: 'Simple 5-4-3-2-1 sensory grounding to interrupt an urge in the moment.',
    url: 'https://www.healthline.com/health/grounding-techniques',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'Cold Water Face Dive (Mammalian Dive Reflex)',
    summary: 'Physiological reset that slows heart rate and interrupts acute urges.',
    url: 'https://www.healthline.com/health/mammalian-dive-reflex',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'HALT Check-In',
    summary: 'Quick self-check: am I Hungry, Angry, Lonely, or Tired? Address the root cause.',
    url: 'https://www.verywellmind.com/halt-for-addiction-6740341',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'Delay, Distract, Decide',
    summary: 'A practical 3-step urge response framework for the moment of craving.',
    url: 'https://www.psychologytoday.com/us/blog/the-addiction-connection/201503/urge-surfing',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'Emergency Panic & Craving Breathing',
    summary: 'Extended-exhale breathing to activate the parasympathetic nervous system fast.',
    url: 'https://www.healthline.com/health/box-breathing',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'Reach Out Now (Crisis Text Line)',
    summary: 'Text HOME to 741741 to connect with a crisis counselor 24/7.',
    url: 'https://www.crisistextline.org/',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: '5-Minute Urge Journal',
    summary: 'Prompted journaling to name the trigger, feeling, and chosen response.',
    url: 'https://www.psychologytoday.com/us/blog/the-addiction-connection/201503/urge-surfing',
    category: ResourceCategory.emergency,
  ),
  Resource(
    title: 'Walk It Off (Movement Reset)',
    summary: 'A brisk 5–10 minute walk to discharge urge energy and reset attention.',
    url: 'https://www.healthline.com/health/mental-health/benefits-of-walking',
    category: ResourceCategory.emergency,
  ),

  // ───────────────────────────── TOOLS ─────────────────────────────
  Resource(
    title: 'High Noon Foundation',
    summary: 'Ready for real change? Join us at High Noon',
    url: 'https://highnoon.org',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Fortify',
    summary: 'Recovery app with community and tracking.',
    url: 'https://www.fortifyprogram.org/',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Transform: Quit Porn Blocker',
    summary: 'App combining website blocking, streak tracking, trigger journals, and urge tools.',
    url: 'https://play.google.com/store/apps/details?id=com.ch.give_up_sex',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Covenant Eyes',
    summary: 'Accountability and filtering software with a trusted ally reporting option.',
    url: 'https://www.covenanteyes.com/',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Truple',
    summary: 'Free accountability software that alerts a trusted partner to explicit content.',
    url: 'https://truple.io/',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'BlockSite',
    summary: 'Website and app blocker with scheduled focus modes and password protection.',
    url: 'https://blocksite.co/',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Brainbuddy',
    summary: 'App combining quit-porn tracking, daily exercises, and mindfulness.',
    url: 'https://www.brainbuddyapp.com/',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Streak Tracker (Habit Calendar)',
    summary: 'Simple habit tracking to visualize streaks and build momentum.',
    url: 'https://habitica.com/',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Accountable2You',
    summary: 'Accountability monitoring across devices with detailed reports to a partner.',
    url: 'https://accountable2you.com/',
    category: ResourceCategory.tool,
  ),
  Resource(
    title: 'Troubled Desire Self-Help',
    summary: 'Free structured self-help program with exercises for compulsive porn use.',
    url: 'https://troubled-desire.com/en/self-help',
    category: ResourceCategory.tool,
  ),

  // ─────────────────────────── MINDFULNESS ───────────────────────────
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
  Resource(
    title: 'Unhooked: Breaking Porn Addiction (Podcast)',
    summary: 'Buddhist teaching, neuroscience, and mindfulness to break free from addiction.',
    url: 'https://unhookedpodcast.com/',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: 'No More Desire (Podcast)',
    summary: 'Somatic, body-based tools and daily exercises to ride out cravings.',
    url: 'https://sobrietytalk.com/blog/porn-addiction-recovery-podcasts',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: 'Headspace: Urge Surfing Meditation',
    summary: 'Guided meditation teaching the urge-surfing technique step-by-step.',
    url: 'https://www.headspace.com/meditation/urge-surfing',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: 'UCLA Mindful Awareness Research Center',
    summary: 'Free guided meditations for stress, cravings, and difficult emotions.',
    url: 'https://www.uclahealth.org/marc/mindful-meditations',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: 'Body Scan Meditation',
    summary: 'A grounding practice to reconnect with physical sensations and reduce urge intensity.',
    url: 'https://www.healthline.com/health/body-scan-meditation',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: '5-Minute Mindfulness (Book)',
    summary: 'Quick, practical mindfulness exercises for busy, high-urge moments.',
    url: 'https://www.goodreads.com/book/show/16098903-5-minute-mindfulness',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: 'Self-Compassion Break (Kristin Neff)',
    summary: 'Guided self-compassion practice to reduce shame spirals after urges or lapses.',
    url: 'https://self-compassion.org/exercise-2-self-compassion-break/',
    category: ResourceCategory.mindfulness,
  ),
  Resource(
    title: 'Mindful Walking Practice',
    summary: 'Walking meditation to interrupt rumination and reset attention.',
    url: 'https://www.mindful.org/how-to-practice-mindful-walking/',
    category: ResourceCategory.mindfulness,
  ),

  // ──────────────────────── BOOKS & PODCASTS ────────────────────────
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
  Resource(
    title: 'Pure Desire Podcast',
    summary: 'Biblically based and clinically informed show on compulsive behavior and healing.',
    url: 'https://puredesire.org/podcast/',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'Sex Afflictions & Porn Addictions (Podcast)',
    summary: 'Raw stories and a science-based approach to healing and healthy sexuality.',
    url: 'https://podcasts.apple.com/us/podcast/sex-afflictions-porn-addictions-with-craig-perra/id556373664',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'The Molecule of More (Book)',
    summary: 'Explains dopamine\'s role in desire, motivation, and compulsive behavior.',
    url: 'https://www.goodreads.com/book/show/40030481-the-molecule-of-more',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'Treating Pornography Addiction (Book)',
    summary: 'Dr. Kevin Skinner\'s clinical guide for individuals and couples in recovery.',
    url: 'https://www.goodreads.com/book/show/2346294.Treating_Pornography_Addiction',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'The Addicted Brain (Book)',
    summary: 'Accessible neuroscience of addiction and the brain\'s reward pathways.',
    url: 'https://www.goodreads.com/book/show/13414533-the-addicted-brain',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'The Heart of Addiction (Book)',
    summary: 'Lance Dodes reframes addiction through emotional and psychological lenses.',
    url: 'https://www.goodreads.com/book/show/1034982.The_Heart_of_Addiction',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'Consider Before Consuming (Podcast)',
    summary: 'Fight the New Drug\'s podcast interviewing experts, survivors, and researchers.',
    url: 'https://fightthenewdrug.org/podcast/',
    category: ResourceCategory.media,
  ),
  Resource(
    title: 'The Betrayal Bind (Book)',
    summary: 'Dr. Michelle Mays on healing for partners affected by compulsive sexual behavior.',
    url: 'https://www.goodreads.com/book/show/123785486-the-betrayal-bind',
    category: ResourceCategory.media,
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
      return const Color(0xFF8B7E6F);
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