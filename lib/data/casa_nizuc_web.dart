import 'package:diamond_club/config/casa_nizuc_images.dart';
import 'package:diamond_club/widgets/info_modal.dart';

/// Casa Nizuc er web e jegulo modal hishebe khole (Kosher, Chef, Beach Club, La Aldea)
class CasaNizucWeb {
  CasaNizucWeb._();

  static const InfoContent kosherSupervision = InfoContent(
    eyebrow: 'PASSOVER 2027 · DIAMOND CLUB RESERVE',
    title: 'Kosher Supervision',
    image: CasaNizucImages.kosherSupervision,
    bodyTitle: 'Kosher Supervision',
    paragraphs: [
      'Rabbi Nissim Hilu is a leading authority in kosher certification, with over 26 years of experience in kosher quality systems and food industry logistics. He is the founder and General Manager of One Kosher, providing certification and training across Mexico, Colombia, and Panama. His work spans top-tier restaurants and resorts in major Latin American destinations.',
      'The entire resort and it will be exclusively Kosher for Pesach, following the highest level of Kashrus. All dining will be strictly Glatt kosher and Bet Yossef meats, Cholov Yisroel, Shmurah Matza.',
    ],
  );

  static const InfoContent chefRogoff = InfoContent(
    eyebrow: 'CULINARY EXCELLENCE · PASSOVER 2027',
    title: 'Executive Chef Donny Rogoff',
    subtitle: 'Executive Chef & Director of Food and Beverage | Diamond Club Vacations',
    image: CasaNizucImages.chefRogoff,
    imageHeight: 160,
    paragraphs: [
      'Redefining the boundaries of luxury kosher hospitality, Executive Chef Donny Rogoff brings an exceptional blend of culinary vision, innovation, and international hospitality expertise.',
      'As Executive Chef and Director of Food and Beverage for Diamond Club Vacations, Chef Rogoff specializes in transforming world-renowned luxury hotel properties into fully operational, world-class kosher destinations. Collaborating with some of the most prestigious brands in global hospitality, he seamlessly integrates the complexities of kosher operations with the sophistication and exceptional standards of five-star luxury.',
      'With a background in fine dining, restaurant ownership, and international hospitality, his expertise extends far beyond the kitchen. From creating distinctive restaurant concepts and elevated culinary experiences to directing international logistics, staffing, and comprehensive food and beverage operations, Chef Rogoff brings ambitious visions to life.',
      'Driven by creativity, precision, and an uncompromising commitment to excellence, he continues to elevate the world of luxury kosher hospitality — where exceptional cuisine, flawless execution, and unforgettable experiences come together.',
    ],
  );

  static const InfoContent beachClub = InfoContent(
    title: 'Beach Club',
    image: CasaNizucImages.beachClub,
    imageHeight: 260,
    bodyTitle: 'Exclusive Aldea Nizuc Beach Club',
    paragraphs: [
      'Just a five-minute walk from the hotel, our exclusive beach club offers a beautiful Caribbean escape reserved for our guests. Soak up the sun, relax by the turquoise waters, and enjoy exciting daytime beach parties, refreshing drinks, and unforgettable moments by the sea.',
    ],
  );

  static const InfoContent laAldea = InfoContent(
    title: 'La Aldea',
    image: CasaNizucImages.laAldea,
    imageHeight: 200,
    bodyTitle: 'La Aldea Nizuc – A Vibrant Lifestyle Destination',
    paragraphs: [
      'Discover La Aldea Nizuc, a vibrant destination where stunning architecture, lush nature, art, dining, shopping, and entertainment come together. Explore beautifully designed spaces, unique boutiques, and lively surroundings, all just steps from Casa Nizuc.',
    ],
  );
}