import React from 'react';
import {NavigationContainer} from '@react-navigation/native';
import {createBottomTabNavigator} from '@react-navigation/bottom-tabs';
import {createNativeStackNavigator} from '@react-navigation/native-stack';
import Icon from 'react-native-vector-icons/MaterialIcons';
import {colors} from '../styles/theme';

// Screens
import HomeScreen from '../screens/HomeScreen';
import LiveScreen from '../screens/LiveScreen';
import PastShowsScreen from '../screens/PastShowsScreen';
import SegmentsScreen from '../screens/SegmentsScreen';
import MoreScreen from '../screens/MoreScreen';

// Placeholder screens
import VideoPlayer from '../components/VideoPlayer';
import TabbedContent from '../components/TabbedContent';
import {View, Text, StyleSheet} from 'react-native';

const Tab = createBottomTabNavigator();
const Stack = createNativeStackNavigator();

// Placeholder screens for navigation
const EventsScreen = () => (
  <View style={styles.placeholder}>
    <Text style={styles.placeholderText}>Events</Text>
  </View>
);

const MerchScreen = () => (
  <View style={styles.placeholder}>
    <Text style={styles.placeholderText}>Merchandise</Text>
  </View>
);

const EpisodeDetailScreen = ({route}: any) => {
  const {episode} = route.params || {};
  return (
    <View style={styles.container}>
      <VideoPlayer
        videoURL={null}
        title={episode?.title || 'Episode'}
        isLive={false}
      />
      <TabbedContent />
    </View>
  );
};

const NewsScreen = () => (
  <View style={styles.placeholder}>
    <Text style={styles.placeholderText}>News</Text>
  </View>
);

const PhotosScreen = () => (
  <View style={styles.placeholder}>
    <Text style={styles.placeholderText}>Photos</Text>
  </View>
);

const WallScreen = () => (
  <View style={styles.placeholder}>
    <Text style={styles.placeholderText}>Wall</Text>
  </View>
);

const SettingsScreen = () => (
  <View style={styles.placeholder}>
    <Text style={styles.placeholderText}>Settings</Text>
  </View>
);

function HomeStack() {
  return (
    <Stack.Navigator
      screenOptions={{
        headerStyle: {
          backgroundColor: colors.elrBackground,
        },
        headerTintColor: colors.white,
        headerTitleStyle: {
          fontWeight: 'bold',
        },
      }}>
      <Stack.Screen
        name="HomeMain"
        component={HomeScreen}
        options={{
          title: 'Morning Show',
          headerTitle: () => (
            <View style={styles.headerTitle}>
              <Icon name="graphic-eq" size={20} color={colors.white} />
              <Text style={styles.headerTitleText}>Morning Show</Text>
            </View>
          ),
        }}
      />
      <Stack.Screen
        name="PastShows"
        component={PastShowsScreen}
        options={{title: 'Past Shows'}}
      />
      <Stack.Screen
        name="EpisodeDetail"
        component={EpisodeDetailScreen}
        options={{title: 'Episode'}}
      />
      <Stack.Screen
        name="Events"
        component={EventsScreen}
        options={{title: 'Events'}}
      />
      <Stack.Screen
        name="Merch"
        component={MerchScreen}
        options={{title: 'Merchandise'}}
      />
    </Stack.Navigator>
  );
}

function MoreStack() {
  return (
    <Stack.Navigator
      screenOptions={{
        headerStyle: {
          backgroundColor: colors.elrBackground,
        },
        headerTintColor: colors.white,
        headerTitleStyle: {
          fontWeight: 'bold',
        },
      }}>
      <Stack.Screen
        name="MoreMain"
        component={MoreScreen}
        options={{title: 'More'}}
      />
      <Stack.Screen
        name="News"
        component={NewsScreen}
        options={{title: 'News'}}
      />
      <Stack.Screen
        name="Photos"
        component={PhotosScreen}
        options={{title: 'Photos'}}
      />
      <Stack.Screen
        name="Wall"
        component={WallScreen}
        options={{title: 'Wall'}}
      />
      <Stack.Screen
        name="Settings"
        component={SettingsScreen}
        options={{title: 'Settings'}}
      />
    </Stack.Navigator>
  );
}

function AppNavigator() {
  return (
    <NavigationContainer>
      <Tab.Navigator
        screenOptions={{
          tabBarActiveTintColor: colors.elrBlue,
          tabBarInactiveTintColor: `${colors.white}80`,
          tabBarStyle: {
            backgroundColor: colors.elrBackground,
            borderTopColor: `${colors.elrBlue}33`,
            borderTopWidth: 1,
          },
          headerShown: false,
        }}>
        <Tab.Screen
          name="Home"
          component={HomeStack}
          options={{
            tabBarIcon: ({color, size}) => (
              <Icon name="home" size={size} color={color} />
            ),
          }}
        />
        <Tab.Screen
          name="Live"
          component={LiveScreen}
          options={{
            tabBarIcon: ({color, size}) => (
              <Icon name="radio" size={size} color={color} />
            ),
            headerShown: true,
            headerStyle: {
              backgroundColor: colors.elrBackground,
            },
            headerTintColor: colors.white,
            headerTitle: () => (
              <View style={styles.liveHeader}>
                <View style={styles.liveDot} />
                <Text style={styles.liveHeaderText}>LIVE</Text>
              </View>
            ),
          }}
        />
        <Tab.Screen
          name="Segments"
          component={SegmentsScreen}
          options={{
            tabBarIcon: ({color, size}) => (
              <Icon name="queue-music" size={size} color={color} />
            ),
            headerShown: true,
            headerStyle: {
              backgroundColor: colors.elrBackground,
            },
            headerTintColor: colors.white,
            title: 'Segments',
          }}
        />
        <Tab.Screen
          name="More"
          component={MoreStack}
          options={{
            tabBarIcon: ({color, size}) => (
              <Icon name="more-horiz" size={size} color={color} />
            ),
          }}
        />
      </Tab.Navigator>
    </NavigationContainer>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.elrBackground,
  },
  placeholder: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: colors.elrBackground,
  },
  placeholderText: {
    color: colors.white,
    fontSize: 24,
    fontWeight: 'bold',
  },
  headerTitle: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  headerTitleText: {
    color: colors.white,
    fontSize: 18,
    fontWeight: '600',
  },
  liveHeader: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  liveDot: {
    width: 8,
    height: 8,
    borderRadius: 4,
    backgroundColor: '#FF0000',
  },
  liveHeaderText: {
    color: colors.white,
    fontSize: 18,
    fontWeight: 'bold',
  },
});

export default AppNavigator;

