import { StyleSheet, Text, View, Pressable } from "react-native";

export enum Color {
  Primary = "primary",
  Secondary = "secondary",
  Tertiary = "tertiary",
}

interface IProps {
  onClick: () => void;
  text: string;
  color: Color;
}

const Button: React.FC<IProps> = (props) => {
  return (
    <Pressable
      onPress={props.onClick}
      style={[styles.container, styles[props.color]]}
    >
      <Text style={styles.text}>{props.text}</Text>
    </Pressable>
  );
};

const styles = StyleSheet.create({
  container: {
    width: "100%",

    padding: 10,
    marginVertical: 5,

    alignItems: "center",
    borderRadius: 5,
  },

  primary: {
    backgroundColor: "#3B71F3",
  },

  secondary: {
    backgroundColor: "#3B71F3",
  },

  tertiary: {
    backgroundColor: "#22222288",
  },

  text: {
    fontWeight: "bold",
    color: "white",
  },
});

export default Button;
