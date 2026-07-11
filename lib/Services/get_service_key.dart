import 'package:googleapis_auth/auth_io.dart';

class GetServerKey{
  Future<String> getServerKeyToken()async{
    final scopes =[
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging',
    ];

    final clint = await clientViaServiceAccount(ServiceAccountCredentials.fromJson(
        {
          "type": "service_account",
          "project_id": "ignite-coaching-centre-c323f",
          "private_key_id": "b9f59ec6b82f3932329c3867f88e6372060ab0b5",
          "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDif2L/UEN0l3EE\nMyLU7Si5xbBKeFNqyq2LAzJfcJkGkX3lF+f/Or2T6BS4UOXZ+79Jj52RBvmhj5Es\nvEN/eyOptNjXs1mqMEBKJlAheJ/NbFSpAb/a2zzIUsZ1EMbL/2qDNlm2vdEThXov\nVZT2OTRQMW5nZKDA8MKyQXflRQdE3707w9ifM+CCw+9CGSKvUBd4LEhtu5PKgjw8\n5tnKMtDvli8dMs+W5rA+OSYJPhPsmnWA+cAURfgY6GNl0g4SkF5I1P4X82Th3GJh\nPCZFTFi1GETHH1UHA48gnzETxa5ExnF36sgaL/HkFt2O2fqvsg+N3/T0x1XbLkGi\nKlFr4YkbAgMBAAECggEAS+gMOetgx/Su9AzdKgXXBbdKdxKvRhVpprJqEdEu/6QH\n0Jy76+34NdbsBr9Z4L19ZH5EfKOdSndOXHM1ncYbdBb/Kv7Y2G/2Q8NmTGlcCOC6\n2K8U6Jhb3PjcuMPoE9rkC9hNpbAknwm3IqDoXMJcFVoTmYQAWdj2Lv5A263QG1TM\nrQkRY8KO4/5gqZ3HGjR4qUJkZn0Oo+FTymHHFT4KZ5pgSYosRammvu8LmYSsrFW0\nPzb3dgwr3+8KehLVTpT7vxadwzzdcDIMyeAn6096RuOmlsBaGD/HcxQi7UgvTRCg\nBsfPPvJMxy6gfAjaX1cY8UabIOiqFFzEQJRofqo5mQKBgQD/ZCOtjrDXOlnN4Yv3\nauApMKCtkFnEedY60ikqliqbSdopwPISEumysEWJYNYv9rti7x16hVgL9BTfhWJ/\n8dtDAlT+kiEQXMkesx0ud7Kxg021oz9ftiGGIC62p35N0+u8zZPygu9K9b49lZqm\nBqLdUe8KZxDvpTJLVZdb9+F1IwKBgQDjCZ024SrBFL3hbx2t/3U619Skvo8er3Nb\nWZO/YZHHtAzawQFXX2zZ7YfiPF2thzgq8thUfTYPe5MkSXYwTOQNSCmbmaEExtHC\nb9Dpgf8n3/+KVtEX3L2+KYBb6kUS4YHt03ffQxeOqgEMP1RFcQ3XQ0uWSF0NeEob\nPmAjml/HqQKBgHkKqBI4/71yTV/TlzfTcpxzDKRWNwV0zUEhnBswAs+IqBqD9Pb1\n+ccT3lEnETy4TsWsGKeaDUnVDBOIL0/+e/H9Z/UjowITR8sCD0GXv5x8Y9dDoOSm\n+KqOFDXDmowedasNMCKPRgScBedAQYSQvp3wmD+w64j5HaYw0cTn7fZLAoGAMNe5\npbvNKdqfeucfuHYTr0QNcB+6xHw0Ufu0aGDCLvdSKKGK+1QBI+UQ7Z/U+2bys3Kp\nDYweXDhWkGDpdzyjdyQGJ35mgJORPsY1aHbaAKcU35sLwplvjIB7J8r/by9qd1Ke\nID7by4pRTWQ2afYHZz8H/N22fxZYwwGpRx+H6XkCgYAfsPoKEyDLlrjkcpnMHsV0\nwMD6l0WF3FeNunRxw6UPgATazQZgBmjG0zNgC0vm7/L+lXy9w5QzC1o0pPQEuhoz\nEZgT5FUh/zCdFoukw/N8Fu9oNpV0TTGaPuTWRcgHv+3Vi+oXslMOVV5+GVCmO2sP\nx6tdLwE/dH0jUe/Q/J8EPA==\n-----END PRIVATE KEY-----\n",
          "client_email": "firebase-adminsdk-fbsvc@ignite-coaching-centre-c323f.iam.gserviceaccount.com",
          "client_id": "101916285085773050813",
          "auth_uri": "https://accounts.google.com/o/oauth2/auth",
          "token_uri": "https://oauth2.googleapis.com/token",
          "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
          "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40ignite-coaching-centre-c323f.iam.gserviceaccount.com",
          "universe_domain": "googleapis.com"
        },
        ),
        scopes
    );
    final accessServerKey = clint.credentials.accessToken.data;
    return accessServerKey;
  }
}