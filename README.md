# Student Dropout Risk System demo

This public GitHub Pages demo is built from dummy student data only. It is a prototype, not the University's production system.

## Website

GitHub Pages serves `index.html` from the repository root. In repository Settings → Pages, select **Deploy from a branch**, branch `main`, folder `/ (root)`.

Admin demo: `admin` / `admin123`  
Teacher demo: `teacher` / `teacher123`  
Student demo: `26014123-001` / `student123`

Admin changes are saved in the current browser's local storage. They do not sync between phones and are not written to the model or a central database.

## WebView APK

The `mobile/` folder contains the Flutter WebView shell. A GitHub Actions workflow builds a release APK and uploads it as an artifact. Open **Actions → Build WebView APK → Run workflow**; download `student-risk-webview-apk` from the completed run.

The APK opens the public GitHub Pages URL. The demo website and dummy rows are public. Do not put real student records in this repository.
