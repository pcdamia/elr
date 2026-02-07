import React from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
  Image,
  Dimensions,
} from 'react-native';
import LinearGradient from 'react-native-linear-gradient';
import Icon from 'react-native-vector-icons/MaterialIcons';
import {colors, typography, borderRadius, spacing} from '../styles/theme';

const {width} = Dimensions.get('window');
const cardWidth = (width - spacing.lg * 3) / 2;

interface HomeCard {
  id: string;
  title: string;
  subtitle: string;
  icon: string;
  onPress: () => void;
}

interface HomeScreenProps {
  navigation: any;
}

const HomeScreen: React.FC<HomeScreenProps> = ({navigation}) => {
  const cards: HomeCard[] = [
    {
      id: '1',
      title: 'Live',
      subtitle: 'Tune in now',
      icon: 'radio',
      onPress: () => navigation.navigate('Live'),
    },
    {
      id: '2',
      title: 'Past Shows',
      subtitle: 'Full episodes',
      icon: 'history',
      onPress: () => navigation.navigate('PastShows'),
    },
    {
      id: '3',
      title: 'Segments',
      subtitle: 'Best moments',
      icon: 'queue-music',
      onPress: () => navigation.navigate('Segments'),
    },
    {
      id: '4',
      title: 'Events',
      subtitle: 'Tickets & meetups',
      icon: 'confirmation-number',
      onPress: () => navigation.navigate('Events'),
    },
    {
      id: '5',
      title: 'Merchandise',
      subtitle: 'Shop the drop',
      icon: 'shopping-bag',
      onPress: () => navigation.navigate('Merch'),
    },
  ];

  return (
    <ScrollView style={styles.container} contentContainerStyle={styles.content}>
      <View style={styles.logoContainer}>
        {/* Logo placeholder - replace with actual image */}
        <View style={styles.logoPlaceholder}>
          <Icon name="music-note" size={60} color={colors.elrGold} />
        </View>
      </View>

      <View style={styles.header}>
        <Text style={styles.headerTitle}>ELR</Text>
        <Text style={styles.headerDate}>
          {new Date().toLocaleDateString('en-US', {
            month: 'long',
            day: 'numeric',
            year: 'numeric',
          })}
        </Text>
      </View>

      <View style={styles.cardsGrid}>
        {cards.map(card => (
          <HomeCard key={card.id} card={card} />
        ))}
      </View>
    </ScrollView>
  );
};

const HomeCard: React.FC<{card: HomeCard}> = ({card}) => {
  return (
    <TouchableOpacity
      style={styles.card}
      onPress={card.onPress}
      activeOpacity={0.8}>
      <LinearGradient
        colors={[`${colors.elrBackground}`, `${colors.elrBackground}E6`]}
        style={styles.cardGradient}>
        <View style={styles.cardHeader}>
          <Icon name={card.icon} size={22} color={colors.white} />
          <Icon name="chevron-right" size={16} color={`${colors.white}BF`} />
        </View>
        <Text style={styles.cardTitle}>{card.title}</Text>
        <Text style={styles.cardSubtitle}>{card.subtitle}</Text>
      </LinearGradient>
      <View style={styles.cardBorder} />
    </TouchableOpacity>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.elrBackground,
  },
  content: {
    padding: spacing.lg,
    paddingBottom: spacing.xxl,
  },
  logoContainer: {
    alignItems: 'center',
    marginBottom: spacing.lg,
    marginTop: spacing.md,
  },
  logoPlaceholder: {
    width: 150,
    height: 150,
    justifyContent: 'center',
    alignItems: 'center',
  },
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: spacing.md,
  },
  headerTitle: {
    ...typography.h2,
    color: colors.elrGold,
    fontWeight: 'bold',
  },
  headerDate: {
    ...typography.h3,
    color: colors.elrBlue,
    fontWeight: 'bold',
  },
  cardsGrid: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    justifyContent: 'space-between',
  },
  card: {
    width: cardWidth,
    height: 130,
    marginBottom: spacing.md,
    borderRadius: borderRadius.xl,
    overflow: 'hidden',
  },
  cardGradient: {
    flex: 1,
    padding: spacing.md,
    justifyContent: 'space-between',
  },
  cardHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  cardTitle: {
    ...typography.h3,
    color: colors.white,
    fontWeight: 'bold',
    marginTop: spacing.sm,
  },
  cardSubtitle: {
    ...typography.body,
    color: colors.white,
    fontSize: 14,
  },
  cardBorder: {
    position: 'absolute',
    top: 0,
    left: 0,
    right: 0,
    bottom: 0,
    borderRadius: borderRadius.xl,
    borderWidth: 1,
    borderColor: colors.elrBlue,
  },
});

export default HomeScreen;

