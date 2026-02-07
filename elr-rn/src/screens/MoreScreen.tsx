import React from 'react';
import {
  View,
  Text,
  StyleSheet,
  ScrollView,
  TouchableOpacity,
} from 'react-native';
import LinearGradient from 'react-native-linear-gradient';
import Icon from 'react-native-vector-icons/MaterialIcons';
import {colors, typography, borderRadius, spacing} from '../styles/theme';

interface MoreOption {
  id: string;
  title: string;
  icon: string;
  color: string;
  onPress: () => void;
}

interface MoreScreenProps {
  navigation: any;
}

const MoreScreen: React.FC<MoreScreenProps> = ({navigation}) => {
  const options: MoreOption[] = [
    {
      id: '1',
      title: 'News',
      icon: 'newspaper',
      color: colors.elrBlue,
      onPress: () => navigation.navigate('News'),
    },
    {
      id: '2',
      title: 'Photos',
      icon: 'photo',
      color: colors.elrGold,
      onPress: () => navigation.navigate('Photos'),
    },
    {
      id: '3',
      title: 'Wall',
      icon: 'edit',
      color: colors.elrBlue,
      onPress: () => navigation.navigate('Wall'),
    },
    {
      id: '4',
      title: 'Settings',
      icon: 'settings',
      color: `${colors.white}B3`,
      onPress: () => navigation.navigate('Settings'),
    },
  ];

  return (
    <ScrollView style={styles.container} contentContainerStyle={styles.content}>
      {options.map(option => (
        <TouchableOpacity
          key={option.id}
          style={styles.optionCard}
          onPress={option.onPress}
          activeOpacity={0.8}>
          <View style={[styles.iconContainer, {backgroundColor: `${option.color}33`}]}>
            <Icon name={option.icon} size={24} color={option.color} />
          </View>
          <Text style={styles.optionTitle}>{option.title}</Text>
          <Icon name="chevron-right" size={20} color={`${colors.white}80`} />
        </TouchableOpacity>
      ))}
    </ScrollView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: colors.elrBackground,
  },
  content: {
    padding: spacing.lg,
  },
  optionCard: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: `${colors.white}0D`,
    borderRadius: borderRadius.lg,
    padding: spacing.lg,
    marginBottom: spacing.lg,
    borderWidth: 1,
    borderColor: `${colors.elrBlue}4D`,
  },
  iconContainer: {
    width: 50,
    height: 50,
    borderRadius: borderRadius.md,
    justifyContent: 'center',
    alignItems: 'center',
    marginRight: spacing.lg,
  },
  optionTitle: {
    ...typography.h3,
    color: colors.white,
    flex: 1,
    marginLeft: spacing.sm,
  },
});

export default MoreScreen;

