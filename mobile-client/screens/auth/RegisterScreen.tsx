import { Button, TextInput } from "@react-native-material/core";
import { useNavigation } from "@react-navigation/native";
import { StackNavigationProp } from "@react-navigation/stack";
import React, { useState } from "react";
import {
  View,
  StyleSheet,
  TextInputChangeEventData,
  NativeSyntheticEvent,
  Text,
  ScrollView,
} from "react-native";
import SizedBox from "../../components/common/SizedBox";
import { StackParams } from "../StackParams";

type registerScreenProp = StackNavigationProp<StackParams, "Login">;

const RegisterScreen: React.FC = () => {
  const navigation = useNavigation<registerScreenProp>();
  const [userName, setUserName] = useState<string>("");
  const [email, setEmail] = useState<string>("");
  const [password, setPassword] = useState<string>("");
  const [passwordConfirm, setPasswordConfirm] = useState<string>("");

  const userNameChangeHandler = (
    e: NativeSyntheticEvent<TextInputChangeEventData>
  ) => {
    setUserName(e.nativeEvent.text);
  };

  const emailChangeHandler = (
    e: NativeSyntheticEvent<TextInputChangeEventData>
  ) => {
    setUserName(e.nativeEvent.text);
  };

  const passwordChangeHandler = (
    e: NativeSyntheticEvent<TextInputChangeEventData>
  ) => {
    setPassword(e.nativeEvent.text);
  };

  const passwordConfirmChangeHandler = (
    e: NativeSyntheticEvent<TextInputChangeEventData>
  ) => {
    setPassword(e.nativeEvent.text);
  };

  const registrationHandler = () => {};

  const loginHandler = () => {
    navigation.navigate({ key: "Login", name: "Login" });
  };

  const termsOfUseHandler = () => {
    navigation.navigate({ key: "Terms", name: "Terms" });
  };

  const privacyHandler = () => {
    navigation.navigate({ key: "Privacy", name: "Privacy" });
  };

  return (
    <ScrollView>
      <View style={styles.root}>
        <Text style={styles.title}>Registration</Text>
        <TextInput
          style={styles.input}
          variant="outlined"
          placeholder="User Name"
          onChange={userNameChangeHandler}
        />
        <TextInput
          style={styles.input}
          variant="outlined"
          placeholder="User Name"
          onChange={emailChangeHandler}
        />
        <TextInput
          style={styles.input}
          variant="outlined"
          placeholder="Password"
          onChange={passwordChangeHandler}
          secureTextEntry={true}
        />
        <TextInput
          style={styles.input}
          variant="outlined"
          placeholder="Password Confirm"
          onChange={passwordConfirmChangeHandler}
          secureTextEntry={true}
        />
        <SizedBox height={20} />
        <Button
          style={styles.button}
          title="Sign Up"
          onPress={registrationHandler}
          uppercase={false}
        />
        <Text style={styles.confirmText}>
          By registering, you confirm that you accept our{" "}
          <Text
            style={styles.highlightedConfirmText}
            onPress={termsOfUseHandler}
          >
            Terms of use
          </Text>{" "}
          and{" "}
          <Text style={styles.highlightedConfirmText} onPress={privacyHandler}>
            Privacy Policy
          </Text>
        </Text>
        <SizedBox height={60} />
        <Button
          style={styles.button}
          variant="text"
          title="Already have an account?"
          onPress={loginHandler}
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
  title: {
    fontSize: 24,
    fontWeight: "bold",

    marginTop: 20,
    marginBottom: 40,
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
  confirmText: {
    fontStyle: "italic",
    color: "gray",
  },
  highlightedConfirmText: {
    fontStyle: "italic",
    fontWeight: "bold",
    color: "#121288",
  },
});

export default RegisterScreen;
