import React from 'react';
import {View, StyleSheet, ScrollView, Text} from 'react-native';
import VideoPlayer from '../components/VideoPlayer';
import TabbedContent from '../components/TabbedContent';
import {colors} from '../styles/theme';

const LiveScreen: React.FC = () => {
  return (
    <ScrollView style={styles.container}>
      <VideoPlayer
        videoURL={null}
        title="Live Morning Show"
        isLive={true}
      />
      <TabbedContent />
    </ScrollView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.elrBackground,
  },
});

export default LiveScreen;

