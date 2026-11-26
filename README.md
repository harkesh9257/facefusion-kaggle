# FaceFusion Kaggle Runner

Lightweight, GitHub-ready setup to run [FaceFusion](https://github.com/facefusion/facefusion) on **Kaggle GPUs (T4 / P100)** instead of a low-RAM/CPU-only laptop.

> **Why this repo is lightweight:** Model weights (`.onnx` files) and the upstream FaceFusion codebase are **not** stored in this repository. The notebook/scripts automatically clone the official FaceFusion repository and install CUDA dependencies directly inside `/tmp/facefusion` on Kaggle.

---

## Repository Contents

- `facefusion_kaggle.ipynb` — Ready-to-run Kaggle notebook with both **Headless CLI** (fastest) and **Live Web UI** (`cloudflared` tunnel) options.
- `scripts/setup_kaggle.sh` — Standalone bash installer for Kaggle / Linux GPU environments.
- `scripts/run_headless.sh` — Quick CLI wrapper for GPU-accelerated video face swapping.
- `.gitignore` — Prevents accidentally committing large models or video files to GitHub.

---

## Step 1: Push This Repo to Your GitHub

Run these commands inside this folder:

```bash
git init
git add .
git commit -m "Add Kaggle-ready FaceFusion setup"
git branch -M main
git remote add origin https://github.com/<YOUR_USERNAME>/<YOUR_REPO>.git
git push -u origin main
```

---

## Step 2: Run on Kaggle

1. Go to [Kaggle](https://www.kaggle.com/) -> **Create** -> **New Notebook**.
2. In the right sidebar (**Notebook Options**):
   - **Accelerator:** Select **GPU T4 x2** or **GPU P100**
   - **Internet:** **On**
3. **Option 1 (Import Notebook directly):**
   - Click **File -> Import Notebook -> GitHub**, paste your repository URL, and select `facefusion_kaggle.ipynb`.
4. **Option 2 (Pull via Git inside any Kaggle Notebook):**
   ```bash
   !git clone https://github.com/<YOUR_USERNAME>/<YOUR_REPO>.git
   !bash <YOUR_REPO>/scripts/setup_kaggle.sh
   ```
5. Upload your source face image (`source.jpg`) and target video (`target.mp4`) as a **Kaggle Dataset** (right sidebar -> **Add Input** -> **Upload**).
6. Choose either:
   - **Option A (Headless CLI — Recommended):** Update `SOURCE_IMAGE` / `TARGET_VIDEO` paths and run. Download `/kaggle/working/output.mp4` when finished.
   - **Option B (Live Web UI):** Run the Cloudflared cell and open the generated `https://....trycloudflare.com` URL in your browser.
