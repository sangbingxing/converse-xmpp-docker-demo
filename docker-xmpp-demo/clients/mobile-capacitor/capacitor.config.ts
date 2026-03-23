import { CapacitorConfig } from '@capacitor/cli';

const serverUrl = process.env.MOBILE_WEB_URL || 'http://10.0.2.2:8088';

const config: CapacitorConfig = {
    appId: 'io.sangbingxing.xmppmobile',
    appName: 'xmpp-mobile',
    webDir: 'www',
    server: {
        androidScheme: 'http',
        cleartext: true,
    },
};

if (process.env.MOBILE_WEB_URL) {
    config.server = {
        url: serverUrl,
        cleartext: true,
        androidScheme: 'http',
    };
}

export default config;
