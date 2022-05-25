import { SafeAreaView, StyleSheet, Text, View } from "react-native";
import LoginScreen from "./screens/LoginScreen";

const App: React.FC = () => {
  return (
    <SafeAreaView style={styles.root}>
      <LoginScreen></LoginScreen>
    </SafeAreaView>
  );
};

const styles = StyleSheet.create({
  root: {
    flex: 1,
  },
});

export default App;
