/*
Saving Data
--------------
1- SharedPrefs
    - XML file
    - Inside App
    - Not Secure
    - Pairs (key, value)

2- Flutter Secure Storage
    - XML file
    - Encrypted Shared Prefs
    - Secure
    - Pairs (key, value)

3- Files
    - Internal Storage (inside app)
    - External Storage (on device)

4- Local Databases
    - As Relational DB
        - sqlite -> tables with relationship
        - drift  -> ORM (Object Relational Mapping)
    - As No Sql DB
        - Isar :
          - Hive -> pairs (key, value)
          - ObjectBox -> pairs (key, value)
    - Realm -> reactive programming - fast

5- Remote Database
      by Web Services
      - http
      - dio
      - retrofit

6- Cloud Platform
      - Firebase
          - firestore -> document no sql db
          - realtime -> pair no sql db
          - connect db -> relational -> postgres

      - supabase :
          - postgres
 */
