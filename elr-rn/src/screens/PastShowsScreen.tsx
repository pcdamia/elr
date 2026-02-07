import React from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
  FlatList,
} from 'react-native';
import LinearGradient from 'react-native-linear-gradient';
import Icon from 'react-native-vector-icons/MaterialIcons';
import {colors, typography, borderRadius, spacing} from '../styles/theme';

interface Episode {
  id: string;
  title: string;
  date: string;
  duration: number;
  views: number;
}

interface PastShowsScreenProps {
  navigation: any;
}

const PastShowsScreen: React.FC<PastShowsScreenProps> = ({navigation}) => {
  const episodes: Episode[] = [
    {
      id: '1',
      title: 'Morning Show - December 30, 2024',
      date: 'Dec 30, 2024',
      duration: 45,
      views: 1250,
    },
    {
      id: '2',
      title: 'Morning Show - December 29, 2024',
      date: 'Dec 29, 2024',
      duration: 42,
      views: 980,
    },
    {
      id: '3',
      title: 'Morning Show - December 28, 2024',
      date: 'Dec 28, 2024',
      duration: 48,
      views: 1100,
    },
  ];

  const renderEpisode = ({item}: {item: Episode}) => (
    <TouchableOpacity
      style={styles.episodeCard}
      onPress={() => navigation.navigate('EpisodeDetail', {episode: item})}
      activeOpacity={0.8}>
      <View style={styles.thumbnail}>
        <Icon name="play-circle-filled" size={40} color={colors.elrBlue} />
      </View>
      <View style={styles.episodeContent}>
        <Text style={styles.episodeTitle} numberOfLines={2}>
          {item.title}
        </Text>
        <Text style={styles.episodeDate}>{item.date}</Text>
        <View style={styles.episodeMeta}>
          <View style={styles.metaItem}>
            <Icon name="access-time" size={14} color={`${colors.white}99`} />
            <Text style={styles.metaText}>{item.duration} min</Text>
          </View>
          <View style={styles.metaItem}>
            <Icon name="visibility" size={14} color={`${colors.white}99`} />
            <Text style={styles.metaText}>{item.views} views</Text>
          </View>
        </View>
      </View>
      <Icon name="chevron-right" size={20} color={`${colors.white}80`} />
    </TouchableOpacity>
  );

  return (
    <View style={styles.container}>
      <FlatList
        data={episodes}
        renderItem={renderEpisode}
        keyExtractor={item => item.id}
        contentContainerStyle={styles.listContent}
        showsVerticalScrollIndicator={false}
      />
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.elrBackground,
  },
  listContent: {
    padding: spacing.lg,
  },
  episodeCard: {
    flexDirection: 'row',
    backgroundColor: `${colors.white}0D`,
    borderRadius: borderRadius.lg,
    padding: spacing.lg,
    marginBottom: spacing.lg,
    borderWidth: 1,
    borderColor: `${colors.elrBlue}4D`,
  },
  thumbnail: {
    width: 120,
    height: 80,
    backgroundColor: colors.elrBackground,
    borderRadius: borderRadius.md,
    justifyContent: 'center',
    alignItems: 'center',
    marginRight: spacing.md,
  },
  episodeContent: {
    flex: 1,
    justifyContent: 'space-between',
  },
  episodeTitle: {
    ...typography.h3,
    color: colors.white,
    marginBottom: spacing.xs,
  },
  episodeDate: {
    ...typography.body,
    color: `${colors.white}B3`,
    marginBottom: spacing.sm,
  },
  episodeMeta: {
    flexDirection: 'row',
    gap: spacing.md,
  },
  metaItem: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.xs,
  },
  metaText: {
    ...typography.caption,
    color: `${colors.white}99`,
  },
});

export default PastShowsScreen;

