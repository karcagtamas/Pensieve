import { createSlice, PayloadAction } from "@reduxjs/toolkit";
import { ILoginActionPayload } from "../types/IAuthActions";
import IAuthState from "../types/IAuthState";

const authSlice = createSlice({
  name: "auth",
  initialState: {
    isLoggedIn: false,
    token: "",
    refreshToken: "",
    userId: "",
  } as IAuthState,
  reducers: {
    login(state: IAuthState, action: PayloadAction<ILoginActionPayload>) {
      state.token = action.payload.token;
      state.refreshToken = action.payload.refreshToken;
      state.userId = action.payload.userId;

      if (state.token) {
        state.isLoggedIn = true;
      }
    },
    logout(state: IAuthState) {
      state.token = "";
      state.refreshToken = "";
      state.userId = "";
      state.isLoggedIn = false;
    },
  },
});

export const authActions = authSlice.actions;

export default authSlice;
