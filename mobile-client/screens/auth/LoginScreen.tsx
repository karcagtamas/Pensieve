import { Button, TextInput } from "@react-native-material/core";
import { useNavigation } from "@react-navigation/native";
import { NativeStackScreenProps } from "@react-navigation/native-stack";
import { StackNavigationProp } from "@react-navigation/stack";
import React, { useState } from "react";
import {
  View,
  Image,
  StyleSheet,
  TextInputChangeEventData,
  NativeSyntheticEvent,
  Text,
  ScrollView,
} from "react-native";
import Logo from "../../assets/logo.png";
import SizedBox from "../../components/common/SizedBox";
import { StackParams } from "../StackParams";

type loginScreenProp = StackNavigationProp<StackParams, "Login">;

const LoginScreen: React.FC = (props) => {
  const navigation = useNavigation<loginScreenProp>();
  const [userName, setUserName] = useState<string>("");
  const [password, setPassword] = useState<string>("");

  const userNameChangeHandler = (
    e: NativeSyntheticEvent<TextInputChangeEventData>
  ) => {
    setUserName(e.nativeEvent.text);
  };

  const passwordChangeHandler = (
    e: NativeSyntheticEvent<TextInputChangeEventData>
  ) => {
    setPassword(e.nativeEvent.text);
  };

  const loginHandler = () => {};

  const forgotPasswordHandler = () => {
    navigation.navigate({ key: "ForgotPassword", name: "ForgotPassword" });
  };

  const registrationHandler = () => {
    navigation.navigate({ key: "Register", name: "Register" });
  };

  return (
    <ScrollView>
      <View style={styles.root}>
        <Image source={Logo} style={styles.logo} resizeMode="contain" />
        <TextInput
          style={styles.input}
          variant="outlined"
          placeholder="User Name"
          onChange={userNameChangeHandler}
        />
        <TextInput
          style={styles.input}
          variant="outlined"
          placeholder="Password"
          onChange={passwordChangeHandler}
          secureTextEntry={true}
        />
        <SizedBox height={20} />
        <Button
          style={styles.button}
          title="Login"
          onPress={loginHandler}
          uppercase={false}
        />
        <SizedBox height={60} />
        <Button
          style={styles.button}
          variant="text"
          title="Forgot Password?"
          onPress={forgotPasswordHandler}
          uppercase={false}
        />
        <SizedBox height={10} />
        <Text>Or</Text>
        <SizedBox height={10} />
        <Button
          style={styles.button}
          variant="text"
          title="Don't have an account yet?"
          onPress={registrationHandler}
          uppercase={false}
        />
      </View>
    </ScrollView>
  );
};

const styles = StyleSheet.create({
  root: {
    alignItems: "center",
    justifyContent: "center",
    padding: 20,
    flex: 1,
  },
  logo: {
    width: 100,
    height: 200,
  },
  button: {
    width: "100%",
    marginVertical: 5,
  },
  input: {
    width: "100%",
    marginVertical: 5,
  },
});

export default LoginScreen;
