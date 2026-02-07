import React, {useState} from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
  TextInput,
  FlatList,
  Image,
} from 'react-native';
import LinearGradient from 'react-native-linear-gradient';
import Icon from 'react-native-vector-icons/MaterialIcons';
import {colors, typography, borderRadius, spacing} from '../styles/theme';

type TabType = 'comments' | 'news' | 'guru' | 'events';

interface TabButtonProps {
  tab: TabType;
  label: string;
  icon: string;
  isSelected: boolean;
  onPress: () => void;
}

const TabButton: React.FC<TabButtonProps> = ({
  tab,
  label,
  icon,
  isSelected,
  onPress,
}) => {
  return (
    <TouchableOpacity
      style={[styles.tabButton, isSelected && styles.tabButtonSelected]}
      onPress={onPress}
      activeOpacity={0.7}>
      {isSelected ? (
        <LinearGradient
          colors={[colors.elrBlue, `${colors.elrBlue}B3`]}
          style={styles.tabButtonGradient}
          start={{x: 0, y: 0}}
          end={{x: 1, y: 0}}>
          <Icon name={icon} size={14} color={colors.white} />
          <Text style={styles.tabButtonTextSelected}>{label}</Text>
        </LinearGradient>
      ) : (
        <View style={styles.tabButtonContent}>
          <Icon name={icon} size={14} color={`${colors.white}99`} />
          <Text style={styles.tabButtonText}>{label}</Text>
        </View>
      )}
    </TouchableOpacity>
  );
};

const TabbedContent: React.FC = () => {
  const [selectedTab, setSelectedTab] = useState<TabType>('comments');

  const tabs: Array<{key: TabType; label: string; icon: string}> = [
    {key: 'comments', label: 'Comments', icon: 'comment'},
    {key: 'news', label: 'News', icon: 'newspaper'},
    {key: 'guru', label: 'Guru', icon: 'auto-awesome'},
    {key: 'events', label: 'Events', icon: 'event'},
  ];

  const renderContent = () => {
    switch (selectedTab) {
      case 'comments':
        return <CommentsView />;
      case 'news':
        return <NewsView />;
      case 'guru':
        return <GuruView />;
      case 'events':
        return <EventsView />;
      default:
        return <CommentsView />;
    }
  };

  return (
    <View style={styles.container}>
      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
        style={styles.tabContainer}
        contentContainerStyle={styles.tabContentContainer}>
        {tabs.map(tab => (
          <TabButton
            key={tab.key}
            tab={tab.key}
            label={tab.label}
            icon={tab.icon}
            isSelected={selectedTab === tab.key}
            onPress={() => setSelectedTab(tab.key)}
          />
        ))}
      </ScrollView>
      <View style={styles.contentContainer}>{renderContent()}</View>
    </View>
  );
};

// Comments View
const CommentsView: React.FC = () => {
  const [comments, setComments] = useState([
    {
      id: '1',
      author: 'Sarah M.',
      text: 'Love this segment! Keep it up! 🎉',
      likes: 12,
      timestamp: '5m ago',
    },
    {
      id: '2',
      author: 'Mike T.',
      text: "Can't wait for the next episode!",
      likes: 8,
      timestamp: '10m ago',
    },
  ]);
  const [newComment, setNewComment] = useState('');

  const addComment = () => {
    if (newComment.trim()) {
      setComments([
        {
          id: Date.now().toString(),
          author: 'You',
          text: newComment,
          likes: 0,
          timestamp: 'now',
        },
        ...comments,
      ]);
      setNewComment('');
    }
  };

  return (
    <ScrollView style={styles.commentsContainer}>
      <View style={styles.commentInputContainer}>
        <TextInput
          style={styles.commentInput}
          placeholder="Add a comment..."
          placeholderTextColor={`${colors.white}99`}
          value={newComment}
          onChangeText={setNewComment}
          multiline
        />
        <TouchableOpacity onPress={addComment} style={styles.sendButton}>
          <Icon name="send" size={24} color={colors.elrBlue} />
        </TouchableOpacity>
      </View>
      {comments.map(comment => (
        <CommentRow key={comment.id} comment={comment} />
      ))}
    </ScrollView>
  );
};

const CommentRow: React.FC<{comment: any}> = ({comment}) => {
  const [isLiked, setIsLiked] = useState(false);

  return (
    <View style={styles.commentRow}>
      <LinearGradient
        colors={[colors.elrBlue, colors.elrGold]}
        style={styles.avatar}>
        <Text style={styles.avatarText}>
          {comment.author.charAt(0).toUpperCase()}
        </Text>
      </LinearGradient>
      <View style={styles.commentContent}>
        <View style={styles.commentHeader}>
          <Text style={styles.commentAuthor}>{comment.author}</Text>
          <Text style={styles.commentTime}>{comment.timestamp}</Text>
        </View>
        <Text style={styles.commentText}>{comment.text}</Text>
        <TouchableOpacity
          style={styles.likeButton}
          onPress={() => setIsLiked(!isLiked)}>
          <Icon
            name={isLiked ? 'favorite' : 'favorite-border'}
            size={16}
            color={isLiked ? '#FF0000' : `${colors.white}99`}
          />
          <Text style={styles.likeCount}>
            {comment.likes + (isLiked ? 1 : 0)}
          </Text>
        </TouchableOpacity>
      </View>
    </View>
  );
};

// News View
const NewsView: React.FC = () => {
  const newsItems = [
    {
      id: '1',
      title: 'New Album Release This Friday',
      summary: 'The latest album from featured artist drops this week.',
      category: 'Music',
      date: 'Today',
    },
    {
      id: '2',
      title: 'Show Reaches 1M Subscribers',
      summary: 'Thank you to all our listeners for this milestone!',
      category: 'Announcement',
      date: 'Yesterday',
    },
  ];

  return (
    <ScrollView style={styles.newsContainer}>
      {newsItems.map(item => (
        <NewsCard key={item.id} item={item} />
      ))}
    </ScrollView>
  );
};

const NewsCard: React.FC<{item: any}> = ({item}) => {
  return (
    <View style={styles.newsCard}>
      <View style={styles.newsContent}>
        <Text style={styles.newsCategory}>{item.category.toUpperCase()}</Text>
        <Text style={styles.newsTitle}>{item.title}</Text>
        <Text style={styles.newsSummary} numberOfLines={3}>
          {item.summary}
        </Text>
        <Text style={styles.newsDate}>{item.date}</Text>
      </View>
    </View>
  );
};

// Guru View
const GuruView: React.FC = () => {
  const guruItems = [
    {
      id: '1',
      title: 'Music Production Tips',
      content: 'Learn the secrets of professional music production.',
    },
    {
      id: '2',
      title: 'Artist Interviews',
      content: 'Deep dive conversations with your favorite artists.',
    },
  ];

  return (
    <ScrollView style={styles.guruContainer}>
      <Text style={styles.guruTitle}>Guru Insights</Text>
      <Text style={styles.guruSubtitle}>Expert advice and insights</Text>
      {guruItems.map(item => (
        <GuruCard key={item.id} item={item} />
      ))}
    </ScrollView>
  );
};

const GuruCard: React.FC<{item: any}> = ({item}) => {
  return (
    <LinearGradient
      colors={[`${colors.elrBlue}33`, `${colors.elrGold}1A`]}
      style={styles.guruCard}
      start={{x: 0, y: 0}}
      end={{x: 1, y: 1}}>
      <View style={styles.guruCardHeader}>
        <Icon name="auto-awesome" size={20} color={colors.elrGold} />
        <Text style={styles.guruCardTitle}>{item.title}</Text>
      </View>
      <Text style={styles.guruCardContent}>{item.content}</Text>
    </LinearGradient>
  );
};

// Events View
const EventsView: React.FC = () => {
  const events = [
    {
      id: '1',
      title: 'Live Show at The Venue',
      location: 'New York, NY',
      date: 'Jan 7',
      isUpcoming: true,
    },
    {
      id: '2',
      title: 'Meet & Greet',
      location: 'Los Angeles, CA',
      date: 'Jan 14',
      isUpcoming: true,
    },
  ];

  return (
    <ScrollView style={styles.eventsContainer}>
      {events.map(event => (
        <EventCard key={event.id} event={event} />
      ))}
    </ScrollView>
  );
};

const EventCard: React.FC<{event: any}> = ({event}) => {
  return (
    <View style={styles.eventCard}>
      <View style={styles.eventDateBox}>
        <Text style={styles.eventMonth}>JAN</Text>
        <Text style={styles.eventDay}>7</Text>
      </View>
      <View style={styles.eventContent}>
        <Text style={styles.eventTitle}>{event.title}</Text>
        <Text style={styles.eventLocation}>{event.location}</Text>
        {event.isUpcoming && (
          <TouchableOpacity style={styles.ticketButton}>
            <Text style={styles.ticketButtonText}>Get Tickets</Text>
          </TouchableOpacity>
        )}
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.elrBackground,
  },
  tabContainer: {
    backgroundColor: `${colors.elrBackground}E6`,
    paddingVertical: spacing.md,
  },
  tabContentContainer: {
    paddingHorizontal: spacing.sm,
  },
  tabButton: {
    marginHorizontal: spacing.xs,
  },
  tabButtonSelected: {
    borderRadius: borderRadius.full,
  },
  tabButtonGradient: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: spacing.lg,
    paddingVertical: spacing.md,
    borderRadius: borderRadius.full,
  },
  tabButtonContent: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: spacing.lg,
    paddingVertical: spacing.md,
  },
  tabButtonText: {
    ...typography.body,
    color: `${colors.white}99`,
    marginLeft: spacing.sm,
  },
  tabButtonTextSelected: {
    ...typography.body,
    color: colors.white,
    fontWeight: 'bold',
    marginLeft: spacing.sm,
  },
  contentContainer: {
    flex: 1,
  },
  commentsContainer: {
    flex: 1,
    padding: spacing.lg,
  },
  commentInputContainer: {
    flexDirection: 'row',
    marginBottom: spacing.lg,
  },
  commentInput: {
    flex: 1,
    backgroundColor: `${colors.white}1A`,
    borderRadius: borderRadius.md,
    padding: spacing.md,
    color: colors.white,
    marginRight: spacing.md,
  },
  sendButton: {
    justifyContent: 'center',
    alignItems: 'center',
  },
  commentRow: {
    flexDirection: 'row',
    marginBottom: spacing.lg,
    padding: spacing.md,
    backgroundColor: `${colors.white}0D`,
    borderRadius: borderRadius.md,
  },
  avatar: {
    width: 40,
    height: 40,
    borderRadius: 20,
    justifyContent: 'center',
    alignItems: 'center',
    marginRight: spacing.md,
  },
  avatarText: {
    ...typography.h3,
    color: colors.white,
  },
  commentContent: {
    flex: 1,
  },
  commentHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    marginBottom: spacing.xs,
  },
  commentAuthor: {
    ...typography.body,
    color: colors.white,
    fontWeight: '600',
  },
  commentTime: {
    ...typography.caption,
    color: `${colors.white}80`,
  },
  commentText: {
    ...typography.body,
    color: `${colors.white}E6`,
    marginBottom: spacing.sm,
  },
  likeButton: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  likeCount: {
    ...typography.caption,
    color: `${colors.white}99`,
    marginLeft: spacing.xs,
  },
  newsContainer: {
    flex: 1,
    padding: spacing.lg,
  },
  newsCard: {
    backgroundColor: `${colors.white}0D`,
    borderRadius: borderRadius.lg,
    padding: spacing.lg,
    marginBottom: spacing.lg,
    borderWidth: 1,
    borderColor: `${colors.elrBlue}4D`,
  },
  newsContent: {
    flex: 1,
  },
  newsCategory: {
    ...typography.caption,
    color: colors.elrBlue,
    fontWeight: 'bold',
    marginBottom: spacing.sm,
  },
  newsTitle: {
    ...typography.h3,
    color: colors.white,
    marginBottom: spacing.sm,
  },
  newsSummary: {
    ...typography.body,
    color: `${colors.white}B3`,
    marginBottom: spacing.sm,
  },
  newsDate: {
    ...typography.caption,
    color: `${colors.white}80`,
  },
  guruContainer: {
    flex: 1,
    padding: spacing.lg,
  },
  guruTitle: {
    ...typography.h2,
    color: colors.white,
    marginBottom: spacing.sm,
  },
  guruSubtitle: {
    ...typography.body,
    color: `${colors.white}B3`,
    marginBottom: spacing.xl,
  },
  guruCard: {
    padding: spacing.lg,
    borderRadius: borderRadius.lg,
    marginBottom: spacing.lg,
    borderWidth: 1,
    borderColor: `${colors.elrGold}66`,
  },
  guruCardHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    marginBottom: spacing.md,
  },
  guruCardTitle: {
    ...typography.h3,
    color: colors.white,
    marginLeft: spacing.sm,
  },
  guruCardContent: {
    ...typography.body,
    color: `${colors.white}CC`,
  },
  eventsContainer: {
    flex: 1,
    padding: spacing.lg,
  },
  eventCard: {
    flexDirection: 'row',
    backgroundColor: `${colors.white}0D`,
    borderRadius: borderRadius.lg,
    padding: spacing.lg,
    marginBottom: spacing.lg,
    borderWidth: 1,
    borderColor: `${colors.elrBlue}4D`,
  },
  eventDateBox: {
    width: 60,
    paddingVertical: spacing.md,
    backgroundColor: `${colors.elrBlue}33`,
    borderRadius: borderRadius.md,
    alignItems: 'center',
    marginRight: spacing.lg,
  },
  eventMonth: {
    ...typography.caption,
    color: colors.elrBlue,
    fontWeight: 'bold',
  },
  eventDay: {
    ...typography.h2,
    color: colors.white,
    fontWeight: 'bold',
  },
  eventContent: {
    flex: 1,
  },
  eventTitle: {
    ...typography.h3,
    color: colors.white,
    marginBottom: spacing.sm,
  },
  eventLocation: {
    ...typography.body,
    color: `${colors.white}B3`,
    marginBottom: spacing.sm,
  },
  ticketButton: {
    backgroundColor: colors.elrBlue,
    paddingHorizontal: spacing.lg,
    paddingVertical: spacing.sm,
    borderRadius: borderRadius.sm,
    alignSelf: 'flex-start',
    marginTop: spacing.sm,
  },
  ticketButtonText: {
    ...typography.body,
    color: colors.white,
    fontWeight: '600',
  },
});

export default TabbedContent;

