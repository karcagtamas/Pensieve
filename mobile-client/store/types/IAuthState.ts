export default interface IAuthState {
  isLoggedIn: boolean;
  token: string;
  refreshToken: string;
  userId: string;
}
