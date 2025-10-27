package com.example.getx_project


import io.flutter.plugins.GeneratedPluginRegistrant
import io.flutter.plugins.firebase.messaging.FlutterFirebaseMessagingBackgroundService

class MyApp : FlutterApplication(), PluginRegistrantCallback {
    // ...
    fun onCreate() {
        super.onCreate()
        FlutterFirebaseMessagingBackgroundService.setPluginRegistrant(this)
    }

    fun registerWith(registry: PluginRegistry?) {
        Firebase.registerWith(registry.registrarFor("io.flutter.plugins.firebasemessaging.FirebaseMessagingPlugin"));

        GeneratedPluginRegistrant.registerWith(registry)
    } // ...
}