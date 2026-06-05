package com.example.flutter_application_2

import android.app.Application
import com.yandex.mapkit.MapKitFactory

class MainApplication: Application() {
    override fun onCreate() {
        super.onCreate()
        MapKitFactory.setLocale("ru_RU")
        MapKitFactory.setApiKey("3aef1d18-3ecf-4a35-a5fb-a91163cf8d90")
    }
}
