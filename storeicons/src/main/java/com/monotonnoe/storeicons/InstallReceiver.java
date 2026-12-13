package com.monotonnoe.storeicons;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInstaller;
import android.widget.Toast;

/** The system installer's answers about the icon pack. */
public final class InstallReceiver extends BroadcastReceiver {
    /** The open screen, told how the installation went. */
    interface Listener {
        void installed(boolean ok, String message);

        void confirm(Intent confirm);
    }

    static Listener listener;

    @Override
    public void onReceive(Context context, Intent intent) {
        int status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
        Listener l = listener;
        if (status == PackageInstaller.STATUS_PENDING_USER_ACTION) {
            Intent confirm = intent.getParcelableExtra(Intent.EXTRA_INTENT, Intent.class);
            if (confirm == null) return;
            if (l != null) {
                l.confirm(confirm);
            } else {
                confirm.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                context.startActivity(confirm);
            }
            return;
        }
        boolean ok = status == PackageInstaller.STATUS_SUCCESS;
        String msg = ok ? "Пак иконок установлен"
                : "Пак не установлен: " + intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE);
        if (l != null) l.installed(ok, msg);
        else Toast.makeText(context, msg, Toast.LENGTH_LONG).show();
    }
}
