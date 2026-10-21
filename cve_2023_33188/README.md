# CVE-2023-33188_PoC
You could read about the root cause of CVE-2026-24061 and how my exploit app works [here](https://zaihanoi.github.io/blog/CVE_2023_33188/cve_2023_33188.html)
## Exploiting tutorial `CVE-2023-33188`:

### 1. Download my exploit app 

### 2. Install my exploit app:

![alt text](images/image-10.png)

### 3. Allow my exploit app to read the external storage:

![alt text](images/image-11.png)

### 4. Select the private directory type and file name of `OmniNotes` you want to read (for example: `omni-notes` file in Databases directory), click `Exploit button`:

![alt text](images/image-12.png)

My app will create a new note on the `OmniNotes` UI, remember to `click the < arrow on the top left to save that note` and return to my app UI for the next step.

### 5. Click `Check button` to gain the copy version file name in external storage:

![alt text](images/image-13.png)

![alt text](images/image-14.png)

![alt text](images/image-16.png)
