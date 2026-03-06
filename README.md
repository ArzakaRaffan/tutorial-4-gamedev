### Penjelasan Proses Pengerjaan Level

Pada level ini agak berbeda, karena biasanya enemy harus dihindari namun di level ini enemy harus disentuh agar enemy  yang berbentuk lebah dapat mati dan skor player bertambah.

Cara saya mengerjakan level ini adalah dengan memanfaatkan core dari game endless run, yakni sistem dimana obstacle dan enemy yang bergerak sementara player diam saja di posisi yang statis untuk menghindari dan menyentuh enemy. 

Obstacle berbentuk platform saya buat dengan menggunakan `TileMapLayer` dengan physics layer. Dalam script platform, pergerakannya hanya statis ke kiri saja. Lalu dalam scene `Level2`, saya mengimplementasikan spawner dari platform yang posisi sumbu y nya random. Untuk enemy yang berbentuk bee, saya implementasikan sama persis seperti platform. Bedanya, bee memiliki `Area2D` yang dapat dimasuki oleh player dan membuat bee tersebut 'mati'. Setelah itu, saya mengimplementasikan `Gamemanager.gd` yakni global script yang dapat mendeteksi jumlah bee yang disentuh player sehingga dapat menambah label bees killed. 