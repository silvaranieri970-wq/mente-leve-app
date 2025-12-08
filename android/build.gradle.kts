
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.example.mente_leve">

    <application
        android:name="${applicationName}"
        android:label="Mente Leve"
        android:icon="@mipmap/ic_launcher">
        <activity
            android:name="io.flutter.embedding.android.FlutterActivity"
            android:exported="true"
            android:launchMode="singleTop">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
    </application>

    <!-- Se seu app usa rede, mantenha esta permissão; senão, remova -->
    <!-- <uses-permission android:name="android.permission.INTERNET" /> -->

    <!-- ❌ Remova se existir -->
    <!-- <uses-permission android:name="android.permission.POST_NOTIFICATIONS" /> -->
</manifest>
