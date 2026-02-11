package com.example.bringit

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == Intent.ACTION_BOOT_COMPLETED) {
            // Call Flutter background isolate or
            // Re-register geofences from local storage
        }
    }

//    override fun onReceive(p0: Context?, p1: Intent?) {
//        TODO("Not yet implemented")
//    }
}