import { useNavigation } from "@react-navigation/native";
import { StackNavigationProp } from "@react-navigation/stack";
import React from "react";
import { StyleSheet, ScrollView } from "react-native";
import { StackParams } from "./StackParams";

type screenProps = StackNavigationProp<StackParams, "Privacy">;

const PrivacyScreen: React.FC = () => {
  const navigation = useNavigation<screenProps>();

  return <ScrollView></ScrollView>;
};

const styles = StyleSheet.create({});

export default PrivacyScreen;
