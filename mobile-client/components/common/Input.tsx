import {
  View,
  TextInput,
  StyleSheet,
  TextInputChangeEventData,
  NativeSyntheticEvent,
} from "react-native";

interface IProps {
  value: string;
  placeholder: string;
  setValue: (value: string) => void;
  password?: boolean;
}

const Input: React.FC<IProps> = (props) => {
  const changeHandler = (e: NativeSyntheticEvent<TextInputChangeEventData>) => {
    props.setValue(e.nativeEvent.text);
  };

  return (
    <View style={styles.container}>
      <TextInput
        value={props.value}
        onChange={changeHandler}
        style={styles.input}
        placeholder={props.placeholder}
        secureTextEntry={props.password}
      />
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    backgroundColor: "white",
    width: "100%",

    borderColor: "#e8e8e8",
    borderWidth: 1,
    borderRadius: 5,

    paddingHorizontal: 10,
    paddingVertical: 5,
    marginVertical: 10,
  },
  input: {},
});

export default Input;
