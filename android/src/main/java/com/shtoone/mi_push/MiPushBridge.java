package com.shtoone.mi_push;

import android.content.Context;
import android.content.Intent;

public final class MiPushBridge {

  public static final String ACTION_PUSH_EVENT =
      "com.shtoone.mi_push.PUSH_EVENT";

  public static void notifyMainProcess(Context context, String json, Channel type) {
    Intent intent = new Intent(ACTION_PUSH_EVENT);
    intent.setPackage(context.getPackageName()); // 关键：只发给自己
    intent.putExtra("data", json);
    intent.putExtra("type", type.name());
    context.sendBroadcast(intent);
  }
}

