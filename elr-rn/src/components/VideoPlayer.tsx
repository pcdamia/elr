import React, {useRef, useEffect} from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  Dimensions,
} from 'react-native';
import Video from 'react-native-video';
import LinearGradient from 'react-native-linear-gradient';
import Icon from 'react-native-vector-icons/MaterialIcons';
import {colors, typography} from '../styles/theme';

const {width} = Dimensions.get('window');

interface VideoPlayerProps {
  videoURL?: string | null;
  title: string;
  isLive?: boolean;
}

const VideoPlayer: React.FC<VideoPlayerProps> = ({
  videoURL,
  title,
  isLive = false,
}) => {
  const videoRef = useRef<Video>(null);

  return (
    <View style={styles.container}>
      {videoURL ? (
        <Video
          ref={videoRef}
          source={{uri: videoURL}}
          style={styles.video}
          resizeMode="contain"
          controls
          paused={false}
        />
      ) : (
        <View style={styles.placeholder}>
          <LinearGradient
            colors={[colors.elrBackground, colors.elrBackground]}
            style={styles.placeholderGradient}>
            <Icon
              name={isLive ? 'radio' : 'play-circle-filled'}
              size={48}
              color={colors.elrBlue}
            />
            <Text style={styles.placeholderTitle}>
              {isLive ? 'Live Stream' : 'Video Player'}
            </Text>
            <Text style={styles.placeholderSubtitle} numberOfLines={2}>
              {title}
            </Text>
          </LinearGradient>
        </View>
      )}

      {/* Video info bar */}
      <View style={styles.infoBar}>
        <View style={styles.infoContent}>
          <Text style={styles.title} numberOfLines={2}>
            {title}
          </Text>
          {isLive ? (
            <View style={styles.liveBadge}>
              <View style={styles.liveDot} />
              <Text style={styles.liveText}>LIVE</Text>
            </View>
          ) : (
            <Text style={styles.metadata}>Episode • 45 min</Text>
          )}
        </View>
        <TouchableOpacity style={styles.shareButton}>
          <Icon name="share" size={20} color={colors.elrBlue} />
        </TouchableOpacity>
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    width: '100%',
    backgroundColor: colors.elrBackground,
  },
  video: {
    width: '100%',
    height: 220,
  },
  placeholder: {
    width: '100%',
    height: 220,
    backgroundColor: colors.elrBackground,
  },
  placeholderGradient: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    paddingHorizontal: 16,
  },
  placeholderTitle: {
    ...typography.h3,
    color: colors.white,
    marginTop: 12,
  },
  placeholderSubtitle: {
    ...typography.body,
    color: colors.white,
    opacity: 0.7,
    marginTop: 8,
    textAlign: 'center',
  },
  infoBar: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: 16,
    paddingVertical: 12,
    backgroundColor: `${colors.elrBackground}CC`,
  },
  infoContent: {
    flex: 1,
  },
  title: {
    ...typography.h3,
    color: colors.white,
    marginBottom: 4,
  },
  liveBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    marginTop: 4,
  },
  liveDot: {
    width: 8,
    height: 8,
    borderRadius: 4,
    backgroundColor: '#FF0000',
    marginRight: 6,
  },
  liveText: {
    ...typography.caption,
    color: '#FF0000',
    fontWeight: 'bold',
  },
  metadata: {
    ...typography.caption,
    color: colors.white,
    opacity: 0.7,
    marginTop: 4,
  },
  shareButton: {
    padding: 8,
  },
});

export default VideoPlayer;

