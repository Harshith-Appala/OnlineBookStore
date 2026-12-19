# BookNest — Week 1

Week 1 submission: **Home** and **Book Catalog** pages. Ee folder lo Week 1 ki avasaramaina app files maatrame unnayi. Catalog lo search Java controller dwara sample list ni filter chestundi. Finance, programming, stock market books kuda sample catalog lo unnayi; database operations next stages lo add cheyyali. Header/footer lo project author HARSHITH ani kanipistundi.

## Run locally

Requirements: JDK 17+ and Maven 3.6+.

```sh
mvn spring-boot:run
```

Open `http://localhost:8080`. WAR build cheyyadaniki `mvn clean package`; `target/booknest-week-01.war` ni Tomcat 9 `webapps` folder lo deploy cheyyachu.

## Weekly plan

- Week 1: Home + Catalog (current submission)
- Week 2: Book details + Registration; add MySQL and save accounts
- Week 3: Login + Cart; add password check and session cart
- Week 4: Checkout + Orders; save order and order items in the database
- Week 5: Admin login + Inventory page; add book create, edit, and delete

GitHub lo ee Week 1 project files maatrame upload cheyyi. Prathi next week tarvata aa week files add chesi, separate commit pettu. Full project folder ni ippude upload chesthe progress history one-shot laga kanipinchachu. Exact marking mee ma’am rubric batti untundi.

## Upload Week 1 to your GitHub repository

First, GitHub lo mee own repository create/open chesi HTTPS link copy chesuko. Tarvata Terminal lo:

```sh
git clone <YOUR-REPO-HTTPS-LINK>
cd <YOUR-REPO-FOLDER>
cp -R /path/to/week-01/. .
git add .
git commit -m "Week 1: Home and catalog pages"
git push origin main
```

`/path/to/week-01` ni ee folder unna actual location tho replace cheyyi. Existing repository lo files already unte, `cp` mundu aa files backup pettuko. Nee own repo link ni share chesthe, exact command lo path ni niku set chesi cheppagalanu.
