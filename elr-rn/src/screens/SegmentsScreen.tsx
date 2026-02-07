import React from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  FlatList,
} from 'react-native';
import LinearGradient from 'react-native-linear-gradient';
import {colors, typography, borderRadius, spacing} from '../styles/theme';

interface Segment {
  id: string;
  title: string;
  description: string;
  category: string;
  duration: string;
}

const SegmentsScreen: React.FC = () => {
  const segments: Segment[] = [
    {
      id: '1',
      title: 'Artist Interview',
      description: 'Exclusive conversation with featured artist',
      category: 'Interview',
      duration: '15 min',
    },
    {
      id: '2',
      title: 'Music Review',
      description: 'Breaking down the latest releases',
      category: 'Review',
      duration: '10 min',
    },
    {
      id: '3',
      title: 'Listener Call-In',
      description: 'Taking calls from the community',
      category: 'Interactive',
      duration: '20 min',
    },
  ];

  const renderSegment = ({item}: {item: Segment}) => (
    <View style={styles.segmentCard}>
      <View style={styles.segmentHeader}>
        <View style={styles.categoryBadge}>
          <Text style={styles.categoryText}>{item.category.toUpperCase()}</Text>
        </View>
        <Text style={styles.duration}>{item.duration}</Text>
      </View>
      <Text style={styles.segmentTitle}>{item.title}</Text>
      <Text style={styles.segmentDescription} numberOfLines={2}>
        {item.description}
      </Text>
    </View>
  );

  return (
    <View style={styles.container}>
      <FlatList
        data={segments}
        renderItem={renderSegment}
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
  segmentCard: {
    backgroundColor: `${colors.white}0D`,
    borderRadius: borderRadius.lg,
    padding: spacing.lg,
    marginBottom: spacing.lg,
    borderWidth: 1,
    borderColor: `${colors.elrBlue}4D`,
  },
  segmentHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: spacing.md,
  },
  categoryBadge: {
    backgroundColor: `${colors.elrGold}33`,
    paddingHorizontal: spacing.md,
    paddingVertical: spacing.xs,
    borderRadius: borderRadius.sm,
  },
  categoryText: {
    ...typography.caption,
    color: colors.elrGold,
    fontWeight: 'bold',
  },
  duration: {
    ...typography.caption,
    color: `${colors.white}99`,
  },
  segmentTitle: {
    ...typography.h3,
    color: colors.white,
    marginBottom: spacing.sm,
  },
  segmentDescription: {
    ...typography.body,
    color: `${colors.white}B3`,
  },
});

export default SegmentsScreen;

