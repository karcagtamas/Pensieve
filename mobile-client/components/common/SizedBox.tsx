import { StyleSheet, View } from "react-native";

interface IProps {
  width?: number;
  height?: number;
}

const SizedBox: React.FC<IProps> = (props) => {
  const styles = StyleSheet.create({
    box: {
      width: props.width,
      height: props.height,
    },
  });

  return <View style={styles.box}></View>;
};

export default SizedBox;
